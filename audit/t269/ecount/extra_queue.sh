#!/bin/bash
# T269 ecount: for every route of routes_b.txt (prime excepted: it has all five guards at all corners), once its six
# corner runs are done, run the three other guards (0.90/1.10, 0.95/1.05, 1.0/1.10) at FAST_MIN, one run at a time,
# so those counts are measured rather than computed there.  Stops at the file STOPX.
cd /tmp/bot/t269/ecount
for x in $(cat routes_b.txt); do n=${x%%:*}; [ $n = prime_s1 ] && continue
  until [ -f ca/$n/runs.txt ] && [ $(wc -l < ca/$n/runs.txt) -ge 6 ]; do [ -f STOPX ] && exit 0; sleep 20; done
  [ -f STOPX ] && exit 0
  CAP=1 ./ca_run.sh $n /tmp/bot/t269/ecount/out/$n/sizes_shipped.vh fastmin "0.90,1.10 0.95,1.05 1.0,1.10" > logs/extra_$n.nohup 2>&1
  echo "$n extra done $(date -u +%H:%M)" >> logs/extra.txt
done
