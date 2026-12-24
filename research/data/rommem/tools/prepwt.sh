#!/bin/bash
# prepwt.sh LANE -- lane2.sh checks out the repo's HEAD in $RUNS/wt/LANE ("git checkout --detach HEAD" when it exists);
# a checkout of the SAME commit keeps local changes, so the lane is pre-created here at the rommem worktree's HEAD with
# the uncommitted rommem files copied in (no commit anywhere). Prints the md5 of the lane's bdc diff vs the worktree's.
L=$1; WD=$SHARED/helpers/rommem; R=$WD/wt; T=$WD/runs/wt/$L
cd $R || exit 1
if [ ! -d "$T" ]; then git -C $R worktree add -q --detach "$T" HEAD || exit 1; fi
[ "$(git -C $T rev-parse HEAD)" = "$(git -C $R rev-parse HEAD)" ] || { echo "lane HEAD differs"; exit 1; }
git -C $R ls-files -m -o --exclude-standard | grep -v '^dynamatic$' | while read -r f; do mkdir -p "$T/$(dirname "$f")"; cp -p "$f" "$T/$f"; done
a=$(git -C $R diff HEAD -- bdc | md5sum | cut -c1-8); b=$(git -C $T diff HEAD -- bdc | md5sum | cut -c1-8)
echo "lane $L at $(git -C $T rev-parse --short HEAD): bdc diff md5 $b (worktree $a)"; [ "$a" = "$b" ]
