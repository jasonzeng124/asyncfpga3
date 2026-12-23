#!/usr/bin/env bash
# keeper.sh -- keeps 3 queue workers (taskset 47,52,53) alive until /tmp/bot/tmp/sof/bq.txt.stop exists
S=/tmp/bot/tmp/sof; i=10
while [ ! -f $S/bq.txt.stop ]; do
  n=$(ps -eo args | grep -c "^bash /tmp/bot/tmp/sof/tools/queue.sh")
  while [ "$n" -lt 3 ]; do i=$((i+1)); nohup taskset -c 47,52,53 $S/tools/queue.sh $S/bq.txt $S/bq_w$i.log > /dev/null 2>&1 &
    echo "$(date -u +%FT%TZ) keeper started worker $i" >> $S/watch.log; n=$((n+1)); sleep 1; done
  sleep 60
done
