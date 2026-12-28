#!/bin/bash
# mkpatch.sh -- keep/gensim_switch.patch = git diff BASE..SW (code files only) in the worktree, then the apply checks on a
# temporary index (no checkout): repo HEAD + the four held patches in order + this patch; the same without
# gendyn_campaign (must fail: it edits gendyn_campaign's dg_task.sh); and the post-apply tree ids.
set -u
WD=/orcd/scratch/orcd/012/zjason/afpga/shared/helpers/gen_switch; W=$WD/wt; K=$WD/keep; BASE=a9cdc3fc13; SW=${SW:-HEAD}
H=/tmp/bot/repo/research/data/speed/held
cd $W
git diff --full-index --binary $BASE $SW -- research/tools research/data/speed/gen/suite > $K/gensim_switch.patch
echo "files:"; git diff --stat $BASE $SW -- research/tools research/data/speed/gen/suite | sed 's/^/  /'
RH=$(git -C /tmp/bot/repo rev-parse HEAD)
chk() {  # chk LABEL PATCH...: read-tree repo HEAD into a temp index, apply the patches in order (--cached), print result
  local lab=$1; shift; local IX=/tmp/bot/tmp/gen_switch/ix.$$; rm -f $IX
  GIT_INDEX_FILE=$IX git read-tree $RH
  for p in "$@"; do GIT_INDEX_FILE=$IX git apply --cached "$p" 2> /tmp/bot/tmp/gen_switch/apply.err || { echo "$lab: FAILS at $(basename $p): $(head -1 /tmp/bot/tmp/gen_switch/apply.err)"; rm -f $IX; return 1; }; done
  local t; t=$(GIT_INDEX_FILE=$IX git write-tree)
  echo "$lab: applies (tree $t; eventgraph $(git rev-parse $t:research/tools/eventgraph) cells/gls $(git rev-parse $t:cells/gls) dyn38 $(git rev-parse $t:research/tools/dyn38) dyn38c $(git rev-parse $t:research/tools/dyn38c); = worktree $SW's tree: $([ "$(git rev-parse $t:research/tools)" = "$(git rev-parse $SW:research/tools)" ] && [ "$(git rev-parse $t:research/data/speed/gen)" = "$(git rev-parse $SW:research/data/speed/gen)" ] && [ "$(git rev-parse $t:cells)" = "$(git rev-parse $SW:cells)" ] && echo yes || echo NO))"
  rm -f $IX
}
echo "repo HEAD $RH"
chk "HEAD + gen_s6 + gen_dyn_wide + gen_dyn_portb + gendyn_campaign + gensim_switch" $H/gen_s6.patch $H/gen_dyn_wide.patch $H/gen_dyn_portb.patch $H/gendyn_campaign.patch $K/gensim_switch.patch
chk "control: without gendyn_campaign (must fail)" $H/gen_s6.patch $H/gen_dyn_wide.patch $H/gen_dyn_portb.patch $K/gensim_switch.patch
chk "control: on HEAD alone (must fail)" $K/gensim_switch.patch
( cd $K && sha256sum gensim_switch.patch )
