#!/bin/bash
# Item 69: flow v24's video_filter on silicon, a18 nextpnr (tc/x34), commands as written in BOARD-QUEUE; ring before and after. Own lanes (BQ_RUNS) beside item 68a.
S=$(cd "$(dirname "$0")" && pwd)
. $S/common_j.sh
L=build/hw/sess1221j; mkdir -p $W/cells/$L
cp $S/common_j.sh $S/stage69.sh $W/cells/$L/
echo "== item 69 session start $(date -u +%F' '%H:%M:%S) UTC, run tree $(git -C $W rev-parse --short HEAD)"
X34=$HOME/dev2/proj/afpga-npnr/tc/x34
cnc board claim afpga-board board --for 3h --note "item 68a + 69" | tail -1
ring s0_before retry
( while sleep 2400; do cnc board claim afpga-board board --for 3h --note "item 68a + 69" >/dev/null; done ) & KEEP=$!
cd $W
echo "== item 69 $(date -u +%H:%M:%S)"
TC=$X34 cells/verify/toolchain.sh > cells/$L/toolchain_69.txt 2>&1; echo "toolchain exit $?"
BQ_RUNS=$HOME/runs/bq69 TC=$X34 BQ_OUT=$HOME/runs/bq_v24 research/tools/suite/board_suite.sh research/data/suite/board/v24 video_filter_s1 video_filter_s2 video_filter_s3 video_filter_s4 2>&1 | tee ~/board_suite_v24.log | grep -E '^board_suite:|NOT RUN|FAIL'; echo "69 exit ${PIPESTATUS[0]}"
cp ~/board_suite_v24.log cells/$L/
( cd cells && ring v24_after )
kill $KEEP
echo "== item 69 session done $(date -u +%H:%M:%S)"
