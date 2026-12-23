#!/usr/bin/env bash
# queue1.sh -- tc/hold2 with NEXTPNR_HOLD_FIX=1 on the four routes, one after the other (each under scratch/arm.lock)
D=$HOME/dev2/proj/afpga-npnr; Q=$D/scratch/holddyn/run_task.sh; H=$D/runs/holddyn
for nt in m152_fix:152 d52_fix:52 c28_fix:28 s174_fix:174; do
  n=${nt%%:*}; t=${nt##*:}
  $Q $n $t $D/tc/hold2 NEXTPNR_HOLD_FIX=1 NEXTPNR_HOLD_REPORT=$H/$n/hold_np.tsv
done
