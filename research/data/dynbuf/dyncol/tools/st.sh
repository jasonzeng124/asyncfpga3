#!/bin/bash
# st.sh TAG REQFILE TASK CPUS -- start-test (dynwave's tools/st.sh, paths changed for helper dyncol; no patches: v34.1b is landed):
# a FULL fresh worktree at origin/claude/research's head, REQFILE copied into research/cluster/requests/, build/frontend from
# cloud/fixtures/frontend (as the farm), TASK / OUT / RUNS / JOBS=2, a short TMPDIR, taskset CPUS, /usr/bin/time -v.
set -uo pipefail
TAG=$1; RQ=$(readlink -f $2); T=$3; CPUS=$4; shift 4; EXTRA=("$@")   # EXTRA: REL=SRC data files copied into the worktree (e.g. a new routes file)
B=/tmp/bot/tmp/dc/st/$TAG
[ -e $B ] && { echo "$B exists"; exit 1; }
WT=$B/wt; mkdir -p $B/out $B/runs
git -C /tmp/bot/repo worktree add -q --detach $WT origin/claude/research || exit 1
HEADC=$(git -C $WT rev-parse HEAD)
cd $WT
cp $RQ research/cluster/requests/
for e in "${EXTRA[@]}"; do cp "${e#*=}" "${e%%=*}" && echo "extra ${e%%=*} md5 $(md5sum < "${e%%=*}" | cut -c1-12)" >> $B/extra.txt; done
mkdir -p build && cp -r cloud/fixtures/frontend build/frontend
TD=/tmp/bot/tmp/dc/t_$TAG; mkdir -p $TD
echo "start_test $(date -u +%FT%TZ) head $HEADC req $(basename $RQ) md5 $(md5sum < $RQ | cut -c1-12) task $T cpus $CPUS tmpdir $TD (${#TD} chars)" > $B/st.txt
git status --short >> $B/st.txt; [ -f $B/extra.txt ] && cat $B/extra.txt >> $B/st.txt
TASK=$T OUT=$B/out RUNS=$B/runs JOBS=2 TMPDIR=$TD LC_ALL=C taskset -c $CPUS /usr/bin/time -v -o $B/time.txt bash research/cluster/requests/$(basename $RQ) > $B/stdout.txt 2> $B/stderr.txt
echo "rc=$? end $(date -u +%FT%TZ)" >> $B/st.txt
grep -E "Elapsed|Maximum resident|User time|System time" $B/time.txt >> $B/st.txt
cat $B/st.txt; cat $B/out/result.txt
