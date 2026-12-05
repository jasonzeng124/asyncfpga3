#!/bin/bash
# bat6e.sh: rule6 with 6e (wt/r6e = v19 + rule6ab + rule6t + rule6e) on the 38 band runs, CA_FAST_SELFCHECK=1 (tighten's
# own earliest_disturbance beside every call; a difference stops the run), 2 at a time; outputs then compared with
# bat6c's v19 outputs (r6/b6c/v19_*), after bat6c is done
P=$HOME/dev2/proj/afpga-npnr; S=$P/scratch; B=$S/r6/b6e; mkdir -p $B; L=$S/r6/bat6e.txt; J=$S/prof/out/b9/jobs
echo "start $(date -u)" > $L
xargs -P 2 -L 1 bash -c 'CA_FAST_SELFCHECK=1 '$S'/prof/one4.sh '$P'/wt/r6e $1 $2 '$B'/sc_$1_$2; echo "ran $1 $2 $(date -u +%H:%M:%S) $(cut -d" " -f3- '$B'/sc_$1_$2/time)" >> '$L x < $J
until grep -q "^done" $S/r6/bat6c.txt; do sleep 120; done
norm() { sed -e "s#$1#OUT#g" -e '/^WALL /d' -e '/^skew: walk() /d' "$2"; }
while read r c; do a=$S/r6/b6c/v19_${r}_$c; b=$B/sc_${r}_$c; st=SAME
  for f in ca.txt $(cd $a/rule && ls); do g=$f; [ $f = ca.txt ] || g=rule/$f
    cmp -s <(norm $a $a/$g) <(norm $b $b/$g) || { st="DIFF:$f"; break; }; done
  echo "cmp $r $c $st" >> $L; done < $J
grep -l "AssertionError\|Traceback" $B/*/ca.txt >> $L 2>/dev/null
grep "^cmp" $L | awk '{print $4}' | sort | uniq -c >> $L
echo "done $(date -u)" >> $L
