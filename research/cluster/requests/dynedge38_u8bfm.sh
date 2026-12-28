#!/bin/bash
#CLUSTER array=10 cores=8 mem=48G time=720
# dynedge38_u8bfm (research, 2026-12-21 05:50): dynedge38_u8bf task 10 (Dynamatic iterative_sqrt s2 on the x8 input) refiled at 48G.
# At 24G it logged 64 oom_kill events in its batch step and 85 ERROR rows in its sweep (OOM-killed sims), so its EDGE 27155 is
# not a result. Body byte-identical to dynedge38_u8bf.sh past this header (its state folder was cleared on status=OK: fresh sweep).
# dynedge38_u8bf (research, 2026-12-20 evening): Dynamatic's GLS edge on the u8b x8 input for twoloops s2 / s3 / s4, horner
# s2 / s4 and iterative_sqrt s2 (research/data/unroll8/k_dynu8b.txt lines 6-11), the Dynamatic side of the u8m pairs where our
# x8 would ship (twoloops s1 runs locally). Body: research/data/unroll8/dynedge38_u8b.sh, unchanged. This wrapper is
# dynedge38_u8r.sh's (same resume through $SHARED/local_parts/u8_v30/dynstate/NAME, same 690-min stop) with only BODY, the
# task file and the NAME prefix (u8b_, as the local runner's) changed. dynedge38_u8r.sh's header:
# dynedge38_u8r (research, 2026-12-20): Dynamatic's GLS edge on the x8 input for quadrec s2 / s3 / s4 and varshift s3 / s4
# (research/data/unroll8/k_dynu8.txt lines 6 / 9 / 12 / 8 / 11), the Dynamatic side of the u8m pairs (research/data/
# unroll8/README.md, PREDICTION there). The body is research/data/unroll8/dynedge38_u8.sh, unchanged, run in a worktree
# at this request's commit (it pins its own tools: a worktree at 8acc13adfc, cells/gls and research/tools/dyn38 tree ids
# checked). What this wrapper adds is the local runner's resume (research/data/unroll8/local_tools/job_dyn.sh): every
# 5 min the edge sweep and the route's fasm / sdf md5 go to $SHARED/local_parts/u8_v30/dynstate/NAME (the SAME folder the
# local runner uses), and a task that finds saved state re-enters the sweep only if its rebuilt route has the same fasm
# and sdf md5 (DYN38_RESUME=1 then runs only the periods not yet run). So a task that hits the time limit is refiled
# (here or locally) and continues. Local quadrec s1 x8: 36 runs of ~2.8 h at DYN38_J=4 on 2 physical cores; here
# DYN38_J=$JOBS=8. EDGE does not depend on DYN38_J.
set -uo pipefail
BODY=research/data/unroll8/dynedge38_u8b.sh; T=$TASK
read -r K S < <(grep -v '^#' research/data/unroll8/k_dynu8b.txt | sed -n "${T}p")
[ -n "${K:-}" ] && [ -n "${S:-}" ] || { echo "status=FLOW-FAILED task=$T (no line $T in k_dynu8b.txt)" > "$OUT/result.txt"; exit 0; }
NAME=u8b_${K}_s$S; R=$(pwd); COMMIT=$(git rev-parse HEAD)
B=$RUNS/jd; WT=$RUNS/wt_jd; ST=$SHARED/local_parts/u8_v30/dynstate/$NAME; W=$B/runs/dyn38/${K}_s$S
mkdir -p $B/out $B/runs $ST; rm -f $ST/route.md5.cur
echo "dynedge38_u8bf task $T: $NAME at ${COMMIT:0:10} (body $BODY, resume state $ST)" > "$OUT/task.txt"
git worktree add -q --detach $WT $COMMIT || { echo "status=FLOW-FAILED $NAME (worktree)" > "$OUT/result.txt"; exit 0; }
RES=no
if [ -s $ST/sweep/sweep.tsv ] && [ -s $ST/route.md5 ]; then
  mkdir -p $B/resume_sweep && cp -r $ST/sweep/. $B/resume_sweep/ && RES=pending
  echo "$(date -u +%FT%TZ) $NAME (farm dynedge38_u8bf): saved sweep found ($(wc -l < $ST/sweep/sweep.tsv) rows), waiting for the rebuilt route" >> $ST/resume.log
fi
saver() {   # job_dyn.sh's saver, unchanged but for the log tag
  local bp=$1 last=0
  while kill -0 $bp 2>/dev/null; do
    if [ "$RES" = pending ] && ls $W/route/*.fasm $W/route/*.sdf > /dev/null 2>&1 && [ -s $W/route/route.txt ]; then
      ( cd $W/route && md5sum *.fasm *.sdf ) > $B/route.md5.new 2>/dev/null
      if [ -e $W/edge.log ] || [ -d $W/edge/sweep ]; then RES=missed
      elif cmp -s $B/route.md5.new $ST/route.md5; then
        { mkdir -p $W/edge && mv -T $B/resume_sweep $W/edge/sweep 2>/dev/null && RES="yes($(wc -l < $W/edge/sweep/sweep.tsv))"; } || RES=missed
      else RES=route-differs; fi
      echo "$(date -u +%FT%TZ) $NAME (farm): resume=$RES" >> $ST/resume.log; echo "$RES" > $B/resume.state
    fi
    if [ "$RES" != pending ] && [ ! -s $ST/route.md5.cur ] && [ -s $W/route/route.txt ] && ls $W/route/*.fasm $W/route/*.sdf > /dev/null 2>&1 && [ -s $W/gls/xray.sdf ]; then
      ( cd $W/route && md5sum *.fasm *.sdf ) > $ST/route.md5.cur
    fi
    if [ $(( $(date +%s) - last )) -ge 300 ] && [ -s $W/edge/sweep/sweep.tsv ] && [ -s $ST/route.md5.cur ]; then
      rsync -a --max-size=200M $W/edge/sweep/ $ST/sweep.tmp/ && rm -rf $ST/sweep.old && { [ -d $ST/sweep ] && mv $ST/sweep $ST/sweep.old; true; } \
        && mv $ST/sweep.tmp $ST/sweep && cp $ST/route.md5.cur $ST/route.md5 && rm -rf $ST/sweep.old; last=$(date +%s)
    fi
    sleep 15
  done
}
echo pending-or-no > $B/resume.state
T0=$(date +%s)
# 41400 s = 690 min: ends before the 720-min limit, so the result line and the last save happen
( cd $WT && export DYN38_RESUME=1 && TASK=$T OUT=$B/out RUNS=$B/runs JOBS=${JOBS:-8} timeout -k 120 41400 bash $BODY ) > $B/out/request.log 2>&1 &
BP=$!; saver $BP & SP=$!
wait $BP; RC=$?; wait $SP
RES=$(cat $B/resume.state 2>/dev/null); [ "$RES" = pending-or-no ] && RES=$( [ -s $B/resume_sweep/sweep.tsv ] && echo never-checked || echo no)
W_S=$(( $(date +%s) - T0 ))
cp $B/out/*.txt $B/out/*.tsv $B/out/*.log "$OUT/" 2>/dev/null
RL=$(grep -h status= $B/out/result.txt 2>/dev/null | head -1); [ -n "$RL" ] || RL="status=NO-RESULT (rc $RC; sweep saved in \$SHARED for a refile)"
echo "$NAME :: $RL wall_s=$W_S rc=$RC resume=$RES at=${COMMIT:0:10}" > "$OUT/result_line.txt"
grep -q status= "$OUT/result.txt" 2>/dev/null || echo "$RL" > "$OUT/result.txt"
echo "resume=$RES wall_s_this_start=$W_S" > "$OUT/resume.txt"
case "$RL" in *status=OK*|*CONTROL-FAILED*|*BUILD-FAILED*) mkdir -p $SHARED/local_parts/u8_v30/dyn_$NAME && cp "$OUT"/*.txt $SHARED/local_parts/u8_v30/dyn_$NAME/ 2>/dev/null; rm -rf $ST;; esac
rm -rf $B/runs; git worktree remove --force $WT 2>/dev/null; git worktree prune
