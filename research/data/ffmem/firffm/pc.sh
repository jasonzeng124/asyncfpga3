#!/bin/bash
# pc.sh HW K WORK VEC CORNER [REPO] -- research/tools/corner/p_corner.sh's steps (fullstack_bands.sh at CORNER, then
# eventgraph.py auto, stride 2 if needed) with REPO's tools (default the arm worktree, flow v30 = 8b5a9d81c4 + ffm.patch),
# but dump.vcd and netlist_baked.v KEPT (markers.py / eventgraph.py with another marker read them). Prints p_corner's line.
set -uo pipefail
HW=$(cd "$1" && pwd); K=$2; W=$3; VEC=$(readlink -f "$4"); C=$5; R=${6:-/tmp/bot/tmp/firffm/wt_ffm}
export TMPDIR=/tmp/bot/tmp/firffm/tmp; mkdir -p $TMPDIR
case $C in
  worst) B=0.288; CELL=CARRY4=1,SELMUX2_1=1,SLICE_FFX=1,RAMB18E1_RAMB18E1=1; CH=0.21;;
  meas) B=0.2305; CELL=CARRY4=0.365,SELMUX2_1=0.32,SLICE_FFX=0.2305,RAMB18E1_RAMB18E1=0.2305; CH=0.2305;;
  *) echo "pc.sh: corner worst|meas"; exit 2;;
esac
mkdir -p "$W"; W=$(cd "$W" && pwd); D=${K}_bench_gen
DUMP_BAND=$B DUMP_BAND_CELL=$CELL DUMP_BAND_CHAIN=$CH \
  "$R/research/tools/corner/fullstack_bands.sh" "$HW" "$D" "$W" "$VEC" > "$W/../$(basename "$W").run.log" 2>&1 || true
python3 "$R/research/tools/eventgraph/eventgraph.py" "$W" auto --rj "$HW/${D}_routed.json" --kv "$HW/${K}_kernel_bench.v" > "$W/eventgraph.log" 2>&1 || true
ST=1
if ! grep -q 'period P = [0-9]' "$W/eventgraph/check.txt" 2>/dev/null; then
  mv "$W/eventgraph" "$W/eventgraph_s1" 2>/dev/null
  python3 "$R/research/tools/eventgraph/eventgraph.py" "$W" auto --rj "$HW/${D}_routed.json" --kv "$HW/${K}_kernel_bench.v" --stride 2 --k 6 > "$W/eventgraph_s2.log" 2>&1 || true
  grep -q 'period P = [0-9]' "$W/eventgraph/check.txt" 2>/dev/null && ST=2
fi
P=$(grep -o 'period P = [0-9]*' "$W/eventgraph/check.txt" 2>/dev/null | grep -o '[0-9]*$' || echo NA)
SW=""; if [ "$ST" = 2 ] && [ "$P" != NA ]; then P=$((P / 2)); SW=" stride=2"; fi
v=$(grep -o 'VERDICT: [A-Z ]*' "$W/fid/equiv.txt" 2>/dev/null | head -1 || echo "VERDICT ?")
echo "P=$P$SW corner=$C band=$B cells=$CELL chains=$CH $v" | tee "$W/p.txt"
grep 'auto marker' "$W/eventgraph.log" | tee -a "$W/p.txt"
grep BENCHRES "$W/run.log" | sed 's/sig=[0-9a-f]* //' | tee -a "$W/p.txt"
