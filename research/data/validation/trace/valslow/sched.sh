#!/bin/bash
# sched.sh -- at most 2 rebuilds at once (nextpnr ~1.5 cores each): start each queued rebuild when one finishes
WD=$SHARED/helpers/valslow
Q=("x2 test_memory_10 1" "u4 fibcall 1" "x2 countnegative 1")
nrun() { ps -u $(id -u) -o args= | awk '$1=="/bin/bash" && $2 ~ /keep\/rebuild\.sh$/' | wc -l; }
for job in "${Q[@]}"; do
  until [ "$(nrun)" -lt 2 ]; do sleep 15; done
  echo "$(date -u +%FT%TZ) start $job" >> $WD/sched.log
  nohup $WD/keep/rebuild.sh $job > $WD/tmp/rb_$(echo $job | tr ' ' _).out 2>&1 &
  sleep 30
done
