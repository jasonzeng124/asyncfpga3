#!/bin/bash
#CLUSTER array=2,3,4 cores=8 mem=24G time=720
# dynedge38_u4bc (research, 2026-12-22 01:5x): Dynamatic's GLS edge on the x4 input for fold64 s2 / s3 / s4
# (research/data/dynsame/k_u4b.txt lines 2-4), the Dynamatic side of fold64's x4 rows in the v30 headline (it has 1 / 1
# fold64 routes today) and in u8m's pairs. History: dynedge38_u4b tasks 2-4 hit their 360-min limit on 12-14 with nothing
# saved; the local runner (research/data/unroll8/local_tools/job_dyn.sh) ran them from 12-21 05:39 UTC with resume state
# in $SHARED/local_parts/u8_v30/dynstate/u4b_fold64_sS and, resumed from 20 / 4 / 4 rows under 8acc13adfc's OLD resume,
# reached 85 / 79 / 68 rows by 12-22 01:4x, when the agent stopped them (the job ends 05:31 UTC; /tmp is lost).
# THIS request continues them on the farm. The wrapper is dynedge38_u8r.sh's (the local runner's resume: a task that
# finds saved state re-enters the sweep only if its rebuilt route has the same fasm and sdf md5), with three changes:
# BODY = research/data/dynsame/dynedge38_u4b_body.sh, the task map = research/data/dynsame/k_u4b.txt, NAME = u4b_K_sS
# (the local runner's state folders). The body is dynedge38_u4b.sh's, plus the cache resume dynedge38_u8.sh got at
# edd65b0e16 (research/tools/dyn38c/edge38_cache.patch under DYN38_RESUME=1): the saved rows are a cache, the search
# replays from the ladder, so the old resume's gap cannot leave these edges too low.
# PREDICTION: a replay of the uninterrupted search over the saved rows (inflight.py, missing runs taken as PASS; mb
# inferred from the ladder) gives s2 EDGE 19970 (33 runs lacking), s3 17580 (54+), s4 16965 (146; the old resume left
# s4's windows mostly unrun). Each task OK within 1-2 starts of 690 min (s4 the longest); an EDGE below its replay value
# would contradict the replay and is reported. A route-differs resume (resume.txt) would mean the farm's rebuild is not
# the local one: then the task starts over, and that is reported.
# LOCAL CHECK (01:41 UTC, worktree at HEAD + the body, TASK=2, DYN38_RESUME=1, JOBS 2, stopped at 240 s): task.txt 'kernel
# fold64 seed 2', 'edge38_cache.patch applied (DYN38_RESUME=1)', 'nextpnr 6e5d224472232d5d'; manifest and toolchain.sh passed at both
# checkouts; run38.sh started. Not run to the resume point (a fold64 x4 rebuild is ~30-40 min on this node; the job ends
# 05:31 UTC). Checked instead: the body past its header equals dynedge38_u4b.sh's except the cache-patch block and one
# cp line, and from its worktree step on equals dynedge38_u8.sh's byte for byte (diff); the wrapper equals
# dynedge38_u8r.sh's but for the three lines above (diff); bash -n on both. dynedge38_u8.sh with this block applied the
# patch, took 54 saved rows and ran exactly the missing runs in the u8v local test (12-21 22:2x).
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
BODY=research/data/dynsame/dynedge38_u4b_body.sh; T=$TASK
read -r K S < <(grep -v '^#' research/data/dynsame/k_u4b.txt | sed -n "${T}p")
[ -n "${K:-}" ] && [ -n "${S:-}" ] || { echo "status=FLOW-FAILED task=$T (no line $T in k_u4b.txt)" > "$OUT/result.txt"; exit 0; }
NAME=u4b_${K}_s$S; R=$(pwd); COMMIT=$(git rev-parse HEAD)
B=$RUNS/jd; WT=$RUNS/wt_jd; ST=$SHARED/local_parts/u8_v30/dynstate/$NAME; W=$B/runs/dyn38/${K}_s$S
mkdir -p $B/out $B/runs $ST; rm -f $ST/route.md5.cur
echo "dynedge38_u4bc task $T: $NAME at ${COMMIT:0:10} (body $BODY, resume state $ST)" > "$OUT/task.txt"
git worktree add -q --detach $WT $COMMIT || { echo "status=FLOW-FAILED $NAME (worktree)" > "$OUT/result.txt"; exit 0; }
RES=no
if [ -s $ST/sweep/sweep.tsv ] && [ -s $ST/route.md5 ]; then
  mkdir -p $B/resume_sweep && cp -r $ST/sweep/. $B/resume_sweep/ && RES=pending
  echo "$(date -u +%FT%TZ) $NAME (farm dynedge38_u4bc): saved sweep found ($(wc -l < $ST/sweep/sweep.tsv) rows), waiting for the rebuilt route" >> $ST/resume.log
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
