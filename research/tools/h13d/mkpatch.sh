#!/usr/bin/env bash
# mkpatch.sh -- helper h13d's tools as a patch: copies scripts/ into the worktree's research/tools/h13d/ and writes the
# git diff (new files) against the worktree's HEAD to keep/h13d_tools.patch, then checks it applies at
# origin/claude/research's head in a scratch index (git apply --check, nothing written to any tree)
W=/tmp/bot/tmp/wt_s13d; K=$SHARED/helpers/h13d/keep; T=$W/research/tools/h13d
mkdir -p $T
for f in /tmp/bot/tmp/s13d/scripts/*.sh /tmp/bot/tmp/s13d/scripts/*.py; do cp "$f" $T/; done
git -C $W add -N research/tools/h13d
git -C $W diff --binary HEAD -- research/tools/h13d > $K/h13d_tools.patch
B=$(git -C $W rev-parse HEAD); H=$(git -C $W rev-parse origin/claude/research)
echo "base $B; origin/claude/research head $H"
TMPIDX=/tmp/bot/tmp/s13d/t/idx.$$; GIT_INDEX_FILE=$TMPIDX git -C $W read-tree $H && GIT_INDEX_FILE=$TMPIDX git -C $W apply --cached --check $K/h13d_tools.patch && echo "git apply --check at $H: OK"; rm -f $TMPIDX
git -C $W reset -q -- research/tools/h13d
