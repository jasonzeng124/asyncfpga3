#!/bin/bash
# rtl_rest.sh: the rest of the RTL sample, one run at a time (rtl/summary.txt): collatz64 on a 6-vector subset of
# c6419.hex (vec/c64sub6.hex; the 18-vector run of the ctl alone took > 31 CPU min), then loop_path, countloop,
# binary_search (sel / wrong / ctl).
B=/tmp/bot/tmp/selfork; S=$B/scripts/rtl_one.sh; O=$B/rtl
for a in sel wrong ctl; do
  RTL_VEC=../vec/c64sub6.hex nice -n 5 $S collatz64 $a $O/sub6 > $O/collatz64_sub6_$a.line 2>&1
  echo "$(head -1 $O/collatz64_sub6_$a.line) [vec/c64sub6.hex: 6 of c6419's vectors]" >> $O/summary.txt
done
for k in loop_path countloop binary_search; do for a in sel wrong ctl; do
  [ $k = binary_search ] && [ $a = wrong ] && continue
  nice -n 5 $S $k $a $O > $O/${k}_$a.line 2>&1; head -1 $O/${k}_$a.line >> $O/summary.txt; touch $O/${k}_$a/done
done; done
echo RESTDONE >> $O/summary.txt
