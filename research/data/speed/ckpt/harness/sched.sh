#!/bin/bash
# sched.sh -- the m1 kill schedule for m2: start 1 killed at +420 s, start 2 at +330 s, start 3 at +540 s, start 4 runs to the end
M=/tmp/bot/tmp/ck/m2
cd $M && setsid taskset -c 22-23 nohup ./go.sh 1 > go1.log 2>&1 < /dev/null &
for n in 1 2 3; do
  off=$(case $n in 1) echo 420;; 2) echo 330;; 3) echo 540;; esac)
  until grep -q "^start $n " $M/starts.log 2>/dev/null; do sleep 2; done
  t0=$(awk -v n=$n '$1 == "start" && $2 == n {print $4}' $M/starts.log)
  until [ $(date +%s) -ge $((t0 + off)) ]; do sleep 1; done
  bash $M/kill.sh $n > $M/sched_kill$n.out 2>&1
done
echo "sched done $(date -u +%FT%TZ)" >> $M/starts.log
