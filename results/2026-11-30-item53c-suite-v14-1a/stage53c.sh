#!/bin/bash
# Item 53c: flow v14 part 1a (18 kernels) through board_suite.sh, the August ring route before and after.
# BOARD-QUEUE at claude/research 788187bfc4, command as written.
S=$(cd "$(dirname "$0")" && pwd)
. $S/common.sh
L=build/hw/sess1130a; mkdir -p $L
cp $S/common.sh $S/stage53c.sh $L/
echo "== item 53c session start $(date -u +%F' '%H:%M:%S) UTC, run tree $(git -C $W rev-parse --short HEAD)"

echo "host $(uptime | sed 's/.*load/load/') (other agents' niced builds share this desktop)"
ring start retry

echo "== item 53c $(date -u +%H:%M:%S)"
cd $W
cells/verify/toolchain.sh > cells/$L/toolchain53c.txt 2>&1; echo "toolchain exit $?"
BQ_OUT=$HOME/runs/bq_v14_1a research/tools/suite/board_suite.sh research/data/suite/board/v14_1a 2>&1 | tee ~/board_suite_v14_1a.log; echo "exit ${PIPESTATUS[0]} (board_suite.sh)"
echo "== item 53c suite done $(date -u +%H:%M:%S)"; echo "host $(uptime | sed 's/.*load/load/')"
cd cells

ring end
echo "== item 53c session done $(date -u +%H:%M:%S)"
