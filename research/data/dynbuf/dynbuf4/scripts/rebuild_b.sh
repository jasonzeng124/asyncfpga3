#!/bin/bash
# rebuild_b.sh TAG [REQ] [TASK] -- f20a task 7 (default) rebuilt with the request's body, as the farm runs it: the B worktree
# (a full checkout at ac3573f94f, the commit dynbuf_f20a was submitted at; build/frontend from cloud/fixtures/frontend),
# TASK / OUT / RUNS / JOBS=2, KEEP_BUILD=1 (the route files stay), a short TMPDIR, CPUs 16-17; toolchain.sh with
# BD_NPNR_REQUIRE=a21 first.
set -uo pipefail
TAG=$1; RQ=${2:-dynbuf_f20a}; T=${3:-7}
B=/tmp/bot/tmp/dynbuf4/$TAG; WT=/tmp/bot/tmp/wt_dynbuf4_b
[ -e $B ] && { echo "$B exists"; exit 1; }
mkdir -p $B/out $B/runs /tmp/bot/tmp/db4t
cd $WT
TC=$SHARED/research_tc/npnr_a21 BD_NPNR_REQUIRE=a21 BD_TOOLCHAIN_LOG=/dev/null bash cells/verify/toolchain.sh > $B/toolchain_pre.txt 2>&1 \
  || { echo "toolchain.sh FAILED"; tail -3 $B/toolchain_pre.txt; exit 1; }
echo "rebuild $(date -u +%FT%TZ) head $(git rev-parse --short=10 HEAD) req $RQ task $T cpus 16-17 toolchain: $(tail -1 $B/toolchain_pre.txt)" > $B/st.txt
git status --short | head -20 >> $B/st.txt
TASK=$T OUT=$B/out RUNS=$B/runs JOBS=2 KEEP_BUILD=1 TMPDIR=/tmp/bot/tmp/db4t taskset -c 16-17 /usr/bin/time -v -o $B/time.txt \
  bash research/cluster/requests/$RQ.sh > $B/stdout.txt 2> $B/stderr.txt
echo "rc=$? end $(date -u +%FT%TZ)" >> $B/st.txt
grep -E "Elapsed|Maximum resident|User time" $B/time.txt >> $B/st.txt
cat $B/st.txt; cat $B/out/result.txt
