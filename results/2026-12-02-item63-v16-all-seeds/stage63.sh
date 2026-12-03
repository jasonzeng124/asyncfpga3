#!/bin/bash
# Item 63: flow v16 seeds 1-4 (219 routes) via board_suite.sh with the a13 nextpnr, ring before the first run and after each.
# BOARD-QUEUE at claude/research 649b0799b2, commands as written.
S=$(cd "$(dirname "$0")" && pwd)
. $S/common.sh
L=build/hw/sess1202a; mkdir -p $L
cp $S/common.sh $S/stage63.sh $L/
export TC=$HOME/dev2/proj/afpga-npnr/tc/a13
echo "== item 63 session start $(date -u +%F' '%H:%M:%S) UTC, run tree $(git -C $W rev-parse --short HEAD)"
echo "host $(uptime | sed 's/.*load/load/')"
ring s1_before retry
for SEED in 1 2 3 4; do
  echo "== item 63 seed $SEED $(date -u +%H:%M:%S)"
  cnc board claim afpga-board board --for 3h --note "item 63 seed $SEED" | tail -1
  cd $W
  cells/verify/toolchain.sh > cells/$L/toolchain63_s$SEED.txt 2>&1; echo "toolchain exit $?"
  S=$SEED; BQ_OUT=$HOME/runs/bq_v16s$S research/tools/suite/board_suite.sh research/data/suite/board/v16 $(ls research/data/suite/board/v16/*_s$S.spec | xargs -n1 basename | sed 's/\.spec$//') 2>&1 | tee ~/board_suite_v16s$S.log; echo "exit ${PIPESTATUS[0]} (board_suite.sh, seed $SEED)"
  echo "== item 63 seed $SEED done $(date -u +%H:%M:%S)"; echo "host $(uptime | sed 's/.*load/load/')"
  cd cells
  ring s${SEED}_after
done
echo "== item 63 session done $(date -u +%H:%M:%S)"
