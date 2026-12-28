#!/bin/bash
# memguard4.sh -- memguard3.sh by SESSION, not process group: every 10 s, if the job's total RSS >= HI GB, SIGSTOP every
# process of the newest running job's session (sched.sh starts each job with setsid, so its pid is the session id; the job
# body runs under `timeout`, which makes a process group of its own, so memguard3's kill -- -PGID paused only the wrapper);
# at <= LO GB, SIGCONT the oldest stopped one. Pausing changes no result. At most MAXST stopped. Log /tmp/bot/scripts/memguard.log
HI=${HI:-58}; LO=${LO:-50}; MAXST=${MAXST:-2}
CG=$(ls -d /sys/fs/cgroup/memory/slurm/uid_$(id -u)/job_* | head -1)
LOG=/tmp/bot/scripts/memguard.log; ST=/tmp/bot/scripts/memguard.stopped; touch $ST
rss(){ awk '/^total_rss /{print int($2/1073741824)}' $CG/memory.stat; }
sig(){ local p; for p in $(ps -eo pid=,sid= | awk -v s=$2 '$2==s{print $1}'); do kill -$1 $p 2>/dev/null; done; }
while true; do
  r=$(rss)
  if [ "$r" -ge "$HI" ] && [ $(wc -l < $ST) -lt $MAXST ]; then
    k=$(tac /tmp/bot/sched/running | while read pid gb cs name; do grep -q "^$pid " $ST || { kill -0 $pid 2>/dev/null && { echo "$pid $name"; break; }; }; done)
    if [ -n "$k" ]; then set -- $k; sig STOP $1; echo "$k" >> $ST; echo "$(date -u +%FT%TZ) rss $r GB >= $HI: STOP $2 (sid $1)" >> $LOG; sleep 120; fi
  elif [ "$r" -le "$LO" ] && [ -s $ST ]; then
    set -- $(head -1 $ST); sig CONT $1; sed -i 1d $ST; echo "$(date -u +%FT%TZ) rss $r GB <= $LO: CONT $2 (sid $1)" >> $LOG
  fi
  sleep 10
done
