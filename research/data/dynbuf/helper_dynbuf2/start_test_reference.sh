#!/bin/bash
# start_test.sh REQFILE TASK [FILES_DIR] -- run one task of a request farm-like: a FULL fresh worktree at
# origin/claude/research's head, plus the request's new files copied in from FILES_DIR (repo-relative tree), build/frontend
# from cloud/fixtures/frontend, TASK / OUT / RUNS / JOBS=2 set, TMPDIR short on /tmp, pinned to ST_CPUS (default 22-24), /usr/bin/time -v.
set -uo pipefail
RQ=$(readlink -f $1); T=$2; FD=${3:-}; [ -n "$FD" ] && FD=$(readlink -f $FD)
B=/tmp/bot/tmp/dynbuf2/st_$(basename $RQ .sh)_$T; rm -rf $B; git -C /tmp/bot/repo worktree prune
WT=$B/wt; mkdir -p $B/out $B/runs $B/tmp
git -C /tmp/bot/repo worktree add -q --detach $WT origin/claude/research || exit 1
HEADC=$(git -C $WT rev-parse HEAD)
[ -n "$FD" ] && cp -r $FD/. $WT/
mkdir -p $WT/build && cp -r $WT/cloud/fixtures/frontend $WT/build/frontend
cp $RQ $WT/research/cluster/requests/ 2>/dev/null
cd $WT
CPUS=${ST_CPUS:-22-24}
# TMPDIR short: yosys 0.62's ABC call hangs when "abc NN> source $TMPDIR/yosys-abc-XXXXXX/abc.script" passes 80 columns
# (readline, TERM=dumb: TMPDIR >= ~37 characters; reproduced 2026-12-23 08:29-08:34Z, COLUMNS=1000 also avoids it)
TD=/tmp/bot/tmp/st_$(echo $B | md5sum | cut -c1-6); mkdir -p $TD
echo "start_test $(date -u +%FT%TZ) head $HEADC req $(basename $RQ) md5 $(md5sum < $RQ | cut -c1-12) task $T cpus $CPUS tmpdir $TD" > $B/st.txt
TASK=$T OUT=$B/out RUNS=$B/runs JOBS=2 TMPDIR=$TD taskset -c $CPUS /usr/bin/time -v -o $B/time.txt bash research/cluster/requests/$(basename $RQ) > $B/stdout.txt 2> $B/stderr.txt
echo "rc=$? end $(date -u +%FT%TZ)" >> $B/st.txt
grep -E "Elapsed|Maximum resident" $B/time.txt >> $B/st.txt
cat $B/st.txt; cat $B/out/result.txt
