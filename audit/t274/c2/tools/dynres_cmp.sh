#!/bin/bash
# dynres_cmp.sh GENDIR VVPDIR -- per key, compare every DYNRES / DYNSUMMARY line (result, cycles, status, echo, t=) of the
# generator's log with the old pin's vvp log of the same (period, META). Prints SAME / DIFF per key.
G=$1; V=$2
for L in $G/sw_m*/p*_m*.log; do
  k=$(basename $L .log); v=$V/$k.log
  [ -s "$v" ] || { echo "$k no-vvp-log"; continue; }
  a=$(grep -E '^(DYNRES|DYNSUMMARY)' $L | md5sum | cut -c1-8); b=$(grep -E '^(DYNRES|DYNSUMMARY)' $v | md5sum | cut -c1-8)
  n=$(grep -c '^DYNRES' $L)
  if [ "$a" = "$b" ]; then echo "$k SAME ($n DYNRES lines + DYNSUMMARY, t= included; last t=$(grep '^DYNRES' $L | tail -1 | grep -oP ' t=\K\d+'))"
  else echo "$k DIFF"; diff <(grep -E '^(DYNRES|DYNSUMMARY)' $v) <(grep -E '^(DYNRES|DYNSUMMARY)' $L) | head -6; fi
done
