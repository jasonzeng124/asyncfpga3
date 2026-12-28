#!/bin/bash
# run1.sh NAME [ENV...] -- one margin_gate.sh meas judge (edge_task.sh's) on the lfsr_s1 route copy, with the switch_land tree
R=/tmp/bot/tmp/genbar/wts; T=/tmp/bot/tmp/genbar/sw/t; N=$1; shift
export SHARED=/orcd/scratch/orcd/012/zjason/afpga/shared TMPDIR=/tmp/bot/tmp/genbar TC=/orcd/scratch/orcd/012/zjason/afpga/shared/research_tc/npnr_a18
EXP=${EXPF:-$R/kernels/lfsrfind/vec.exp}
rm -rf $T/$N; mkdir -p $T/$N
T0=$(date +%s)
env "$@" GATE_STOP_FIRST=${STOP:-1} $R/research/tools/margin/margin_gate.sh /tmp/bot/tmp/genbar/sw/lfsr/hw lfsrfind $R/kernels/lfsrfind/vec.hex $EXP $T/$N/meas meas < /dev/null > $T/$N/out.txt 2>&1
echo "rc $? wall $(( $(date +%s) - T0 )) s" >> $T/$N/out.txt
cp $T/$N/meas/env/simstamp.txt $T/$N/ 2>/dev/null
