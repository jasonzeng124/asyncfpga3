#!/bin/bash
# watch.sh MAXSEC PID... -- every 60 s: if a lane finished a rebuild or dynrb a FASM-EQUAL route, run refresh.sh
# (incremental); exit when every PID is gone (then one last refresh) or after MAXSEC (helper h13c)
H=/tmp/bot/tmp/h13c; cd $H || exit 1; MAX=$1; shift; END=$(( $(date +%s) + MAX ))
cnt() { echo "$(grep -c ' OK -- sdf' rblog/lanes.log) $(grep -c FASM-EQUAL dyn/rebuild.log)"; }
last=$(cnt)
while [ $(date +%s) -lt $END ]; do
  alive=0; for p in "$@"; do [ -d /proc/$p ] && alive=1; done
  now=$(cnt)
  if [ "$now" != "$last" ] || [ $alive = 0 ]; then
    echo "$(date -u +%FT%TZ) counts $last -> $now: refresh"; bin/refresh.sh > refresh_inc.log 2>&1
    grep -m3 'routes \|^STATUS' refresh_inc.log; last=$now
  fi
  [ $alive = 0 ] && { echo "$(date -u +%FT%TZ) all done"; exit 0; }
  sleep 60
done
echo "$(date -u +%FT%TZ) MAXSEC reached"
