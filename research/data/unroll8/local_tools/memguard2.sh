#!/bin/bash
# memguard.sh -- every 15 s: if the job's RSS >= HI GB, SIGSTOP the most recently started running local task (its whole
# process tree, found by cwd under /tmp/bot/u8/tN|wt_N or /tmp/bot/dyn/NAME|wt_NAME); when RSS <= LO GB, SIGCONT the
# oldest stopped one. Pausing changes no result (only wall time). Logs to /tmp/bot/scripts/memguard.log.
HI=${HI:-57}; LO=${LO:-50}; MAXST=${MAXST:-2}
CG=/sys/fs/cgroup/memory/slurm/uid_$(id -u)/job_33458671
LOG=/tmp/bot/scripts/memguard.log; ST=/tmp/bot/scripts/memguard.stopped; touch $ST
rss(){ awk '/^total_rss /{print int($2/1073741824)}' $CG/memory.stat; }
pids_of(){ # task key -> pids whose cwd is in that task's dirs
  local k=$1
  for p in $(ps -u $(id -u) -o pid=); do c=$(readlink /proc/$p/cwd 2>/dev/null) || continue
    case $c in /tmp/bot/u8/t$k/*|/tmp/bot/u8/t$k|/tmp/bot/u8/wt_$k|/tmp/bot/u8/wt_$k/*|/tmp/bot/dyn/$k/*|/tmp/bot/dyn/wt_$k|/tmp/bot/dyn/wt_$k/*) echo $p;; esac
  done; }
while true; do
  r=$(rss)
  if [ "$r" -ge "$HI" ] && [ $(wc -l < $ST) -lt $MAXST ]; then
    # running tasks, newest first, from the two schedulers' logs (u8 key = task number, dyn key = NAME)
    k=$( { grep -h ' start ' /tmp/bot/u8/sched.log | sed -E 's/^(\S+) slot \S+: task ([0-9]+) start.*/\1 \2/';
           grep -h ' start ' /tmp/bot/dyn/sched.log | sed -E 's/^(\S+) slot \S+: (\S+) \(.*start.*/\1 \2/'; } 2>/dev/null \
         | sort -r | while read t key; do
             grep -q "^$key$" $ST && continue
             grep -qE "task $key end|: $key end" /tmp/bot/u8/sched.log /tmp/bot/dyn/sched.log 2>/dev/null && continue
             [ -n "$(pids_of $key | head -1)" ] && { echo $key; break; }
           done )
    if [ -n "$k" ]; then
      P=$(pids_of $k | tr '\n' ' '); kill -STOP $P 2>/dev/null; echo $k >> $ST
      echo "$(date -u +%FT%TZ) rss $r GB >= $HI: STOP $k ($(echo $P | wc -w) pids)" >> $LOG; sleep 165
    fi
  elif [ "$r" -le "$LO" ] && [ -s $ST ]; then
    k=$(head -1 $ST); P=$(pids_of $k | tr '\n' ' '); kill -CONT $P 2>/dev/null; sed -i 1d $ST
    echo "$(date -u +%FT%TZ) rss $r GB <= $LO: CONT $k" >> $LOG
  fi
  sleep 15
done
