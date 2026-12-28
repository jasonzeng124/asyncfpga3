#!/usr/bin/env bash
# build_arm.sh WT ARM SEED -- one unsized varshift route in worktree WT with BD_SYNTH_ARM=ARM (base = unset)
set -u
WT=$1; ARM=$2; S=$3
O=/tmp/bot/tmp/s11/arms/${ARM}_s$S; mkdir -p $O
export TMPDIR=/tmp/bot/tmp/s11 COLUMNS=1000
export TC=$SHARED/research_tc/npnr_a21 BD_NPNR_REQUIRE=a21
AENV=""; case "$ARM" in base*) ;; *) AENV="BD_SYNTH_ARM=$ARM";; esac
cd $WT/cells
date -u +%FT%TZ > $O/start.txt
env $AENV NEXTPNR_SEED=$S BD_DSP=1 BD_NO_TIGHTEN=1 BD_SIZES=none BDC_AUTO=1 PNR_TIMEOUT=3000 \
  taskset -c 55,119 ./hw/build_bench.sh varshift > $O/build.log 2>&1
echo "rc=$?" > $O/rc.txt
date -u +%FT%TZ > $O/end.txt
B=build/hw/varshift_bench_gen
cp $B/synth.log $B/pnr.log $B/toolchain.txt $B/varshift_bench_gen.json $B/varshift_bench_gen_routed.json $B/varshift_bench_gen.sdf $B/varshift_bench_gen.fasm $B/varshift_bench_gen.bit build/gen/varshift_kernel_bench.v $O/ 2>/dev/null
