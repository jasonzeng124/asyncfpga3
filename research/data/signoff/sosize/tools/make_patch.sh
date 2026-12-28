#!/usr/bin/env bash
# make_patch.sh WT BASE OUT -- the patch (tracked changes + new test files) of worktree WT against BASE, checked to apply
# on BASE's tree with a scratch index (no checkout)
set -euo pipefail
W=$1 B=$2 O=$3
cd "$W"
git add -N research/data/signoff/sosize/tests/*
git diff "$B" -- research/tools research/data/signoff/sosize > "$O"
IX=/tmp/bot/tmp/ss/ix.$$; GIT_INDEX_FILE=$IX git read-tree "$B"
GIT_INDEX_FILE=$IX git apply --cached --check "$O" && echo "apply-check OK at $(git rev-parse --short=10 $B)"; rm -f $IX
grep '^+++ ' "$O"; md5sum "$O"
