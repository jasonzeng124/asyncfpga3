#!/bin/bash
# mkpatch.sh OUT PATH... -- a git patch of PATHs (modified and new files) against the worktree's HEAD, staged in a
# TEMPORARY index (GIT_INDEX_FILE), so the worktree's own index is untouched and nothing is committed.
O=$1; shift; WD=$SHARED/helpers/rommem; cd $WD/wt || exit 1
export GIT_INDEX_FILE=/tmp/bot/tmp/rommem/mkpatch.idx; rm -f $GIT_INDEX_FILE
git read-tree HEAD && git add -- "$@" && git diff --cached --binary HEAD -- "$@" > "$O"
rm -f $GIT_INDEX_FILE; echo "$O: $(grep -c '^diff --git' "$O") files, md5 $(md5sum < "$O" | cut -c1-8)"
