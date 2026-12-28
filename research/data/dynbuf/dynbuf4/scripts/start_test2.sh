#!/bin/bash
# start_test.sh REQFILE TASK FILES_DIR -- helper dynbuf3's start_test.sh with dynbuf4's paths: a FULL fresh worktree at
# origin/claude/research's head + the request's new files from FILES_DIR (repo-relative tree), build/frontend from
# cloud/fixtures/frontend (as the farm), TASK / OUT / RUNS / JOBS=2, a short TMPDIR on /tmp, CPUs 16-17, /usr/bin/time -v.
set -uo pipefail
RQ=$(readlink -f $1); T=$2; FD=$(readlink -f $3)
B=/tmp/bot/tmp/dynbuf4/st_$(basename $RQ .sh)_$T${STSUF:-}
[ -e $B ] && { echo "$B exists"; exit 1; }
WT=$B/wt; mkdir -p $B/out $B/runs
git -C /tmp/bot/repo worktree add -q --detach $WT origin/claude/research || exit 1
HEADC=$(git -C $WT rev-parse HEAD)
cp -r $FD/. $WT/
mkdir -p $WT/build && cp -r $WT/cloud/fixtures/frontend $WT/build/frontend
cp $RQ $WT/research/cluster/requests/
cd $WT
TD=/tmp/bot/tmp/db4s; mkdir -p $TD
echo "start_test $(date -u +%FT%TZ) head $HEADC req $(basename $RQ) md5 $(md5sum < $RQ | cut -c1-12) task $T cpus 16-17 tmpdir $TD (${#TD} chars)" > $B/st.txt
git status --short >> $B/st.txt
TASK=$T OUT=$B/out RUNS=$B/runs JOBS=2 TMPDIR=$TD taskset -c 16-17 /usr/bin/time -v -o $B/time.txt bash research/cluster/requests/$(basename $RQ) > $B/stdout.txt 2> $B/stderr.txt
echo "rc=$? end $(date -u +%FT%TZ)" >> $B/st.txt
grep -E "Elapsed|Maximum resident|User time|System time" $B/time.txt >> $B/st.txt
cat $B/st.txt; cat $B/out/result.txt
