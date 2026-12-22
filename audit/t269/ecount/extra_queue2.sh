#!/bin/bash
# T269 ecount: as extra_queue.sh, but takes the routes in the order their six corner runs finish (one run at a time);
# every route of routes_b.txt but prime gets 0.90/1.10, 0.95/1.05, 1.0/1.10 at FAST_MIN once. Stops at STOPX.
cd /tmp/bot/t269/ecount
while [ ! -f STOPX ]; do
  did=0
  for x in $(cat routes_b.txt); do n=${x%%:*}; [ $n = prime_s1 ] && continue
    grep -q "^$n extra done" logs/extra.txt 2>/dev/null && continue
    [ -f ca/$n/runs.txt ] && [ $(wc -l < ca/$n/runs.txt) -ge 6 ] || continue
    CAP=1 ./ca_run.sh $n /tmp/bot/t269/ecount/out/$n/sizes_shipped.vh fastmin "0.90,1.10 0.95,1.05 1.0,1.10" > logs/extra_$n.nohup 2>&1
    echo "$n extra done $(date -u +%H:%M)" >> logs/extra.txt; did=1; break
  done
  [ $did = 0 ] && sleep 20
done
