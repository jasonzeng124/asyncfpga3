#!/usr/bin/env bash
# cost_all.sh "TREES" "ROUTES" -- so_cost2.py (pad-only cost of the sign-off's rows) per tree and route -> results/cost_all.txt
cd /tmp/bot/tmp/a5/routes
for n in $2; do for t in $1; do
  echo "== $t $n"
  PYTHONDONTWRITEBYTECODE=1 taskset -c 25,32 python3 /tmp/bot/tmp/a5/tools/so_cost2.py /tmp/bot/tmp/a5/runs/$t/$n $n/seed1 $n/arcs.tsv /tmp/bot/tmp/a5/trees/$t 2>&1
done; done
