#!/bin/bash
# Item 53d: flow v14 part 1a's 8 resumed seed-1 routes through board_suite.sh, the August ring route before and after.
# BOARD-QUEUE at claude/research 0adac09fea, command as written.
S=$(cd "$(dirname "$0")" && pwd)
. $S/common.sh
L=build/hw/sess1130d; mkdir -p $L
cp $S/common.sh $S/stage53d.sh $L/
echo "== item 53d session start $(date -u +%F' '%H:%M:%S) UTC, run tree $(git -C $W rev-parse --short HEAD)"

echo "host $(uptime | sed 's/.*load/load/') (other agents' niced builds share this desktop)"
ring start retry

echo "== item 53d $(date -u +%H:%M:%S)"
cd $W
cells/verify/toolchain.sh > cells/$L/toolchain53d.txt 2>&1; echo "toolchain exit $?"
BQ_OUT=$HOME/runs/bq_v14_1a_r1 research/tools/suite/board_suite.sh research/data/suite/board/v14_1a_r1 2>&1 | tee ~/board_suite_v14_1a_r1.log; echo "exit ${PIPESTATUS[0]} (board_suite.sh)"
echo "== item 53d suite done $(date -u +%H:%M:%S)"; echo "host $(uptime | sed 's/.*load/load/')"
cd cells

ring end
echo "== item 53d session done $(date -u +%H:%M:%S)"
