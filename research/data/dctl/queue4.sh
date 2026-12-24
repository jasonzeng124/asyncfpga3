#!/bin/bash
# queue4.sh LISTFILE -- queue2.sh with weights: route.sh = 1 core, route_ship.sh = 2; a ship line with SHIP_HW (no build,
# meas + gates only) runs as keep/route_shipm.sh (a symlink to route_ship.sh) = 1; (the in-place sizer runs its two
# rule bands at once); at most 3 in total (the helper's budget). Lines "eq ARM SEED TAG SIZES" / "ship ARM SEEDIDX [SHIP_HW]".
# Stops starting new ones after STOP_UTC (default 04:30). A line is taken once (queue.done records it).
WD=$SHARED/helpers/dctl; L=$1; DONE=$WD/queue.done; touch $DONE
STOP=${STOP_UTC:-0430}
load() { echo $(( $(ps -eo args | grep -c "[d]ctl/keep/route\.sh") + 2 * $(ps -eo args | grep -c "[d]ctl/keep/route_ship\.sh") + $(ps -eo args | grep -c "[d]ctl/keep/route_shipm\.sh") )); }
while read -r kind arm seed x y; do
  [ -n "$kind" ] || continue
  case $kind in eq) key="$arm $seed $x"; w=1;; ship) key="ship $arm $seed"; w=2; [ -n "$x" ] && w=1;; *) continue;; esac
  grep -qxF "$key" $DONE && continue
  while [ $(( $(load) + w )) -gt 3 ]; do sleep 20; done
  [ "$(date -u +%H%M)" \> "$STOP" ] && [ "$(date -u +%H%M)" \< "1200" ] && { echo "$(date -u +%T) stop time: not starting $key"; break; }
  echo "$key" >> $DONE
  echo "$(date -u +%T) start $key (load before $(load))"
  if [ $kind = eq ]; then
    nohup $WD/keep/route.sh $arm $seed $x $y > $WD/routes_q_${arm}_${x}_$seed.out 2>&1 &
  else
    s=route_ship.sh; [ -n "$x" ] && s=route_shipm.sh
    SHIP_HW=$x nohup $WD/keep/$s $arm $seed > $WD/routes_ship_${arm}_$seed.out 2>&1 &
  fi
  sleep 5
done < $L
wait
echo "$(date -u +%T) queue done"
