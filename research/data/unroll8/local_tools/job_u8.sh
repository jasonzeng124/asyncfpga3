#!/bin/bash
# job_u8.sh T -- one u8_v30 task (research/data/unroll8/u8_v30.sh, unchanged) in its own worktree at $COMMIT, as the farm
# would run it (TASK, OUT, RUNS, SHARED=$SHARED/local_parts/u8_v30, JOBS=2); result line to /tmp/bot/u8/results.txt.
T=$1; R=/tmp/bot/repo; COMMIT=7f5c79b6a14a8443a5b7dccbefaee68832d66b8d; SH=$SHARED/local_parts/u8_v30
F=/sys/fs/cgroup/memory/slurm/uid_$(id -u)/job_33458671/step_batch/task_0/memory.oom_control
B=/tmp/bot/u8/t$T; WT=/tmp/bot/u8/wt_$T
rm -rf $B; git -C $R worktree prune; mkdir -p $B/out $B/runs
if [ ! -d $WT ]; then git -C $R worktree add -q --detach $WT $COMMIT || exit 1; mkdir -p $WT/build && cp -r $R/cloud/fixtures/frontend $WT/build/frontend; fi
O0=$(awk '/^oom_kill /{print $2}' $F); T0=$(date +%s)
( cd $WT && TASK=$T OUT=$B/out RUNS=$B/runs SHARED=$SH JOBS=2 timeout -k 120 108000 bash research/data/unroll8/u8_v30.sh ) > $B/out/request.log 2>&1
RC=$?; O1=$(awk '/^oom_kill /{print $2}' $F); W=$(( $(date +%s) - T0 ))
RL=$(grep -h status= $B/out/result.txt 2>/dev/null | head -1); [ -n "$RL" ] || RL="status=NO-RESULT (rc $RC)"
KM=$(grep -rl 'status 9\|status -9\| Killed ' $B/runs/sizer $B/runs/ca $B/runs/auto 2>/dev/null | grep -v '/wt/' | wc -l)
echo "u8_v30 $T :: $RL wall_s=$W task0_oom=$O0->$O1 killed_marks=$KM rc=$RC" | tee -a /tmp/bot/u8/results.txt > $SH/task$T.result
