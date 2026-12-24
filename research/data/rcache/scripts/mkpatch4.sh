#!/bin/bash
# mkpatch4.sh -- keep/rcache.patch = the dev worktree /tmp/bot/tmp/rcache/wt4 (HEAD 63b6bca298, kwin and boardtool landed,
# + the cache) against its HEAD; checks it applies to a fresh worktree of that commit and, with --3way, to the repo's
# current HEAD (conflicts resolved by scripts/resolve_edge.py for edge_task.sh; any other conflict is reported).
set -uo pipefail
WD=$SHARED/helpers/rcache; W4=/tmp/bot/tmp/rcache/wt4; cd "$W4" || exit 1; B=$(git rev-parse HEAD)
git add -A research/tools/rcache research/data/rcache
git diff --full-index --binary HEAD -- . ':!build' > "$WD/keep/rcache.patch"
echo "rcache.patch on $(git rev-parse --short=10 HEAD): $(git diff --stat HEAD -- . ':!build' | tail -1); md5 $(md5sum < "$WD/keep/rcache.patch" | cut -c1-8)"
P=/tmp/bot/tmp/rcache/wtchk; rm -rf "$P"; git -C /tmp/bot/repo worktree prune
git -C /tmp/bot/repo worktree add -q --detach "$P" "$B" && (cd "$P" && git apply --check "$WD/keep/rcache.patch") && echo "applies cleanly at $(git -C "$P" rev-parse --short=10 HEAD)"
rm -rf "$P"; git -C /tmp/bot/repo worktree prune
H=$(git -C /tmp/bot/repo rev-parse HEAD)
if [ "$H" != "$B" ]; then
  git -C /tmp/bot/repo worktree add -q --detach "$P" "$H"; cd "$P"
  if git apply --check "$WD/keep/rcache.patch" 2> /dev/null; then echo "applies cleanly at the current HEAD $(git rev-parse --short=10 HEAD) too"
  else git apply --3way "$WD/keep/rcache.patch" > /dev/null 2>&1; echo "current HEAD $(git rev-parse --short=10 HEAD): --3way conflicts in: $(git diff --name-only --diff-filter=U | tr '\n' ' ')"; fi
  cd /tmp; rm -rf "$P"; git -C /tmp/bot/repo worktree prune
fi
