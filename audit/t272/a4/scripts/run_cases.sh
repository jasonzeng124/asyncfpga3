#!/bin/bash
# RTL-only check (build38.sh steps 0-3, my cut) of 5 placements, default wrapper and/or WRAP38_PORTB=1
S=/tmp/bot/t272/a4/scripts/rtl_only.sh
run() { # name kernel front pb
  local n=$1 k=$2 fr=$3 pb=$4 o=/tmp/bot/t272/a4/rtl/$1
  local t0=$(date +%s)
  if [ "$pb" = 1 ]; then WRAP38_PORTB=1 nice bash $S "$SHARED/dyn38/$fr/$k" "$k" "$o" 1 > "$o.log" 2>&1; else env -u WRAP38_PORTB nice bash $S "$SHARED/dyn38/$fr/$k" "$k" "$o" 1 > "$o.log" 2>&1; fi
  echo -e "$n\t$k\t$fr\tportb=$pb\trc=$?\t$(( $(date +%s) - t0 ))s\t$(tail -1 $o.log | cut -c1-200)\t$(head -1 $o/rtl/judge.txt 2>/dev/null | cut -c1-200)"
}
run vf6_def video_filter front_milp/front_v22__fpl22_6 0 &
run vf6_pb video_filter front_milp/front_v22__fpl22_6 1 &
wait
run st2_5_def share_test_2 front_milp/front__fpl22_5 0 &
run st2_3_def share_test_2 front_milp/front__fpl22_3 0 &
wait
run mul25_def mul_example front_milp/front_v22__fpl22_2.5 0 &
run mul3_def mul_example front_milp/front_v22__fpl22_3 0 &
wait
