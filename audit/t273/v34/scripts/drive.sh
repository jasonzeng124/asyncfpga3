#!/usr/bin/env bash
# drive.sh MODES "ROUTE:SPEC ..." -- per route: J (post & qw in parallel: 2+2 procs), S (post, then qw: ~4 procs each),
# B (post, then qw); cmp.py after each pair. Log: out/diff/drive_<tag>.log ; cmp outputs out/diff/<MODE>_<route>.txt
V=/tmp/bot/t273/v34; MODES=$1; shift; mkdir -p $V/out/diff
for x in "$@"; do
  rt=${x%%:*}; sp=${x#*:}
  for m in $MODES; do
    if [ $m = J ]; then
      $V/scripts/run_arm.sh $rt $sp post J & $V/scripts/run_arm.sh $rt $sp qw J & wait
    else
      $V/scripts/run_arm.sh $rt $sp post $m; $V/scripts/run_arm.sh $rt $sp qw $m
    fi
    python3 $V/scripts/cmp.py $m $rt post qw > $V/out/diff/${m}_$rt.txt 2>&1; tail -1 $V/out/diff/${m}_$rt.txt
  done
done
