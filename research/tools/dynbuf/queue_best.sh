#!/usr/bin/env bash
# queue_best.sh K -- table.py's seed-1 pick for K -> prepend "route K <arm> 2..5" to jobs.txt (tmp + mv)
RU=/tmp/bot/tmp/dynbuf/runs; K=$1
b=$(TABLE37=$SHARED/helpers/sta/keep/data_static__table37.txt python3 $SHARED/helpers/dynbuf/keep/scripts/table.py $RU \
    | grep -oP "^$K \| BEST by seed 1: \K[^ ]+" | cut -d, -f1)
[ -n "$b" ] || { echo "no pick for $K"; exit 1; }
{ for s in 2 3 4 5; do echo "route $K $b $s"; done; grep -v -x -F -e "route $K $b 2" -e "route $K $b 3" -e "route $K $b 4" -e "route $K $b 5" $RU/jobs.txt; } > $RU/jobs.txt.new \
  && mv $RU/jobs.txt.new $RU/jobs.txt && echo "$(date -u +%T) queued $K $b seeds 2-5" | tee -a $RU/picks.log
