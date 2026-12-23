#!/usr/bin/env bash
# queue5.sh -- tc/hold3 453097c2 (npnr-hold3 22b20282: queue4's binary plus the line-local DSP scan) under one hold of
# scratch/arm.lock: nextpnr alone on queue4's four synthesized designs with the fix on (the fasm must equal queue4's
# dynsta runs': the scan change moves no route), mul_example with the fix off (a21's fasm e71f3953af2f), countloop s1 in
# the flow's in-place lane with the fix off (a21's route: sdf 254909f6), np_hold_dyn.sh's body on task 52 (digitdiv s1, a
# GLS sample row, 3 DSPs). nice 10 throughout.
D=$HOME/dev2/proj/afpga-npnr; H=$D/runs/holddyn; G=$H/dbg; P=$D/scratch/holddyn
exec 9> "$D/scratch/arm.lock"; flock 9; export ARM_LOCK_HELD=1
echo "lock taken $(date -u +%FT%TZ)"
for a in "m152:m152_h3:2:4c9d7a44fa27" "d52:d52_h3:1:313559bf85d5" "c28:c28_h3:1:2222f30eaa8b" "s174:s174_h3:1:b5eb1f6247fe"; do
  IFS=: read -r n r s want <<< "$a"
  echo "== $n fix on (queue4's fasm $want)"
  $P/dbg_np.sh ${n}_q5 $H/$r $s NEXTPNR_HOLD_FIX=1 NEXTPNR_HOLD_REPORT=$G/${n}_q5/hold_np.tsv NEXTPNR_HOLD_SDF=$G/${n}_q5/hold_np
done
echo "== m152 fix off (a21's fasm e71f3953af2f)"; $P/dbg_np.sh m152_q5off $H/m152_h3 2
echo "== lane h3_off"; $P/lane_h3.sh $D/repo/npnr/data/cyc/specs/countloop_s1.spec h3_off $D/tc/hold3 $D/runs/hold2/res
grep -E '^final sdf' $H/lanes/h3_off/info.txt
echo "== try_request t52"; $P/try_request.sh 52 t52 2>&1 | tail -3
echo "done $(date -u +%FT%TZ)"
