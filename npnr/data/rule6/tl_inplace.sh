#!/bin/bash
# inplace.sh: twoloops s1 on flow v19 (wt/tlb = 0b57fd3642), the farm's start_0.vh, tc/x34 (a18 source), with nextpnr's
# in-place sizer (v19's size_step.sh and rule code, CA_JOBS=2, v19u_1's knobs) -> sizer/summary.txt: how many rounds and
# re-place attempts the PNR-TIMEOUT task (suite13t_s5a_v19u_1/10) spent its 6 h of rule on
P=$HOME/dev2/proj/afpga-npnr; R=$P/wt/tlb; O=$P/scratch/tl
. ~/.venvs/afpga/bin/activate
export XRAY_DB=$HOME/dev2/lib/xray/prjxray-db/zynq7 TC=$P/tc/x34 RUNS=$O/runs_ip
mkdir -p $RUNS; rm -rf $O/sizer; cd $R
t0=$(date +%s)
env LANE_NORUN=1 BDC_AUTO_REWRITES=0 PNR_TIMEOUT=36000 nice -n 10 research/tools/fifteen/lane2.sh tlip tl_twoloops_1 twoloops $O/start_0.vh 1 kernels/twoloops/vec.hex \
  BDC_AUTO=1 BDC_MEM_FASTFALL=2 BDC_SHIFT_MASK=1 BDC_STORE_LOOPTOKEN=2 BDC_MEM_TOKLINK=1 BDC_STORE_LOOPTOKEN_FIFO=3 \
  BDC_MEM_2PORT=1 BDC_STORE_OPLINK=2 BDC_MEM_TOKLINK_DEPTH=2 TRIM_STAGEFIX=1 \
  NEXTPNR_SIZER=$R/research/tools/inplace/size_step.sh NEXTPNR_SIZER_DIR=$O/sizer SZ_R=$R SZ_START=$O/start_0.vh CA_JOBS=2 \
  CA_BENCHCAP=1 AUTO_RACE_Z=4.5 AUTO_RACE_KEEP=1 AUTO_GUARD_E=0.90,1.10 AUTO_RACE_KAPPA=0.13 CA_CELL_BAND=m36 CA_PAD_STALL_PS=10 \
  > $O/inplace.txt 2>&1
echo "inplace rc=$? $(( $(date +%s) - t0 ))s" >> $O/inplace.txt
cat $O/sizer/summary.txt >> $O/inplace.txt
echo "INPLACE DONE $(date -u)" >> $O/inplace.txt
