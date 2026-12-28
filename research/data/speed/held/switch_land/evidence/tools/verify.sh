#!/bin/bash
# verify.sh BASE PATCH7 -- apply the 6 chain patches + PATCH7 with --index on a fresh detached worktree at BASE; print
# the whole-tree id and the research/tools tree id after each, bash -n of the changed scripts, edge38_cache_gensim check
set -uo pipefail
BASE=$1; P7=$(readlink -f "$2"); H=/tmp/bot/repo/research/data/speed/held; V=/tmp/bot/tmp/genbar/wv_$BASE
cd /tmp/bot/repo; rm -rf "$V"; git worktree prune; git worktree add -q --detach "$V" "$BASE" || exit 1
cd "$V"; echo "base $(git rev-parse HEAD) tree $(git rev-parse HEAD^{tree})"
n=0; for p in $H/switch/gensim_switch.patch $H/switch/repin/repin.patch $H/gen_vcd.patch $H/gen_annot/gen_annot.patch \
    $H/gen_annot/gen_annot_repin.patch $H/earlystop/earlystop.patch "$P7"; do
  n=$((n + 1)); git apply --index "$p" || { echo "$n: $(basename $p) DOES NOT APPLY"; exit 1; }
  T=$(git write-tree); echo "$n $(md5sum < $p | cut -c1-32) tree $T tools $(git rev-parse $T:research/tools) $(basename $p)"
done
for f in $(git diff --cached --name-only HEAD); do case $f in *.sh) bash -n "$f" || echo "bash -n FAILS: $f";; esac; done
echo "bash -n done ($(git diff --cached --name-only HEAD | grep -c '\.sh$') scripts)"
cp research/tools/dyn38/edge38.sh /tmp/bot/tmp/genbar/e38chk.sh
git apply --check research/tools/dyn38c/edge38_cache_gensim.patch && echo "edge38_cache_gensim.patch: applies" || echo "edge38_cache_gensim.patch: DOES NOT APPLY"
( git apply research/tools/dyn38c/edge38_cache_gensim.patch && sha256sum -c --quiet research/tools/dyn38c/edge38_cache_gensim.sha256 && echo "edge38_cache_gensim.sha256: OK" ) || echo "edge38_cache_gensim.sha256: FAILS"
T=$(git write-tree); git checkout -q -- research/tools/dyn38/edge38.sh 2>/dev/null
echo "pin38 at the final tree: dyn38 $(git rev-parse $(git write-tree):research/tools/dyn38)"
python3 research/tools/eventgraph/test_verdict_x.py 2>&1 | grep -E "^(Ran|OK|FAILED)" | tr "\n" " "; echo "(test_verdict_x.py in this tree)"
cd /tmp/bot/repo; git worktree remove --force "$V"; git worktree prune
