#!/bin/bash
# cmpall.sh VVPDIR GSDIR -- every vvp reference in VVPDIR against the generator's run of the same period / META seed
V=$1; G=$2
for j in $V/*.judge; do pm=$(basename $j .judge); p=${pm#p}
  [ -s $G/$pm.judge ] || { echo "$pm: no generator run"; continue; }
  echo "$pm: vvp $(head -1 $j | grep -o 'right=[0-9]*\|VERDICT [A-Z]*' | tr '\n' ' ')| log $(cmp -s $V/$pm.log $G/$pm.log && echo SAME || echo DIFF) judge $(cmp -s $j $G/$pm.judge && echo SAME || echo DIFF) dumps $(diff -r $V/mem_$pm $G/mem_$pm >/dev/null && echo SAME || echo DIFF) ($(ls $V/mem_$pm | wc -l) files) | vvp $(cat $V/$pm.time) s wall/user"
done
