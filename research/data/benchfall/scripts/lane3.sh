#!/bin/bash
# lane3.sh LANE CPUS NAME... -- as lane2.sh, but two passes (every route's SLOW_MAX runs first, then the measured band), and
# the modes per route read from modes.txt at each route (first line whose glob matches NAME: "GLOB MODE..."), so the sample
# can be cut without a restart.
B=/tmp/bot/tmp/bf; L=$1; C=$2; shift 2
modes() { local g m; while read -r g m; do [ -z "$g" ] || [ "${g#\#}" != "$g" ] && continue; case $1 in $g) echo "$m"; return;; esac; done < $B/keep_src/modes.txt; echo "smax:base smax:ideal smax:hold50 meas:base meas:ideal"; }
for pass in smax meas; do
  for N in "$@"; do
    if ! grep -q "rc=0" $B/log/rb_$N.log 2>/dev/null; then $B/keep_src/rebuild.sh "$N" "$L" "$C"; fi
    grep -q "rc=0" $B/log/rb_$N.log || { echo "$N: rebuild failed $(date -u +%FT%TZ)" >> $B/log/lane_$L.log; continue; }
    for cm in $(modes "$N"); do
      c=${cm%%:*}; m=${cm#*:}
      [ "$c" = "$pass" ] || continue
      [ -s $B/gls/$N/${c}_$m/log.txt ] && grep -q "^end " $B/gls/$N/${c}_$m/log.txt && continue
      [ -e $B/keep_src/STOP_$L ] && { echo "lane $L stopped (STOP_$L) $(date -u +%FT%TZ)" >> $B/log/lane_$L.log; exit 0; }
      timeout 10800 $B/keep_src/run_gls.sh "$N" "$m" "$c" "$C" > /dev/null 2>&1
      echo "$N $c $m: $(grep -E '^(PASS|FAIL|HANG|GENSIM)' $B/gls/$N/${c}_$m/log.txt | cut -c1-60) | $(grep -o 'kwin_call_sum_ps=[0-9]*' $B/gls/$N/${c}_$m/log.txt | head -1) | $(grep -o 'wall [0-9]* s' $B/gls/$N/${c}_$m/log.txt) $(date -u +%FT%TZ)" >> $B/log/lane_$L.log
    done
  done
done
echo "lane $L done $(date -u +%FT%TZ)" >> $B/log/lane_$L.log
