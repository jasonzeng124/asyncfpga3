#!/bin/bash
# T269 ecount: rebuild the routes listed in queue.txt ("NAME SPEC" per line) in order, at most MAXB builds at once
# (counting every build.sh running, the two started by hand included). Each build under timeout 2 h.
E=/tmp/bot/t269/ecount; MAXB=${MAXB:-2}
while read -r N SP; do
  [ -z "$N" ] && continue
  [ -f $E/logs/$N.log ] && continue
  while [ "$(pgrep -fc '^timeout 7200 (\./|/tmp/bot/t269/ecount/)build\.sh ')" -ge "$MAXB" ]; do sleep 20; done
  [ -f $E/STOPQ ] && exit 0
  nohup timeout 7200 $E/build.sh $N $SP > $E/logs/$N.nohup 2>&1 &
  echo "started $N $(date -u +%H:%M:%S)" >> $E/logs/queue.txt
  sleep 30
done < $E/queue.txt
