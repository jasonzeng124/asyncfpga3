#!/bin/bash
# mkpatch3.sh -- the deliverable patches on the LANDED tree (switch landed; HEAD 0d4af59b0d):
#   keep/rcache.patch          = dev worktree /tmp/bot/tmp/rcache/wt3 (HEAD + the cache) against HEAD
#   keep/rcache_on_kwin.patch  = the same cut on HEAD + helper kwin's keep/kwin.patch (the order owner/coordinator gave:
#                                kwin lands first); the one overlap that conflicts (edge_task.sh's res()) resolved by
#                                keeping the landed res() and adding the cache's addbin / rcache= to it, as in wt3
set -euo pipefail
WD=$SHARED/helpers/rcache; W3=/tmp/bot/tmp/rcache/wt3; KP=$SHARED/helpers/kwin/keep/kwin.patch
cd "$W3"; B=$(git rev-parse HEAD)
git add -A research/tools/rcache research/data/rcache
git diff --full-index --binary HEAD -- . ':!build' > "$WD/keep/rcache.patch"
echo "rcache.patch on $(git rev-parse --short=10 HEAD): $(git diff --stat HEAD -- . ':!build' | tail -1); md5 $(md5sum < "$WD/keep/rcache.patch" | cut -c1-8)"
P=/tmp/bot/tmp/rcache/wtk; rm -rf "$P"; git -C /tmp/bot/repo worktree prune
git -C /tmp/bot/repo worktree add -q --detach "$P" "$B"; cd "$P"
git apply --index "$KP"; TK=$(git write-tree)
git apply --3way "$WD/keep/rcache.patch" > /dev/null 2>&1 || true
U=$(git diff --name-only --diff-filter=U)
for f in $U; do
  [ "$f" = research/tools/ouredge/edge_task.sh ] || { echo "on kwin: unexpected conflict in $f"; exit 1; }
  python3 - "$f" <<'PY'
import sys
p = sys.argv[1]; s = open(p).read()
a = s.index('<<<<<<< ours\n'); m = s.index('=======\n', a); b = s.index('>>>>>>> theirs\n', m) + len('>>>>>>> theirs\n')
ours = s[a + len('<<<<<<< ours\n'):m]
head = 'res() { echo "status=$1 kernel=$K seed=$S ${2:-} nextpnr=$NP '
assert ours.startswith(head) and 'simagg.sh' in ours, 'res() is not the landed one: resolve by hand'
new = ('RC=$R/research/tools/rcache/rcache.py; RCN=""; RCS=none\nres() {\n'
       '  # the compiled simulators this task made go into the route\'s cache entry (when the route has one) before they are deleted\n'
       '  [ -n "$RCN" ] && [ -d "$O/gensim_cache" ] && python3 "$RC" addbin "$RCN" "$O/gensim_cache" >> "$O/rcache_bin.txt" 2>&1\n'
       '  echo "status=$1 kernel=$K seed=$S ${2:-} nextpnr=$NP rcache=$RCS ' + ours[len(head):].split('\n')[0][len(''):].lstrip()
       + '\n' + '\n'.join(ours.split('\n')[1:]))
open(p, 'w').write(s[:a] + new + s[b:])
PY
  grep -q '^<<<<<<< \|^>>>>>>> ' "$f" && { echo "on kwin: markers left in $f"; exit 1; }
done
git add -A research/tools research/data
bash -n research/tools/ouredge/edge_task.sh research/data/speed/gen/suite/gs_task.sh research/data/speed/gen/suite/dyn/dg_task.sh research/tools/suite/board_rebuild.sh
git diff --cached --full-index --binary "$TK" -- . ':!build' > "$WD/keep/rcache_on_kwin.patch"
echo "rcache_on_kwin.patch on $(git rev-parse --short=10 HEAD) + kwin.patch $(md5sum < "$KP" | cut -c1-8): $(git diff --cached --stat "$TK" | tail -1); md5 $(md5sum < "$WD/keep/rcache_on_kwin.patch" | cut -c1-8)"
echo "conflicts resolved: ${U:-none}"
cd /tmp; rm -rf "$P"; git -C /tmp/bot/repo worktree prune
