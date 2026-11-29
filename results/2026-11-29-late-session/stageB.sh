#!/bin/bash
# Stage B: items 37, 38 and 40 with the 3d full-vector check and each judge's base (items 33, 19, 26), the August
# ring route after each item. BOARD-QUEUE at claude/research 58cacb8250; the commands are the queue's, with
# $S/..._hs_orig.mlir in place of /tmp/..._hs_orig.mlir and every log kept under $L.
S=$(cd "$(dirname "$0")" && pwd)
. $S/common.sh
cp $S/stageB.sh $L/
echo "== stage B start $(date -u +%F' '%H:%M:%S) UTC, run tree $(git -C $W rev-parse --short HEAD)"
../cells/verify/toolchain.sh > $L/toolchainB.txt 2>&1; echo "toolchain exit $?"
FE() { md5sum ../build/frontend/{xorshift,ipow,collatz64}/comp/handshake_transformed.mlir | cut -c1-8 | tr "\n" " "; }
echo "frontend mlir before: $(FE)"

# with_mlir K MLIR CMD...: the item's "cp orig aside; cp rewrite in; build; cp orig back", restored whatever CMD does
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
# usable LABEL K WANT_SDF BUILD_RC: 0 only if the build passed, its sdf is the item's and ffmux_scan is clean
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
  cp $B.bit $D/${lab}.bit; cp build/hw/${K}_bench_gen/toolchain.txt $D/${lab}_toolchain.txt 2>/dev/null
  return 0
}
# vec3d LABEL K V: research's 3d full-vector check (the gate's own vectors, judged against the C)
vec3d() {
  local lab=$1 K=$2 V=$3
  echo "-- $lab 3d vectors $(date -u +%H:%M:%S)"
  hw/board.sh $XSDB hw/xsdb_bench_vec.tcl build/hw/${K}_bench_gen/${K}_bench_gen.bit ../research/data/eventgraph/gate/$V.hex > build/hw/vec_$K.log 2>&1; echo "$lab: vec exit $?"
  python3 ../research/tools/suite/board_vec_judge.py ../research/data/eventgraph/gate/$V.exp build/hw/vec_$K.log 2>&1 | tee $D/vec_judge_$lab.txt; echo "$lab: vec judge exit ${PIPESTATUS[0]}"
  cp build/hw/vec_$K.log $D/vec_$lab.log
}
# lc LABEL K TSV: hw/loop_cost.sh K, the tsv copied to build/hw/TSV, the per-point xsdb logs kept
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

# ---------------------------------------------------------------- item 37 (xorshift x55a10, seed 21) over item 33
D=$L/item37; mkdir -p $D
echo "== item 37 $(date -u +%H:%M:%S)"
with_mlir xorshift ../research/data/fifteen/xorshift_predec.mlir env BDC_LINK_DEPTHS=ulink_n_trueResult_8=2 BDC_LINK_FASTFALL=1 \
  BDC_MERGE_RES_LINK=ucontrol_merge0 BDC_RING_COUNT_OLINKS=1 BDC_FORK_OUT_LINK=n11__0 BDC_MERGE_OUT_LINK=ucontrol_merge0 \
  NEXTPNR_SEED=21 $BF BD_SIZES=../research/data/xorshift_sizes_T3s50_fr4a_x55a10_bench.vh ./hw/build_bench.sh xorshift > $D/build_item37.log 2>&1
rc=$?; ok37=0; usable item37 xorshift 42b4fb4c $rc && ok37=1
if [ $ok37 = 1 ]; then vec3d item37 xorshift xor19; lc item37 xorshift lc_xor_x55a10.tsv; fi
echo "-- item 33 (the judge's base) $(date -u +%H:%M:%S)"
with_mlir xorshift ../research/data/fifteen/xorshift_predec.mlir env BDC_LINK_DEPTHS=ulink_n_trueResult_8=2 BDC_LINK_FASTFALL=1 \
  BDC_MERGE_RES_LINK=ucontrol_merge0 BDC_RING_COUNT_OLINKS=1 BDC_FORK_OUT_LINK=n11__0 BDC_MERGE_OUT_LINK=ucontrol_merge0 \
  NEXTPNR_SEED=27 $BF BD_SIZES=../research/data/xorshift_sizes_T3s50_fr4a_bench.vh ./hw/build_bench.sh xorshift > $D/build_item33.log 2>&1
rc=$?; echo "item33: grep uforkdec0 = $(grep -c 'uforkdec0 (' build/gen/xorshift_kernel_bench.v) (must be 1)"
ok33=0; usable item33 xorshift 7f0c0592 $rc && ok33=1
if [ $ok33 = 1 ]; then lc item33 xorshift lc_xor_a.tsv; fi
if [ $ok37 = 1 ] && [ $ok33 = 1 ]; then
  python3 ../research/tools/loop_cost_judge.py xorshift build/hw/lc_xor_x55a10.tsv build/hw/lc_xor_a.tsv 2>&1 | tee $D/judge_item37.txt; echo "item 37 judge exit ${PIPESTATUS[0]}"
else echo "item 37 judge NOT RUN (item37 usable=$ok37, item33 usable=$ok33)"; fi
ring after37

# ---------------------------------------------------------------- item 38 (ipow, automatic, seed 2) over item 19
D=$L/item38; mkdir -p $D
echo "== item 38 $(date -u +%H:%M:%S)"
env BDC_AUTO=1 BDC_RING_FUSE=0 NEXTPNR_SEED=2 $BF BD_SIZES=../research/data/suite/board/ipow_v3_s2_sizes.vh ./hw/build_bench.sh ipow > $D/build_item38.log 2>&1
rc=$?; ok38=0; usable item38 ipow 81bbe268 $rc && ok38=1
if [ $ok38 = 1 ]; then vec3d item38 ipow ipow17; lc item38 ipow lc_ipow_auto.tsv; fi
echo "-- item 19 (the judge's base) $(date -u +%H:%M:%S)"
env BDC_MERGE_OUT_LINK=ucontrol_merge0 BDC_LINK_FASTFALL=1 BDC_MERGE_RES_LINK=ucontrol_merge0 NEXTPNR_SEED=1 $BF \
  BD_SIZES=../research/data/ipow_dsp1_sizes_T9s75_bench.vh ./hw/build_bench.sh ipow > $D/build_item19.log 2>&1
rc=$?; echo "item19: grep ucontrol_merge0_rlink = $(grep -c 'ucontrol_merge0_rlink (' build/gen/ipow_kernel_bench.v) (must be 1)"
ok19=0; usable item19 ipow a6a2951b $rc && ok19=1
if [ $ok19 = 1 ]; then lc item19 ipow lc_ipow_r.tsv; fi
if [ $ok38 = 1 ] && [ $ok19 = 1 ]; then
  python3 ../research/tools/loop_cost_judge.py ipow build/hw/lc_ipow_auto.tsv build/hw/lc_ipow_r.tsv 2>&1 | tee $D/judge_item38.txt; echo "item 38 judge exit ${PIPESTATUS[0]}"
else echo "item 38 judge NOT RUN (item38 usable=$ok38, item19 usable=$ok19)"; fi
ring after38

# ---------------------------------------------------------------- item 40 (collatz64, automatic, seed 5) over item 26
D=$L/item40; mkdir -p $D
echo "== item 40 $(date -u +%H:%M:%S)"
env BDC_AUTO=1 BDC_AUTO_REWRITES=1 BDC_RING_FUSE=0 NEXTPNR_SEED=5 $BF BD_SIZES=../research/data/suite/board/collatz64_v3_s5_sizes.vh ./hw/build_bench.sh collatz64 > $D/build_item40.log 2>&1
rc=$?; ok40=0; usable item40 collatz64 9585dde4 $rc && ok40=1
if [ $ok40 = 1 ]; then vec3d item40 collatz64 c6419; lc item40 collatz64 lc_c64_auto.tsv; fi
echo "-- item 26 (the judge's base) $(date -u +%H:%M:%S)"
with_mlir collatz64 ../research/data/fifteen/collatz64_preeq2.mlir env BDC_CONST_DATA=1 BDC_MERGE_OUT_LINK=ucontrol_merge0 BDC_LINK_FASTFALL=1 \
  BDC_MERGE_RES_LINK=ucontrol_merge0 NEXTPNR_SEED=25 $BF BD_SIZES=../research/data/collatz64_sizes_T4cdb_h2_bench.vh ./hw/build_bench.sh collatz64 > $D/build_item26.log 2>&1
rc=$?; echo "item26: grep usinkeq2 = $(grep -c 'usinkeq2' build/gen/collatz64_kernel_bench.v) (must be 1)"
ok26=0; usable item26 collatz64 6982a9d5 $rc && ok26=1
if [ $ok26 = 1 ]; then lc item26 collatz64 lc_c64_eq.tsv; fi
if [ $ok40 = 1 ] && [ $ok26 = 1 ]; then
  python3 ../research/tools/loop_cost_judge.py collatz64 build/hw/lc_c64_auto.tsv build/hw/lc_c64_eq.tsv 2>&1 | tee $D/judge_item40.txt; echo "item 40 judge exit ${PIPESTATUS[0]}"
else echo "item 40 judge NOT RUN (item40 usable=$ok40, item26 usable=$ok26)"; fi
ring end
echo "frontend mlir after:  $(FE)"; cat $L/WARNINGS.txt 2>/dev/null
echo "== stage B done $(date -u +%H:%M:%S)"
