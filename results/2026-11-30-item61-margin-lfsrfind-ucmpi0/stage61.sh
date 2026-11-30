#!/bin/bash
# Item 61: make it fail on purpose, a third line. Flow v14 lfsrfind s1 (item 53c's route) with the found test's matched
# delay BD_SZ_BRIDGE_I_UDUT_UCMPI0 shortened in steps 11 9 8 7 6 5 4 3 (LUT INITs only), the August ring route before
# and after. BOARD-QUEUE at claude/research 0e3a2cbe03, commands as written (low-usage mode: no additions of mine).
S=$(cd "$(dirname "$0")" && pwd)
. $S/common.sh
L=build/hw/sess1130j; mkdir -p $L
cp $S/common.sh $S/stage61.sh $L/
LD=$W/cells/$L
SPEC=research/data/suite/board/v14_1a/lfsrfind.spec; BR=$HOME/runs/mg_lf; MAC=BD_SZ_BRIDGE_I_UDUT_UCMPI0; K=lfsrfind
echo "== item 61 session start $(date -u +%F' '%H:%M:%S) UTC, run tree $(git -C $W rev-parse --short HEAD)"
echo "host $(uptime | sed 's/.*load/load/')"
ring start retry
echo "== item 61 $(date -u +%H:%M:%S)"
cd $W
cells/verify/toolchain.sh > $LD/toolchain61.txt 2>&1; echo "toolchain exit $?"
BQ_RUNS=$BR research/tools/suite/board_rebuild.sh $SPEC > $LD/rebuild_base.txt 2>&1; rc=$?
cat $LD/rebuild_base.txt; echo "base exit $rc"
cp $BR/bq_${K}_1.build.txt $LD/base_build.txt 2>/dev/null; cp $BR/hw/bq_${K}_1/build.log $LD/base_build.log 2>/dev/null; cp $BR/hw/bq_${K}_1/trim.log $LD/base_trim.log 2>/dev/null
declare -A WANT=([11]=e45bd3df [9]=66e140a0 [8]=82c99afd [7]=25dd9463 [6]=4aa8680d [5]=9403b2c3 [4]=a1f09300 [3]=8e787f37)
if [ $rc = 0 ]; then
  for n in 11 9 8 7 6 5 4 3; do
    H=${BR}_$n/hw/bq_${K}_1
    line=$(research/tools/margin/margin_step.sh $SPEC $BR $MAC $n ${BR}_$n | tail -1); echo "$line"
    got=$(sed -n 's/.*; fasm \([0-9a-f]\{8\}\) bit .*/\1/p' <<<"$line")
    if [ "$got" != "${WANT[$n]}" ] || ! grep -q '(0 not a LUT INIT)' <<<"$line"; then
      echo "STEP UCMPI0=$n NOT RUN (fasm '$got', expected ${WANT[$n]}, or a line other than a LUT INIT moved): stopping"; break
    fi
    echo "-- step $n on the board $(date -u +%H:%M:%S)"
    ( cd cells && hw/board.sh $XSDB hw/xsdb_bench_vec.tcl $H/${K}_bench_gen.bit ../kernels/lfsrfind/vec.hex ) > ${BR}_$n.log 2>&1
    echo "xsdb exit $?"
    python3 research/tools/suite/board_vec_judge.py kernels/lfsrfind/vec.exp ${BR}_$n.log > $LD/judge_$n.txt 2>&1; rcj=$?
    cut -c1-300 $LD/judge_$n.txt; echo "STEP UCMPI0=$n exit $rcj"
    cp ${BR}_$n.log $LD/board_$n.log; echo "$line" > $LD/margin_step_$n.txt; cp $H/trim.log $LD/trim_$n.log 2>/dev/null
    md5sum $H/${K}_bench_gen.{bit,fasm} > $LD/md5_$n.txt 2>&1
    grep "^BENCHRES" $LD/board_$n.log | sed -E 's/.*batch=([0-9]+) .* n=([0-9]+) completed=([0-9]+) .*latmin=([0-9]+) latmax=([0-9]+) .*odata=([0-9a-f]+).*/\1:\3of\2:\4-\5:\6/' | tr '\n' ' '; echo
  done
else
  echo "item 61 NOT RUN: the base rebuild did not reproduce item 53c's route"
fi
echo "== item 61 steps done $(date -u +%H:%M:%S)"
cd cells
ring end
echo "== item 61 session done $(date -u +%H:%M:%S)"
