#!/bin/bash
# bat6.sh: rule3 (rv/dev), rule4 (rv/dev4) and rule4 + 5b (rv/dev6) started together on each band run of the
# 61-route check's finished routes (out/b4/jobs: 16 routes x 2 bands) -> out/b6/{r3,r4,r6}_R_c; then every output
# of r4, r6 and the rule4 shadow (out/b4/sh_R_c) against r3, normalized -> bat6.txt
P=$HOME/dev2/proj/afpga-npnr/scratch; B=$P/prof/out/b6; S=$P/prof/out/b4; mkdir -p $B; L=$P/prof/bat6.txt
echo "start $(date -u)" > $L
while read r c; do
  $P/prof/one4.sh $P/rv/dev $r $c $B/r3_${r}_$c & $P/prof/one4.sh $P/rv/dev4 $r $c $B/r4_${r}_$c &
  $P/prof/one4.sh $P/rv/dev6 $r $c $B/r6_${r}_$c & wait
  echo "ran $r $c $(date -u +%H:%M:%S)" >> $L
done < $S/jobs
norm() { sed -e "s#$1#OUT#g" -e '/^WALL /d' -e '/^skew: walk() /d' "$2"; }
while read r c; do
  a=$B/r3_${r}_$c
  for b in $B/r4_${r}_$c $B/r6_${r}_$c $S/sh_${r}_$c; do
    st=SAME
    for f in ca.txt $(cd $a/rule && ls); do
      g=$f; [ $f = ca.txt ] || g=rule/$f
      cmp -s <(norm $a $a/$g) <(norm $b $b/$g) || { st="DIFF:$f"; break; }
    done
    echo "cmp $(basename $b) $st" >> $L
  done
  echo "time $r $c $(cut -d' ' -f3,4,5 $a/time) | $(cut -d' ' -f3,4,5 $B/r4_${r}_$c/time) | $(cut -d' ' -f3,4,5 $B/r6_${r}_$c/time)" >> $L
done < $S/jobs
awk '$1=="time"{a+=$5+$6; b+=$9+$10; c+=$13+$14} END{printf "CPU (user+sys) r3 %d s, r4 %d s (%.3f), r6 %d s (%.3f of r3, %.3f of r4)\n", a, b, b/a, c, c/a, c/b}' $L >> $L
echo "done $(date -u)" >> $L
