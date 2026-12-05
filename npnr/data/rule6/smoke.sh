#!/bin/bash
# rule6b smoke: collatz_s1 0.31 on v19 / r6 / r6s (shadow), at the same time
P=$HOME/dev2/proj/afpga-npnr; O=$P/scratch/r6/smoke; rm -rf $O; mkdir -p $O
$P/scratch/prof/one4.sh $P/wt/v19 collatz_s1 0.31 $O/v19 &
$P/scratch/prof/one4.sh $P/wt/r6 collatz_s1 0.31 $O/r6 &
CA_SHADOW_LOG=$O/sh.log $P/scratch/prof/one4.sh $P/wt/r6s collatz_s1 0.31 $O/r6s &
wait
norm() { sed -e "s#$1#OUT#g" -e '/^WALL /d' -e '/^skew: walk() /d' "$2"; }
for b in r6 r6s; do st=SAME
  for f in ca.txt $(cd $O/v19/rule && ls); do g=$f; [ $f = ca.txt ] || g=rule/$f
    cmp -s <(norm $O/v19 $O/v19/$g) <(norm $O/$b $O/$b/$g) || { st="DIFF:$f"; break; }; done
  echo "cmp $b $st"; done
for t in v19 r6 r6s; do echo "time $t $(cat $O/$t/time)"; done
awk '{n++; c+=$2; m+=$3; h+=$4; s+=$5; x+=$6} END{print "shadow: " n " forks, " c " reused gates recomputed, " m " mismatches; echeck hit " h " stale " s " miss " x}' $O/sh.log
ls $O/sh.log.diff 2>/dev/null
