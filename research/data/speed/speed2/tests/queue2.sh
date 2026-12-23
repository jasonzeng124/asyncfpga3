#!/bin/bash
# queue2: after old45, the new path on task 45 (miss -> fill, then hit); then task 167 (lfsrfind s1 x2) old / new miss /
# new hit; then the NEG (rj patch only, HEAD's unpatched board_rebuild) on task 45. One run at a time, CPU 55.
A=$TMPDIR/ab; RT=research/data/reaudit/routes_rj_a.tsv; Q=$TMPDIR
until grep -q '^TIME' $A/old45/time.txt 2>/dev/null; do sleep 10; done
echo "old45 done $(date -u +%T)"
$A/run_rj2.sh /tmp/bot/tmp/wt_speed2n $RT 45 $A/new45m $Q/rc_new $Q/runs_new45m; echo "new45m done $(date -u +%T)"
$A/run_rj2.sh /tmp/bot/tmp/wt_speed2n $RT 45 $A/new45h $Q/rc_new $Q/runs_new45h; echo "new45h done $(date -u +%T)"
$A/run_rj2.sh /tmp/bot/tmp/wt_speed2 $RT 167 $A/old167 $Q/rc_old $Q/runs_old167; echo "old167 done $(date -u +%T)"
$A/run_rj2.sh /tmp/bot/tmp/wt_speed2n $RT 167 $A/new167m $Q/rc_new $Q/runs_new167m; echo "new167m done $(date -u +%T)"
$A/run_rj2.sh /tmp/bot/tmp/wt_speed2n $RT 167 $A/new167h $Q/rc_new $Q/runs_new167h; echo "new167h done $(date -u +%T)"
$A/run_rj2.sh /tmp/bot/tmp/wt_speed2g $RT 45 $A/neg45 $Q/rc_neg $Q/runs_neg45; echo "neg45 done $(date -u +%T)"
