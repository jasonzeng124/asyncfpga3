#!/bin/bash
# job_u8b.sh T -- job_u8r.sh for the u8b_v30 body (research/data/unroll8/u8b_v30.sh, 5 kernels x 4 seeds), at its commit; job_u8r.sh made requeue-proof (2026-12-18: job 33458671 was requeued 3 times in 2.5 h, each time losing
# every local task). The task's auto/ files (*.txt, *.vh: the loop's state and its AUTO_CKPT memos stk_ / rck_ / dck_) go
# to $SH/state/t$T every 5 min (non-empty files, each by rename). A later run of the same T resumes from them exactly as
# the farm's resume parts do (research/cluster/requests/srclit_u4r.sh's block: AUTO_RESUME, the trim records dropped,
# AUTO_TRIM_ONLY when the loop had finished). The body (u8_v30.sh at $COMMIT) is unchanged; AUTO_RESUME / AUTO_TRIM_ONLY
# reach auto_size.sh through the environment. A resume rebuilds a route it needs from its sizes and checks the sdf md5.
# On a result line the state is removed and the task's out/ (memos dropped) is kept at $SH/out_t$T.
T=$1; R=/tmp/bot/repo; COMMIT=5582a3614d4faec64b24677f9a3776ac05cf8c97; SH=$SHARED/local_parts/u8b_v30
F=$(ls -d /sys/fs/cgroup/memory/slurm/uid_$(id -u)/job_*/step_batch/task_0 | head -1)/memory.oom_control
KS=(horner iterative_sqrt lfsrfind twoloops xorshift); K=${KS[$(( (T - 1) % 5 ))]}; S=$(( (T - 1) / 5 + 1 ))
B=/tmp/bot/u8b/t$T; WT=/tmp/bot/u8b/wt_$T; ST=$SH/state/t$T; A=$B/runs/auto/u8_${K}_$S
rm -rf $B; git -C $R worktree prune; mkdir -p $B/out $B/runs $ST
if [ ! -d $WT ]; then git -C $R worktree add -q --detach $WT $COMMIT || exit 1; mkdir -p $WT/build && cp -r $R/cloud/fixtures/frontend $WT/build/frontend; fi
HOW="fresh"
if [ -f "$ST/sizes_1.vh" ]; then
  mkdir -p $B/state && cp "$ST"/* $B/state/ 2>/dev/null
  for f in $B/state/*; do b=${f##*/}
    case $b in it_*_untrimmed.txt) mv "$f" "$B/state/${b%_untrimmed.txt}.txt";; trim_*|sizes_*_trim*|snap_*) rm -f "$f";; esac
  done
  export AUTO_RESUME=$B/state; HOW="resumed ($(ls $B/state | wc -l) files): the loop goes on"
  if grep -qE '^(CLEAN|NOT CLEAN)' $B/state/result.txt 2>/dev/null; then export AUTO_TRIM_ONLY=1; HOW="resumed ($(ls $B/state | wc -l) files): trim-only"; fi
fi
echo "$(date -u +%FT%TZ) t$T $K s$S $HOW" >> $SH/state/resume.log
save() { local f; for f in $A/*.txt $A/*.vh; do [ -s "$f" ] && cp "$f" "$ST/.part" 2>/dev/null && mv "$ST/.part" "$ST/${f##*/}"; done; }
( while sleep 300; do save; done ) & BG=$!
O0=$(awk '/^oom_kill /{print $2}' $F); T0=$(date +%s)
( cd $WT && TASK=$T OUT=$B/out RUNS=$B/runs SHARED=$SH JOBS=2 timeout -k 120 108000 bash research/data/unroll8/u8b_v30.sh ) > $B/out/request.log 2>&1
RC=$?; kill $BG 2>/dev/null; wait $BG 2>/dev/null
O1=$(awk '/^oom_kill /{print $2}' $F); W=$(( $(date +%s) - T0 ))
RL=$(grep -h status= $B/out/result.txt 2>/dev/null | head -1)
echo "$HOW" >> $B/out/task.txt
if [ -n "$RL" ]; then rm -rf $ST; rm -rf $SH/out_t$T; cp -r $B/out $SH/out_t$T; else save; RL="status=NO-RESULT (rc $RC)"; fi
KM=$(grep -rl 'status 9\|status -9\| Killed ' $B/runs/sizer $B/runs/ca $B/runs/auto 2>/dev/null | grep -v '/wt/' | wc -l)
echo "u8b_v30 $T :: $RL wall_s=$W task0_oom=$O0->$O1 killed_marks=$KM rc=$RC ($HOW)" | tee -a /tmp/bot/u8b/results.txt >> $SH/task$T.result
