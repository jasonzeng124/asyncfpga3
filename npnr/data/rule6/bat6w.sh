#!/bin/bash
# bat6w.sh: all of rule6 (wt/r6w = v19 + 6ab + 6t + 6e + 6w) beside v19 (paired CPU) and beside its check tree (wt/r6ws:
# every walkc sync it skips is done anyway and must change nothing), one job at a time, the 38 band runs (CA_JOBS=1);
# then every output of r6w and r6ws against v19's, normalized
P=$HOME/dev2/proj/afpga-npnr; S=$P/scratch; B=$S/r6/b6w; mkdir -p $B; L=$S/r6/bat6w.txt; J=$S/prof/out/b9/jobs
echo "start $(date -u)" > $L
while read r c; do
  $S/prof/one4.sh $P/wt/v19 $r $c $B/v19_${r}_$c & $S/prof/one4.sh $P/wt/r6w $r $c $B/r6w_${r}_$c & $S/prof/one4.sh $P/wt/r6ws $r $c $B/r6ws_${r}_$c & wait
  echo "ran $r $c $(date -u +%H:%M:%S) $(cut -d' ' -f4,5 $B/v19_${r}_$c/time) | $(cut -d' ' -f4,5 $B/r6w_${r}_$c/time)" >> $L
done < $J
norm() { sed -e "s#$1#OUT#g" -e '/^WALL /d' -e '/^skew: walk() /d' "$2"; }
while read r c; do
  a=$B/v19_${r}_$c
  for b in $B/r6w_${r}_$c $B/r6ws_${r}_$c; do st=SAME
    for f in ca.txt $(cd $a/rule && ls); do g=$f; [ $f = ca.txt ] || g=rule/$f
      cmp -s <(norm $a $a/$g) <(norm $b $b/$g) || { st="DIFF:$f"; break; }; done
    echo "cmp $(basename $b) $st" >> $L; done
done < $J
grep -l "RuntimeError\|Traceback" $B/*/ca.txt >> $L 2>/dev/null
grep "^ran" $L | awk '{a+=$5+$6; b+=$8+$9} END{printf "CPU (user+sys) v19 %d s, rule6 (6ab+6t+6e+6w) %d s (%.3f)\n", a, b, b/a}' >> $L
grep "^cmp" $L | awk '{print $3}' | sort | uniq -c >> $L
echo "done $(date -u)" >> $L
