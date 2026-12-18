#!/bin/bash
# restart.sh -- the unroll8 local queue and its helpers after a requeue (fresh /tmp), from what is committed, in one command.
# Skips every queue line whose result already survives: $SH/task$T.result with a status line (job_u8r.sh), $SH/edge_N or
# $SH/dyn_NAME result.txt, or a committed research/data/unroll8/dyn_local/NAME/result.txt. u8 tasks resume from
# $SH/state/tT (job_u8r.sh). Helpers: sched.sh (memory reservation, BUDGET 56), egate.sh, memguard4.sh, oomlog.sh.
set -u
R=/tmp/bot/repo; L=$R/research/data/unroll8/local_tools; D=/tmp/bot/sched; SH=$SHARED/local_parts/u8_v30
J=${SLURM_JOB_ID:-$(basename "$(ls -d /sys/fs/cgroup/memory/slurm/uid_$(id -u)/job_* | head -1)" | sed s/job_//)}
echo 4 > /tmp/eventgraph_compile.slots
mkdir -p $D /tmp/bot/scripts /tmp/bot/u8 /tmp/bot/u8b /tmp/bot/dyn /tmp/bot/edge
for f in sched.sh job_u8r.sh job_u8b.sh job_dyn.sh job_edge.sh; do cp $L/$f $D/; done
for f in egate.sh memguard4.sh oomlog.sh; do sed "s/job_33458671/job_$J/g" $L/$f > /tmp/bot/scripts/$f; done
chmod +x $D/*.sh /tmp/bot/scripts/*.sh
done_line() { set -- $(echo "$1" | awk -F'|' '{print $1}')
  case $1 in
    u8)   grep -q 'status=' $SH/task$2.result 2>/dev/null && ! grep -q 'NO-RESULT' <(tail -1 $SH/task$2.result);;
    u8b)  grep -q 'status=' $SHARED/local_parts/u8b_v30/task$2.result 2>/dev/null && ! grep -q 'NO-RESULT' <(tail -1 $SHARED/local_parts/u8b_v30/task$2.result);;
    edge) grep -q 'status=' $SH/edge_$2/result.txt 2>/dev/null;;
    dyn)  grep -q 'status=' $SH/dyn_$4/result.txt 2>/dev/null || grep -q 'status=' $R/research/data/unroll8/dyn_local/$4/result.txt 2>/dev/null;;
  esac; }
if [ ! -s $D/queue ]; then
  while IFS= read -r l; do [ -n "$l" ] || continue; if done_line "$l"; then echo "skip (result kept): $l"; else echo "$l" >> $D/queue; fi; done < $L/queue.txt
fi
start() { local n=$1; shift; if [ -f /tmp/bot/scripts/$n.pid ] && kill -0 $(cat /tmp/bot/scripts/$n.pid) 2>/dev/null; then echo "$n already running"; return; fi
  setsid "$@" > /tmp/bot/scripts/$n.out 2>&1 < /dev/null & echo $! > /tmp/bot/scripts/$n.pid; echo "started $n pid $!"; }
start egate /tmp/bot/scripts/egate.sh
start memguard /tmp/bot/scripts/memguard4.sh
start oomlog /tmp/bot/scripts/oomlog.sh
cd $R && start sched env BUDGET=${BUDGET:-56} $D/sched.sh
echo "queue: $(wc -l < $D/queue) lines"
