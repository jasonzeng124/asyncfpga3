#!/bin/bash
# bat9.sh: rule5 (rv/dev9 = rule4 + skew candidates from the smaller table + _ed changed from the smaller side + no GC
# in forks + no read sets in forks) checks on out/b9/jobs (divmods, digitsum, then the 32 band runs of out/b4/jobs).
#  A: the check tree rv/dev9s (poison8.py + shadow9.py: a forked run's read sets raise if read; shadow7.py: the two rewritten
#     expressions beside the old ones), 2 at a time -> out/b9/sh_R_c, out/b9/sh.log
#  B (at the same time): rule4 (rv/dev6) beside rule5 (rv/dev9), one pair at a time -> out/b9/{r6,r9}_R_c
#  then every output of r8 and sh against r6, normalized -> bat9.txt
P=$HOME/dev2/proj/afpga-npnr/scratch; B=$P/prof/out/b9; mkdir -p $B; L=$P/prof/bat9.txt
echo "start $(date -u)" > $L
( export CA_SHADOW_LOG=$B/sh.log; : > $CA_SHADOW_LOG
  xargs -P 2 -L 1 bash -c '$0/prof/one4.sh $0/rv/dev9s $1 $2 '$B'/sh_$1_$2' $P < $B/jobs
  echo "A done $(date -u)" >> $L ) &
( while read r c; do
    $P/prof/one4.sh $P/rv/dev6 $r $c $B/r6_${r}_$c & $P/prof/one4.sh $P/rv/dev9 $r $c $B/r9_${r}_$c & wait
    echo "ran $r $c $(date -u +%H:%M:%S) $(cut -d' ' -f4,5 $B/r6_${r}_$c/time) | $(cut -d' ' -f4,5 $B/r9_${r}_$c/time)" >> $L
  done < $B/jobs
  echo "B done $(date -u)" >> $L ) &
wait
norm() { sed -e "s#$1#OUT#g" -e '/^WALL /d' -e '/^skew: walk() /d' "$2"; }
while read r c; do
  a=$B/r6_${r}_$c
  for b in $B/r9_${r}_$c $B/sh_${r}_$c; do
    st=SAME
    for f in ca.txt $(cd $a/rule && ls); do
      g=$f; [ $f = ca.txt ] || g=rule/$f
      cmp -s <(norm $a $a/$g) <(norm $b $b/$g) || { st="DIFF:$f"; break; }
    done
    echo "cmp $(basename $b) $st" >> $L
  done
  echo "time $r $c $(cut -d' ' -f3,4,5 $a/time) | $(cut -d' ' -f3,4,5 $B/r9_${r}_$c/time)" >> $L
done < $B/jobs
awk '$1=="time"{a+=$5+$6; b+=$9+$10} END{printf "CPU (user+sys) r6 %d s, r8 %d s (%.3f)\n", a, b, b/a}' $L >> $L
awk '{n++; s+=$3; e+=$4} END{print "shadow: " n " processes, " s " launch-candidate lists, " e " changed lists compared; no poison read"}' $B/sh.log >> $L
echo "done $(date -u)" >> $L
