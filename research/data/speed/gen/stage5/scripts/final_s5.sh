#!/bin/bash
# final_s5.sh OUT -- the stage 5 route comparisons rerun with the final generator (this worktree): dot2 / memsum /
# digitsum s1 at every vvp reference period, against $WD/cmp/<route>/vvp; one cmpall block per route in OUT/verdicts.txt
WD=$SHARED/helpers/gen_s5; O=$1; mkdir -p $O; export TMPDIR=$WD/tmp; : > $O/verdicts.txt
for d in dot2 memsum digitsum; do
  $WD/scripts/gen_dyn.sh $WD/dyn/${d}_s1 $O/sim_$d > $O/build_$d.log 2>&1 || { echo "$d build FAILED" >> $O/verdicts.txt; continue; }
  for j in $WD/cmp/$d/vvp/*.judge; do pm=$(basename $j .judge); p=${pm#p}; p=${p%_m*}; m=${pm##*_m}
    $WD/scripts/run_dyn.sh $WD/dyn/${d}_s1 $O/sim_$d $p $m $O/$d > /dev/null; done
  echo "== $d ($(tail -1 $O/build_$d.log))" >> $O/verdicts.txt
  $WD/scripts/cmpall.sh $WD/cmp/$d/vvp $O/$d >> $O/verdicts.txt
done
echo DONE >> $O/verdicts.txt
