#!/bin/bash
# rule6a smoke: collatz_s1 0.31 and gcd_s1 0.31 on r6a and r6as (shadow in call(): every reused gate / site recomputed)
P=$HOME/dev2/proj/afpga-npnr; O=$P/scratch/r6/smoke6a; rm -rf $O; mkdir -p $O
for r in collatz_s1 gcd_s1; do
  $P/scratch/prof/one4.sh $P/wt/r6a $r 0.31 $O/r6a_$r &
  CA_SHADOW_LOG=$O/sh_$r.log $P/scratch/prof/one4.sh $P/wt/r6as $r 0.31 $O/r6as_$r &
done; wait
norm() { sed -e "s#$1#OUT#g" -e '/^WALL /d' -e '/^skew: walk() /d' "$2"; }
cmpd() { a=$1; b=$2; st=SAME; for f in ca.txt $(cd $a/rule && ls); do g=$f; [ $f = ca.txt ] || g=rule/$f
    cmp -s <(norm $a $a/$g) <(norm $b $b/$g) || { st="DIFF:$f"; break; }; done; echo "cmp $(basename $a) $(basename $b) $st"; }
cmpd $P/scratch/r6/smoke/v19 $O/r6a_collatz_s1; cmpd $P/scratch/r6/smoke/v19 $O/r6as_collatz_s1
cmpd $O/r6a_gcd_s1 $O/r6as_gcd_s1
for t in $O/r6a_* $O/r6as_*; do echo "time $(cat $t/time)"; done
for f in $O/sh_*.log; do awk -v n=$(basename $f) '{k++; c+=$2; m+=$3; eh+=$4; es+=$5; sh+=$7; ss+=$8; wf+=$10; wo+=$11} END{printf "%s: %d forks; echeck hit %.1f stale %.1f per fork; site hit %.1f stale %.1f per fork; reused+recomputed %d (with fine reads %d), mismatches %d\n", n, k, eh/k, es/k, sh/k, ss/k, c, wf, m}' $f; done
ls $O/*.diff 2>/dev/null
