#!/usr/bin/env bash
# egraph.sh HWDIR WORK VEC -- the timed event graph of the route as research/tools/fifteen/lane2_run.sh makes it
# (fullstack_dump.sh: bits-decoded netlist, prjxray SDF, fid, chains 0.21, CARRY4/F7F8/FF 1, rest 0.288, no scatter;
# eventgraph.py auto marker), on a short no-divide vector, then research/tools/eventgraph/whatif.py: the report
# (critical cycle by stage, next cycles) and the predicted period under fastfall:umux3 (mux3's line falling in one
# element).  An ESTIMATE from the graph of a no-divide run: it cannot see divide trips.
set -uo pipefail
HW=$(cd "$1" && pwd); mkdir -p "$2"; W=$(cd "$2" && pwd); VEC=$(readlink -f "$3")
R=${VT_REPO:-/tmp/bot/vtrace/wt}; E=$R/research/tools/eventgraph; D=if_loop_3_bench_gen
"$E/fullstack_dump.sh" "$HW" $D "$W" "$VEC" > "$W/dump.log" 2>&1 || echo "fullstack_dump exit $?"
grep BENCHRES "$W/run.log" | cut -c1-200
python3 "$E/eventgraph.py" "$W" auto --rj "$HW/${D}_routed.json" --kv "$HW/if_loop_3_kernel_bench.v" > "$W/eventgraph.log" 2>&1 \
  || echo "eventgraph exit $?"
if ! grep -q 'period P = [0-9]' "$W/eventgraph/check.txt" 2>/dev/null && [ -f "$W/dump_split.flag" ]; then
  echo "eventgraph asked for the whole-netlist dump: $(tail -2 "$W/eventgraph.log")"
fi
cat "$W/eventgraph/check.txt"
python3 "$E/cycdecomp.py" "$W/eventgraph" > "$W/cycdecomp.txt" 2>&1; cat "$W/cycdecomp.txt"
python3 "$E/whatif.py" "$W/eventgraph" report > "$W/whatif_report.txt" 2>&1; head -60 "$W/whatif_report.txt"
for e in fastfall:umux3 nofall; do echo "whatif $e: $(python3 "$E/whatif.py" "$W/eventgraph" period $e 2>&1 | tail -3)"; done
rm -f "$W/dump.vcd"
