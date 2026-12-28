#!/bin/bash
# dump_split_ab.sh K HWDIR OUT -- the event-graph dump (research/tools/eventgraph/fullstack_dump.sh, which compiles and runs
# the WHOLE baked netlist, harness included) against the same dump on gsplit's netlist (cells/gls/ps/gsplit.py: the
# clocked bench harness at the cycle level, the kernel and its launch / capture boundary at gate level), on one route.
# research/data/gsplit/README.md section 7.
#   HWDIR: the route (K_bench_gen.{bit,sdf,_routed.json}, K_kernel_bench.v), e.g. a board_rebuild.sh / glsval rebuild.
#   OUT/full:  fullstack_dump.sh as the flow runs it (this tree; TC as the caller sets it), its own iverilog and vvp
#              timed through PATH shims (OUT/full.calls: compile and vvp of run.vvp only; the SDF / gen.py prefix is shared).
#   OUT/split: a copy of OUT/full's build; a keep monitor for the harness nets the dump's readers use that the split would
#              not otherwise drive (bridge_i.mem_busy, eventgraph.py's host windows); gsplit.py; the same compile with
#              netlist_split.v; the same vvp and plusargs.
#   Then: eventgraph.py on both (auto marker), research/tools/gsplit/dump_cmp.py, BENCHRES lines, times -> OUT/summary.txt.
# Pass: BENCHRES-IDENTICAL, EVENTGRAPH-SAME (every line but the work dir and the aperiodic-net count, which counts harness
# nets the split no longer toggles), DUMP-SPLIT-EXACT.
set -uo pipefail
K=$1; HW=$(cd "$2" && pwd); mkdir -p "$3"; S=$(cd "$3" && pwd); D=${K}_bench_gen
R=$(cd "$(dirname "$0")/../../.." && pwd); G=$R/cells/gls
CASE=$(sed -n '/^case \$K in$/,/^esac$/p' "$R/research/tools/suite/suite_one.sh"); V=""; OC=""
read -r V OC <<< "$(eval "$CASE"; echo "$V x")"; V=$R/$V
[ -f "$V" ] || { echo "dump_split_ab: no vector file for $K ($V)"; exit 2; }
rm -rf "$S/full" "$S/split" "$S/shim"; mkdir -p "$S/shim"
for t in iverilog vvp; do
  real=$(command -v $t)
  printf '#!/bin/bash\ns=$(date +%%s.%%N); %s "$@"; rc=$?\necho "%s $(echo "$(date +%%s.%%N) - $s" | bc) s $*" | cut -c1-200 >> %s/full.calls\nexit $rc\n' \
    "$real" "$t" "$S" > "$S/shim/$t"
  chmod +x "$S/shim/$t"
done
: > "$S/full.calls"
t0=$(date +%s)
PATH=$S/shim:$PATH "$R/research/tools/eventgraph/fullstack_dump.sh" "$HW" "$D" "$S/full" "$V" > "$S/full.out" 2>&1
echo "full_total $(( $(date +%s) - t0 )) s" > "$S/times.txt"
mkdir "$S/split"; (cd "$S/full" && for f in *; do [ "$f" = dump.vcd ] || [ "$f" = run.log ] || cp -r "$f" "$S/split/"; done)
cd "$S/split"
mb=$(awk '$2=="bridge_i.mem_busy"{print $1}' nets.map | head -1)
{ echo "module dump_keep;"; [ -n "$mb" ] && echo "  wire k_mem_busy = tb_ps.dut.$mb;"; echo "endmodule"; } > keep.v
tm() { local n=$1; shift; local s; s=$(date +%s.%N); "$@"; local rc=$?; echo "$n $(echo "$(date +%s.%N) - $s" | bc) s" >> "$S/times.txt"; return $rc; }
tm gsplit python3 "$G/ps/gsplit.py" "$S/split" "$HW/${D}_routed.json" netlist_split.v keep.v > gsplit.log 2>&1
tm split_compile "$R/research/tools/compile_slot.sh" iverilog -gspecify -DGLS_TRANSPORT_IC -DGLS_FID -I"$G" -I. -o run.vvp \
   "$G/ps/tb_ps.v" netlist_split.v "$G/prims.v" "$G/ps/ps7_bench.v" dump.v keep.v > ivl.log 2>&1
tm split_vvp vvp run.vvp +FCLK_PS=12000 +MODE=1 +NRUNS=2 +VECFILE="$V" +TBATCH=1200000 +TEND=2000000000 > run.log 2>&1
rm -f run.vvp
for d in full split; do
  (cd "$S/$d" && python3 "$R/research/tools/eventgraph/eventgraph.py" "$S/$d" auto --rj "$HW/${D}_routed.json" \
     --kv "$HW/${K}_kernel_bench.v" > eventgraph.log 2>&1)
done
python3 "$R/research/tools/gsplit/dump_cmp.py" "$S/full" "$S/split" > "$S/dump_cmp.txt" 2>&1
ev() { grep -v '^work \|^nodes ' "$1"; sed -n 's/^nodes \([0-9]*\) (periodic net edges), aperiodic nets [0-9]*, \(arcs .*\)/nodes \1 \2/p' "$1"; }
{ echo "$K mem_busy=${mb:-none} vec=$(basename "$V")"
  awk '$1=="vvp" && / run.vvp /{print "full_vvp", $2, $3} $1=="iverilog" && /-o run.vvp /{print "full_compile", $2, $3}' "$S/full.calls"
  cat "$S/times.txt"
  b1=$(grep -c BENCHRES "$S/full/run.log"); b2=$(grep -c BENCHRES "$S/split/run.log")
  if [ "$b1" -gt 0 ] && cmp -s <(grep BENCHRES "$S/full/run.log") <(grep BENCHRES "$S/split/run.log"); then echo "BENCHRES-IDENTICAL ($b1 lines)"
  else echo "BENCHRES-DIFFERENT ($b1 / $b2 lines)"; fi
  # the graph files: nodes.tsv / arcs.tsv byte for byte, check.txt with its header line read as the log's
  fs=same; for f in nodes.tsv arcs.tsv; do [ -f "$S/full/eventgraph/$f" ] || continue; cmp -s "$S/full/eventgraph/$f" "$S/split/eventgraph/$f" || fs=different; done
  [ -f "$S/full/eventgraph/check.txt" ] && { cmp -s <(ev "$S/full/eventgraph/check.txt") <(ev "$S/split/eventgraph/check.txt") || fs=different; }
  if cmp -s <(ev "$S/full/eventgraph.log") <(ev "$S/split/eventgraph.log") && [ $fs = same ]; then
    echo "EVENTGRAPH-SAME ($(grep -m1 -o 'period P = [0-9]* ps\|NO STEADY STATE\|NO CYCLE' "$S/full/eventgraph.log"))"
  else echo "EVENTGRAPH-DIFFERENT"; fi
  tail -1 "$S/dump_cmp.txt"
} > "$S/summary.txt"
rm -f "$S/full/dump.vcd" "$S/split/dump.vcd"
cat "$S/summary.txt"
