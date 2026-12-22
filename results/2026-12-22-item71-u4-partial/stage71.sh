#!/bin/bash
# Item 71: flow v25's x4 loops, tree 948b6b313a, own lanes beside item 73b; ring before and after.
H=$(cd "$(dirname "$0")" && pwd)
. $H/common_71.sh
cp $H/common_71.sh $H/stage71.sh $L/
X34=$HOME/dev2/proj/afpga-npnr/tc/x34
echo "== item 71 session start $(date -u +%F' '%H:%M:%S) UTC, tree $(git -C $W rev-parse --short HEAD)"
ring s0_before retry
cd $W
TC=$X34 cells/verify/toolchain.sh > cells/$L/toolchain_71.txt 2>&1; echo "toolchain exit $?"
BQ_RUNS=$HOME/runs/bq71 BQ_OUT=$HOME/runs/bq_u4 TC=$X34 research/tools/suite/board_suite.sh research/data/suite/board/u4 $(ls research/data/suite/board/u4/*.spec | xargs -n1 basename | sed 's/\.spec$//') 2>&1 | tee ~/board_suite_u4.log | grep -E '^board_suite:|NOT RUN|FAIL'; echo "71 exit ${PIPESTATUS[0]}"
( cd cells && ring u4_after )
echo "== item 71 session done $(date -u +%H:%M:%S)"
