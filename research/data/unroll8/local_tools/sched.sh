#!/bin/bash
# sched.sh -- one scheduler for every local job (u8_v30 tasks, Dynamatic edges, our edges), by MEMORY RESERVATION:
# a job starts only when the sum of the reserved GB of what runs plus its own reservation is <= BUDGET; jobs start in
# queue order, except that a job reserving <= 12 GB may pass a head that does not fit, while the head has waited < 2 h.
# Cores: each job gets its own physical cores (with their hyperthread siblings) from the job's cpuset, pinned by taskset.
#   queue  /tmp/bot/sched/queue  lines "TYPE ARG... | GB CORES" (TYPE u8 T | dyn BODY T NAME | edge NAME)
#   ext    /tmp/bot/sched/ext    lines "PID GB CPULIST NAME": already-running jobs (started by the old runners) whose
#          reservation holds until PID exits
#   state  /tmp/bot/sched/running (PID GB CPULIST NAME), log /tmp/bot/sched/sched.log
BUDGET=${BUDGET:-50}
D=/tmp/bot/sched; Q=$D/queue; RUN=$D/running; LOG=$D/sched.log; touch $Q $RUN $D/ext
# cores: this node's cpuset, one entry per physical core (its hyperthread siblings added when the job is pinned)
expand(){ echo "$1" | tr ',' '\n' | while IFS=- read a b; do seq $a ${b:-$a}; done; }
CORES=(); for c in $(expand "$(awk '/^Cpus_allowed_list/{print $2}' /proc/self/status)"); do
  f=$(cut -d, -f1 /sys/devices/system/cpu/cpu$c/topology/thread_siblings_list | cut -d- -f1); [ "$f" = "$c" ] && CORES+=($c); done
sib(){ expand "$(cat /sys/devices/system/cpu/cpu$1/topology/thread_siblings_list)" | tr '\n' ',' | sed 's/,$//'; }
log(){ echo "$(date -u +%FT%TZ) $*" >> $LOG; }
headsince=0; headline=""
while true; do
  # drop finished jobs (theirs and external ones)
  for f in $RUN $D/ext; do
    : > $f.tmp; while read -r pid gb cpus name; do [ -n "$pid" ] || continue
      if kill -0 $pid 2>/dev/null; then echo "$pid $gb $cpus $name" >> $f.tmp; else log "end $name (pid $pid, $gb GB, cpus $cpus)"; fi
    done < $f; mv $f.tmp $f
  done
  used=$(cat $RUN $D/ext | awk '{s+=$2} END{print s+0}')
  busy=" $(cat $RUN $D/ext | awk '{print $3}' | tr ',' ' ' | tr '\n' ' ') "
  free=(); for c in "${CORES[@]}"; do case "$busy" in *" $c "*) ;; *) free+=($c);; esac; done
  # pick a job: the head if it fits; a later job only if it reserves <= 12 GB and the head has waited < 2 h
  pick=""; now=$(date +%s)
  mapfile -t L < <(flock $D/q.lock cat $Q | grep -v '^[[:space:]]*$')
  if [ ${#L[@]} -gt 0 ]; then
    [ "${L[0]}" != "$headline" ] && { headline=${L[0]}; headsince=$now; }
    for i in "${!L[@]}"; do line=${L[$i]}
      gb=$(echo "$line" | awk -F'|' '{print $2}' | awk '{print $1}'); nc=$(echo "$line" | awk -F'|' '{print $2}' | awk '{print $2}')
      if [ $i -gt 0 ]; then [ $(( now - headsince )) -ge 7200 ] && break; [ $gb -le 12 ] || continue; fi
      if [ $((used + gb)) -le $BUDGET ] && [ ${#free[@]} -ge $nc ]; then pick=$line; break; fi
    done
  fi
  if [ -n "$pick" ]; then
    gb=$(echo "$pick" | awk -F'|' '{print $2}' | awk '{print $1}'); nc=$(echo "$pick" | awk -F'|' '{print $2}' | awk '{print $2}')
    flock $D/q.lock bash -c "grep -vxF -- '$pick' $Q > $Q.tmp; mv $Q.tmp $Q"
    cs=""; for c in "${free[@]:0:$nc}"; do cs="$cs,$(sib $c)"; done; cs=${cs#,}
    set -- $(echo "$pick" | awk -F'|' '{print $1}')
    case $1 in
      u8)   setsid taskset -c $cs $D/job_u8r.sh $2 > /dev/null 2>&1 < /dev/null & pid=$!; name=u8_t$2;;
      u8b)  setsid taskset -c $cs $D/job_u8b.sh $2 > /dev/null 2>&1 < /dev/null & pid=$!; name=u8b_t$2;;
      dyn)  setsid taskset -c $cs $D/job_dyn.sh $2 $3 $4 > /dev/null 2>&1 < /dev/null & pid=$!; name=$4;;
      edge) setsid taskset -c $cs $D/job_edge.sh $2 > /dev/null 2>&1 < /dev/null & pid=$!; name=edge_$2;;
      *) log "bad queue line: $pick"; pid="";;
    esac
    [ -n "$pid" ] && { echo "$pid $gb $cs $name" >> $RUN; log "start $name (pid $pid, $gb GB, cpus $cs; reserved $((used + gb)) / $BUDGET)"; }
    sleep 20; continue
  fi
  sleep 30
done
