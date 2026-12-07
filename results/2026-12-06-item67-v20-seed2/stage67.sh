#!/bin/bash
# Item 67: flow v20 on silicon, four seeds, a18 nextpnr (tc/x34), commands as written in BOARD-QUEUE; ring before the first and after each run.
S=$(cd "$(dirname "$0")" && pwd)
while ! grep -q 'session done' $S/stage_i2d.log; do sleep 60; done   # wait for the I2 repeat 2 to release the board
. $S/common_g.sh
L=build/hw/sess1205g; mkdir -p $W/cells/$L
cp $S/common_g.sh $S/stage67.sh $W/cells/$L/
echo "== item 67 session start $(date -u +%F' '%H:%M:%S) UTC, run tree $(git -C $W rev-parse --short HEAD)"
X34=$HOME/dev2/proj/afpga-npnr/tc/x34
cnc board claim afpga-board board --for 3h --note "item 67 ring+start" | tail -1
ring s0_before retry
( while sleep 2400; do cnc board claim afpga-board board --for 3h --note "item 67" >/dev/null; done ) & KEEP=$!
cd $W
for SEED in 1 2 3 4; do
  echo "== item 67 seed $SEED $(date -u +%H:%M:%S)"
  TC=$X34 cells/verify/toolchain.sh > cells/$L/toolchain_s$SEED.txt 2>&1; echo "toolchain exit $?"
  S=$SEED TC=$X34 BQ_OUT=$HOME/runs/bq_v20s$SEED research/tools/suite/board_suite.sh research/data/suite/board/v20 $(ls research/data/suite/board/v20/*_s$SEED.spec | xargs -n1 basename | sed 's/\.spec$//') 2>&1 | tee ~/board_suite_v20s$SEED.log | grep -E '^board_suite:|NOT RUN|FAIL'; echo "seed $SEED exit ${PIPESTATUS[0]}"
  cp ~/board_suite_v20s$SEED.log cells/$L/
  ( cd cells && ring s${SEED}_after )
done
kill $KEEP
echo "== item 67 session done $(date -u +%H:%M:%S)"
