#!/bin/bash
# b0_checks.sh -- stage 5b ($WD/b0/gen: BREG = 0 and BCASC = 1 in registered cells) checks, one core, in order:
# harness dspreg_bcasc + dspreg_b0 + dspreg (vvp vs generator); dot2 / memsum / digitsum at every vvp reference
# (final_s5.sh's comparisons with GEN=b0); then the stage 1-4 regression (reg_s5.sh) with b0.
WD=$SHARED/helpers/gen_s5; export TMPDIR=$WD/tmp
( cd $WD/b0/prim && GP_REPO=$WD/wt GP_GEN=$WD/b0/gen python3 runall.py $WD/b0/res_h dspreg_bcasc dspreg_b0 dspreg -j 1 > $WD/b0/res_h.log 2>&1 )
O=$WD/b0/final; mkdir -p $O; : > $O/verdicts.txt
for d in dot2 memsum digitsum; do
  GEN=$WD/b0/gen $WD/scripts/gen_dyn.sh $WD/dyn/${d}_s1 $O/sim_$d > $O/build_$d.log 2>&1 || { echo "$d build FAILED" >> $O/verdicts.txt; continue; }
  for j in $WD/cmp/$d/vvp/*.judge; do pm=$(basename $j .judge); p=${pm#p}; p=${p%_m*}; m=${pm##*_m}
    $WD/scripts/run_dyn.sh $WD/dyn/${d}_s1 $O/sim_$d $p $m $O/$d > /dev/null; done
  echo "== $d ($(tail -1 $O/build_$d.log))" >> $O/verdicts.txt; $WD/scripts/cmpall.sh $WD/cmp/$d/vvp $O/$d >> $O/verdicts.txt
done
echo DONE >> $O/verdicts.txt
$WD/scripts/reg_s5.sh $WD/b0/gen $WD/b0/reg
