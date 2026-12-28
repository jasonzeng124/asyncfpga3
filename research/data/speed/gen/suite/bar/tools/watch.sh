#!/bin/bash
# watch.sh MAXMIN: every 10 min fetch origin/claude/cluster; exit when any bar request's "finished" count or state changes,
# or after MAXMIN minutes. Prints the old / new signature.
W=$SHARED/helpers/genbar; MAX=${1:-50}; END=$(( $(date +%s) + MAX * 60 ))
sig() { cd /tmp/bot/tmp/genbar/wt && git fetch -q origin claude/cluster 2>/dev/null; for r in gensuite_x2c gensuite_x2r gendyn_a1 gendyn_a2 gendyn_v; do
  echo -n "$r:$(git show origin/claude/cluster:results/$r/status.txt 2>/dev/null | sed -n 's/^state *//p' | head -1 | cut -c1-40) "; 
  echo -n "res=$(git ls-tree --name-only origin/claude/cluster results/$r/ 2>/dev/null | while read d; do git cat-file -e origin/claude/cluster:$d/result.txt 2>/dev/null && echo x; done | wc -l); "; done; }
S0=$(sig); echo "$(date -u +%FT%TZ) start: $S0"
while [ $(date +%s) -lt $END ]; do
  sleep 600
  S1=$(sig)
  if [ "$S1" != "$S0" ]; then echo "$(date -u +%FT%TZ) CHANGED: $S1"; exit 0; fi
done
echo "$(date -u +%FT%TZ) timeout, unchanged: $S0"
