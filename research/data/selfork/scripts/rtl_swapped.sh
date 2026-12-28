#!/bin/bash
# rtl_swapped.sh: RTL of the x2 shipped forms whose header goes round on FALSE (swapped mux inputs, reset 1):
# digitsum and digitdiv, sel / wrong / ctl, one at a time (rtl/summary.txt).
B=/tmp/bot/tmp/selfork; S=$B/scripts/rtl_one.sh; O=$B/rtl
for k in digitsum digitdiv; do for a in sel wrong ctl; do
  nice -n 5 $S $k $a $O > $O/${k}_$a.line 2>&1; head -1 $O/${k}_$a.line >> $O/summary.txt; touch $O/${k}_$a/done
done; done
echo SWAPDONE >> $O/summary.txt
