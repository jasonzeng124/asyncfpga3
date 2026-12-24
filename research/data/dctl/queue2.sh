#!/bin/bash
# queue2.sh LISTFILE -- runs this helper's routes, one line each, at most 3 of route.sh / route_ship.sh at a time (the
# helper's 3-core budget; counts the ones already running). Lines: "eq ARM SEED TAG SIZES" (route.sh, equal lines) or
# "ship ARM SEEDIDX [SHIP_HW]" (route_ship.sh, as shipped). Stops starting new ones after STOP_UTC (default 04:30).
# A line is taken once (queue.done records it).
WD=$SHARED/helpers/dctl; L=$1; DONE=$WD/queue.done; touch $DONE
STOP=${STOP_UTC:-0430}
while read -r kind arm seed x y; do
  [ -n "$kind" ] || continue
  case $kind in eq) key="$arm $seed $x";; ship) key="ship $arm $seed";; *) continue;; esac
  grep -qxF "$key" $DONE && continue
  while [ "$(ps -eo args | grep -c '[d]ctl/keep/route')" -ge 3 ]; do sleep 20; done
  [ "$(date -u +%H%M)" \> "$STOP" ] && [ "$(date -u +%H%M)" \< "1200" ] && { echo "$(date -u +%T) stop time: not starting $key"; break; }
  echo "$key" >> $DONE
  echo "$(date -u +%T) start $key"
  if [ $kind = eq ]; then
    nohup $WD/keep/route.sh $arm $seed $x $y > $WD/routes_q_${arm}_${x}_$seed.out 2>&1 &
  else
    SHIP_HW=$x nohup $WD/keep/route_ship.sh $arm $seed > $WD/routes_ship_${arm}_$seed.out 2>&1 &
  fi
  sleep 5
done < $L
wait
echo "$(date -u +%T) queue done"
