#!/bin/bash
# Idle-time list I1, repeat 1 (BOARD-QUEUE at claude/research fc01f737c6): the two margin ladders again, items 54 and
# 55, their commands as written there and rebuilt the same way; the August ring route before, between and after.
#   item 54: flow v14 collatz s1, BD_SZ_BRIDGE_I_UDUT_UCMPI2 at 9 7 5 4 3 2 1 elements (first run: passes at 4, fails at 3)
#   item 55: flow v10 collatz64 s1, the same line at 13 11 9 8 7 6 5 3 (first run: passes at 7, fails at 6)
# Added by the board agent after each ladder's loop (same bits, same harness and judge; not part of the item):
#   the judged bits once more; the last passing step at 64 transactions per call; the first failing step at 8.
S=$(cd "$(dirname "$0")" && pwd)
. $S/common.sh
L=build/hw/sess1130g; mkdir -p $L
cp $S/common.sh $S/stage_i1.sh $L/
LD0=$W/cells/$L
echo "== I1 repeat 1 session start $(date -u +%F' '%H:%M:%S) UTC, run tree $(git -C $W rev-parse --short HEAD)"
echo "host $(uptime | sed 's/.*load/load/')"
$A/tools/wait_load.sh 7.0 300; echo "host $(uptime | sed 's/.*load/load/')"

percall() {   # one line: batch:completed of n:latmin-latmax:odata for every call of a board log
  grep "^BENCHRES" $1 | sed -E 's/.*batch=([0-9]+) .*op0=([0-9a-f]+) .* n=([0-9]+) completed=([0-9]+) .*latmin=([0-9]+) latmax=([0-9]+) .*odata=([0-9a-f]+).*/\1:\4of\3:\5-\6:\7/' | tr '\n' ' '; echo
}
step() {   # step LEN TAG: the item's three commands for one step; logs kept under $LD
  local n=$1 tag=$2 line got rcj H=${BR}_$1/hw/bq_${K}_1
  line=$(research/tools/margin/margin_step.sh $SPEC $BR $MAC $n ${BR}_$n | tail -1)
  echo "$line"
  got=$(sed -n 's/.*; fasm \([0-9a-f]\{8\}\) bit .*/\1/p' <<<"$line")
  if [ "$got" != "${WANT[$n]}" ] || ! grep -q '(0 not a LUT INIT)' <<<"$line"; then
    echo "STEP UCMPI2=$n NOT RUN (fasm '$got', expected ${WANT[$n]}, or a line other than a LUT INIT moved): stopping"; return 9
  fi
  echo "-- step $tag on the board $(date -u +%H:%M:%S)"
  ( cd cells && hw/board.sh $XSDB hw/xsdb_bench_vec.tcl $H/${K}_bench_gen.bit ../$VEC.hex ) > ${BR}_$tag.log 2>&1
  echo "xsdb exit $?"
  python3 research/tools/suite/board_vec_judge.py $VEC.exp ${BR}_$tag.log > $LD/judge_$tag.txt 2>&1; rcj=$?
  cut -c1-240 $LD/judge_$tag.txt; echo "STEP UCMPI2=$tag exit $rcj"
  RES[$tag]=$rcj
  cp ${BR}_$tag.log $LD/board_$tag.log; echo "$line" > $LD/margin_step_$tag.txt
  cp $H/trim.log $LD/trim_$tag.log 2>/dev/null
  md5sum $H/${K}_bench_gen.{bit,fasm} > $LD/md5_$tag.txt 2>&1
  percall $LD/board_$tag.log
  return 0
}
run() {   # run LEN NRUNS: the board agent's addition -- step LEN's bits (already built) at NRUNS transactions per call
  local n=$1 nr=$2 tag=$1_n$2 H=${BR}_$1/hw/bq_${K}_1 got rcj
  got=$(md5sum < $H/${K}_bench_gen.fasm | cut -c1-8)
  [ "$got" = "${WANT[$n]}" ] || { echo "RUN UCMPI2=$n nruns=$nr NOT RUN: fasm $got, expected ${WANT[$n]}"; return 9; }
  echo "-- UCMPI2=$n nruns=$nr (fasm $got) $(date -u +%H:%M:%S)"
  ( cd cells && hw/board.sh $XSDB hw/xsdb_bench_vec.tcl $H/${K}_bench_gen.bit ../$VEC.hex $nr ) > $LD/board_$tag.log 2>&1
  echo "xsdb exit $?"
  python3 research/tools/suite/board_vec_judge.py $VEC.exp $LD/board_$tag.log > $LD/judge_$tag.txt 2>&1; rcj=$?
  cut -c1-240 $LD/judge_$tag.txt; echo "RUN UCMPI2=$n nruns=$nr exit $rcj"
  md5sum $H/${K}_bench_gen.{bit,fasm} > $LD/md5_$tag.txt 2>&1
  percall $LD/board_$tag.log
}
ladder() {   # ladder ITEM: globals SPEC BR MAC VEC K LADDER TOP WANT set by the caller
  local item=$1 rc n first_fail="" last_pass=""
  LD=$LD0/item$item; mkdir -p $LD
  unset RES; declare -gA RES
  echo "== item $item ladder $(date -u +%H:%M:%S)"
  BQ_RUNS=$BR research/tools/suite/board_rebuild.sh $SPEC > $LD/rebuild_base.txt 2>&1; rc=$?
  cat $LD/rebuild_base.txt; echo "base exit $rc"
  cp $BR/bq_${K}_1.build.txt $LD/base_build.txt 2>/dev/null; cp $BR/hw/bq_${K}_1/build.log $LD/base_build.log 2>/dev/null
  cp $BR/hw/bq_${K}_1/trim.log $LD/base_trim.log 2>/dev/null
  if [ $rc != 0 ]; then echo "item $item ladder NOT RUN: the base rebuild did not reproduce the item's route"; return 9; fi
  for n in $LADDER; do step $n $n || break; done
  echo "== item $item steps done $(date -u +%H:%M:%S)"
  echo "== the board agent's additions $(date -u +%H:%M:%S)"
  step $TOP ${TOP}_again
  for n in $LADDER; do
    [ -n "${RES[$n]:-}" ] || continue
    if [ -z "$first_fail" ]; then if [ "${RES[$n]}" = 0 ]; then last_pass=$n; else first_fail=$n; fi; fi
  done
  echo "edge on this run (item $item): last passing step '$last_pass', first failing step '$first_fail'"
  [ -n "$last_pass" ] && run $last_pass 64
  [ -n "$first_fail" ] && run $first_fail 8
  echo "== item $item ladder done $(date -u +%H:%M:%S)"
}

ring start retry
cd $W
cells/verify/toolchain.sh > $LD0/toolchain.txt 2>&1; echo "toolchain exit $?"

MAC=BD_SZ_BRIDGE_I_UDUT_UCMPI2
SPEC=research/data/suite/board/v14p/collatz.spec; BR=$HOME/runs/mg_col; VEC=research/data/eventgraph/gate/col18; K=collatz
LADDER="9 7 5 4 3 2 1"; TOP=9
declare -A WANT=([9]=90341a4b [7]=3e3743a6 [5]=d9cf5439 [4]=84777eb8 [3]=7d8d47f0 [2]=d2fb5452 [1]=631fdbf0)
ladder 54

cd cells; ring mid; cd $W

SPEC=research/data/suite/board/suite_v10/collatz64.spec; BR=$HOME/runs/mg_c64; VEC=research/data/eventgraph/gate/c6419; K=collatz64
LADDER="13 11 9 8 7 6 5 3"; TOP=13
unset WANT; declare -A WANT=([13]=9b93469d [11]=35c85f56 [9]=f21d9a46 [8]=5c7e31d9 [7]=c528cdfc [6]=f657630f [5]=87e23aae [3]=96cad263)
ladder 55

echo "== I1 board runs done $(date -u +%H:%M:%S)"; echo "host $(uptime | sed 's/.*load/load/')"
cd cells
ring end
echo "== I1 repeat 1 session done $(date -u +%H:%M:%S)"
