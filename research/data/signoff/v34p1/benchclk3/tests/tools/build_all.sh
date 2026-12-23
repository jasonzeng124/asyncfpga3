#!/bin/bash
# build_all.sh CPU NAME... : build_env.sh smax for each route in order (benchclk3)
CPU=$1; shift
cd /tmp/bot/tmp/wt_bc3
for n in "$@"; do
  s=$(awk -v n=$n '$1==n {print $2}' research/data/benchclk/tools/routes.txt)
  echo "$(date -u +%FT%TZ) start $n" >> /tmp/bot/tmp/bc3/sta/progress.txt
  CPU=$CPU /tmp/bot/tmp/bc3/tools/build_env.sh $n $s smax
  echo "$(date -u +%FT%TZ) end $n $(cat /tmp/bot/tmp/bc3/sta/$n/status.txt)" >> /tmp/bot/tmp/bc3/sta/progress.txt
done
