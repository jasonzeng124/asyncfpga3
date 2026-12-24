#!/bin/bash
# vdynr.sh -- research/data/validation/vdyn.sh (one Dynamatic validation task, task N = line N of tasks_dyn.txt) under the
# resume wrapper of research/cluster/requests/dynedge38_u8r.sh (the local runner's, research/data/unroll8/local_tools/
# job_dyn.sh): vdyn.sh runs unchanged in a worktree at this checkout with DYN38_RESUME=1, inside a 690-min timeout; within
# 15 s of any change (since 2026-12-23, research/tools/ckpt/sweepsave.sh: a finished row, a simulator checkpoint; it was
# every 5 min) its edge sweep and the route's identity go to $SHARED/local_parts/val_dyn/dynstate/NAME; a task that finds
# saved state re-enters the sweep only if its rebuilt route has the same fasm and sdf md5 (run38.sh then runs only the
# periods not yet run). So a Dynamatic validation edge longer than one farm task (prime: the call set is ~86600 cycles
# with a divider on the loop's exit test) finishes over several starts. EDGE does not depend on the number of starts.
# NAME = ${VR_TAG:-val}_K_sS_F_TAG (VR_TAG only for a local test, so it never shares state with a farm task; TAG = the tool
# pin's, research/tools/dyn38c/pin38.sh's PIN38_TAG, since the 2026-12-22 re-pin: a task of one pin never reads or writes
# another pin's state, e.g. val_dyn_pr2's 8acc13adfc vvp sweeps; edge38's cache refuses such rows anyway, OUT/sweep/sim.txt).
set -uo pipefail
BODY=research/data/validation/vdyn.sh; T=$TASK
read -r K S F < <(grep -v '^#' research/data/validation/tasks_dyn.txt | sed -n "${T}p")
[ -n "${K:-}" ] && [ -n "${S:-}" ] && [ -n "${F:-}" ] || { echo "status=FLOW-FAILED task=$T (no line $T in tasks_dyn.txt)" > "$OUT/result.txt"; exit 0; }
. research/tools/dyn38c/pin38.sh || { echo "status=FLOW-FAILED task=$T (research/tools/dyn38c/pin38.sh)" > "$OUT/result.txt"; exit 0; }
NAME=${VR_TAG:-val}_${K}_s${S}_${F}_$PIN38_TAG; COMMIT=$(git rev-parse HEAD)
B=$RUNS/jd; WT=$RUNS/wt_jd; ST=$SHARED/local_parts/val_dyn/dynstate/$NAME; W=$B/runs/dyn38/${K}_s$S
mkdir -p $B/out $B/runs $ST; rm -f $ST/route.md5.cur
echo "${RQ:-val_dynr} task $T: $NAME at ${COMMIT:0:10} (body $BODY, resume state $ST)" > "$OUT/task.txt"
git worktree add -q --detach $WT $COMMIT || { echo "status=FLOW-FAILED $NAME (worktree)" > "$OUT/result.txt"; exit 0; }
# Route identity = research/tools/dyn38c/route_id.sh (fasm md5 + sdf md5 with the build dir replaced): build38.sh's sdf carries
# the build dir in yosys names of ordered compares (fold64 / fibcall ...), so `md5sum *.fasm *.sdf` differed between the
# local runner's and the farm's dirs for the SAME route (dynedge38_u4bc, helper dynroute 2026-12-22).
RID=$B/route_id.sh; cp research/tools/dyn38c/route_id.sh $RID || { echo "status=FLOW-FAILED $NAME (no research/tools/dyn38c/route_id.sh)" > "$OUT/result.txt"; exit 0; }
SAVE=$B/sweepsave.sh; cp research/tools/ckpt/sweepsave.sh $SAVE || { echo "status=FLOW-FAILED $NAME (no research/tools/ckpt/sweepsave.sh)" > "$OUT/result.txt"; exit 0; }
RES=no
if [ -s $ST/sweep/sweep.tsv ] && [ -s $ST/route.md5 ]; then
  mkdir -p $B/resume_sweep && cp -r $ST/sweep/. $B/resume_sweep/ && RES=pending
  echo "$(date -u +%FT%TZ) $NAME (farm ${RQ:-val_dynr}): saved sweep found ($(wc -l < $ST/sweep/sweep.tsv) rows), waiting for the rebuilt route" >> $ST/resume.log
fi
saver() {   # dynedge38_u8r.sh's saver, unchanged but for the log tag
  local bp=$1
  while kill -0 $bp 2>/dev/null; do
    if [ "$RES" = pending ] && ls $W/route/*.fasm $W/route/*.sdf > /dev/null 2>&1 && [ -s $W/route/route.txt ]; then
      bash $RID $W > $B/route.md5.new 2>/dev/null; ( cd $W/route && md5sum *.fasm *.sdf ) > $B/route.md5.raw 2>/dev/null
      if [ -e $W/edge.log ] || [ -d $W/edge/sweep ]; then RES=missed
      elif cmp -s $B/route.md5.new $ST/route.md5 || cmp -s $B/route.md5.raw $ST/route.md5; then   # route_id.sh identity, or a state saved before it (raw md5)
        { mkdir -p $W/edge && mv -T $B/resume_sweep $W/edge/sweep 2>/dev/null && RES="yes($(wc -l < $W/edge/sweep/sweep.tsv))"; } || RES=missed
      else RES=route-differs; [ "$(head -1 $B/route.md5.new)" = "$(head -1 $ST/route.md5)" ] && echo "$(date -u +%FT%TZ) $NAME: route-differs with the SAME fasm md5 (sdf only)" >> $ST/resume.log; fi
      echo "$(date -u +%FT%TZ) $NAME (farm): resume=$RES" >> $ST/resume.log; echo "$RES" > $B/resume.state
    fi
    if [ "$RES" != pending ] && [ ! -s $ST/route.md5.cur ] && [ -s $W/route/route.txt ] && ls $W/route/*.fasm $W/route/*.sdf > /dev/null 2>&1 && [ -s $W/gls/xray.sdf ]; then
      bash $RID $W > $ST/route.md5.cur
    fi
    # every poll: research/tools/ckpt/sweepsave.sh saves what changed (rows, the simulator's checkpoints) incrementally
    if [ -s $W/edge/sweep/sweep.tsv ] && [ -s $ST/route.md5.cur ]; then bash $SAVE $W/edge/sweep $ST $ST/route.md5.cur; fi
    sleep 15
  done
}
echo pending-or-no > $B/resume.state
T0=$(date +%s)
# 41400 s = 690 min: ends before the 720-min limit, so the result line and the last save happen
( cd $WT && export DYN38_RESUME=1 && TASK=$T OUT=$B/out RUNS=$B/runs JOBS=${JOBS:-4} RQ=${RQ:-val_dynr} timeout -k 120 ${VR_TIMEOUT:-41400} bash $BODY ) > $B/out/request.log 2>&1 &
BP=$!; saver $BP & SP=$!
wait $BP; RC=$?; wait $SP
# a last save after the body ends (the 690-min stop kills its runs: their checkpoints and the rows since the last poll)
[ -s $W/edge/sweep/sweep.tsv ] && [ -s $ST/route.md5.cur ] && bash $SAVE $W/edge/sweep $ST $ST/route.md5.cur
RES=$(cat $B/resume.state 2>/dev/null); [ "$RES" = pending-or-no ] && RES=$( [ -s $B/resume_sweep/sweep.tsv ] && echo never-checked || echo no)
W_S=$(( $(date +%s) - T0 ))
cp $B/out/*.txt $B/out/*.tsv $B/out/*.log "$OUT/" 2>/dev/null
RL=$(grep -h status= $B/out/result.txt 2>/dev/null | head -1); [ -n "$RL" ] || RL="status=NO-RESULT (rc $RC; sweep saved in \$SHARED for a refile)"
echo "$NAME :: $RL wall_s=$W_S rc=$RC resume=$RES at=${COMMIT:0:10}" > "$OUT/result_line.txt"
grep -q status= "$OUT/result.txt" 2>/dev/null || echo "$RL" > "$OUT/result.txt"
echo "resume=$RES wall_s_this_start=$W_S" > "$OUT/resume.txt"
case "$RL" in *status=OK*|*CONTROL-FAILED*|*BUILD-FAILED*) mkdir -p $SHARED/local_parts/val_dyn/dyn_$NAME && cp "$OUT"/*.txt $SHARED/local_parts/val_dyn/dyn_$NAME/ 2>/dev/null; rm -rf $ST;; esac
rm -rf $B/runs; git worktree remove --force $WT 2>/dev/null; git worktree prune
exit 0
