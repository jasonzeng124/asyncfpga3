#!/bin/bash
# farm_local.sh CPUS -- research/data/speed/rule/dict/rvd_task.sh TASK=5 (rv3_routes.txt line 5) in the fresh checkout
# /tmp/bot/tmp/rule_dict/farm/co (HEAD + keep/rule_dict.patch + keep/rvd_task.sh copied in), under taskset -c CPUS
# (tools/orch.sh widens it as the helper's other runs end: 3 cores in all), JOBS=2. Output -> $WD/ft_out/5.
WD=/orcd/scratch/orcd/012/zjason/afpga/shared/helpers/rule_dict; CPUS=$1
O=$WD/ft_out/5; RUNS=/tmp/bot/tmp/rule_dict/farm/runs; rm -rf $O; mkdir -p $O $RUNS
echo "start $(date -u +%T) cpus $CPUS"
cd /tmp/bot/tmp/rule_dict/farm/co || exit 1
export TASK=5 JOBS=2 OUT=$O RUNS=$RUNS SHARED=/orcd/scratch/orcd/012/zjason/afpga/shared \
  TC=/orcd/scratch/orcd/012/zjason/afpga/shared/research_tc/npnr_a18 TMPDIR=/tmp/bot/tmp/rule_dict
taskset -c $CPUS /usr/bin/time -f "wall %e user %U sys %S" -o $O/task_time.txt bash research/data/speed/rule/dict/rvd_task.sh > $O/log.txt 2>&1
echo "end $(date -u +%T)"; cat $O/result.txt
