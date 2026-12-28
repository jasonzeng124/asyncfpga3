#!/usr/bin/env bash
# p_corner.sh HWDIR KERNEL WORK VECFILE CORNER -- P (the timed event graph's period, as lane2_run.sh measures it) of a
# route already built in HWDIR (e.g. board_rebuild.sh's $BQ_RUNS/hw/bq_K_S), at one delay corner:
#   worst    the flow's own column (fullstack_dump.sh's defaults: chains 0.21, LUT / routing 0.288, CARRY4 / F7F8 / FF /
#            RAMB at SLOW_MAX) -- must give the P the flow recorded for the route;
#   slowmax  every arc at SLOW_MAX (band 1): the corner of nextpnr's own timing, and so of Dynamatic's routed periods;
#   meas     the board's measured band, BOARD-QUEUE item 36 run 2026-11-29 (claude/board results/2026-11-29-item36-carry):
#            LUT / routing / delay chains x 0.2305 (the LUT-only rings, 0.233 / 0.228), CARRY4 0.365 (0.37 / 0.36),
#            MUXF7 / F8 0.32, slice FF and RAMB (never measured) at the LUT band;
#   B:x,c:y,f:z,ff:w,r:v,ch:u   any other (x = LUT / routing, c = CARRY4, f = F7F8, ff, r = RAMB18, ch = chains).
# Writes WORK/{run.log, eventgraph/check.txt, p.txt}; prints "P=<ps>[ stride=2] corner=<CORNER> <the bands> bench_p=<ps>"
# and the BENCHRES lines (latency per call, for kernels whose P is a fit of latency on trip count). bench_p: the bench
# clock the run used (fullstack_bands.sh: cells/gls/ps/bench_sta.py's period at this corner; NA when it refused).
set -uo pipefail
HW=$(cd "$1" && pwd); K=$2; W=$3; VEC=$(readlink -f "$4"); C=$5
R=$(cd "$(dirname "$0")/../../.." && pwd)
case $C in
  worst) B=0.288; CELL=CARRY4=1,SELMUX2_1=1,SLICE_FFX=1,RAMB18E1_RAMB18E1=1; CH=0.21;;
  slowmax) B=1; CELL=CARRY4=1,SELMUX2_1=1,SLICE_FFX=1,RAMB18E1_RAMB18E1=1; CH=1;;
  meas) B=0.2305; CELL=CARRY4=0.365,SELMUX2_1=0.32,SLICE_FFX=0.2305,RAMB18E1_RAMB18E1=0.2305; CH=0.2305;;
  B:*) IFS=, read -r -a kv <<< "${C#B:}"; B=""; c=1; f=1; ff=1; r=1; CH=0.21
       for e in "${kv[@]}"; do case ${e%%:*} in x) B=${e#*:};; c) c=${e#*:};; f) f=${e#*:};; ff) ff=${e#*:};;
         r) r=${e#*:};; ch) CH=${e#*:};; *) echo "p_corner: bad corner key $e"; exit 2;; esac; done
       [ -n "$B" ] || { echo "p_corner: corner needs x:"; exit 2; }
       CELL=CARRY4=$c,SELMUX2_1=$f,SLICE_FFX=$ff,RAMB18E1_RAMB18E1=$r;;
  *) echo "p_corner: corner worst|slowmax|meas|B:x:..,c:..,f:..,ff:..,r:..,ch:.."; exit 2;;
esac
mkdir -p "$W"; W=$(cd "$W" && pwd)
D=${K}_bench_gen
DUMP_BAND=$B DUMP_BAND_CELL=$CELL DUMP_BAND_CHAIN=$CH \
  "$R/research/tools/corner/fullstack_bands.sh" "$HW" "$D" "$W" "$VEC" > "$W/../$(basename "$W").run.log" 2>&1 || true
python3 "$R/research/tools/eventgraph/eventgraph.py" "$W" auto --rj "$HW/${D}_routed.json" \
    --kv "$HW/${K}_kernel_bench.v" > "$W/eventgraph.log" 2>&1 || true
ST=1
if ! grep -q 'period P = [0-9]' "$W/eventgraph/check.txt" 2>/dev/null; then
  rm -rf "$W/eventgraph"
  python3 "$R/research/tools/eventgraph/eventgraph.py" "$W" auto --rj "$HW/${D}_routed.json" \
      --kv "$HW/${K}_kernel_bench.v" --stride 2 --k 6 > "$W/eventgraph_s2.log" 2>&1 || true
  grep -q 'period P = [0-9]' "$W/eventgraph/check.txt" 2>/dev/null && ST=2
fi
rm -f "$W/dump.vcd" "$W/netlist_baked.v"
P=$(grep -o 'period P = [0-9]*' "$W/eventgraph/check.txt" 2>/dev/null | grep -o '[0-9]*$' || echo NA)
SW=""; if [ "$ST" = 2 ] && [ "$P" != NA ]; then P=$((P / 2)); SW=" stride=2"; fi
v=$(grep -o 'VERDICT: [A-Z ]*' "$W/fid/equiv.txt" 2>/dev/null | head -1 || echo "VERDICT ?")
BP=$(sed -n 's/^BENCHSTA period_ps=\([0-9]*\) .*/\1/p' "$W/bench_sta.txt" 2>/dev/null | tail -1)
echo "P=$P$SW corner=$C band=$B cells=$CELL chains=$CH bench_p=${BP:-NA} $v" | tee "$W/p.txt"
grep BENCHRES "$W/run.log" | sed 's/sig=[0-9a-f]* //' | tee -a "$W/p.txt"
