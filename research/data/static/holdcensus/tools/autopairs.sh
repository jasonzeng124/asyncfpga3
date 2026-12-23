#!/bin/bash
# poll log.txt; for each "end N" without out/N/pairs.done, run pairs.sh; stop after ALL DONE processed
H=/tmp/bot/tmp/sta/hc; L=$H/log.txt; P=$H/pairs_log.txt
while :; do
  grep ' end ' $L | while read -r ts e n rest; do
    [ -f $H/out/$n/pairs.done ] && continue
    k=$(grep -o 'kernel=[^ ]*' $H/out/$n/result.txt | cut -d= -f2); s=$(grep -o ' seed=[^ ]*' $H/out/$n/result.txt | cut -d= -f2)
    [ -n "$k" ] || { echo "$(date -u +%FT%TZ) $n no result kernel" >> $P; touch $H/out/$n/pairs.done; continue; }
    echo "$(date -u +%FT%TZ) $(bash $H/pairs.sh $H/out/$n $n $k $s 2>&1 | tail -3)" >> $P; touch $H/out/$n/pairs.done
  done
  grep -q 'ALL DONE' $L && ! grep ' end ' $L | while read -r ts e n rest; do [ -f $H/out/$n/pairs.done ] || echo x; done | grep -q x && break
  sleep 20
done
echo "$(date -u +%FT%TZ) AUTOPAIRS DONE" >> $P
