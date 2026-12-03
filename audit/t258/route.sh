#!/usr/bin/env bash
# T258: own route of one kernel's bench (cells/hw/build_bench.sh at research 470a260c87) with flow v17's toolchain
# (research_tc/npnr_a15, sha256 6c6bfd3cddc05cfc, toolchain.sh ok) and v16/v17 knobs, emission = suite13t_s5a_v17ip's
# variables, sizes = emit.py's estimate (BD_NO_TIGHTEN), to measure fork arcs.  usage: route.sh KERNEL SEED
set -u
K=$1; S=$2; W=/tmp/bot/wt/res; B=/tmp/bot/t258/rb/${K}_s$S; O=/tmp/bot/t258/routes/${K}_s$S
rm -rf $B $O; mkdir -p $B/build $O
cp -r $W/cells $B/cells; cp -r $W/bdc $B/bdc; cp -r $W/cloud/fixtures/frontend $B/build/
export TC=$SHARED/research_tc/npnr_a15
source $TC/openxc7/export.sh >/dev/null 2>&1
XE="BDC_AUTO=1 BDC_AUTO_REWRITES=0 BD_DSP=1 BDC_MEM_FASTFALL=2 BDC_SHIFT_MASK=1 BDC_STORE_LOOPTOKEN=2 BDC_MEM_TOKLINK=1 BDC_STORE_LOOPTOKEN_FIFO=3 BDC_MEM_2PORT=1 BDC_STORE_OPLINK=2 BDC_MEM_TOKLINK_DEPTH=2 NEXTPNR_LUT_PIN_DELAY=1 NEXTPNR_LUT_A6=1 NEXTPNR_ASYNC_DPATH=1 NEXTPNR_ASYNC_DPATH_ALL=1 NEXTPNR_ASYNC_CTRL=0.95"
( cd $B/cells && env $XE NEXTPNR_SEED=$S BD_NO_TIGHTEN=1 BD_SIZES_GATE=0 PNR_TIMEOUT=3600 ./hw/build_bench.sh $K ) > $O/build.log 2>&1
D=$B/cells/build/hw/${K}_bench_gen
cp $D/${K}_bench_gen.sdf $D/${K}_bench_gen_routed.json $O/ 2>/dev/null
echo "$K s$S rc=$? sdf=$(md5sum < $O/${K}_bench_gen.sdf 2>/dev/null | cut -c1-8)" >> /tmp/bot/t258/routes/done.txt
rm -rf $B
