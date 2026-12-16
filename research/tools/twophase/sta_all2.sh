#!/usr/bin/env bash
# sta_all2.sh NAME... -- sta_all.sh for the fix round (README RESULT 2): xray_delay.py if needed, then sta2.py --size
# (all 5 corners) and pulse2.py on each route in parallel; prints each route's L_size / L_flow, every hold / wait /
# close-delay line and pulse2's worst P.  Writes $RUNS/sta/NAME/{sta.txt,sta.tsv,pulse.txt}.
set -uo pipefail
R=$(cd "$(dirname "$0")/../../.." && pwd); RUNS=/tmp/bot/runs/twophase; export TC=$SHARED/research_tc/npnr_a18
for N in "$@"; do (
  H=$RUNS/hw/$N
  [ -f $H/xray.sdf ] || PYTHONPATH=$TC/openxc7-src/prjxray python3 $R/cells/gls/fid/xray_delay.py --routed $H/collatz_bench_gen_routed.json \
      --sdf $H/collatz_bench_gen.sdf --out $H/xray.sdf > $H/xray.log 2>&1
  rm -rf $RUNS/sta/$N; python3 $R/research/tools/twophase/sta2.py $H $RUNS/sta/$N --size ${STA_ARGS:-} > $RUNS/sta/$N.log 2>&1 || echo "$N STA FAILED: $(tail -2 $RUNS/sta/$N.log)"
  python3 $R/research/tools/twophase/pulse2.py $H $RUNS/sta/$N ${PULSE_ARGS:-} > $RUNS/sta/$N/pulse.txt 2>&1 || echo "$N PULSE FAILED: $(tail -2 $RUNS/sta/$N/pulse.txt)"
) & done; wait
for N in "$@"; do echo "== $N"; grep -E '^L_size|^L_flow|shortest clean|H[012s] |W2|W0 ' $RUNS/sta/$N/sta.txt 2>/dev/null | sed 's/^  //'; tail -1 $RUNS/sta/$N/pulse.txt; done
