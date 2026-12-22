#!/bin/bash
# poll.sh A B MAX: fetch every 5 min; exit when the number of task dirs with result.txt of ffm_ab2 (A) or if_ab (B)
# on origin/claude/cluster changes, ffm_ab2 is done, or after MAX minutes
A=$1; B=$2; MAX=$3; t0=$(date +%s)
cnt() { git -C /tmp/bot/repo ls-tree -r --name-only origin/claude/cluster results/$1 | grep -c '/[0-9]*/result.txt$'; }
while :; do
  git -C /tmp/bot/repo fetch -q origin 2>/dev/null
  a=$(cnt ffm_ab2); b=$(cnt if_ab)
  st=$(git -C /tmp/bot/repo show origin/claude/cluster:results/ffm_ab2/status.txt | sed -n 3p)
  echo "$(date -u +%H:%M) ffm_ab2 $a results ($st) if_ab $b results"
  if [ "$a" != "$A" ] || [ "$b" != "$B" ] || echo "$st" | grep -q done; then exit 0; fi
  [ $(( $(date +%s) - t0 )) -ge $((MAX*60)) ] && exit 0
  sleep 240
done
