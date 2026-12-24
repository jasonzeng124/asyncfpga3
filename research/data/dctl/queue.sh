#!/bin/bash
# queue.sh LISTFILE -- runs route.sh on each line ("ARM SEED TAG SIZES") of LISTFILE, at most 3 route.sh of this helper
# at a time (the helper's 3-core budget; counts the ones already running). Stops starting new ones after STOP_UTC
# (default 04:30). A line is taken once (queue.done records it).
WD=$SHARED/helpers/dctl; L=$1; DONE=$WD/queue.done; touch $DONE
STOP=${STOP_UTC:-0430}
while read -r arm seed tag sizes; do
  [ -n "$arm" ] || continue
  key="$arm $seed $tag"; grep -qxF "$key" $DONE && continue
  while [ "$(ps -eo args | grep -c '[d]ctl/keep/route.sh')" -ge 3 ]; do sleep 20; done
  [ "$(date -u +%H%M)" \> "$STOP" ] && [ "$(date -u +%H%M)" \< "1200" ] && { echo "$(date -u +%T) stop time: not starting $key"; break; }
  echo "$key" >> $DONE
  echo "$(date -u +%T) start $key"
  nohup $WD/keep/route.sh $arm $seed $tag $sizes > $WD/routes_q_${arm}_${tag}_$seed.out 2>&1 &
  sleep 5
done < $L
wait
echo "$(date -u +%T) queue done"
