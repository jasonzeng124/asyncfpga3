#!/usr/bin/env bash
# farmstate.sh -- requests on claude/research (local ref) and their state on origin/claude/cluster (local ref, no fetch):
# every request not "done" / "rejected", with its commit and whether its request file exports AUTO_CKPT.
cd /tmp/bot/tmp/wt_l34h
echo "origin/claude/cluster $(git log -1 --format='%h %cI' origin/claude/cluster); claude/research $(git log -1 --format='%h %cI' claude/research)"
R=$(git ls-tree --name-only origin/claude/cluster:results)
for f in $(git ls-tree --name-only claude/research:research/cluster/requests | grep '\.sh$'); do n=${f%.sh}
  if echo "$R" | grep -qx "$n"; then s=$(git show origin/claude/cluster:results/$n/status.txt 2>/dev/null)
    st=$(echo "$s" | sed -n 's/^state *//p'); c=$(echo "$s" | sed -n 's/^commit *//p' | cut -c1-10)
  else st="NO RESULTS DIR (waiting or not yet picked up)"; c=-; fi
  case "$st" in done*|rejected*|withdrawn*) continue;; esac
  ck=$(git show claude/research:research/cluster/requests/$f | grep -c 'AUTO_CKPT=1')
  inc=$(git show claude/research:research/cluster/requests/$f | grep -oE '[a-z_0-9]+\.sh' | grep -v "^$f$" | sort -u | head -4 | tr '\n' ' ')
  echo "$n | $st | $c | AUTO_CKPT lines: $ck | calls: $inc"
done
