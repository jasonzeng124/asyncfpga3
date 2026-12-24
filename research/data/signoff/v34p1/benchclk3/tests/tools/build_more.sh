#!/bin/bash
# build_more.sh WAITPID CPU CORNERS NAME... : after WAITPID exits, build_env.sh CORNERS for each route (benchclk3)
W=$1; CPU=$2; C=$3; shift 3
while kill -0 $W 2>/dev/null; do sleep 15; done
cd /tmp/bot/tmp/wt_bc3
for n in "$@"; do
  s=$(awk -v n=$n '$1==n {print $2}' research/data/benchclk/tools/routes.txt)
  echo "$(date -u +%FT%TZ) start $n $C" >> /tmp/bot/tmp/bc3/sta/progress2.txt
  CPU=$CPU /tmp/bot/tmp/bc3/tools/build_env.sh $n $s "$C"
  echo "$(date -u +%FT%TZ) end $n $C $(cat /tmp/bot/tmp/bc3/sta/$n/status.txt)" >> /tmp/bot/tmp/bc3/sta/progress2.txt
done
