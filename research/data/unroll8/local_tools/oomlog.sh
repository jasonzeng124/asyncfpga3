#!/bin/bash
# oomlog.sh -- logs every OOM kill in this job (the counter that moves is step_batch/task_0's, not the job's) with the
# local tasks running at that moment (by cwd of python3 / vvp / nextpnr processes).
F=/sys/fs/cgroup/memory/slurm/uid_$(id -u)/job_33458671/step_batch/task_0/memory.oom_control
c0=$(awk '/^oom_kill /{print $2}' $F)
echo "$(date -u +%FT%TZ) start oom_kill=$c0" >> /tmp/bot/scripts/oom.log
while true; do
  c=$(awk '/^oom_kill /{print $2}' $F)
  if [ "$c" != "$c0" ]; then
    ts=$(for p in $(ps -u $(id -u) -o pid=); do readlink /proc/$p/cwd 2>/dev/null; done | grep -oE '/tmp/bot/(u8/t[0-9]+|dyn/[a-z0-9_]+)' | sort -u | tr '\n' ' ')
    echo "$(date -u +%FT%TZ) oom_kill $c0 -> $c; running: $ts" >> /tmp/bot/scripts/oom.log; c0=$c
  fi
  sleep 5
done
