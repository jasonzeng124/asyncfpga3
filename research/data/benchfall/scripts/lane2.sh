#!/bin/bash
# lane2.sh LANE CPUS NAME... -- as lane.sh, with the GLS runs from $MODES (default: smax base / ideal / hold50, meas base /
# ideal; the ideal run's BFALL lines carry the clear path, so no probe run is needed for the correction)
B=/tmp/bot/tmp/bf; L=$1; C=$2; shift 2
MODES=${MODES:-"smax:base smax:ideal smax:hold50 meas:base meas:ideal"}
for N in "$@"; do
  if ! grep -q "rc=0" $B/log/rb_$N.log 2>/dev/null; then $B/keep_src/rebuild.sh "$N" "$L" "$C"; fi
  grep -q "rc=0" $B/log/rb_$N.log || { echo "$N: rebuild failed $(date -u +%FT%TZ)" >> $B/log/lane_$L.log; continue; }
  for cm in $MODES; do
    c=${cm%%:*}; m=${cm#*:}
    [ -s $B/gls/$N/${c}_$m/log.txt ] && grep -q "^end " $B/gls/$N/${c}_$m/log.txt && continue
    timeout 10800 $B/keep_src/run_gls.sh "$N" "$m" "$c" "$C" > /dev/null 2>&1
    echo "$N $c $m: $(grep -E '^(PASS|FAIL|HANG|GENSIM)' $B/gls/$N/${c}_$m/log.txt | cut -c1-60) | $(grep -o 'kwin_call_sum_ps=[0-9]*' $B/gls/$N/${c}_$m/log.txt | head -1) | $(grep -o 'wall [0-9]* s' $B/gls/$N/${c}_$m/log.txt) $(date -u +%FT%TZ)" >> $B/log/lane_$L.log
  done
done
echo "lane $L done $(date -u +%FT%TZ)" >> $B/log/lane_$L.log
