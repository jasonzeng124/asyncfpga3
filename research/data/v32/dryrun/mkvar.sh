#!/bin/bash
# mkvar.sh NAME BASE "ADOPTED" "MKOPTS" [PATCH...] -- a variant worktree of the dry-run clone: BASE + PATCHes (committed as a
# stand-in), + research/data/v32 and assemble_v32.sh from the retime worktree, mk_v32.py run there with ADOPTED / MKOPTS
# (committed), then the v31 stubs (uncommitted).
set -u
C=/tmp/bot/tmp/retime/dr/clone; RW=/orcd/scratch/orcd/012/zjason/afpga/shared/helpers/retime/wt
N=$1 B=$2 A=$3 MO=$4; shift 4; V=/tmp/bot/tmp/retime/dr/$N
git -C $C worktree remove --force $V 2>/dev/null; rm -rf $V; git -C $C worktree prune
git -C $C worktree add -q --detach $V $B || exit 1
cd $V
for p in "$@"; do git apply $p || { echo "patch $p failed"; exit 1; }; done
[ $# -gt 0 ] && git add -A . && git -c user.name=retime -c user.email=retime@local commit -q -m "STAND-IN (helper retime dry runs, local only): $*"
rm -rf research/data/v32; cp -r $RW/research/data/v32 research/data/v32; rm -rf research/data/v32/dryrun/records
cp $RW/research/tools/headline38/assemble_v32.sh $RW/research/tools/headline38/assemble_full_v32.sh research/tools/headline38/
echo "$A" > research/data/v32/ADOPTED
python3 research/data/v32/mk_v32.py $MO > /tmp/bot/tmp/retime/dr/plan_$N.txt 2>&1 || { echo "mk_v32 failed"; cat /tmp/bot/tmp/retime/dr/plan_$N.txt; exit 1; }
git add -A research/data/v32 research/tools/headline38 && git -c user.name=retime -c user.email=retime@local commit -q -m "v32 prep (helper retime dry runs, local only): ADOPTED=$A $MO"
git apply /tmp/bot/tmp/retime/dr/stubs_v32.diff || exit 1
echo "$N at $(git log -1 --format=%h) ($(git log -2 --format=%s | tr '\n' '|' | cut -c1-160))"
