#!/bin/bash
# reruns of single (row:arm) pairs for the a18 A/B; same environment as lane.sh
export TMPDIR=/tmp/bot/tmp/sta/tmp KEEP_BUILD=0 TC=$SHARED/research_tc/npnr_a18 NP_WANT=8eb763d9512916cd
W=/tmp/bot/tmp/sta/wt/research/tools/static/dynsta_task.sh; L=/tmp/bot/tmp/sta/ab/log.txt
for p in "$@"; do
  n=${p%%:*}; arm=${p##*:}
  [ -f /tmp/bot/tmp/sta/ab/STOP ] && { echo "$(date -u +%FT%TZ) STOP before $n $arm" >> $L; exit 0; }
  O=/tmp/bot/tmp/sta/ab/r${n}_$arm; rm -rf $O; echo "$(date -u +%FT%TZ) start $n $arm (rerun)" >> $L
  if [ $arm = a18off ]; then NEXTPNR_ROUTER_CRITW=0 NEXTPNR_ASYNC_PREDICT=0 nice $W $n $O; else nice $W $n $O; fi
  echo "$(date -u +%FT%TZ) end $n $arm: $(cat $O/result.txt)" >> $L
done
