#!/bin/bash
# Item 68a: flow v22's 52 new routes on silicon, a18 nextpnr (tc/x34), commands as written in BOARD-QUEUE (sobel_s2 spec from ba04ca9c8e); ring before and after.
S=$(cd "$(dirname "$0")" && pwd)
. $S/common_i.sh
L=build/hw/sess1207i; mkdir -p $W/cells/$L
cp $S/common_i.sh $S/stage68a.sh $W/cells/$L/
echo "== item 68a session start $(date -u +%F' '%H:%M:%S) UTC, run tree $(git -C $W rev-parse --short HEAD) + sobel_s2.spec from ba04ca9c8e"
X34=$HOME/dev2/proj/afpga-npnr/tc/x34
cnc board claim afpga-board board --for 3h --note "item 68a" | tail -1
ring s0_before retry
( while sleep 2400; do cnc board claim afpga-board board --for 3h --note "item 68a" >/dev/null; done ) & KEEP=$!
cd $W
echo "== item 68a $(date -u +%H:%M:%S)"
TC=$X34 cells/verify/toolchain.sh > cells/$L/toolchain_68a.txt 2>&1; echo "toolchain exit $?"
TC=$X34 BQ_OUT=$HOME/runs/bq_v22 research/tools/suite/board_suite.sh research/data/suite/board/v22 $(ls research/data/suite/board/v22/*.spec | xargs -n1 basename | sed 's/\.spec$//') 2>&1 | tee ~/board_suite_v22.log | grep -E '^board_suite:|NOT RUN|FAIL'; echo "68a exit ${PIPESTATUS[0]}"
cp ~/board_suite_v22.log cells/$L/
( cd cells && ring v22_after )
kill $KEEP
echo "== item 68a session done $(date -u +%H:%M:%S)"
