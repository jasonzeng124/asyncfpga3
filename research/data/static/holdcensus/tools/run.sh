#!/bin/bash
# hold census (coordinator ~03:00Z): each listed dynsta_a21a task by the filed body (research/cluster/requests/dynsta_a21a.sh at
# ec1908c88c, the request's own tree) in a fresh worktree per task, KEEP_BUILD=1, at most 3 at once; no new start after 04:20Z
L=/tmp/bot/tmp/sta/hc/log.txt; STOP=$(date -u -d 2026-12-23T04:20:00Z +%s)
one() { local n=$1 W=/tmp/bot/tmp/sta/hc/wt$1 O=/tmp/bot/tmp/sta/hc/out/$1
  rm -rf $W $O; git -C /tmp/bot/repo worktree prune; git -C /tmp/bot/repo worktree add -q --detach $W ec1908c88c || { echo "$(date -u +%FT%TZ) $n WORKTREE-FAILED" >> $L; return; }
  mkdir -p $O; echo "$(date -u +%FT%TZ) start $n" >> $L; local s0=$(date +%s)
  ( cd $W && KEEP_BUILD=1 TASK=$n OUT=$O TMPDIR=/tmp/bot/tmp/sta/tmp nice bash research/cluster/requests/dynsta_a21a.sh ) > $O/body.out 2>&1
  echo "$(date -u +%FT%TZ) end $n wall=$(( $(date +%s) - s0 ))s: $(cut -c1-400 $O/result.txt 2>/dev/null)" >> $L
  rm -rf $W; git -C /tmp/bot/repo worktree prune; }
for n in "$@"; do
  while [ "$(jobs -rp | wc -l)" -ge 3 ]; do sleep 5; done
  [ "$(date -u +%s)" -ge "$STOP" ] && { echo "$(date -u +%FT%TZ) STOP (04:20Z) before $n" >> $L; break; }
  one $n & sleep 3
done
wait; echo "$(date -u +%FT%TZ) ALL DONE" >> $L
