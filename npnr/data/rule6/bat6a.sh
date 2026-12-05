#!/bin/bash
# bat6a.sh: rule6a+b (wt/r6a = v19 0b57fd3642 + skew per-gate memo + per-pin walk reads) on prof/out/b9/jobs (38 band runs, CA_JOBS=1):
#  A: the check tree wt/r6as (every reused gate and site recomputed and compared), 2 at a time
#  B (at the same time): v19 (wt/v19) beside r6, one pair at a time -> paired CPU
#  then every output of r6 and r6s against v19, normalized -> bat6b.txt
P=$HOME/dev2/proj/afpga-npnr; S=$P/scratch; B=$S/r6/b6a; mkdir -p $B; L=$S/r6/bat6a.txt; J=$S/prof/out/b9/jobs
echo "start $(date -u)" > $L
( xargs -P 2 -L 1 bash -c 'CA_SHADOW_LOG='$B'/sh_$1_$2.log '$S'/prof/one4.sh '$P'/wt/r6as $1 $2 '$B'/sh_$1_$2' x < $J
  echo "A done $(date -u)" >> $L ) &
( while read r c; do
    $S/prof/one4.sh $P/wt/v19 $r $c $B/v19_${r}_$c & $S/prof/one4.sh $P/wt/r6a $r $c $B/r6_${r}_$c & wait
    echo "ran $r $c $(date -u +%H:%M:%S) $(cut -d' ' -f4,5 $B/v19_${r}_$c/time) | $(cut -d' ' -f4,5 $B/r6_${r}_$c/time)" >> $L
  done < $J
  echo "B done $(date -u)" >> $L ) &
wait
norm() { sed -e "s#$1#OUT#g" -e '/^WALL /d' -e '/^skew: walk() /d' "$2"; }
while read r c; do
  a=$B/v19_${r}_$c
  for b in $B/r6_${r}_$c $B/sh_${r}_$c; do
    st=SAME
    for f in ca.txt $(cd $a/rule && ls); do
      g=$f; [ $f = ca.txt ] || g=rule/$f
      cmp -s <(norm $a $a/$g) <(norm $b $b/$g) || { st="DIFF:$f"; break; }
    done
    echo "cmp $(basename $b) $st" >> $L
  done
  echo "time $r $c $(cut -d' ' -f3,4,5 $a/time) | $(cut -d' ' -f3,4,5 $B/r6_${r}_$c/time)" >> $L
done < $J
awk '$1=="time"{a+=$5+$6; b+=$9+$10} END{printf "CPU (user+sys) v19 %d s, r6 %d s (%.3f)\n", a, b, b/a}' $L >> $L
cat $B/sh_*.log | awk '{k++; c+=$2; m+=$3; eh+=$4; es+=$5; sh+=$7; ss+=$8} END{printf "shadow: %d forks, %d reused entries recomputed, %d mismatches; echeck hit %d stale %d; site hit %d stale %d\n", k, c, m, eh, es, sh, ss}' >> $L
ls $B/*.diff 2>/dev/null >> $L
echo "done $(date -u)" >> $L
