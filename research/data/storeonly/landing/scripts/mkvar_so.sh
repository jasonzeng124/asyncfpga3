#!/bin/bash
# mkvar_so.sh NAME [PATCH...] -- a dry-run head in the private clone /tmp/bot/tmp/solanding/dr/clone: research ce1dacd0f9 +
# PATCHes (committed, local only: a stand-in of the landing commits), + research/data/v32 as re-made in the solanding
# worktree (ADOPTED=ifconv,storeonly; mk_v32.py + mk_v32_specs.sh e1 if_ab mt_ab so_ab), committed, then mk_v32.py and
# mk_v32_specs.sh are RE-RUN at the head (they must rewrite nothing), then helper retime's v32 dry-run stubs (uncommitted:
# suite_x4.sh / suite_one.sh / edge_task.sh record what they are handed and exit). u8_brhash_ifconv.patch is applied without
# its cache_pf.tsv hunk (research's note in research/data/v32/README.md: cache_pf.tsv was re-based at 89dc901e2d).
set -u
DR=/tmp/bot/tmp/solanding/dr; C=$DR/clone; SW=/orcd/scratch/orcd/012/zjason/afpga/shared/helpers/solanding/wt
KS=/orcd/scratch/orcd/012/zjason/afpga/shared/helpers/solanding/keep/scripts
N=$1; shift; V=$DR/$N; export TMPDIR=/tmp/bot/tmp/solanding
git -C $C worktree remove --force $V 2>/dev/null; rm -rf $V; git -C $C worktree prune
git -C $C worktree add -q --detach $V ce1dacd0f9 || exit 1
cd $V
for p in "$@"; do
  case $p in *u8_brhash_ifconv.patch) git apply --exclude=research/data/prefetch/cache_pf.tsv $p;; *) git apply $p;; esac || { echo "patch $p failed"; exit 1; }
done
[ $# -gt 0 ] && git add -A . && git -c user.name=solanding -c user.email=solanding@local commit -q -m "STAND-IN (helper solanding dry runs, local only): $(for p in "$@"; do basename $p; done | tr '\n' ' ')"
rm -rf research/data/v32; cp -r $SW/research/data/v32 research/data/v32
git add -A research/data/v32 && git -c user.name=solanding -c user.email=solanding@local commit -q -m "v32 prep (helper solanding dry runs, local only): ADOPTED=$(cat research/data/v32/ADOPTED)"
python3 research/data/v32/mk_v32.py > $DR/plan_$N.txt 2>&1 || { echo "mk_v32 failed"; cat $DR/plan_$N.txt; }
V32_NOFETCH=1 bash research/data/v32/mk_v32_specs.sh e1 $(cut -f1 research/data/v32/reuse_counts.tsv | grep -v '^#' | sort -u) > $DR/specs_$N.txt 2>&1 || echo "mk_v32_specs failed"
echo "re-made at the head: $(git status --short research/data/v32 | grep -v 'specs/log_e1.txt' | wc -l) file(s) differ from the committed v32 (specs/log_e1.txt ignored: it holds mk_board_specs' run log)"
git checkout -q -- research/data/v32
git apply $KS/stubs_v32.diff || { echo "stubs do not apply"; exit 1; }
echo "$N at $(git log -1 --format=%h) ($(git log -3 --format=%s | tr '\n' '|' | cut -c1-200))"
