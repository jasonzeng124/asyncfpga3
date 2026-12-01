#!/bin/bash
# Item 62: flow v14 seeds 2 / 3 / 4 (171 judged routes) through board_suite.sh, one run per seed, the August ring
# route before the first run, between runs and after the last (each run has a ring on both sides in its session).
# BOARD-QUEUE at claude/research 573594de76, commands as written.
S=$(cd "$(dirname "$0")" && pwd)
. $S/common.sh
L=build/hw/sess1201a; mkdir -p $L
cp $S/common.sh $S/stage62.sh $L/
echo "== item 62 session start $(date -u +%F' '%H:%M:%S) UTC, run tree $(git -C $W rev-parse --short HEAD)"
echo "host $(uptime | sed 's/.*load/load/')"
ring s2_before retry
for SEED in 2 3 4; do
  echo "== item 62 seed $SEED $(date -u +%H:%M:%S)"
  cd $W
  cells/verify/toolchain.sh > cells/$L/toolchain62_s$SEED.txt 2>&1; echo "toolchain exit $?"
  S=$SEED; BQ_OUT=$HOME/runs/bq_v14s$S research/tools/suite/board_suite.sh research/data/suite/board/v14s234 $(ls research/data/suite/board/v14s234/*_s$S.spec | xargs -n1 basename | sed 's/\.spec$//') 2>&1 | tee ~/board_suite_v14s$S.log; echo "exit ${PIPESTATUS[0]} (board_suite.sh, seed $SEED)"
  echo "== item 62 seed $SEED done $(date -u +%H:%M:%S)"; echo "host $(uptime | sed 's/.*load/load/')"
  cd cells
  ring s${SEED}_after
done
echo "== item 62 session done $(date -u +%H:%M:%S)"
