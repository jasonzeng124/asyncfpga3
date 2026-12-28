#!/bin/bash
cd /tmp/bot/tmp/wt_benchclk
while read n s; do
  [ -s /tmp/bot/tmp/benchclk/sta/$n/status.txt ] && continue
  echo "$(date -u +%FT%TZ) start $n" >> /tmp/bot/tmp/benchclk/sta/progress.txt
  /tmp/bot/tmp/benchclk/tools/sta_route.sh "$s" /tmp/bot/tmp/benchclk/sta/$n
  echo "$(date -u +%FT%TZ) end $n $(cat /tmp/bot/tmp/benchclk/sta/$n/status.txt)" >> /tmp/bot/tmp/benchclk/sta/progress.txt
done < /tmp/bot/tmp/benchclk/routes.txt
