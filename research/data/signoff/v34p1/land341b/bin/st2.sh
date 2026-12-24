#!/bin/bash
# st2.sh TAG (land341b re-made 12-23 after the requeue: st.sh on CPUs ST_CPUS, default 16,18 = two cores) REQFILE TASK [PATCH...] -- land341b start-test (after dyntool's keep/t3/st.sh): a FULL fresh worktree at
# origin/claude/research's head, PATCHes applied with git apply (the landing simulated), REQFILE copied into
# research/cluster/requests/ (if not already the tree's), build/frontend from cloud/fixtures/frontend (as the farm), TASK / OUT /
# RUNS / JOBS=2, short TMPDIR, taskset ST_CPUS, /usr/bin/time -v. The worktree is removed at the end (KEEP_WT=1 keeps it).
set -uo pipefail
TAG=$1; RQ=$(readlink -f $2); T=$3; shift 3
B=/tmp/bot/tmp/l341b/st/$TAG
[ -e $B ] && { echo "$B exists"; exit 1; }
WT=/tmp/bot/tmp/l341b/st/wt_$TAG; mkdir -p $B/out $B/runs
git -C /tmp/bot/repo worktree add -q --detach $WT origin/claude/research || exit 1
HEADC=$(git -C $WT rev-parse HEAD)
cd $WT
for p in "$@"; do git apply --whitespace=nowarn "$p" || { echo "patch $p does not apply"; exit 1; }; echo "applied $p md5 $(md5sum < $p | cut -c1-12)" >> $B/patches_pre.txt; done
[ -f research/cluster/requests/$(basename $RQ) ] && cmp -s $RQ research/cluster/requests/$(basename $RQ) || cp $RQ research/cluster/requests/
mkdir -p build && cp -r cloud/fixtures/frontend build/frontend
TD=/tmp/bot/tmp/s_$TAG; rm -rf $TD; mkdir -p $TD
echo "start_test $(date -u +%FT%TZ) head $HEADC req $(basename $RQ) md5 $(md5sum < $RQ | cut -c1-12) task $T cpus ${ST_CPUS:-16,18} tmpdir $TD (${#TD} chars) KEEP_BUILD=${KEEP_BUILD:-0}" > $B/st.txt
git status --short >> $B/st.txt
TASK=$T OUT=$B/out RUNS=$B/runs JOBS=2 TMPDIR=$TD taskset -c ${ST_CPUS:-16,18} /usr/bin/time -v -o $B/time.txt bash research/cluster/requests/$(basename $RQ) > $B/stdout.txt 2> $B/stderr.txt
echo "rc=$? end $(date -u +%FT%TZ)" >> $B/st.txt
grep -E "Elapsed|Maximum resident" $B/time.txt >> $B/st.txt
cp $B/out/patches.txt $B/patches.txt 2>/dev/null
cat $B/st.txt; cat $B/out/result.txt
cd /tmp/bot/tmp
[ "${KEEP_WT:-0}" = 1 ] || { rm -rf $WT $TD; git -C /tmp/bot/repo worktree prune; }
