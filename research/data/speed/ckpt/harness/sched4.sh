#!/bin/bash
# sched4.sh -- an extra stop for m2, chosen to land INSIDE the simulator: once start 4 is running and the saved state
# holds 2 checkpoints written by start 4's runs (mtime after start 4 began), kill start 4 (kill.sh 4 launches start 5)
M=/tmp/bot/tmp/ck/m2; ST=$SHARED/local_parts/val_dyn/dynstate/ck2_prime_s2_x2_g0f0c8cdc
until grep -q '^start 4 ' $M/starts.log 2>/dev/null; do sleep 2; done
t0=$(awk '$1 == "start" && $2 == 4 {print $4}' $M/starts.log)
while :; do
  n=0; for f in $ST/sweep/*.ckpt; do [ -e "$f" ] && [ $(stat -c %Y "$f") -gt $t0 ] && n=$((n + 1)); done
  [ $n -ge 2 ] && break
  grep -q '^end 4 ' $M/starts.log && { echo "start 4 ended before 2 saved checkpoints" >> $M/starts.log; exit 0; }
  sleep 1
done
bash $M/kill.sh 4 > $M/sched_kill4.out 2>&1
echo "sched4 done $(date -u +%FT%TZ)" >> $M/starts.log
