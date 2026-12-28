#!/bin/bash
# st.sh TAG REQFILE TASK CPUS [PATCH...] -- start-test (after helper dyntool's keep/t3/st.sh): a FULL fresh worktree at
# origin/claude/research's head, PATCHes applied with git apply (the v34.1b landing being simulated; none = the NEG),
# REQFILE copied into research/cluster/requests/, build/frontend from cloud/fixtures/frontend (as the farm), TASK / OUT /
# RUNS / JOBS=2, a short TMPDIR, taskset CPUS, /usr/bin/time -v. Writes /tmp/bot/tmp/dws/st/TAG/{st.txt,out/,time.txt}.
set -uo pipefail
TAG=$1; RQ=$(readlink -f $2); T=$3; CPUS=$4; shift 4
B=/tmp/bot/tmp/dws/st/$TAG
[ -e $B ] && { echo "$B exists"; exit 1; }
WT=$B/wt; mkdir -p $B/out $B/runs
git -C /tmp/bot/repo worktree add -q --detach $WT origin/claude/research || exit 1
HEADC=$(git -C $WT rev-parse HEAD)
cd $WT
for p in "$@"; do git apply "$p" 2> /dev/null || { echo "patch $p does not apply"; exit 1; }; echo "applied $p md5 $(md5sum < $p | cut -c1-12)" >> $B/patches_pre.txt; done
cp $RQ research/cluster/requests/
mkdir -p build && cp -r cloud/fixtures/frontend build/frontend
TD=/tmp/bot/tmp/dw_$TAG; mkdir -p $TD
echo "start_test $(date -u +%FT%TZ) head $HEADC req $(basename $RQ) md5 $(md5sum < $RQ | cut -c1-12) task $T cpus $CPUS tmpdir $TD (${#TD} chars)" > $B/st.txt
git status --short >> $B/st.txt
TASK=$T OUT=$B/out RUNS=$B/runs JOBS=2 TMPDIR=$TD taskset -c $CPUS /usr/bin/time -v -o $B/time.txt bash research/cluster/requests/$(basename $RQ) > $B/stdout.txt 2> $B/stderr.txt
echo "rc=$? end $(date -u +%FT%TZ)" >> $B/st.txt
grep -E "Elapsed|Maximum resident|User time|System time" $B/time.txt >> $B/st.txt
cat $B/st.txt; cat $B/out/result.txt
