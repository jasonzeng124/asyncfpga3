#!/bin/bash
# poll: fetch every 5 min; exit when ffm_ab2's or if_ab's finished count differs from the args, or after $3 minutes
A=$1; B=$2; MAX=$3; t0=$(date +%s)
while :; do
  git -C /tmp/bot/repo fetch -q origin 2>/dev/null
  a=$(git -C /tmp/bot/repo show origin/claude/cluster:results/ffm_ab2/status.txt | sed -n 3p | grep -o '[0-9]* of' | cut -d' ' -f1)
  b=$(git -C /tmp/bot/repo show origin/claude/cluster:results/if_ab/status.txt | sed -n 3p | grep -o '[0-9]* of' | cut -d' ' -f1)
  st=$(git -C /tmp/bot/repo show origin/claude/cluster:results/ffm_ab2/status.txt | sed -n 3p)
  echo "$(date -u +%H:%M) ffm_ab2 $a ($st) if_ab $b"
  if [ "${a:-$A}" != "$A" ] || [ "${b:-$B}" != "$B" ] || echo "$st" | grep -q done; then exit 0; fi
  [ $(( $(date +%s) - t0 )) -ge $((MAX*60)) ] && exit 0
  sleep 300
done
