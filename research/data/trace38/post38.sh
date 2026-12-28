#!/bin/bash
# post38.sh -- run keep/analyze38.sh on each kernel as soon as trace_one.sh has logged it done (trace.log).
WD=$SHARED/helpers/trace38; cd $WD/wt
declare -A A=( [quadrec]="d1 6 uaddi8 $WD/dyn/quadrec_u4.est.txt 11.070" [countloop]="d5 6 uxori3 $WD/dyn/countloop_u4.est.txt 9.475"
               [fold64]="d4 4 uxori7 $WD/dyn/fold64_u4.est.txt 18.260" )
left="quadrec countloop fold64"
while [ -n "$left" ]; do
  nl=""
  for K in $left; do
    if grep -q "trace_one $K s1 .* done" $WD/trace.log 2>/dev/null; then $WD/keep/analyze38.sh $K ${A[$K]}; else nl="$nl $K"; fi
  done
  left=$(echo $nl); [ -n "$left" ] && sleep 60
done
