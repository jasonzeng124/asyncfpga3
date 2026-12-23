#!/bin/bash
# bar_dyn.sh NAMES... -- ab_dyn.sh on /tmp/bot/tmp/genfast/dynb/NAME (B = it, GLS = it/gls) at the route's nextpnr period
# and at 0.6 of it (rounded to 25 ps), META 0
S=/tmp/bot/tmp/genfast/scripts; O=/tmp/bot/tmp/genfast/bar_dyn; mkdir -p $O
for n in "$@"; do
  D=/tmp/bot/tmp/genfast/dynb/$n
  [ -s $O/$n/n/build.time ] && continue
  p=$(grep -o 'period [0-9.]* ns' $D/route/route.txt | awk '{printf "%d", $2 * 1000 / 25 + 0.5}'); p1=$((p * 25)); p2=$(( (p1 * 6 / 10) / 25 * 25 ))
  $S/ab_dyn.sh $n $D $D/gls $O $p1 $p2 > /dev/null 2>&1
done
