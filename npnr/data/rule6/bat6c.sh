#!/bin/bash
# bat6c.sh: combined rule6 (wt/r6c = v19 0b57fd3642 + rule6ab + rule6t) beside v19, one pair at a time (paired CPU),
# on the 38 band runs (CA_JOBS=1).  Then every output against v19's, normalized: the combined tree's, and the two
# check trees' from bat6a (r6as: reused gates / sites recomputed) and bat6t (r6ts: every tighten walk beside the
# plain loop).
P=$HOME/dev2/proj/afpga-npnr; S=$P/scratch; B=$S/r6/b6c; mkdir -p $B; L=$S/r6/bat6c.txt; J=$S/prof/out/b9/jobs
echo "start $(date -u)" > $L
while read r c; do
  $S/prof/one4.sh $P/wt/v19 $r $c $B/v19_${r}_$c & $S/prof/one4.sh $P/wt/r6c $r $c $B/r6_${r}_$c & wait
  echo "ran $r $c $(date -u +%H:%M:%S) $(cut -d' ' -f4,5 $B/v19_${r}_$c/time) | $(cut -d' ' -f4,5 $B/r6_${r}_$c/time)" >> $L
done < $J
norm() { sed -e "s#$1#OUT#g" -e '/^WALL /d' -e '/^skew: walk() /d' "$2"; }
while read r c; do
  a=$B/v19_${r}_$c
  for b in $B/r6_${r}_$c $S/r6/b6a/sh_${r}_$c $S/r6/b6t/sh_${r}_$c; do
    st=SAME
    [ -d $b/rule ] || st=MISSING
    [ $st = SAME ] && for f in ca.txt $(cd $a/rule && ls); do
      g=$f; [ $f = ca.txt ] || g=rule/$f
      cmp -s <(norm $a $a/$g) <(norm $b $b/$g) || { st="DIFF:$f"; break; }
    done
    echo "cmp $(basename $(dirname $b))/$(basename $b) $st" >> $L
  done
  echo "time $r $c $(cut -d' ' -f3,4,5 $a/time) | $(cut -d' ' -f3,4,5 $B/r6_${r}_$c/time)" >> $L
done < $J
awk '$1=="time"{a+=$5+$6; b+=$9+$10} END{printf "CPU (user+sys) v19 %d s, rule6 %d s (%.3f)\n", a, b, b/a}' $L >> $L
grep "^cmp" $L | awk '{print $3}' | sort | uniq -c >> $L
echo "done $(date -u)" >> $L
