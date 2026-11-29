#!/bin/bash
# Item 53: flow v14 part 1b (18 kernels) through board_suite.sh, the August ring route before and after.
# BOARD-QUEUE at claude/research 09d9212eee, command as written.
S=$(cd "$(dirname "$0")" && pwd)
. $S/common.sh
L=build/hw/sess1129d; mkdir -p $L
cp $S/common.sh $S/stage53.sh $L/
echo "== item 53 session start $(date -u +%F' '%H:%M:%S) UTC, run tree $(git -C $W rev-parse --short HEAD)"

ring start retry

echo "== item 53 $(date -u +%H:%M:%S)"
cd $W
cells/verify/toolchain.sh > cells/$L/toolchain53.txt 2>&1; echo "toolchain exit $?"
BQ_OUT=$HOME/runs/bq_v14_1b research/tools/suite/board_suite.sh research/data/suite/board/v14_1b 2>&1 | tee ~/board_suite_v14_1b.log; echo "exit ${PIPESTATUS[0]} (board_suite.sh)"
echo "== item 53 suite done $(date -u +%H:%M:%S)"
cd cells

ring end
echo "== item 53 session done $(date -u +%H:%M:%S)"
