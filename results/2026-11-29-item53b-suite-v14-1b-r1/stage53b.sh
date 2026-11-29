#!/bin/bash
# Item 53b: flow v14 part 1b resume (11 kernels) through board_suite.sh, the August ring route before and after.
# BOARD-QUEUE at claude/research f08e6dc72b, command as written.
S=$(cd "$(dirname "$0")" && pwd)
. $S/common.sh
L=build/hw/sess1129f; mkdir -p $L
cp $S/common.sh $S/stage53b.sh $L/
echo "== item 53b session start $(date -u +%F' '%H:%M:%S) UTC, run tree $(git -C $W rev-parse --short HEAD)"

ring start retry

echo "== item 53b $(date -u +%H:%M:%S)"
cd $W
cells/verify/toolchain.sh > cells/$L/toolchain53b.txt 2>&1; echo "toolchain exit $?"
BQ_OUT=$HOME/runs/bq_v14_1b_r1 research/tools/suite/board_suite.sh research/data/suite/board/v14_1b_r1 2>&1 | tee ~/board_suite_v14_1b_r1.log; echo "exit ${PIPESTATUS[0]} (board_suite.sh)"
echo "== item 53b suite done $(date -u +%H:%M:%S)"
cd cells

ring end
echo "== item 53b session done $(date -u +%H:%M:%S)"
