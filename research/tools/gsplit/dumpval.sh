#!/bin/bash
# dumpval.sh SPEC NEWTREE OUTROOT -- the event-graph dump on gsplit's netlist (research/data/gsplit/dumpsplit.patch, on
# research/data/glsfast/lutvar.patch) against today's whole-netlist dump, on one route (research/data/gsplit/README.md
# section 7).  SPEC: a board_rebuild.sh spec; the route is rebuilt byte for byte first (as research/tools/glsfast/glsval.sh:
# the spec's sdf, board_rebuild.sh's fasm check, else no run).  Then research/tools/eventgraph/fullstack_dump.sh on the
# suite's vector file, in this tree (old) and in NEWTREE (new), one after the other, at two columns: the flow's own
# (band: lane2's eventgraph) and DUMP_FIELD=min (eval_task.sh's hold and tmin dumps).  Per column:
#   BENCHRES   every BENCHRES line of run.log, old against new (IDENTICAL / DIFFERENT);
#   EVENTGRAPH eventgraph.py (auto marker) on both: its log and check.txt with the work dir and the aperiodic-net count
#              read out (that count includes harness nets the split no longer toggles), nodes.tsv and arcs.tsv byte for
#              byte (SAME / DIFFERENT);
#   DUMP       research/tools/gsplit/dump_cmp.py old new: every kernel net and every net a gate-level cell drives
#              (capture-cone transients excepted), value change for value change (EXACT / DIFFERENT).  It runs before
#              eventgraph.py, which may replace a split dump with the whole netlist's (EVENTGRAPH then ends in +WHOLE;
#              research/data/gsplit/README.md section 8); t_new counts that redump.
# Appends to OUTROOT/rows.tsv:  K  SEED  COLUMN  BENCHRES  EVENTGRAPH  DUMP  t_old_s  t_new_s  eventgraph-result(old)
set -uo pipefail
SPEC=$1; NT=$(cd "$2" && pwd); OR=$3
R=$(cd "$(dirname "$0")/../../.." && pwd)
mkdir -p "$OR/bq" "$OR/run"; OR=$(cd "$OR" && pwd)
CASE=$(sed -n '/^case \$K in$/,/^esac$/p' "$R/research/tools/suite/suite_one.sh")
K=$(sed -n 's/^K=//p' "$SPEC" | head -1); S=$(sed -n 's/^SEED=//p' "$SPEC" | head -1)
HW=$OR/bq/hw/bq_${K}_$S; D=${K}_bench_gen; WS=$(sed -n 's/^SDF=//p' "$SPEC" | head -1)
row() { printf '%s\t%s\t%s\n' "$K" "$S" "$*" >> "$OR/rows.tsv"; }
if grep -q '^INPLACE=1' "$SPEC"; then
  BQ_RUNS=$OR/bq BQ_LANE=dv "$R/research/tools/suite/board_rebuild.sh" "$SPEC" > "$OR/bq/${K}_$S.rebuild.txt" 2>&1 < /dev/null
else
  "$R/research/tools/rebuild_prefix.sh" "$SPEC" "$OR/bq" dv > "$OR/bq/${K}_$S.rebuild.txt" 2>&1 < /dev/null
fi
grep -q "board_rebuild: $K seed $S OK" "$OR/bq/${K}_$S.rebuild.txt" && [ "$(md5sum < "$HW/$D.sdf" | cut -c1-8)" = "$WS" ] \
  || { row "-	REBUILD-FAILED $(tail -1 "$OR/bq/${K}_$S.rebuild.txt" | cut -c1-120)"; exit 0; }
V=""; OC=""
read -r V OC <<< "$(eval "$CASE"; echo "$V x")"
[ -f "$R/$V" ] || { row "-	NO-VECTOR $V"; exit 0; }
ev() { grep -v '^work \|^nodes ' "$1"; sed -n 's/^nodes \([0-9]*\) (periodic net edges), aperiodic nets [0-9]*, \(arcs .*\)/nodes \1 \2/p' "$1"; }
for C in band min; do
  W=$OR/run/${K}_${S}_$C; rm -rf "$W"; mkdir -p "$W"
  F=""; [ $C = min ] && F=min
  dump() {   # dump TREE NAME -> W/NAME; prints its wall seconds
    local t0; t0=$(date +%s)
    ( cd "$1" && DUMP_FIELD=${F:-band} research/tools/eventgraph/fullstack_dump.sh "$HW" "$D" "$W/$2" "$R/$V" < /dev/null > "$W/$2.out" 2>&1 )
    echo $(( $(date +%s) - t0 ))
  }
  egr() {    # eventgraph TREE NAME (after dump_cmp: on a split dump it may redump the whole netlist, whole_dump.sh).
             # PYTHONHASHSEED=0: a failed CHECK lists its trace-only / graph-only nets in set order, which is per process
             # otherwise (divmods / divmodu: two runs of one tree differ in that line alone)
    local t0; t0=$(date +%s)
    ( cd "$W/$2" && PYTHONHASHSEED=0 python3 "$1/research/tools/eventgraph/eventgraph.py" "$W/$2" auto --rj "$HW/${D}_routed.json" \
        --kv "$HW/${K}_kernel_bench.v" > eventgraph.log 2>&1 )
    echo $(( $(date +%s) - t0 ))
  }
  t0=$(dump "$R" old); t1=$(dump "$NT" new)
  if [ -s "$W/old/dump.vcd" ] && [ -s "$W/new/dump.vcd" ]; then
    python3 "$R/research/tools/gsplit/dump_cmp.py" "$W/old" "$W/new" > "$W/dump_cmp.txt" 2>&1
    ds=$(tail -1 "$W/dump_cmp.txt" | sed 's/^DUMP-SPLIT-//')
  else ds="NO-DUMP"; fi
  e0=$(egr "$R" old); e1=$(egr "$NT" new); t0=$((t0 + e0)); t1=$((t1 + e1))
  b1=$(grep -c BENCHRES "$W/old/run.log" 2>/dev/null); b1=${b1:-0}
  if [ "$b1" -gt 0 ] && cmp -s <(grep BENCHRES "$W/old/run.log") <(grep BENCHRES "$W/new/run.log"); then bs="IDENTICAL($b1)"; else bs="DIFFERENT($b1)"; fi
  es=SAME
  cmp -s <(ev "$W/old/eventgraph.log") <(ev "$W/new/eventgraph.log") || es=DIFFERENT
  for f in nodes.tsv arcs.tsv; do
    [ -f "$W/old/eventgraph/$f" ] || [ -f "$W/new/eventgraph/$f" ] || continue
    cmp -s "$W/old/eventgraph/$f" "$W/new/eventgraph/$f" || es=DIFFERENT
  done
  [ -f "$W/old/eventgraph/check.txt" ] && { cmp -s <(ev "$W/old/eventgraph/check.txt") <(ev "$W/new/eventgraph/check.txt") || es=DIFFERENT; }
  [ -f "$W/new/whole.log" ] && es="$es+WHOLE"     # eventgraph.py redumped the whole netlist (the reason is in whole.log)
  eg=$(grep -m1 -o 'period P = [0-9]* ps\|NO STEADY STATE\|NO CYCLE[^;]*' "$W/old/eventgraph.log" 2>/dev/null | head -1)
  row "$C	$bs	$es	$ds	$t0	$t1	${eg:-no-eventgraph}"
  rm -f "$W"/old/dump.vcd "$W"/new/dump.vcd "$W"/old/netlist*.v "$W"/new/netlist*.v "$W"/*/run.vvp "$W"/*/run_whole.vvp "$W"/*/*.sdf
done
