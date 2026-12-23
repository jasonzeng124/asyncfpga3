#!/usr/bin/env bash
# fullstack_dump.sh HWDIR DESIGN WORK VECFILE -- the itercost full-stack run (research/data/itercost/README.md), with
# every top-level net of the decoded netlist dumped to WORK/dump.vcd for trace.py / eventgraph.py.
#   HWDIR holds DESIGN.{bit,sdf,_routed.json} (e.g. cells/build/hw/xorshift_bench_gen, DESIGN=xorshift_bench_gen).
#   Stack: netlist decoded from the .bit (fasm2net --ps7, fasm_equiv verdict in WORK/provenance.txt), prjxray SDF
#   (xray_delay.py), GLS_MODEL=fid, the calibrated bands with no scatter: delay chains 0.21, CARRY4/F7F8/FF at 1
#   (SLOW_MAX), everything else 0.288 -- the full stack's `worst` column without scatter.
#   Run: ps7_bench.v, +FCLK_PS=12000, +MODE=1 (FIXED), +NRUNS=2, one batch per VECFILE line.
#   Simulator: the compiled one (research/data/speed/gen, gensim_dump.sh), not iverilog + vvp, here and in whole_dump.sh:
#   dump.vcd, run.log and run_whole.log are the files vvp wrote (research/data/speed/gen/vcd/README.md).  A netlist it does
#   not cover: GENSIM-REFUSED, exit 3, no dump.
# (The 2026-11-08 itercost runs used a dump top that was not committed; this file replaces it.)
set -euo pipefail
HW=$(cd "$1" && pwd); D=$2; mkdir -p "$3"; W=$(cd "$3" && pwd); VEC=$(readlink -f "$4")
R=$(cd "$(dirname "$0")/../../.." && pwd); G=$R/cells/gls
TC=${TC:-$HOME/dev2/lib/fpgatoolchain}; PX=$TC/openxc7-src/prjxray
XS=$W/xray.sdf
# XRAY_SDF_IN: use this prjxray SDF instead of computing one (e.g. an SDF with a constructed defect, sdf_inject.py)
if [ -n "${XRAY_SDF_IN:-}" ]; then cp "$XRAY_SDF_IN" "$XS"; echo "xray SDF from $XRAY_SDF_IN" > "$W/xray.log"
else PYTHONPATH=$PX python3 "$G/fid/xray_delay.py" --routed "$HW/${D}_routed.json" --sdf "$HW/$D.sdf" --out "$XS" > "$W/xray.log" 2>&1; fi
python3 "$R/research/tools/band_inst_list.py" "$HW/${D}_routed.json" '\.chain\.g\[\d+\]\.u$' 0.21 "$W/chains.band" > /dev/null
export GLS_SDF=$XS GLS_SDF_FIELD=${DUMP_FIELD:-band} GLS_SDF_BAND=0.288 GLS_SDF_BAND_CELL=CARRY4=1,SELMUX2_1=1,SLICE_FFX=1,RAMB18E1_RAMB18E1=1 \
       GLS_SDF_BAND_INST=@$W/chains.band GLS_MODEL=fid PS_DESIGN=$D PS_HOST=ps7_bench.v PYTHONPATH=$PX
# DUMP_FIELD=min|max: a prjxray corner column instead of the calibrated bands (no band settings with it; gen.py refuses)
if [ "${DUMP_FIELD:-band}" != band ]; then unset GLS_SDF_BAND GLS_SDF_BAND_CELL GLS_SDF_BAND_INST; export GLS_SDF_FIELD=$DUMP_FIELD; fi
# build_ps.sh up to the decoded, baked netlist (PS_NO_RUN=1: no iverilog)
PS_NO_RUN=1 "$R/research/tools/compile_slot.sh" "$G/ps/build_ps.sh" "$HW" "$W" "" bit > "$W/build.log" 2>&1
rm -f "$W/run_baked.vvp" "$W/gate.vvp"
# dump.v: what the dump is, vvp's $dumpvars of it (kept as the record: the simulator writes that file, iverilog no longer reads it)
cat > "$W/dump.v" <<'V'
module dump_all; initial begin $dumpfile("dump.vcd"); $dumpvars(1, tb_ps.dut); end endmodule
V
cd "$W"
# The clocked bench harness at the cycle level, as the draws run it (cells/gls/ps/gsplit.py; research/data/gsplit/README.md
# section 7): the kernel and its launch / capture boundary stay at gate level with their delays, so every kernel net's
# value changes are the whole netlist's, time for time (dump_cmp.py on 4 routes, then 61).  keep.v names the one harness net
# a reader of this dump uses (bridge_i.mem_busy: eventgraph.py's host windows; a kernel without memories has none) so the
# split drives it; it reads x until the split's 2 ns settle instead of 0.  netlist_baked.v stays (the graph tools read it).
mb=$(awk '$2=="bridge_i.mem_busy"{print $1}' nets.map | head -1)
{ echo "module dump_keep;"; [ -n "$mb" ] && echo "  wire k_mem_busy = tb_ps.dut.$mb;"; echo "endmodule"; } > keep.v
# THE BENCH'S OWN CLOCK (benchclk3, audit T273 B3-4): this run, its split (gsplit's interior check), dump_split.flag and
# the readers of its run.log (suite_one.sh -> suite_table.py's lat x 12 and host-clock marker test, eval_task.sh ->
# farm_pair.py, results_to_rows.py -> corner_table.py's `worst` host-clock test) all take the bench clock as 12 ns. That
# holds only where every bench path meets 12 ns at this file's corner (the flow's worst column; DUMP_FIELD=min), which
# cells/gls/ps/bench_sta.py checks here; where it does not (DUMP_FIELD=max, or a route whose bench misses 12 ns at worst)
# the run would mis-time the bench (bench_gate.sh runs it slower; research/tools/corner/fullstack_bands.sh takes the
# period), so it refuses: BENCHCLK-REFUSED, exit 3, no dump.
python3 "$G/ps/bench_sta.py" "$W" "$HW/${D}_routed.json" --period 12000 > bench_sta.txt 2>&1 \
  || { echo "BENCHCLK-REFUSED bench_sta.py failed: $(tail -1 bench_sta.txt | cut -c1-160)"; exit 3; }
BENCH_P=$(sed -n 's/^BENCHSTA period_ps=\([0-9]*\) .*/\1/p' bench_sta.txt | tail -1)
[ "$BENCH_P" = 12000 ] || { echo "BENCHCLK-REFUSED the bench needs ${BENCH_P:-no period} ps at this corner, and this run and its readers take 12000 (bench_sta.txt: $(grep '^BENCHSTA ' bench_sta.txt | cut -c1-120))"; exit 3; }
python3 "$G/ps/gsplit.py" "$W" "$HW/${D}_routed.json" netlist_split.v keep.v > gsplit.log
# +TEND (ns) is only a backstop: every batch is bounded by TBATCH. 2 s keeps the bound this flow always had in effect:
# the earlier 3 / 20 / 200 ms values overflowed tb_ps.v's 32-bit product to a negative delay and never fired (audit T182).
# The simulator's binary is cached per structure in HW/gls_cache/gensim_dump (a draw-independent compile).
gr=0; "$R/research/tools/eventgraph/gensim_dump.sh" "$W" "$HW/gls_cache/gensim_dump" netlist_split.v keep.v run.log \
    +FCLK_PS=12000 +MODE=1 +NRUNS=2 +VECFILE="$VEC" +TBATCH=1200000 +TEND=2000000000 ${GATE_PLUSARGS:-} || gr=$?
rm -f netlist_split.v     # simulated; as large as netlist_baked.v (its .class.tsv / .split.txt stay)
# The way back to the whole netlist (research/data/gsplit/README.md section 8): eventgraph.py, when its graph would read
# a net the split runs at the cycle level (or its period is a whole number of bench clocks, so harness nets could be
# nodes), runs whole_dump.sh -- the dump as it was before the split: netlist_baked.v, the same run -- and starts again.
# The flag holds the bench clock period; whole_dump.sh removes it once the whole dump is in place (run.log stays the
# split run's; the whole run's is run_whole.log, why it ran is in whole.log).
{ echo '#!/usr/bin/env bash'
  echo 'set -uo pipefail'
  printf 'cd %q\n' "$W"
  echo 'echo "whole-netlist redump: ${1:-}" > whole.log'
  # the generator on the whole netlist, no keep.v (vvp's whole run had none); refused: the reason in whole.log, flag kept
  printf '%q %q %q netlist_baked.v - run_whole.log +FCLK_PS=12000 +MODE=1 +NRUNS=2 +VECFILE=%q +TBATCH=1200000 +TEND=2000000000 %s >> whole.log 2>&1\n' \
    "$R/research/tools/eventgraph/gensim_dump.sh" "$W" "$HW/gls_cache/gensim_dump" "$VEC" "${GATE_PLUSARGS:-}"
  echo 'grep -q BENCHRES run_whole.log && [ -s dump.vcd ] && rm -f dump_split.flag && echo "whole dump done" >> whole.log'
} > whole_dump.sh
echo 12000 > dump_split.flag
grep -o "VERDICT.*" fid/equiv.txt || true
grep BENCHRES run.log | sed 's/sig=[0-9a-f]* //' | cut -c1-200 || echo "NO BENCHRES"
exit $gr
