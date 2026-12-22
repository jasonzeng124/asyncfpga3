#!/bin/bash
# Item 73b: flow v28 seeds 2,3,4 (one after the other), tree 9e62c53afa, own lanes; ring before and after each seed.
H=$(cd "$(dirname "$0")" && pwd)
. $H/common_p.sh
L=build/hw/sess1222p; mkdir -p $W/cells/$L
cp $H/common_p.sh $H/stage73b_resume.sh $W/cells/$L/
X34=$HOME/dev2/proj/afpga-npnr/tc/x34
echo "== item 73b session start $(date -u +%F' '%H:%M:%S) UTC, tree $(git -C $W rev-parse --short HEAD)"
cnc board claim afpga-board board --for 3h --note "item 73b" | tail -1
( while sleep 2400; do cnc board claim afpga-board board --for 3h --note "item 73b" >/dev/null; done ) & KEEP=$!
cd $W
TC=$X34 cells/verify/toolchain.sh > cells/$L/toolchain_73b.txt 2>&1; echo "toolchain exit $?"
( cd cells && ring r2_before retry )
BQ_RUNS=$HOME/runs/bq73b BQ_OUT=$HOME/runs/bq_v28s2b TC=$X34 research/tools/suite/board_suite.sh research/data/suite/board/v28 xorshift_s2 2>&1 | tee ~/board_suite_v28s2b.log | grep -E '^board_suite:|NOT RUN|FAIL'; echo "seed 2 rest exit ${PIPESTATUS[0]}"
( cd cells && ring r2_after )
echo "== seed 2 rest done $(date -u +%H:%M:%S)"
for N in 3 4; do
  ( cd cells && ring s${N}_before retry )
  echo "== seed $N $(date -u +%H:%M:%S)"
  BQ_RUNS=$HOME/runs/bq73b BQ_OUT=$HOME/runs/bq_v28s$N TC=$X34 research/tools/suite/board_suite.sh research/data/suite/board/v28 $(ls research/data/suite/board/v28/*_s$N.spec | xargs -n1 basename | sed 's/\.spec$//') 2>&1 | tee ~/board_suite_v28s$N.log | grep -E '^board_suite:|NOT RUN|FAIL'; echo "seed $N exit ${PIPESTATUS[0]}"
  cp ~/board_suite_v28s$N.log cells/$L/
  ( cd cells && ring s${N}_after )
  echo "== seed $N done $(date -u +%H:%M:%S)"
done
kill $KEEP
echo "== item 73b session done $(date -u +%H:%M:%S)"
