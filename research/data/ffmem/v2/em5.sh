#!/bin/bash
# em5.sh TAG RELPATH -- emission of one input by five bdc trees (helper ffm2, research/data/ffmem/v2):
#   H = research HEAD d8b4c087c4; HV1 = H + research/data/ffmem/ffm.patch (v1 rebased); F2 = H + ffm2.patch (v2);
#   V0 = 8b5a9d81c4 (ffm_ab2's checkout: v30's bdc as the farm built the A/B); V1 = V0 + ffm.patch (ffm_ab2's arm).
# H / HV1 / F2 read the fixture at HEAD's checkout, V0 / V1 at 8b5a9d81c4's (the files ffm_ab2 built from).
# Each tree's own bdc/auto.py, then its emit.py under the flow's bdc ENV (ffm_ab.sh's / em_land.sh's) with BDC_AUTO=1 in
# two forms: f = --no-top (suite_one.sh's compile/kernel.v), h = --no-top --host-mem (the bench's). kernel.v less line 1.
# Prints: TAG f:H HV1 F2 V0 V1 h:H HV1 F2 V0 V1 | v2 v2=v1 arm ctl | F2's RFAST/FASTFALL(1) count, F2's auto line
#   v2:   F2 vs H, both forms: SAME | CHANGED | REFUSED (both refuse) | FAIL-<t>
#   v2=v1: F2 vs HV1 (must be EQ: the premise guard changes no emission at HEAD)
#   arm:  F2 vs V1 (ffm_ab2's arm netlist): EQ | DIFF | NA (no fixture at 8b5a9d81c4)
#   ctl:  H vs V0 (ffm_ab2's control, v30's records): EQ | DIFF | NA
TAG=$1; REL=$2; TR=${EM_TREES:-/tmp/bot/tmp/ffm2/trees}; O=${EM_OUT:-/tmp/bot/tmp/ffm2/em}/$TAG
HROOT=${EM_HROOT:?set EM_HROOT to a checkout at the H tree commit (the helper used its worktree at d8b4c087c4)}; VROOT=$TR/fxV0
rm -rf $O; mkdir -p $O
for v in $(compgen -e | grep '^BDC_'); do unset "$v"; done
export BDC_AUTO_REWRITES=0 BDC_MEM_FASTFALL=2 BDC_SHIFT_MASK=1 BDC_STORE_LOOPTOKEN=2 BDC_MEM_TOKLINK=1 BDC_STORE_LOOPTOKEN_FIFO=3 BDC_MEM_2PORT=1 BDC_STORE_OPLINK=2 BDC_MEM_TOKLINK_DEPTH=2 BDC_STORE_LOOPTOKEN_MC=1
declare -A M
for t in H HV1 F2 V0 V1; do
  case $t in V*) fx=$VROOT/$REL;; *) fx=$HROOT/$REL;; esac
  if [ ! -f "$fx" ]; then M[${t}_f]=NA; M[${t}_h]=NA; continue; fi
  if ! python3 $TR/$t/bdc/auto.py "$fx" $O/${t}_auto.mlir > $O/${t}_auto.log 2>&1; then M[${t}_f]=AUTOFAIL; M[${t}_h]=AUTOFAIL; continue; fi
  for f in f h; do
    fl=""; [ $f = h ] && fl="--host-mem"
    if BDC_AUTO=1 python3 $TR/$t/bdc/emit.py $O/${t}_auto.mlir --no-top $fl -o $O/${t}_$f.v > $O/${t}_$f.log 2>&1; then
      M[${t}_$f]=$(tail -n +2 $O/${t}_$f.v | md5sum | cut -c1-8)
    else M[${t}_$f]=FAIL; fi
  done
done
ok() { case $1 in NA|FAIL|AUTOFAIL) return 1;; esac; return 0; }
if ok ${M[F2_f]} && ok ${M[F2_h]} && ok ${M[H_f]} && ok ${M[H_h]}; then
  [ "${M[F2_f]}" = "${M[H_f]}" ] && [ "${M[F2_h]}" = "${M[H_h]}" ] && v2=SAME || v2=CHANGED
elif ! ok ${M[F2_f]} && ! ok ${M[H_f]}; then v2=REFUSED
else v2=FAIL-$(ok ${M[F2_f]} || echo F2)$(ok ${M[H_f]} || echo H); fi
[ "${M[F2_f]}" = "${M[HV1_f]}" ] && [ "${M[F2_h]}" = "${M[HV1_h]}" ] && v21=EQ || v21=DIFF
cmp2() { if [ "${M[${2}_f]}" = NA ]; then echo NA; elif [ "${M[${1}_f]}" = "${M[${2}_f]}" ] && [ "${M[${1}_h]}" = "${M[${2}_h]}" ]; then echo EQ; else echo DIFF; fi; }
arm=$(cmp2 F2 V1); ctl=$(cmp2 H V0)
nrf=$( [ -f $O/F2_h.v ] && grep -c 'RFAST(1)\|bd_mux #([^;]*FASTFALL(1)' $O/F2_h.v || echo -)
al=$(grep -h '^auto: ' $O/F2_h.log 2>/dev/null | grep -o 'no link fast fall on a memory function\|link fast fall [01]' | sort | uniq -c | awk '{printf "%s%s:%s", (NR>1?",":""), $NF, $1}')
echo "$TAG ${M[H_f]} ${M[HV1_f]} ${M[F2_f]} ${M[V0_f]} ${M[V1_f]} ${M[H_h]} ${M[HV1_h]} ${M[F2_h]} ${M[V0_h]} ${M[V1_h]} $v2 $v21 $arm $ctl rf:$nrf ff:${al:--}"
[ "$v2" = SAME ] && [ "$arm" != DIFF ] && [ "$ctl" != DIFF ] && rm -f $O/*.v $O/*_auto.mlir
exit 0
