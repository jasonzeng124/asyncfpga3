#!/bin/bash
# orch5.sh FARMPID BARPID -- the helper's last runs within 3 cores (CPUs allowed: 10-17,20-25 node 0; 40,41 node 1):
# when the bar queue (BARPID) ends, the local farm task (FARMPID, on CPU 15 so far) widened to CPUs 13-15; when it ends,
# the horner r5 0.20 pair again (OLD pinned to CPU 10, NEW to CPU 11, side by side) and prof10.sh (CPU 15); then, if
# before 13:45 UTC, the knife-edge comparison of horner r4 (KE_JOBS=3, CPUs 13-15).
WD=/orcd/scratch/orcd/012/zjason/afpga/shared/helpers/rule_dict; R=/tmp/bot/speed/rule/rounds
export TMPDIR=/tmp/bot/tmp/rule_dict
desc() { local p=$1; echo $p; for c in $(ps -o pid= --ppid $p); do desc $c; done; }
pin() { for p in $(desc $1); do taskset -a -c -p $2 $p > /dev/null 2>&1; done; echo "pinned farm tree to $2 $(date -u +%T)"; }
while kill -0 $2 2>/dev/null; do sleep 15; done
echo "bar done $(date -u +%T)"
kill -0 $1 2>/dev/null && pin $1 13,14,15
while kill -0 $1 2>/dev/null; do sleep 10; done
echo "farm done $(date -u +%T)"
O=/tmp/bot/tmp/rule_dict/rep/horner_r5_0.20; rm -rf $O; mkdir -p $O
taskset -c 10 $WD/tools/rule_run.sh $WD/wt $R/horner/r5 0.20 $O/old > /dev/null 2>&1 &
taskset -c 11 $WD/tools/rule_run.sh $WD/wtn $R/horner/r5 0.20 $O/new > /dev/null 2>&1 &
taskset -c 15 $WD/tools/prof10.sh > /tmp/bot/tmp/rule_dict/prof10.log 2>&1 &
wait
echo "repeat + prof10 done $(date -u +%T): old $(cat $O/old/time_0.20.txt) | new $(cat $O/new/time_0.20.txt)"
if [ $(date -u +%H%M) -lt 1345 ]; then
  O=/tmp/bot/tmp/rule_dict/ke
  KE_JOBS=3 taskset -c 13,14,15 $WD/tools/ke_cmp.sh $WD/wt $WD/wtn $R/horner/r4 horner $O/ke_horner_r4 >> $O/rows_ke.tsv 2> $O/ke_horner_r4.err
  echo "ke horner r4 done $(date -u +%T)"
else echo "ke horner r4 skipped (too late) $(date -u +%T)"; fi
