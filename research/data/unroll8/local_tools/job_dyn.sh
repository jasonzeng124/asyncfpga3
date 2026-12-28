#!/bin/bash
# job_dyn.sh BODY T NAME -- job_dyn.sh made requeue-proof (2026-12-18: four requeues in one day each lost the Dynamatic
# edges in flight, 4-24 h apiece). The body, its worktree commit and the pinned tools (run38.sh / edge38.sh at
# 8acc13adfc) are unchanged. What is added, all in this runner:
#  - a saver (within 15 s of a change since 2026-12-23, research/tools/ckpt/sweepsave.sh; every 5 min before) copies the edge sweep (sweep.tsv, each run's .log / .judge, the passing
#    runs' array dumps) and the route's identity (md5 of route/*.fasm and route/*.sdf, once they exist) to
#    $SHARED/local_parts/u8_v30/dynstate/NAME/;
#  - a restart of NAME with saved state rebuilds the route from the top (same body, same seed) and re-enters the sweep only
#    if the rebuilt route has the SAME fasm and sdf md5 as the saved one: the saved sweep waits in $B/resume_sweep and is
#    moved into W/edge/sweep before edge38.sh starts (DYN38_RESUME=1 then runs only the periods not yet run). If the route
#    differs, or edge38.sh started before the check, the saved sweep is not used (logged) and the edge runs from scratch.
#  - the result line says resume=no|yes(N rows kept)|route-differs|missed.
# Re-pinned 2026-12-22 (research/tools/dyn38c/pin38.sh): the body runs from the repo HEAD at launch (it ran abc8556c61's
# bodies, which pin 8acc13adfc's vvp tools), and the body pins its tools (a worktree at the pin commit, research/tools/dyn38,
# cells/gls and the generator checked there). The saved state carries the pin's tag (dynstate/NAME_TAG), so a run
# never resumes a sweep of another pin (edge38's resume cache refuses such rows anyway: OUT/sweep/sim.txt); task.txt names the pin.
BODY=$1; T=$2; NAME=$3; R=/tmp/bot/repo; COMMIT=$(git -C $R rev-parse HEAD)
. <(git -C $R show $COMMIT:research/tools/dyn38c/pin38.sh) && [ -n "${PIN38_TAG:-}" ] || { echo "job_dyn: no research/tools/dyn38c/pin38.sh at $COMMIT"; exit 1; }
J=${SLURM_JOB_ID:-$(basename "$(ls -d /sys/fs/cgroup/memory/slurm/uid_$(id -u)/job_* | head -1)" | sed s/job_//)}
F=/sys/fs/cgroup/memory/slurm/uid_$(id -u)/job_$J/step_batch/task_0/memory.oom_control
B=/tmp/bot/dyn/$NAME; WT=/tmp/bot/dyn/wt_$NAME; ST=$SHARED/local_parts/u8_v30/dynstate/${NAME}_$PIN38_TAG
K=$(echo "$NAME" | sed -E 's/^u[0-9a-z]+_//; s/_s[0-9]+$//'); S=$(echo "$NAME" | grep -oP '_s\K[0-9]+$')
W=$B/runs/dyn38/${K}_s$S
rm -rf $B $WT; git -C $R worktree prune; mkdir -p $B/out $B/runs $ST; rm -f $ST/route.md5.cur
git -C $R worktree add -q --detach $WT $COMMIT || exit 1
# Route identity = research/tools/dyn38c/route_id.sh (fasm md5 + sdf md5 with the build dir replaced): build38.sh's sdf carries
# the build dir in yosys names of ordered compares (fold64 / fibcall ...), so `md5sum *.fasm *.sdf` differed between the
# local runner's and the farm's dirs for the SAME route (dynedge38_u4bc, helper dynroute 2026-12-22).
RID=$B/route_id.sh; cp $R/research/tools/dyn38c/route_id.sh $RID || exit 1
SAVE=$B/sweepsave.sh; git -C $R show $COMMIT:research/tools/ckpt/sweepsave.sh > $SAVE || exit 1
RES=no
if [ -s $ST/sweep/sweep.tsv ] && [ -s $ST/route.md5 ]; then
  mkdir -p $B/resume_sweep && cp -r $ST/sweep/. $B/resume_sweep/ && RES=pending
  echo "$(date -u +%FT%TZ) $NAME: saved sweep found ($(wc -l < $ST/sweep/sweep.tsv) rows), waiting for the rebuilt route" >> $ST/resume.log
fi
saver() {   # runs beside the body; exits when the body's pid ends
  local bp=$1
  while kill -0 $bp 2>/dev/null; do
    if [ "$RES" = pending ] && ls $W/route/*.fasm $W/route/*.sdf > /dev/null 2>&1 && [ -s $W/route/route.txt ]; then
      bash $RID $W > $B/route.md5.new 2>/dev/null; ( cd $W/route && md5sum *.fasm *.sdf ) > $B/route.md5.raw 2>/dev/null
      if [ -e $W/edge.log ] || [ -d $W/edge/sweep ]; then RES=missed
      elif cmp -s $B/route.md5.new $ST/route.md5 || cmp -s $B/route.md5.raw $ST/route.md5; then   # route_id.sh identity, or a state saved before it (raw md5)
        { mkdir -p $W/edge && mv -T $B/resume_sweep $W/edge/sweep 2>/dev/null && RES="yes($(wc -l < $W/edge/sweep/sweep.tsv))"; } || RES=missed
      else RES=route-differs; [ "$(head -1 $B/route.md5.new)" = "$(head -1 $ST/route.md5)" ] && echo "$(date -u +%FT%TZ) $NAME: route-differs with the SAME fasm md5 (sdf only)" >> $ST/resume.log; fi
      echo "$(date -u +%FT%TZ) $NAME: resume=$RES" >> $ST/resume.log; echo "$RES" > $B/resume.state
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
O0=$(awk '/^oom_kill /{print $2}' $F); T0=$(date +%s)
( cd $WT && export DYN38_RESUME=1 && TASK=$T OUT=$B/out RUNS=$B/runs JOBS=4 timeout -k 120 86400 bash $BODY ) > $B/out/request.log 2>&1 &
BP=$!; saver $BP & SP=$!
wait $BP; RC=$?; wait $SP
[ -s $W/edge/sweep/sweep.tsv ] && [ -s $ST/route.md5.cur ] && bash $SAVE $W/edge/sweep $ST $ST/route.md5.cur   # a last save
RES=$(cat $B/resume.state 2>/dev/null); [ "$RES" = pending-or-no ] && RES=$( [ -s $B/resume_sweep/sweep.tsv ] && echo never-checked || echo no)
O1=$(awk '/^oom_kill /{print $2}' $F); W_S=$(( $(date +%s) - T0 ))
RL=$(grep -h status= $B/out/result.txt 2>/dev/null | head -1); [ -n "$RL" ] || RL="status=NO-RESULT (rc $RC)"
echo "$NAME :: $RL wall_s=$W_S task0_oom=$O0->$O1 rc=$RC resume=$RES at=${COMMIT:0:10} pin=$PIN38_TAG" >> /tmp/bot/dyn/results.txt
mkdir -p $SHARED/local_parts/u8_v30/dyn_$NAME && cp $B/out/*.txt $B/out/*.tsv $SHARED/local_parts/u8_v30/dyn_$NAME/ 2>/dev/null
echo "resume=$RES wall_s_this_start=$W_S" > $SHARED/local_parts/u8_v30/dyn_$NAME/local_resume.txt
case "$RL" in *status=OK*|*CONTROL-FAILED*|*BUILD-FAILED*) rm -rf $ST;; esac
rm -rf $B/runs $WT; git -C $R worktree prune
