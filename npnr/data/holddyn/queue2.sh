#!/usr/bin/env bash
# queue2.sh -- tc/hold3: the four routes with NEXTPNR_HOLD_FIX=1 (share_test_2 first: the DSP arcs), and mul_example
# s2 with the fix off (a21's route). Each under scratch/arm.lock (run_task.sh), one after the other.
D=$HOME/dev2/proj/afpga-npnr; Q=$D/scratch/holddyn/run_task.sh; H=$D/runs/holddyn
for nt in s174_h3:174 m152_h3:152 d52_h3:52 c28_h3:28; do
  n=${nt%%:*}; t=${nt##*:}
  $Q $n $t $D/tc/hold3 NEXTPNR_HOLD_FIX=1 NEXTPNR_HOLD_REPORT=$H/$n/hold_np.tsv NEXTPNR_HOLD_SDF=$H/$n/hold_np
done
$Q m152_h3off 152 $D/tc/hold3
