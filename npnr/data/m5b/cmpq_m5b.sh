#!/usr/bin/env bash
# cmpq_m5b.sh BIN JOBFILE... -- check 1's comparisons as the references finish: every job whose "ID done:" line is in
# runs/m5b/ref/ref.log gets cmp_m5b.sh compat (runs/m5b/rc) and flow (runs/m5b/fl), in the order they finish; exits when
# every job of the files is compared.  One core.  Log: runs/m5b/cmpq.log
set -u
# PAUSE_PGID: a process group of mine (a reference worker) stopped (SIGSTOP) while each comparison runs and continued
# after, so the two share one core (the desktop's 3-core budget); continued on any exit of this script.
BIN=$1; shift; D=$HOME/dev2/proj/afpga-npnr; L=$D/runs/m5b/cmpq.log
P=${PAUSE_PGID:-}
trap '[ -n "$P" ] && kill -CONT -- -$P 2>/dev/null' EXIT
trap 'exit 1' INT TERM
ids=$(cat "$@" | awk 'NF {print $1}')
while :; do
  left=0
  for id in $ids; do
    if ! grep -q " $id done:" $D/runs/m5b/ref/ref.log; then left=1; continue; fi
    for m in compat flow; do
      o=rc; [ $m = flow ] && o=fl
      [ -f $D/runs/m5b/$o/$id/cmp.txt ] && continue
      [ -n "$P" ] && kill -STOP -- -$P 2>/dev/null
      echo "$(date -u +%FT%TZ) $($D/scratch/m5b/cmp_m5b.sh "$BIN" $o $m $id < /dev/null 2>&1 | tail -1)" >> $L
      [ -n "$P" ] && kill -CONT -- -$P 2>/dev/null
    done
  done
  [ $left = 0 ] && break
  sleep 60
done
echo "$(date -u +%FT%TZ) queue done" >> $L
