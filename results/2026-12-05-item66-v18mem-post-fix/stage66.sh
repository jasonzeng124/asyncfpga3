#!/bin/bash
# Item 66: flow v18's 32 post-fix memory routes on silicon, a18 nextpnr (tc/x34), commands as written in BOARD-QUEUE; ring before and after.
S=$(cd "$(dirname "$0")" && pwd)
while ! grep -q 'session done' $S/stage_i2c.log; do sleep 60; done   # wait for the I2 rerun to release the board
. $S/common_d.sh
L=build/hw/sess1205d; mkdir -p $W/cells/$L
cp $S/common_d.sh $S/stage66.sh $W/cells/$L/
echo "== item 66 session start $(date -u +%F' '%H:%M:%S) UTC, run tree $(git -C $W rev-parse --short HEAD)"
echo "host $(uptime | sed 's/.*load/load/')"
X34=$HOME/dev2/proj/afpga-npnr/tc/x34
cnc board claim afpga-board board --for 3h --note "item 66 ring+start" | tail -1
ring s0_before retry
cd $W
TC=$X34 cells/verify/toolchain.sh > cells/$L/toolchain.txt 2>&1; echo "toolchain exit $?"
( while sleep 2400; do cnc board claim afpga-board board --for 3h --note "item 66" >/dev/null; done ) & KEEP=$!
TC=$X34 BQ_OUT=$HOME/runs/bq_v18mem research/tools/suite/board_suite.sh research/data/suite/board/v18mem 2>&1 | tee ~/board_suite_v18mem.log | grep -E '^board_suite:|NOT RUN|FAIL'; echo "exit ${PIPESTATUS[0]}"
kill $KEEP
cp ~/board_suite_v18mem.log $W/cells/$L/
cnc board claim afpga-board board --for 1h --note "item 66 ring after" | tail -1
cd cells
ring s4_after
echo "== item 66 session done $(date -u +%H:%M:%S)"
