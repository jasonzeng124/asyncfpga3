#!/usr/bin/env bash
# build_arms.sh ARM... -- one unsized varshift plain route per arm (base | abc9 | depth), seed 1, built in runs/s11t/arm
# (research ea5c9fd7c4c + research's synth_arm.patch, frontend = cloud/fixtures/frontend/varshift), TC=tc/m13t with the
# NEXTPNR_XRAY_SDF test hook: the C++'s own prjxray SDF of the route (m13 6eaaa187's xray_rc, the template path when a
# name is not plain).  Settings as research's build_arm.sh: BD_SIZES=none BD_NO_TIGHTEN=1 BD_DSP=1 BDC_AUTO=1.
set -u
D=$HOME/dev2/proj/afpga-npnr; WT=$D/runs/s11t/arm; R=$D/runs/s11t/arms
. ~/.venvs/afpga/bin/activate
export XRAY_DB=$HOME/dev2/lib/xray/prjxray-db/zynq7 TC=$D/tc/m13t COLUMNS=1000 TMPDIR=$D/runs/s11t/tmp
mkdir -p $TMPDIR
for ARM in "$@"; do
  O=$R/${ARM}_s1; rm -rf $O; mkdir -p $O
  AENV=""; [ "$ARM" = base ] || AENV="BD_SYNTH_ARM=$ARM"
  t0=$(date +%s)
  ( cd $WT/cells && flock $D/scratch/arm.lock env $AENV NEXTPNR_SEED=1 BD_DSP=1 BD_NO_TIGHTEN=1 BD_SIZES=none BDC_AUTO=1 \
      PNR_TIMEOUT=3000 NEXTPNR_XRAY_SDF=$O/m13t_xray.sdf nice -n 10 taskset -c 4,5 ./hw/build_bench.sh varshift \
      > $O/build.log 2>&1; echo "rc=$?" > $O/rc.txt )
  B=$WT/cells/build/hw/varshift_bench_gen
  cp $B/synth.log $B/pnr.log $B/toolchain.txt $B/varshift_bench_gen.json $B/varshift_bench_gen_routed.json \
     $B/varshift_bench_gen.sdf $B/varshift_bench_gen.fasm $B/varshift_bench_gen.bit $B/varshift_bench_gen.xdc \
     $WT/cells/build/gen/varshift_kernel_bench.v $WT/cells/build/gen/varshift_bench_gen.v $O/ 2>/dev/null
  echo "$ARM $(cat $O/rc.txt) $(( $(date +%s) - t0 ))s sdf=$(md5sum < $O/varshift_bench_gen.sdf | cut -c1-8) xray=$(md5sum < $O/m13t_xray.sdf 2>/dev/null | cut -c1-8)"
done
