#!/usr/bin/env bash
# queue4.sh -- the final local check on tc/hold3 (npnr-hold3 c60657e0), holding scratch/arm.lock once for the whole queue
# (the scripts it runs skip their own lock with ARM_LOCK_HELD=1): the four routes with NEXTPNR_HOLD_FIX=1 (debug chains
# logged), mul_example s2 with the fix off (a21's route), np_hold_dyn.sh's body on task 28 as the farm would run it, and
# countloop s1 in the flow's in-place lane with the fix off (must give a21's route: sdf 254909f6). nice 10 throughout.
D=$HOME/dev2/proj/afpga-npnr; Q=$D/scratch/holddyn/run_task.sh; H=$D/runs/holddyn
exec 9> "$D/scratch/arm.lock"; flock 9; export ARM_LOCK_HELD=1
echo "lock taken $(date -u +%FT%TZ)"
for nt in m152_h3:152 d52_h3:52 c28_h3:28 s174_h3:174; do
  n=${nt%%:*}; t=${nt##*:}
  $Q $n $t $D/tc/hold3 NEXTPNR_HOLD_FIX=1 NEXTPNR_HOLD_DEBUG=1 NEXTPNR_HOLD_REPORT=$H/$n/hold_np.tsv NEXTPNR_HOLD_SDF=$H/$n/hold_np
done
$Q m152_h3off 152 $D/tc/hold3
echo "== try_request t28"; $D/scratch/holddyn/try_request.sh 28 t28 2>&1 | tail -3
echo "== lane h3_off"; $D/scratch/holddyn/lane_h3.sh $D/repo/npnr/data/cyc/specs/countloop_s1.spec h3_off $D/tc/hold3 $D/runs/hold2/res
echo "done $(date -u +%FT%TZ)"
