#!/bin/bash
# inplace_k.sh TREE LANE KERNEL SEED DIR: nextpnr's in-place sizer on KERNEL at SEED from DIR/start_0.vh (the farm task's),
# flow v19 code from wt/TREE (tlb: v19 as is; tlr: the race check in every round from 3), tc/x34 (a18), v19u's knobs,
# CA_JOBS=1 -> DIR/TREE/sizer/summary.txt
P=$HOME/dev2/proj/afpga-npnr; R=$P/wt/$1; LANE=$2; KN=$3; SEED=$4; O=$(cd $5 && pwd); W=$O/$1
. ~/.venvs/afpga/bin/activate
export XRAY_DB=$HOME/dev2/lib/xray/prjxray-db/zynq7 TC=$P/tc/x34 RUNS=$W/runs
mkdir -p $RUNS; rm -rf $W/sizer; cd $R
VF=kernels/$KN/vec.hex; [ -f $VF ] || VF=research/data/suite/vec/$KN.hex
t0=$(date +%s)
env LANE_NORUN=1 BDC_AUTO_REWRITES=0 PNR_TIMEOUT=36000 nice -n 10 research/tools/fifteen/lane2.sh $LANE k_${KN}_$SEED $KN $O/start_0.vh $SEED $VF \
  BDC_AUTO=1 BDC_MEM_FASTFALL=2 BDC_SHIFT_MASK=1 BDC_STORE_LOOPTOKEN=2 BDC_MEM_TOKLINK=1 BDC_STORE_LOOPTOKEN_FIFO=3 \
  BDC_MEM_2PORT=1 BDC_STORE_OPLINK=2 BDC_MEM_TOKLINK_DEPTH=2 TRIM_STAGEFIX=1 \
  NEXTPNR_SIZER=$R/research/tools/inplace/size_step.sh NEXTPNR_SIZER_DIR=$W/sizer SZ_R=$R SZ_START=$O/start_0.vh CA_JOBS=1 \
  CA_BENCHCAP=1 AUTO_RACE_Z=4.5 AUTO_RACE_KEEP=1 AUTO_GUARD_E=0.90,1.10 AUTO_RACE_KAPPA=0.13 CA_CELL_BAND=m36 CA_PAD_STALL_PS=10 \
  > $W/inplace.txt 2>&1
echo "inplace rc=$? $(( $(date +%s) - t0 ))s" >> $W/inplace.txt
cat $W/sizer/summary.txt >> $W/inplace.txt
echo "INPLACE DONE $(date -u)" >> $W/inplace.txt
