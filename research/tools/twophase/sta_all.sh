#!/usr/bin/env bash
# sta_all.sh NAME... -- for each route $RUNS/hw/NAME: the prjxray SDF (xray_delay.py, as size_step.sh makes it) if
# missing, then sta.py (all corners, --size) into $RUNS/sta/NAME; prints each route's L_size, hold and wait lines.
set -uo pipefail
R=$(cd "$(dirname "$0")/../../.." && pwd); RUNS=/tmp/bot/runs/twophase; export TC=$SHARED/research_tc/npnr_a18
for N in "$@"; do (
  H=$RUNS/hw/$N
  [ -f $H/xray.sdf ] || PYTHONPATH=$TC/openxc7-src/prjxray python3 $R/cells/gls/fid/xray_delay.py --routed $H/collatz_bench_gen_routed.json \
      --sdf $H/collatz_bench_gen.sdf --out $H/xray.sdf > $H/xray.log 2>&1
  rm -rf $RUNS/sta/$N; python3 $R/research/tools/twophase/sta.py $H $RUNS/sta/$N --size > $RUNS/sta/$N.log 2>&1 || echo "$N STA FAILED: $(tail -2 $RUNS/sta/$N.log)"
) & done; wait
for N in "$@"; do echo "== $N"; grep -E '^L_size|shortest clean|H[012s] |W2' $RUNS/sta/$N/sta.txt 2>/dev/null | sed 's/^  //' | awk '{print}' | grep -E 'L_size|shortest|meas|^H|^W2' | head -40; done
