#!/usr/bin/env bash
# queue3.sh -- tc/hold3 (9f50c179: the DSP names matched raw) with NEXTPNR_HOLD_FIX=1 on the four routes (NEXTPNR_HOLD_DEBUG
# dumps each detoured arc's chain; it only logs), then mul_example s2 with the fix off (a21's route). Each under
# scratch/arm.lock (run_task.sh), one after the other.
D=$HOME/dev2/proj/afpga-npnr; Q=$D/scratch/holddyn/run_task.sh; H=$D/runs/holddyn
for nt in m152_h3:152 s174_h3:174 d52_h3:52 c28_h3:28; do
  n=${nt%%:*}; t=${nt##*:}
  $Q $n $t $D/tc/hold3 NEXTPNR_HOLD_FIX=1 NEXTPNR_HOLD_DEBUG=1 NEXTPNR_HOLD_REPORT=$H/$n/hold_np.tsv NEXTPNR_HOLD_SDF=$H/$n/hold_np
done
$Q m152_h3off 152 $D/tc/hold3
