#!/bin/bash
#CLUSTER array=6,8,9 cores=8 mem=24G time=720
# dynedge38_u8v (research, 2026-12-21 22:36 UTC): VERIFY the three resumed Dynamatic x8 edges of the u8m pairs -- quadrec s2
# (task 6, dynedge38_u8rr/6: EDGE 21385), varshift s3 (task 8, dynedge38_u8r/8: 23905), quadrec s3 (task 9, dynedge38_u8rt/9:
# 21620). The edge-search replay (research/data/speed/search/) found that 8acc13adfc's resume re-derived the refinement
# window from a half-finished iteration's rows and stopped with runs of that window never made: 18 / 17 / 5 of the
# uninterrupted search's runs (META 1 / 2, at or above the recorded EDGE). Each recorded EDGE is right if all of them
# pass and too LOW if one fails; it cannot be too high. This request makes them: the wrapper below is dynedge38_u8r.sh's
# (resume across starts, state at $SHARED/local_parts/u8_v30/dynstate/u8v_K_sS), its body research/data/unroll8/
# dynedge38_u8.sh, which on DYN38_RESUME=1 now applies research/tools/dyn38c/edge38_cache.patch (the saved rows are a cache;
# the search replays from the ladder = the uninterrupted search). The cache is SEEDED from the farm result's
# sweep_sorted.tsv (research/data/unroll8/dyn_farm/u8_K_sS/, as landed): edge38.sh uses it only if the rebuilt route's
# STA columns equal that result's edge.txt (no route md5 was kept); EDGE's META-0 run is rerun for the flip control (no
# log was kept) and must give the same row. DYN38_J = JOBS = 8 as the three tasks ran (the ladder's batches, hence the
# run set, depend on J). New runs this request makes (all-PASS path): 18 / 17 / 5, +1 flip rerun each; ~1.1-2.4 h per
# quadrec run, ~0.3 h per varshift run (the record's walls), so ~5-9 h / ~1.5 h; more if a run fails (new windows).
# PREDICTION (written before any run): no strong prior. META 1 failed just below the recorded window on quadrec s3
# (21445-21570) and the window's META 0 passes; I expect at least one of the three EDGEs to move UP (rule (3)'s
# geomean can then only fall); EDGE equal on all three is as likely. Either result replaces the three rows in u8m.
# LOCAL CHECK (before filing): research/data/unroll8/README.md "Resume gap" -- the patch on stubs and on a real interrupted
# fibcall sweep (resumed and seeded = the uninterrupted run; a seed 0.1 ps off refused); this request run locally for
# task 8 (VR_TAG=u8vtest, JOBS=8, 22:11-22:36 UTC, then stopped): patch applied, the rebuilt route's STA = the farm
# result's (40257.6 40254.0 52882.0 28782.5 28819.8), seed accepted (54 rows), and the first runs it made were exactly the
# replay's missing META-1 runs 24130 / 24155 / 24205 / 24210 (the 52 cached rows before them were taken from the cache).
set -uo pipefail
BODY=research/data/unroll8/dynedge38_u8.sh; T=$TASK
read -r K S < <(grep -v '^#' research/data/unroll8/k_dynu8.txt | sed -n "${T}p")
[ -n "${K:-}" ] && [ -n "${S:-}" ] || { echo "status=FLOW-FAILED task=$T (no line $T in k_dynu8.txt)" > "$OUT/result.txt"; exit 0; }
NAME=${VR_TAG:-u8v}_${K}_s$S; R=$(pwd); COMMIT=$(git rev-parse HEAD)
B=$RUNS/jd; WT=$RUNS/wt_jd; ST=$SHARED/local_parts/u8_v30/dynstate/$NAME; W=$B/runs/dyn38/${K}_s$S
mkdir -p $B/out $B/runs $ST; rm -f $ST/route.md5.cur
SD=$R/research/data/unroll8/dyn_farm/u8_${K}_s$S
[ -s $SD/sweep_sorted.tsv ] && [ -s $SD/edge.txt ] || { echo "status=FLOW-FAILED $NAME (no seed $SD)" > "$OUT/result.txt"; exit 0; }
export DYN38_SEED_ROWS=$SD/sweep_sorted.tsv DYN38_SEED_STA="$(tail -1 $SD/edge.txt | cut -f3-7 | tr '\t' ' ')"
echo "dynedge38_u8v task $T: $NAME at ${COMMIT:0:10} (body $BODY, resume state $ST)" > "$OUT/task.txt"
git worktree add -q --detach $WT $COMMIT || { echo "status=FLOW-FAILED $NAME (worktree)" > "$OUT/result.txt"; exit 0; }
RES=no
if [ -s $ST/sweep/sweep.tsv ] && [ -s $ST/route.md5 ]; then
  mkdir -p $B/resume_sweep && cp -r $ST/sweep/. $B/resume_sweep/ && RES=pending
  echo "$(date -u +%FT%TZ) $NAME (farm dynedge38_u8v): saved sweep found ($(wc -l < $ST/sweep/sweep.tsv) rows), waiting for the rebuilt route" >> $ST/resume.log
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
