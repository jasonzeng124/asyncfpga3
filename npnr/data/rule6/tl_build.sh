#!/bin/bash
# build.sh: twoloops s1 on flow v19 (wt/tlb = 0b57fd3642, the unrolled fixture), sizes = the farm's start_0.vh
# (suite13t_s5a_v19u_1 task 10, the PNR-TIMEOUT), tc/x34 (a18), no sizer: round 1's route; then the rule's input dir
P=$HOME/dev2/proj/afpga-npnr; R=$P/wt/tlb; O=$P/scratch/tl
. ~/.venvs/afpga/bin/activate
export XRAY_DB=$HOME/dev2/lib/xray/prjxray-db/zynq7 TC=$P/tc/x34 RUNS=$O/runs
mkdir -p $RUNS; cd $R
VF=kernels/twoloops/vec.hex; [ -f $VF ] || VF=research/data/suite/vec/twoloops.hex
t0=$(date +%s)
env LANE_NORUN=1 BDC_AUTO_REWRITES=0 nice -n 10 research/tools/fifteen/lane2.sh tl tl_twoloops_1 twoloops $O/start_0.vh 1 $VF \
  BDC_AUTO=1 BDC_MEM_FASTFALL=2 BDC_SHIFT_MASK=1 BDC_STORE_LOOPTOKEN=2 BDC_MEM_TOKLINK=1 BDC_STORE_LOOPTOKEN_FIFO=3 \
  BDC_MEM_2PORT=1 BDC_STORE_OPLINK=2 BDC_MEM_TOKLINK_DEPTH=2 TRIM_STAGEFIX=1 > $O/build.txt 2>&1
echo "build rc=$? $(( $(date +%s) - t0 ))s"
H=$RUNS/hw/tl_twoloops_1; D=twoloops_bench_gen; C=$O/in/seed1/pnr; mkdir -p $C
cp $RUNS/r/tl_twoloops_1/xray.sdf $C/soak_xray.sdf && cp $H/${D}_routed.json $C/soak_routed.json && cp $O/start_0.vh $C/sizes.vh && echo "input ok"
ls -la $C
