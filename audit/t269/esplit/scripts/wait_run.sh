#!/usr/bin/env bash
# T269: run ONE point.sh (args) with extra env once fewer than 4 of my point.sh run (the queue is held at 3 meanwhile),
# then give the queue its 4th slot back.  Keeps me at <= 4 simulation cores.
E=/tmp/bot/t269/esplit
while [ $(pgrep -u $(id -u) -f '^bash /tmp/bot/t269/esplit/scripts/point.sh' | wc -l) -ge 4 ]; do sleep 10; done
( bash $E/scripts/point.sh "$@" & ); sleep 20; echo 4 > $E/g/slots
