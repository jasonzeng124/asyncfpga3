#!/bin/bash
# m11scan.sh K GLSDIR ROUTEDJSON NCALLS -- per call (run 1 of each vector: calltrace calls 0, 2, 4, ...), rawhops.py's
# critical chain, and where the bench's request return-to-zero (M11) is on it: the first falling hop (the walk's first
# F), its time, and the time of the first rise after the falls (where the kernel resumes) -> GLSDIR/m11.txt
WD=$SHARED/helpers/trace38; K=$1; G=$2; RJ=$3; N=$4
: > $G/m11.txt
for i in $(seq 0 $((N - 1))); do c=$((2 * i))
  [ -s $G/rawhops_c$c.txt ] || python3 $WD/keep/rawhops.py $G $RJ $c > $G/rawhops_c$c.txt 2>/dev/null
  awk -v c=$c 'NR==1 {lat=$8} NR>1 && !f && $3=="F" {f=$1; fd=$1-$2; fi=$5} f && !r && $3=="R" && NR>1 {r=$1; ri=$5}
    END {printf "call %2d (vector %d): latency %s ps; first fall on the chain %s (starts %s, %s); first rise after it %s (%s)\n", c, c/2, lat, f?f:"-", f?fd:"-", f?fi:"-", r?r:"-", r?ri:"-"}' $G/rawhops_c$c.txt >> $G/m11.txt
done
cat $G/m11.txt
