#!/bin/bash
# rule6t smoke: divmods_s1 0.31: v19 beside r6t (paired CPU), and the r6ts check tree (every tighten walk beside the plain loop)
P=$HOME/dev2/proj/afpga-npnr; O=$P/scratch/r6/smoke6t; rm -rf $O; mkdir -p $O
$P/scratch/prof/one4.sh $P/wt/v19 divmods_s1 0.31 $O/v19 &
$P/scratch/prof/one4.sh $P/wt/r6t divmods_s1 0.31 $O/r6t &
CA_SHADOW_TWALK=$O/tw $P/scratch/prof/one4.sh $P/wt/r6ts divmods_s1 0.31 $O/r6ts &
wait
norm() { sed -e "s#$1#OUT#g" -e '/^WALL /d' -e '/^skew: walk() /d' "$2"; }
for b in r6t r6ts; do st=SAME
  for f in ca.txt $(cd $O/v19/rule && ls); do g=$f; [ $f = ca.txt ] || g=rule/$f
    cmp -s <(norm $O/v19 $O/v19/$g) <(norm $O/$b $O/$b/$g) || { st="DIFF:$f"; break; }; done
  echo "cmp $b $st"; done
for t in v19 r6t r6ts; do echo "time $t $(cat $O/$t/time)"; done
ls $O/tw.diff 2>/dev/null; tail -1 $O/r6ts/ca.txt
