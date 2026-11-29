#!/bin/bash
# Stage C (the board agent's own addition): items 39 and 41 as written, with research's 3d full-vector check. Both
# ran on 2026-11-29 night only as the judge bases of items 42 / 43; their own judges and 3d had not run. Item 39's
# base is item 25 (section 26's commands); item 41's base is item 33, swept at 18:59 UTC in stage B (lc_xor_a.tsv).
# BOARD-QUEUE at claude/research df877aa713 (items 39 / 41 / 25 unchanged from 58cacb8250).
S=$(cd "$(dirname "$0")" && pwd)
. $S/common.sh
cp $S/stageC.sh $L/
echo "== stage C start $(date -u +%F' '%H:%M:%S) UTC, run tree $(git -C $W rev-parse --short HEAD)"
verify/toolchain.sh > $L/toolchainC.txt 2>&1; echo "toolchain exit $?"
FE() { md5sum ../build/frontend/{xorshift,collatz}/comp/handshake_transformed.mlir | cut -c1-8 | tr "\n" " "; }
echo "frontend mlir before: $(FE)"

with_mlir() {
  local K=$1 M=$2; shift 2
  local F=../build/frontend/$K/comp/handshake_transformed.mlir O=$S/${K}_hs_orig.mlir h rc
  cp $F $O; h=$(md5sum < $F)
  cp $M $F
  "$@"; rc=$?
  cp $O $F
  [ "$(md5sum < $F)" = "$h" ] || echo "WARNING: $F was not restored" >> $L/WARNINGS.txt
  return $rc
}
usable() {
  local lab=$1 K=$2 want=$3 rc=$4 B=build/hw/${2}_bench_gen/${2}_bench_gen got ff
  echo "$lab: build exit $rc"
  [ "$rc" = 0 ] || { echo "$lab: build FAILED -> NOT RUN"; return 1; }
  [ -s $B.bit ] || { echo "$lab: no bitstream -> NOT RUN"; return 1; }
  md5sum $B.sdf $B.bit $B.fasm
  got=$(md5sum < $B.sdf | cut -c1-8)
  [ "$got" = "$want" ] || { echo "$lab: sdf $got, not $want: not the route judged -> NOT RUN"; return 1; }
  python3 ../research/tools/ffmux_scan.py $B.fasm; ff=$?; echo "$lab: ffmux_scan exit $ff"
  [ "$ff" = 0 ] || { echo "$lab: ffmux_scan flags the fasm -> NOT RUN"; return 1; }
  cp build/hw/${K}_bench_gen/toolchain.txt $D/${lab}_toolchain.txt 2>/dev/null
  return 0
}
vec3d() {
  local lab=$1 K=$2 V=$3
  echo "-- $lab 3d vectors $(date -u +%H:%M:%S)"
  hw/board.sh $XSDB hw/xsdb_bench_vec.tcl build/hw/${K}_bench_gen/${K}_bench_gen.bit ../research/data/eventgraph/gate/$V.hex > build/hw/vec_$K.log 2>&1; echo "$lab: vec exit $?"
  python3 ../research/tools/suite/board_vec_judge.py ../research/data/eventgraph/gate/$V.exp build/hw/vec_$K.log 2>&1 | tee $D/vec_judge_$lab.txt; echo "$lab: vec judge exit ${PIPESTATUS[0]}"
  cp build/hw/vec_$K.log $D/vec_$lab.log
}
lc() {
  local lab=$1 K=$2 tsv=$3
  echo "-- $lab loop cost $(date -u +%H:%M:%S)"
  touch $D/.mark_$lab
  CLK=0x00100C00 hw/loop_cost.sh $K > $D/loop_cost_$lab.log 2>&1 && cp build/hw/loop_cost_$K.tsv build/hw/$tsv
  echo "$lab: loop_cost exit $?"; cat $D/loop_cost_$lab.log
  mkdir -p $D/loop_raw_$lab
  find build/hw -maxdepth 1 -name "_loop_${K}_*.log" -newer $D/.mark_$lab -exec cp {} $D/loop_raw_$lab/ \;
  cp build/hw/$tsv $D/ 2>/dev/null; rm -f $D/.mark_$lab
}
BF="BD_DSP=1 BD_NO_TIGHTEN=1 BD_SIZES_GATE=0"

ring beforeC retry

# ---------------------------------------------------------------- item 39 (collatz, automatic, seed 6) over item 25
D=$L/item39; mkdir -p $D
echo "== item 39 $(date -u +%H:%M:%S)"
env BDC_AUTO=1 BDC_AUTO_REWRITES=1 BDC_RING_FUSE=0 NEXTPNR_SEED=6 $BF BD_SIZES=../research/data/suite/board/collatz_v3_s6_sizes.vh ./hw/build_bench.sh collatz > $D/build_item39.log 2>&1
rc=$?; ok39=0; usable item39 collatz c56def07 $rc && ok39=1
if [ $ok39 = 1 ]; then vec3d item39 collatz col18; lc item39 collatz lc_col_auto.tsv; fi
echo "-- item 25 (the judge's base) $(date -u +%H:%M:%S)"
with_mlir collatz ../research/data/fifteen/collatz_preeq2.mlir env BDC_CONST_DATA=1 BDC_MERGE_OUT_LINK=ucontrol_merge0 BDC_LINK_FASTFALL=1 \
  BDC_MERGE_RES_LINK=ucontrol_merge0 NEXTPNR_SEED=24 $BF BD_SIZES=../research/data/collatz_sizes_T3cdb_nl4_bench.vh ./hw/build_bench.sh collatz > $D/build_item25.log 2>&1
rc=$?; echo "item25: grep usinkeq2 = $(grep -c 'usinkeq2' build/gen/collatz_kernel_bench.v) (must be 1)"
ok25=0; usable item25 collatz e001dc27 $rc && ok25=1
if [ $ok25 = 1 ]; then lc item25 collatz lc_col_eq.tsv; fi
if [ $ok39 = 1 ] && [ $ok25 = 1 ]; then
  python3 ../research/tools/loop_cost_judge.py collatz build/hw/lc_col_auto.tsv build/hw/lc_col_eq.tsv 2>&1 | tee $D/judge_item39.txt; echo "item 39 judge exit ${PIPESTATUS[0]}"
else echo "item 39 judge NOT RUN (item39 usable=$ok39, item25 usable=$ok25)"; fi

# ---------------------------------------------------------------- item 41 (xorshift, automatic, seed 8) over item 33
D=$L/item41; mkdir -p $D
echo "== item 41 $(date -u +%H:%M:%S)"
env BDC_AUTO=1 BDC_AUTO_REWRITES=1 BDC_RING_FUSE=0 NEXTPNR_SEED=8 $BF BD_SIZES=../research/data/suite/board/xorshift_v3_s8_sizes.vh ./hw/build_bench.sh xorshift > $D/build_item41.log 2>&1
rc=$?; ok41=0; usable item41 xorshift 3497ca67 $rc && ok41=1
if [ $ok41 = 1 ]; then vec3d item41 xorshift xor19; lc item41 xorshift lc_xor_auto.tsv; fi
if [ $ok41 = 1 ] && [ -s build/hw/lc_xor_a.tsv ]; then
  cp build/hw/lc_xor_a.tsv $D/lc_xor_a.from_stageB_1859.tsv
  python3 ../research/tools/loop_cost_judge.py xorshift build/hw/lc_xor_auto.tsv build/hw/lc_xor_a.tsv 2>&1 | tee $D/judge_item41.txt; echo "item 41 judge exit ${PIPESTATUS[0]}"
else echo "item 41 judge NOT RUN (item41 usable=$ok41)"; fi

ring endC
echo "frontend mlir after:  $(FE)"; cat $L/WARNINGS.txt 2>/dev/null
echo "== stage C done $(date -u +%H:%M:%S)"
