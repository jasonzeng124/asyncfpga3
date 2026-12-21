#!/bin/bash
#CLUSTER array=52-55,57-66,68,90-94,96 cores=4 mem=16G time=720
# val_dyn_s4n (research, 2026-12-21 12:2x): val_dyn_s4m's tasks, unchanged, refiled after vdyn.sh's fix (journal of this commit:
# 8acc13adfc's worktree lacked the dynsrc C of test_memory_10 / 12 / 18 and if_loop_3, and its oracle.sh returned 0 results
# for crcu8; val_dyn_s1m showed both). val_dyn_s4m was withdrawn unrun; past this header, its lines 3- unchanged.
# val_dyn_s4m (research, 2026-12-21 08:4x): val_dyn_s4's tasks without matrix's (its one call is 27000 MACs, ~1.35 ms of circuit
# time: beyond the flow's GLS judge bound of 1.2 ms per batch and hours of GLS wall per run; the journal entry of this
# commit). val_dyn_s4 was withdrawn unrun (waiting); past this header, val_dyn_s4.sh's lines 3- unchanged.
# val_dyn_s4 (research, 2026-12-21 08:3x): val_dyn_a's tasks of seed 4 (x2 lines 52-68, x4 / p8 lines 90-96 of
# tasks_dyn.txt, modul64's line 56 not filed). val_dyn_a waited for 200 free cores (the farm runs floor(200 / cores) of
# a request's tasks at a time), so it was withdrawn unrun and split by seed; past this header, val_dyn_a.sh unchanged.
# val_dyn_a (research, 2026-12-21): Dynamatic's GLS edge on the validation set (research/data/validation/README.md: list and
# PREDICTION committed before any build). Task N = line N of research/data/validation/tasks_dyn.txt ("kernel seed form":
# 17 kernels x2 x seeds 1-4, then x4 on 6 and p8 on 1), body research/data/validation/vdyn.sh: Dynamatic built from the
# SAME input as ours (vstage.sh -> $SHARED/dyn38/front_val[_F], manifests in research/data/validation/dyn/), 8acc13adfc's
# pipeline and GLS. Not filed: 5 / 22 / 39 / 56 (modul64: Dynamatic refuses it, dyn/front_val.txt). expint / xbingcd run
# with dyn/wide_args.patch (vdyn.sh). Wrapper = dynedge38_u8bfm.sh's past this header (the local runner's resume: sweep +
# route fasm / sdf md5 saved every 5 min to $SHARED/val_dyn/dynstate/NAME; a refiled task re-enters the sweep only if its
# rebuilt route has the same md5; 690-min stop) with only the body, the task file, NAME and the state folders changed.
# cores=4 mem=16G: the headline's x2 Dynamatic edges (dynedge38_b1-b4, _c: 4 cores, 16G, at most 3.9 h). time=720: 3 x 3.9 h
# ~ 700, and long kernels reach 6 h (dynedge38_u4b fold64), hence the 690-min stop and the resume.
# LOCAL CHECK: vdyn.sh task 1 (fibcall: RTL PASS 13 / 13, route, GLS, edge sweep) and task 8 (expint: wide patch applied,
# exp38 15 calls x 3 words) in worktrees at HEAD; see the filing commit's journal entry.
# READ: result.txt (status=OK, edge_ps, cycles, negctl_FAIL, flip_ok) after the landing checks (0 oom_kill in log.txt,
# 0 ERROR rows in sweep_sorted.tsv), paired with ours (val_build_a, then our edge tasks).
set -uo pipefail
BODY=research/data/validation/vdyn.sh; T=$TASK
read -r K S F < <(grep -v '^#' research/data/validation/tasks_dyn.txt | sed -n "${T}p")
[ -n "${K:-}" ] && [ -n "${S:-}" ] && [ -n "${F:-}" ] || { echo "status=FLOW-FAILED task=$T (no line $T in tasks_dyn.txt)" > "$OUT/result.txt"; exit 0; }
NAME=val_${K}_s${S}_$F; R=$(pwd); COMMIT=$(git rev-parse HEAD)
B=$RUNS/jd; WT=$RUNS/wt_jd; ST=$SHARED/val_dyn/dynstate/$NAME; W=$B/runs/dyn38/${K}_s$S
mkdir -p $B/out $B/runs $ST; rm -f $ST/route.md5.cur
echo "val_dyn_a task $T: $NAME at ${COMMIT:0:10} (body $BODY, resume state $ST)" > "$OUT/task.txt"
git worktree add -q --detach $WT $COMMIT || { echo "status=FLOW-FAILED $NAME (worktree)" > "$OUT/result.txt"; exit 0; }
RES=no
if [ -s $ST/sweep/sweep.tsv ] && [ -s $ST/route.md5 ]; then
  mkdir -p $B/resume_sweep && cp -r $ST/sweep/. $B/resume_sweep/ && RES=pending
  echo "$(date -u +%FT%TZ) $NAME (farm val_dyn_a): saved sweep found ($(wc -l < $ST/sweep/sweep.tsv) rows), waiting for the rebuilt route" >> $ST/resume.log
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
case "$RL" in *status=OK*|*CONTROL-FAILED*|*BUILD-FAILED*) mkdir -p $SHARED/val_dyn/dyn_$NAME && cp "$OUT"/*.txt $SHARED/val_dyn/dyn_$NAME/ 2>/dev/null; rm -rf $ST;; esac
rm -rf $B/runs; git worktree remove --force $WT 2>/dev/null; git worktree prune
