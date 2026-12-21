#!/bin/bash
# Item 68b: the arbiter tree on silicon, a18 nextpnr (tc/x34), commands as written in BOARD-QUEUE; ring before and after.
# Runs beside item 67 seed 2 (separate tree, separate lanes); the board lock serialises the measurements.
S=$(cd "$(dirname "$0")" && pwd)
. $S/common_h.sh
L=build/hw/sess1207h; mkdir -p $W/cells/$L
cp $S/common_h.sh $S/stage68b.sh $W/cells/$L/
echo "== item 68b session start $(date -u +%F' '%H:%M:%S) UTC, run tree $(git -C $W rev-parse --short HEAD)"
X34=$HOME/dev2/proj/afpga-npnr/tc/x34
cnc board claim afpga-board board --for 3h --note "item 67 s2 + 68b" | tail -1
ring s0_before retry
( while sleep 2400; do cnc board claim afpga-board board --for 3h --note "item 67 s2 + 68b" >/dev/null; done ) & KEEP=$!
cd $W
echo "== item 68b $(date -u +%H:%M:%S)"
TC=$X34 cells/verify/toolchain.sh > cells/$L/toolchain_68b.txt 2>&1; echo "toolchain exit $?"
TC=$X34 BQ_OUT=$HOME/runs/bq_tree research/tools/suite/board_suite.sh research/data/suite/board/tree $(ls research/data/suite/board/tree/*.spec | xargs -n1 basename | sed 's/\.spec$//') 2>&1 | tee ~/board_suite_tree.log | grep -E '^board_suite:|NOT RUN|FAIL'; echo "68b exit ${PIPESTATUS[0]}"
cp ~/board_suite_tree.log cells/$L/
( cd cells && ring tree_after )
kill $KEEP
echo "== item 68b session done $(date -u +%H:%M:%S)"
