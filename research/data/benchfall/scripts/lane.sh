#!/bin/bash
# lane.sh LANE CPUS NAME... -- for each route NAME (bfspec/NAME.spec): rebuild it (board_rebuild.sh, sdf + trimmed fasm
# checked = the farm's), then the GLS runs: smax base / probe / ideal / hold50, meas base / probe / ideal.
B=/tmp/bot/tmp/bf; L=$1; C=$2; shift 2
for N in "$@"; do
  if ! grep -q "rc=0" $B/log/rb_$N.log 2>/dev/null; then $B/keep_src/rebuild.sh "$N" "$L" "$C"; fi
  grep -q "rc=0" $B/log/rb_$N.log || { echo "$N: rebuild failed $(date -u +%FT%TZ)" >> $B/log/lane_$L.log; continue; }
  for cm in "smax base" "smax probe" "smax ideal" "smax hold50" "meas base" "meas probe" "meas ideal"; do
    set -- $cm
    [ -s $B/gls/$N/${1}_$2/log.txt ] && grep -q "^end " $B/gls/$N/${1}_$2/log.txt && continue
    timeout 7200 $B/keep_src/run_gls.sh "$N" "$2" "$1" "$C" > /dev/null 2>&1
    echo "$N $1 $2: $(grep -E '^(PASS|FAIL|HANG|GENSIM)' $B/gls/$N/${1}_$2/log.txt | cut -c1-60) | $(grep -o 'kwin_call_sum_ps=[0-9]*' $B/gls/$N/${1}_$2/log.txt | head -1) | $(grep -o 'wall [0-9]* s' $B/gls/$N/${1}_$2/log.txt) $(date -u +%FT%TZ)" >> $B/log/lane_$L.log
  done
done
echo "lane $L done $(date -u +%FT%TZ)" >> $B/log/lane_$L.log
