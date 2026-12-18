#!/bin/bash
# job_dyn.sh BODY T NAME -- one Dynamatic edge task (a request body) in its own worktree at $COMMIT, real $SHARED, JOBS=4.
BODY=$1; T=$2; NAME=$3; R=/tmp/bot/repo; COMMIT=abc8556c61a9db9edb452345a6dc13ef6392fe99
F=/sys/fs/cgroup/memory/slurm/uid_$(id -u)/job_33458671/step_batch/task_0/memory.oom_control
B=/tmp/bot/dyn/$NAME; WT=/tmp/bot/dyn/wt_$NAME
rm -rf $B $WT; git -C $R worktree prune; mkdir -p $B/out $B/runs
git -C $R worktree add -q --detach $WT $COMMIT || exit 1
O0=$(awk '/^oom_kill /{print $2}' $F); T0=$(date +%s)
( cd $WT && TASK=$T OUT=$B/out RUNS=$B/runs JOBS=4 timeout -k 120 86400 bash $BODY ) > $B/out/request.log 2>&1
RC=$?; O1=$(awk '/^oom_kill /{print $2}' $F); W=$(( $(date +%s) - T0 ))
RL=$(grep -h status= $B/out/result.txt 2>/dev/null | head -1); [ -n "$RL" ] || RL="status=NO-RESULT (rc $RC)"
echo "$NAME :: $RL wall_s=$W task0_oom=$O0->$O1 rc=$RC" >> /tmp/bot/dyn/results.txt
mkdir -p $SHARED/local_parts/u8_v30/dyn_$NAME && cp $B/out/*.txt $B/out/*.tsv $SHARED/local_parts/u8_v30/dyn_$NAME/ 2>/dev/null
rm -rf $B/runs $WT; git -C $R worktree prune
