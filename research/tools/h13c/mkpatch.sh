#!/bin/bash
# mkpatch.sh STAGE_DIR -- keep/h13c_repo.patch: research/tools/h13c/ (the tools) + research/data/h13c/ (the farm drafts'
# inputs from mkroutes.py, and the results tables), checked with git apply --check on origin/claude/research's head
H=/tmp/bot/tmp/h13c; K=/orcd/scratch/orcd/012/zjason/afpga/shared/helpers/h13c/keep; ST=$1
P=$H/patchrepo; rm -rf $P; mkdir -p $P && cd $P && git init -q || exit 1
mkdir -p research/tools/h13c research/data/h13c/results
cp $H/bin/floor.py $H/bin/agg.py $H/bin/reading.py $H/bin/mdtable.py $H/bin/collect.py research/tools/h13c/
cp -r $ST/research/data/h13c/. research/data/h13c/
cp $H/table_all.tsv research/data/h13c/results/floor_table.tsv; cp $H/routes_all_out.tsv research/data/h13c/results/floor_routes.tsv
cp $H/loops_all.tsv research/data/h13c/results/floor_loops.tsv; cp $H/reading.txt research/data/h13c/results/reading.txt
git add -A && git diff --cached --binary > $K/h13c_repo.patch
HEAD=$(git -C /tmp/bot/tmp/wt_h13c rev-parse --short=11 origin/claude/research)
# new files only: they must not exist at the head; the patch must apply to an empty tree
n=$(git -C /tmp/bot/tmp/wt_h13c ls-tree -r --name-only origin/claude/research -- research/tools/h13c research/data/h13c | wc -l)
# git apply --cached --check against origin/claude/research's tree in a throwaway index (no working tree, no ref touched)
IX=$H/patch_index; rm -f $IX
( cd /tmp/bot/tmp/wt_h13c && GIT_INDEX_FILE=$IX git read-tree origin/claude/research && \
  GIT_INDEX_FILE=$IX git apply --cached --check $K/h13c_repo.patch ) && echo "git apply --check OK at origin/claude/research $HEAD (its paths: $n)"
rm -f $IX
echo "files $(grep -c '^diff --git' $K/h13c_repo.patch), $(du -h $K/h13c_repo.patch | cut -f1), md5 $(md5sum < $K/h13c_repo.patch | cut -c1-32), on $HEAD"
rm -rf $P
