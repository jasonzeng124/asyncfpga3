#!/bin/bash
# rtl_lp.sh: after rtl_rest.sh (RESTDONE), loop_path sel / wrong again (its oracle reads dynamatic/integration-test/,
# which the sparse worktree lacked: wt/dynamatic is now a link to the main tree's, read as data).
B=/tmp/bot/tmp/selfork; S=$B/scripts/rtl_one.sh; O=$B/rtl
until grep -q RESTDONE $O/summary.txt; do sleep 30; done
for a in sel wrong; do
  nice -n 5 $S loop_path $a $O > $O/loop_path_$a.line 2>&1; head -1 $O/loop_path_$a.line >> $O/summary.txt
done
echo LPDONE >> $O/summary.txt
