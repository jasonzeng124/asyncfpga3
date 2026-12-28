#!/bin/bash
# r1_gate_after.sh -- after r1_sizer.sh's run ends (ALLDONE in r1_sizer.log; at most 4 h), the same round-1 SLOW step with
# the gate-only F' variant (wt_g, d7f0b479177).
end=$(( $(date +%s) + 14400 ))
until grep -q ALLDONE /tmp/bot/tmp/v341d/r1_sizer.log || [ $(date +%s) -gt $end ]; do sleep 30; done
exec nice -n 7 /tmp/bot/tmp/v341d/bin/r1_sizer.sh gate /tmp/bot/tmp/v341d/wt_g
