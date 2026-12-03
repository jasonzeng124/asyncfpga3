#!/usr/bin/env bash
# T258: own synthesis of every frontend fixture under v17ip and v14 emission, then forks.py (depth 4) on each.
set -u
A=/tmp/bot/repo/audit/t258; W=/tmp/bot/wt/res
ls $W/cloud/fixtures/frontend > /tmp/bot/t258/kernels.txt
for es in v17ip v14; do
  cat /tmp/bot/t258/kernels.txt | xargs -P 14 -I{} sh -c "bash $A/synth.sh {} $es; f=/tmp/bot/t258/$es/{}/{}_bench_gen.json; [ -f \$f ] && python3 $A/forks.py \$f {}_bench_gen 4 > /tmp/bot/t258/$es/{}/forks4.tsv 2>/tmp/bot/t258/$es/{}/forks4.err"
done > /tmp/bot/t258/all.log 2>&1
echo DONE >> /tmp/bot/t258/all.log
