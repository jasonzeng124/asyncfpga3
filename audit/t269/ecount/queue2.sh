#!/bin/bash
# T269 ecount: rebuild the routes listed in queue.txt ("NAME SPEC" per line) in order; at most $(cat MAXB) builds at once
# (the file is re-read every 20 s, default 2; every build.sh running counts). Each build under timeout 2 h.
# STOPQ (a file) stops starting new builds.
E=/tmp/bot/t269/ecount
while read -r N SP; do
  [ -z "$N" ] && continue
  [ -f $E/logs/$N.log ] && continue
  while [ "$(pgrep -fc '^timeout 7200 (\./|/tmp/bot/t269/ecount/)build\.sh ')" -ge "$(cat $E/MAXB 2>/dev/null || echo 2)" ]; do
    [ -f $E/STOPQ ] && exit 0; sleep 20; done
  [ -f $E/STOPQ ] && exit 0
  nohup timeout 7200 $E/build.sh $N $SP > $E/logs/$N.nohup 2>&1 &
  echo "started $N $(date -u +%H:%M:%S)" >> $E/logs/queue.txt
  sleep 30
done < $E/queue.txt
