#!/bin/bash
# Item 54: make it fail on purpose. Flow v14 collatz s1 (item 49's route) with the loop-exit compare's matched delay
# BD_SZ_BRIDGE_I_UDUT_UCMPI2 shortened in steps 9 7 5 4 3 2 1 (bits only), the August ring route before and after.
# BOARD-QUEUE at claude/research c6b8746f30, commands as written. Added by the board agent, after the item's loop:
# the judged bits (UCMPI2=9) run once more, to show the board still answers after the failing steps.
S=$(cd "$(dirname "$0")" && pwd)
. $S/common.sh
L=build/hw/sess1129g; mkdir -p $L
cp $S/common.sh $S/stage54.sh $L/
LD=$W/cells/$L
echo "== item 54 session start $(date -u +%F' '%H:%M:%S) UTC, run tree $(git -C $W rev-parse --short HEAD)"

ring start retry

echo "== item 54 $(date -u +%H:%M:%S)"
cd $W
cells/verify/toolchain.sh > $LD/toolchain54.txt 2>&1; echo "toolchain exit $?"
BQ_RUNS=$HOME/runs/mg_col research/tools/suite/board_rebuild.sh research/data/suite/board/v14p/collatz.spec > $LD/rebuild_base.txt 2>&1; rc=$?
cat $LD/rebuild_base.txt; echo "base exit $rc"
cp $HOME/runs/mg_col/bq_collatz_1.build.txt $LD/base_build.txt 2>/dev/null; cp $HOME/runs/mg_col/hw/bq_collatz_1/build.log $LD/base_build.log 2>/dev/null
cp $HOME/runs/mg_col/hw/bq_collatz_1/trim.log $LD/base_trim.log 2>/dev/null

declare -A WANT=([9]=90341a4b [7]=3e3743a6 [5]=d9cf5439 [4]=84777eb8 [3]=7d8d47f0 [2]=d2fb5452 [1]=631fdbf0)
step() {   # step LEN TAG: the item's three commands for one step; logs kept under $LD/TAG
  local n=$1 tag=$2 line got rcj
  line=$(research/tools/margin/margin_step.sh research/data/suite/board/v14p/collatz.spec $HOME/runs/mg_col BD_SZ_BRIDGE_I_UDUT_UCMPI2 $n $HOME/runs/mg_col_$n | tail -1)
  echo "$line"
  got=$(sed -n 's/.*; fasm \([0-9a-f]\{8\}\) bit .*/\1/p' <<<"$line")
  if [ "$got" != "${WANT[$n]}" ] || ! grep -q '(0 not a LUT INIT)' <<<"$line"; then
    echo "STEP UCMPI2=$n NOT RUN (fasm '$got', expected ${WANT[$n]}, or a line other than a LUT INIT moved): stopping"; return 9
  fi
  echo "-- step $tag on the board $(date -u +%H:%M:%S)"
  ( cd cells && hw/board.sh $XSDB hw/xsdb_bench_vec.tcl \
      $HOME/runs/mg_col_$n/hw/bq_collatz_1/collatz_bench_gen.bit ../research/data/eventgraph/gate/col18.hex ) > $HOME/runs/mg_col_$tag.log 2>&1
  echo "xsdb exit $?"
  python3 research/tools/suite/board_vec_judge.py research/data/eventgraph/gate/col18.exp $HOME/runs/mg_col_$tag.log > $LD/judge_$tag.txt 2>&1; rcj=$?
  cat $LD/judge_$tag.txt; echo "STEP UCMPI2=$tag exit $rcj"
  cp $HOME/runs/mg_col_$tag.log $LD/mg_col_$tag.log; echo "$line" > $LD/margin_step_$tag.txt
  cp $HOME/runs/mg_col_$n/hw/bq_collatz_1/trim.log $LD/trim_$tag.log 2>/dev/null
  md5sum $HOME/runs/mg_col_$n/hw/bq_collatz_1/collatz_bench_gen.{bit,fasm} > $LD/md5_$tag.txt 2>&1
  return 0
}
if [ $rc = 0 ]; then
  for n in 9 7 5 4 3 2 1; do step $n $n || break; done
  echo "== the judged bits again (the board agent's addition) $(date -u +%H:%M:%S)"
  step 9 9_again
else
  echo "item 54 NOT RUN: the base rebuild did not reproduce item 49's route"
fi
echo "== item 54 steps done $(date -u +%H:%M:%S)"
cd cells

ring end
echo "== item 54 session done $(date -u +%H:%M:%S)"
