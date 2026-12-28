#!/bin/bash
# rj.sh ARM TREE ROUTE(il3|pr) CPUS -- rejudge_rule.sh of TREE on routes_R1 ROUTE (xray.sdf regenerated with the stack's xray_delay)
ARM=$1; TREE=$2; n=$3; CPUS=$4
RT=/orcd/scratch/orcd/012/zjason/afpga/shared/helpers/rulefast/routes_R1
B=/tmp/bot/tmp/dv4/rj/${ARM}_$n; rm -rf $B; mkdir -p $B/runs
export RUNS=$B/runs TMPDIR=/tmp/bot/tmp/dv4 TC=/orcd/scratch/orcd/012/zjason/afpga/shared/research_tc/npnr_a18 PYTHONDONTWRITEBYTECODE=1
cd $TREE
S=$(date +%s)
taskset -c $CPUS bash research/tools/static/rejudge_rule.sh /tmp/bot/tmp/dv4/rt/$n/hw /tmp/bot/tmp/dv4/rt/$n/r $RT/$n/spec_untrimmed.spec $B/out \
  "arm=$ARM xray=$(md5sum < /tmp/bot/tmp/dv4/rt/$n/r/xray.sdf | cut -c1-8)" > $B/stdout.txt 2>&1
echo "rc=$? wall=$(( $(date +%s) - S ))" >> $B/stdout.txt
cat $B/out/result.txt >> $B/stdout.txt 2>/dev/null
