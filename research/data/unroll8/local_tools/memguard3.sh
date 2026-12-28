#!/bin/bash
# memguard3.sh -- every 10 s: if the job's total RSS >= HI GB, SIGSTOP the newest running job of /tmp/bot/sched/running
# (its whole process group: sched.sh starts each job with setsid); at <= LO GB, SIGCONT the oldest stopped one. Pausing
# changes no result. At most MAXST stopped. Log /tmp/bot/scripts/memguard.log
HI=${HI:-58}; LO=${LO:-50}; MAXST=${MAXST:-2}
CG=/sys/fs/cgroup/memory/slurm/uid_$(id -u)/job_33458671
LOG=/tmp/bot/scripts/memguard.log; ST=/tmp/bot/scripts/memguard.stopped; touch $ST
rss(){ awk '/^total_rss /{print int($2/1073741824)}' $CG/memory.stat; }
while true; do
  r=$(rss)
  if [ "$r" -ge "$HI" ] && [ $(wc -l < $ST) -lt $MAXST ]; then
    k=$(tac /tmp/bot/sched/running | while read pid gb cs name; do grep -q "^$pid " $ST || { kill -0 $pid 2>/dev/null && { echo "$pid $name"; break; }; }; done)
    if [ -n "$k" ]; then set -- $k; kill -STOP -- -$1 2>/dev/null; echo "$k" >> $ST; echo "$(date -u +%FT%TZ) rss $r GB >= $HI: STOP $2 (pgid $1)" >> $LOG; sleep 120; fi
  elif [ "$r" -le "$LO" ] && [ -s $ST ]; then
    set -- $(head -1 $ST); kill -CONT -- -$1 2>/dev/null; sed -i 1d $ST; echo "$(date -u +%FT%TZ) rss $r GB <= $LO: CONT $2 (pgid $1)" >> $LOG
  fi
  sleep 10
done
