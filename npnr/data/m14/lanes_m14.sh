#!/usr/bin/env bash
# lanes_m14.sh [STEP...] -- m14's lanes and driver checks (scratch/m13/lanes_m13.sh with m14's toolchains and trees), one
# after another; each flow lane under scratch/arm.lock (lane_m14.sh / run_task.sh / stage_m152.sh take it), CPUs 4-5,
# nice 10; each lane pruned (repo/npnr/tools/prune_lane.sh) once its rows are logged.  Log runs/m14/lanes.log.
# The patched tree is runs/m14/res (ea5c9fd7c4c + sdf_unescape_all + kwin_start).
#   drv    check 4: drv14.sh (rulec_round's refusals by name; the parallel-arc control and hook P)
#   tm     test_memory_10 s2 (4 bd_mux: W sites) at the patched tree, tc/m14c, no environment: against m13's tm_m13c
#          (pruned: round files kept) and rw's finals
#   e      check 4: the test build's faults, tc/m14t: XRAY_RC_NEGCTL=unresolved + NEXTPNR_SIZER_INPROC_FAIL=3:nojson, tm s2
#          at the patched tree; against tm_m14c
#   ea     check 4: tm s2 at research ea5c9fd7c4c unpatched (runs/m14/res0: a clean worktree + build/frontend, made here and
#          removed after) with tc/m14: every round refused by name (npnr-m13), the step runs; against tm_m14c
#   d      check 3: stage mul_example (scratch/v34b/stage_m152.sh: runs/holddyn/rtree), then mul_example s2 (task 152) with
#          tc/m14: hold fix on and off (no NEXTPNR_* at all); results kept in runs/m14/d_keep; runs/holddyn removed after
#   tm13   check 2: tm s2 at the patched tree with tc/m13 (refuses the tree by hash: the patched step's lane)
#   tmf    check 2: tm s2 at the patched tree with tc/m14 (the flow build, in-process); against tm_m13s (the step) and tm_m14c
set -u
D=$HOME/dev2/proj/afpga-npnr; S=$D/scratch/m14; O=$D/runs/m14; R=$D/runs/m14/res; M=$D/repo/npnr/data; R0=$D/runs/m14/res0
log() { echo "$(date -u +%T) $*" >> $O/lanes.log; }
. ~/.venvs/afpga/bin/activate
export XRAY_DB=$HOME/dev2/lib/xray/prjxray-db/zynq7 PYTHONDONTWRITEBYTECODE=1
TMSPEC=$R/research/data/suite/board/tree/test_memory_10_s2.spec
lanesum() { # NAME: the lane's rows
  local L=$O/$1; log "$1: $(tail -1 $L/info.txt | cut -c1-200)"; grep -E "^final|^round" $L/info.txt | while read -r l; do log "  $l"; done
  log "  $(grep -h -E 'in-process rounds: ' $L/pnr.log | tail -1 | sed "s#$D/##g" | cut -c1-200)"
  grep -h -E "IN-PROCESS ROUND FAILED" $L/pnr.log | sed "s#$D/##g" | cut -c1-480 | while read -r l; do log "  $l"; done
  grep -h -E "TEST BUILD|xray in-process: .* did not resolve" $L/pnr.log | cut -c1-240 | head -3 | while read -r l; do log "  $l"; done
  log "  W rows in the rounds' verdict.tsv (both corners): $(cat $L/lane/sizer/*/r*/ca/rule_*/verdict.tsv 2>/dev/null | grep -c '^W')"
}
rcmp() { # TAG A_SIZER B_SIZER: cmp_round.py
  python3 $D/scratch/m5b/cmp_round.py $2 $3 > $O/$1.txt 2>&1
  log "  cmp_round $1: rc=$? $(tail -1 $O/$1.txt | cut -c1-200)"
  grep -E "^r[0-9]" $O/$1.txt | head -8 | cut -c1-400 | while read -r l; do log "    $l"; done
}
finals() { log "  $1: $(grep -E '^final' $2/info.txt)"; }
prune() { for L in "$@"; do [ -d $O/$L ] && [ ! -e $O/$L/KEEP ] && bash $D/repo/npnr/tools/prune_lane.sh $O/$L 2>&1 | sed "s#$D/##g" | while read -r l; do log "  $l"; done; done; log "  runs/ $(du -sh $D/runs | cut -f1), runs/m14 $(du -sh $O | cut -f1)"; }
TM=lane/sizer/bq_test_memory_10_2
dropwt() { # NAME: the lane's repo checkout (lane2.sh's wt/vb_lane, ~0.4 GB) goes as soon as the lane ends (runs/ is at its
  # cap); its round files, routed.json and arcs.tsv stay for the comparisons until prune()
  local W=$O/$1/lane/wt/vb_lane; [ -d $W ] && git -C $D/repo worktree remove --force $W && log "  removed the lane checkout of $1"; }
for step in ${@:-drv tm e ea d tm13 tmf}; do
  log "#### $step start ($(uptime | sed 's/.*load/load/'))"
  case $step in
    drv) bash $S/drv14.sh > $O/drv.out 2>&1; log "drv rc=$? (see drv.log)"; cat $O/drv.log >> $O/lanes.log ;;
    tm) bash $S/lane_m14.sh $TMSPEC tm_m14c $D/tc/m14c $R > $O/tm_lane.out 2>&1; log "tm lane rc=$?"; lanesum tm_m14c; dropwt tm_m14c
        finals "m13 tm_m13c" $D/runs/m13/tm_m13c; finals "rw tm_m11 (the step at rw's tree)" $D/runs/rw/tm_m11
        rcmp tm_cmp_m13c $D/runs/m13/tm_m13c/$TM $O/tm_m14c/$TM ;;
    e)  bash $S/lane_m14.sh $TMSPEC tm_m14t_e4 $D/tc/m14t $R XRAY_RC_NEGCTL=unresolved NEXTPNR_SIZER_INPROC_FAIL=3:nojson > $O/e4_lane.out 2>&1
        log "e4 lane rc=$?"; lanesum tm_m14t_e4; dropwt tm_m14t_e4; finals "tm_m14c" $O/tm_m14c
        rcmp e4_cmp $O/tm_m14c/$TM $O/tm_m14t_e4/$TM; prune tm_m14t_e4 ;;
    ea) if [ ! -d $R0 ]; then git -C $D/repo worktree add -q --detach $R0 ea5c9fd7c4c && mkdir -p $R0/build && cp -r $R/build/frontend $R0/build/ && log "  made runs/m14/res0 (ea5c9fd7c4c, clean, + build/frontend)"; fi
        log "  res0: $(git -C $R0 rev-parse --short=11 HEAD), $(git -C $R0 status --porcelain -uno | wc -l) tracked files changed"
        bash $S/lane_m14.sh $R0/research/data/suite/board/tree/test_memory_10_s2.spec tm_m14_ea5c $D/tc/m14 $R0 > $O/ea_lane.out 2>&1; log "ea lane rc=$?"; lanesum tm_m14_ea5c; dropwt tm_m14_ea5c
        log "  rounds refused by name (npnr-m13 named): $(grep -c 'IN-PROCESS ROUND FAILED (not supported: SZ_R .* is research ea5c9fd7c4c (v34.1c), whose rule tools.*npnr-m13 is the build for ea5c9fd7c4c' $O/tm_m14_ea5c/pnr.log)"
        finals "tm_m14c" $O/tm_m14c; rcmp ea_cmp $O/tm_m14c/$TM $O/tm_m14_ea5c/$TM; prune tm_m14_ea5c
        git -C $D/repo worktree remove --force $R0 && log "  removed the worktree runs/m14/res0" ;;
    d)  [ -e $D/runs/holddyn ] && { log "  runs/holddyn exists and is not this run's: d skipped"; continue; }
        bash $D/scratch/v34b/stage_m152.sh > $O/stage_m152.out 2>&1; log "ds: $(tr '\n' ' ' < $O/stage_m152.out | cut -c1-300)"
        for v in fix off; do
          E=(); [ $v = fix ] && E=(NEXTPNR_HOLD_FIX=1 NEXTPNR_HOLD_REPORT=$D/runs/holddyn/m14_m152_fix/hold_np.tsv)
          ( env | grep -E '^(NEXTPNR|RULEC|XRAY_RC|BD_)' || echo "no NEXTPNR_ / RULEC_ / XRAY_RC_ / BD_ variable" ) > $O/d_${v}_env.txt
          taskset -c 4,5 bash $M/holddyn/run_task.sh "m14_m152_$v" 152 "$D/tc/m14" "${E[@]}" > $O/d_$v.out 2>&1
          log "d $v: $(tr '\n' ' ' < $O/d_$v.out | sed "s#$D/##g" | cut -c1-700)"
          log "d $v vs m13's (runs/m13/d_keep/${v}_result.txt, nextpnr= masked): $(diff <(sed 's/nextpnr=[0-9a-f]* //' $D/runs/m13/d_keep/${v}_result.txt) <(sed 's/nextpnr=[0-9a-f]* //' $D/runs/holddyn/m14_m152_$v/result.txt) > /dev/null && echo SAME || echo DIFFER)"
        done
        mkdir -p $O/d_keep; for v in fix off; do for f in result.txt hold_fix.txt info.txt; do cp $D/runs/holddyn/m14_m152_$v/$f $O/d_keep/${v}_$f 2>/dev/null; done; done
        cp $D/runs/holddyn/manifest_local.txt $O/d_keep/ 2>/dev/null
        if [ -d $D/runs/holddyn/rtree ]; then git -C $D/repo worktree remove --force $D/runs/holddyn/rtree && log "  removed worktree runs/holddyn/rtree"; fi
        rm -rf $D/runs/holddyn && log "  deleted runs/holddyn (made by this step's stage_m152.sh)" ;;
    tm13) bash $S/lane_m14.sh $TMSPEC tm_m13s $D/tc/m13 $R > $O/tm13_lane.out 2>&1; log "tm13 lane rc=$?"; lanesum tm_m13s; dropwt tm_m13s
        log "  rounds refused by hash: $(grep -c 'IN-PROCESS ROUND FAILED (not supported: SZ_R .*: .*differs from research' $O/tm_m13s/pnr.log)"
        finals "tm_m14c" $O/tm_m14c; rcmp tm13_cmp $O/tm_m13s/$TM $O/tm_m14c/$TM ;;
    tmf) bash $S/lane_m14.sh $TMSPEC tm_m14 $D/tc/m14 $R > $O/tmf_lane.out 2>&1; log "tmf lane rc=$?"; lanesum tm_m14; dropwt tm_m14
        finals "tm_m13s (the step)" $O/tm_m13s; rcmp tmf_cmp $O/tm_m13s/$TM $O/tm_m14/$TM; rcmp tmf_cmp_c $O/tm_m14c/$TM $O/tm_m14/$TM
        prune tm_m14 tm_m13s tm_m14c ;;
  esac
  log "#### $step done"
done
touch $O/lanes.done
