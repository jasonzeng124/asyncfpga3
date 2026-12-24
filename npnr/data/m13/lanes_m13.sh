#!/usr/bin/env bash
# lanes_m13.sh [STEP...] -- m13's lanes (scratch/m12/lanes_m12.sh with m13's toolchains), one after another, each flow lane
# under scratch/arm.lock (lane_m13.sh / run_task.sh / stage_m152.sh take it), pinned to CPUs 4-5, nice 10.  Waits for
# runs/m13/builds.done.  Log: runs/m13/lanes.log.  The patched tree is runs/rw/res (research 203da2033c2 + v34.1c parts).
#   d      check 4: stage mul_example (scratch/v34b/stage_m152.sh: runs/holddyn/rtree, a repo worktree at ec1908c88c +
#          dynsta), then mul_example s2 (task 152) with tc/m13: hold fix on and off (no NEXTPNR_* at all)
#   tm     test_memory_10 s2 (4 bd_mux: W sites) at the patched tree, tc/m13c, no environment: against rw's tm_rwc
#   e      check 5: the test build's faults, tc/m13t: XRAY_RC_NEGCTL=unresolved + NEXTPNR_SIZER_INPROC_FAIL=3:nojson, tm s2
#          at the patched tree; against tm_m13c
#   c2     check 5: divmodu s1 at research c2d4f478bc3 (runs/v341b/res) with tc/m13: every round refused by name, the
#          step runs; against dack's du_py (the c2d4f478bc3 step, KEEP)
#   du     check 3: divmodu s1 at the patched tree: tc/m13 (in-process) and tc/m12 (refuses the tree by hash: the step's
#          lane), compared round by round; both against du_py
#   pr     check 2/3: prime s1 (x2 spec; ack-cut sites AND W sites) at the patched tree, prime's fixture frontend copied
#          into runs/rw/res/build/frontend/prime: tc/m13 and tc/m12 (the step), compared round by round
#   duc    (added after the flow lanes) divmodu s1 at the patched tree with tc/m13c (compat), against du_m12 (the step)
#   prc    (added after the flow lanes) prime s1 at the patched tree with tc/m13c (compat), against pr_m12 (the step); the
#          fixture frontend copied in again and deleted after the lane
#   prune  d's result files to runs/m13/d_keep; prune_lane.sh on the lanes (after their rows are written)
set -u
D=$HOME/dev2/proj/afpga-npnr; S=$D/scratch/m13; O=$D/runs/m13; R=$D/runs/rw/res; M=$D/repo/npnr/data; RW=$D/runs/rw
DK=$D/runs/dack; V=$D/runs/v341b/res
log() { echo "$(date -u +%T) $*" >> $O/lanes.log; }
. ~/.venvs/afpga/bin/activate
export XRAY_DB=$HOME/dev2/lib/xray/prjxray-db/zynq7 PYTHONDONTWRITEBYTECODE=1
TMSPEC=$R/research/data/suite/board/tree/test_memory_10_s2.spec; DUSPEC=$R/research/data/suite/board/v20/divmodu_s1.spec
C2SPEC=$V/research/data/suite/board/v20/divmodu_s1.spec; PRSPEC=$R/research/data/validation/specs/x2/prime_s1.spec
while [ ! -e $O/builds.done ]; do sleep 20; done
lanesum() { # NAME: the lane's rows
  local L=$O/$1; log "$1: $(tail -1 $L/info.txt | cut -c1-200)"; grep -E "^final|^round" $L/info.txt | while read -r l; do log "  $l"; done
  log "  $(grep -h -E 'in-process rounds: ' $L/pnr.log | tail -1 | cut -c1-200)"
  grep -h -E "IN-PROCESS ROUND FAILED" $L/pnr.log | cut -c1-420 | while read -r l; do log "  $l"; done
  grep -h -E "floating-point residue|residue \(full precision\)" $L/pnr.log $L/lane/sizer/*/r*/ca/rule_*/report.txt 2>/dev/null | cut -c1-300 | sort | uniq -c | while read -r l; do log "  residue: $l"; done
  log "  residue lines: pnr.log $(grep -c 'floating-point residue' $L/pnr.log), report.txt $(cat $L/lane/sizer/*/r*/ca/rule_*/report.txt 2>/dev/null | grep -c 'residue (full precision)')"
  log "  ACKCUT lines (distinct, both corners, all rounds): $(cat $L/lane/sizer/*/r*/ca_*.txt 2>/dev/null | grep '^ACKCUT' | sort -u | wc -l) ($(cat $L/lane/sizer/*/r*/ca_*.txt 2>/dev/null | grep -c '^ACKCUT CUT') CUT lines)"
  log "  W rows in the rounds' verdict.tsv (both corners): $(cat $L/lane/sizer/*/r*/ca/rule_*/verdict.tsv 2>/dev/null | grep -c '^W\b\|	W ')"
}
rcmp() { # TAG A_SIZER B_SIZER: cmp_round.py
  python3 $D/scratch/m5b/cmp_round.py $2 $3 > $O/$1.txt 2>&1
  log "  cmp_round $1: rc=$? $(grep -c -i 'differ\|only in' $O/$1.txt) differ/only lines; $(tail -1 $O/$1.txt | cut -c1-200)"
  grep -i "differ\|only in" $O/$1.txt | head -12 | while read -r l; do log "    $l"; done
}
finals() { log "  $1: $(grep -E '^final' $2/info.txt)"; }
for step in ${@:-d tm e c2 du pr prune}; do
  log "#### $step start ($(uptime | sed 's/.*load/load/'))"
  case $step in
    d)  bash $D/scratch/v34b/stage_m152.sh > $O/stage_m152.out 2>&1; log "ds: $(tr '\n' ' ' < $O/stage_m152.out | cut -c1-600)"
        for v in fix off; do
          E=(); [ $v = fix ] && E=(NEXTPNR_HOLD_FIX=1 NEXTPNR_HOLD_REPORT=$D/runs/holddyn/m13_m152_fix/hold_np.tsv)
          ( env | grep -E '^(NEXTPNR|RULEC|XRAY_RC|BD_)' || echo "no NEXTPNR_ / RULEC_ / XRAY_RC_ / BD_ variable" ) > $O/d_${v}_env.txt
          taskset -c 4,5 bash $M/holddyn/run_task.sh "m13_m152_$v" 152 "$D/tc/m13" "${E[@]}" > $O/d_$v.out 2>&1
          log "d $v: $(tr '\n' ' ' < $O/d_$v.out | cut -c1-700)"
          F=$(ls $D/runs/holddyn/m13_m152_$v/dyn38/*/route/*.fasm 2>/dev/null | head -1)
          log "d $v files: fasm $( [ -n "$F" ] && md5sum < $F | cut -c1-12)"
          log "d $v vs m12's (runs/m12/d_keep/${v}_result.txt, nextpnr= masked): $(diff <(sed 's/nextpnr=[0-9a-f]* //' $D/runs/m12/d_keep/${v}_result.txt) <(sed 's/nextpnr=[0-9a-f]* //' $D/runs/holddyn/m13_m152_$v/result.txt) > /dev/null && echo SAME || echo DIFFER)"
        done ;;
    tm) bash $S/lane_m13.sh $TMSPEC tm_m13c $D/tc/m13c $R > $O/tm_lane.out 2>&1; log "tm lane rc=$?"; lanesum tm_m13c
        finals "rw tm_rwc" $RW/tm_rwc; finals "rw tm_m11 (the step)" $RW/tm_m11
        rcmp tm_cmp_rwc $RW/tm_rwc/lane/sizer/bq_test_memory_10_2 $O/tm_m13c/lane/sizer/bq_test_memory_10_2 ;;
    e)  bash $S/lane_m13.sh $TMSPEC tm_m13t_e4 $D/tc/m13t $R XRAY_RC_NEGCTL=unresolved NEXTPNR_SIZER_INPROC_FAIL=3:nojson > $O/e4_lane.out 2>&1
        log "e4 lane rc=$?"; lanesum tm_m13t_e4; finals "tm_m13c" $O/tm_m13c
        rcmp e4_cmp $O/tm_m13c/lane/sizer/bq_test_memory_10_2 $O/tm_m13t_e4/lane/sizer/bq_test_memory_10_2
        grep -h -E "xray in-process: .* did not resolve|TEST BUILD" $O/tm_m13t_e4/pnr.log | cut -c1-260 | head -4 | while read -r l; do log "  $l"; done ;;
    c2) bash $S/lane_m13.sh $C2SPEC du_m13_c2d4 $D/tc/m13 $V > $O/c2_lane.out 2>&1; log "c2 lane rc=$?"; lanesum du_m13_c2d4
        finals "du_py (the c2d4f478bc3 step)" $DK/du_py
        log "  rounds refused by name (npnr-m12 named): $(grep -c 'IN-PROCESS ROUND FAILED (not supported: SZ_R .* is research c2d4f478bc3 (v34.1b), which has no rule W.*npnr-m12 is the build for c2d4f478bc3' $O/du_m13_c2d4/pnr.log)"
        rcmp c2_cmp $DK/du_py/lane/sizer/bq_divmodu_1 $O/du_m13_c2d4/lane/sizer/bq_divmodu_1 ;;
    du) bash $S/lane_m13.sh $DUSPEC du_m13 $D/tc/m13 $R > $O/du_lane.out 2>&1; log "du m13 lane rc=$?"; lanesum du_m13
        bash $S/lane_m13.sh $DUSPEC du_m12 $D/tc/m12 $R > $O/du12_lane.out 2>&1; log "du m12 lane rc=$?"; lanesum du_m12
        finals "du_py (the c2d4f478bc3 step)" $DK/du_py
        rcmp du_cmp $O/du_m12/lane/sizer/bq_divmodu_1 $O/du_m13/lane/sizer/bq_divmodu_1
        rcmp du_cmp_py $DK/du_py/lane/sizer/bq_divmodu_1 $O/du_m13/lane/sizer/bq_divmodu_1 ;;
    pr) if [ ! -d $R/build/frontend/prime ]; then cp -r $R/research/data/validation/fixtures/frontend/prime $R/build/frontend/prime && log "  copied prime's fixture frontend into runs/rw/res/build/frontend/prime"; fi
        bash $S/lane_m13.sh $PRSPEC pr_m13 $D/tc/m13 $R > $O/pr_lane.out 2>&1; log "pr m13 lane rc=$?"; lanesum pr_m13
        bash $S/lane_m13.sh $PRSPEC pr_m12 $D/tc/m12 $R > $O/pr12_lane.out 2>&1; log "pr m12 lane rc=$?"; lanesum pr_m12
        finals "pr_py (the c2d4f478bc3 step)" $DK/pr_py
        rcmp pr_cmp $O/pr_m12/lane/sizer/bq_prime_1 $O/pr_m13/lane/sizer/bq_prime_1 ;;
    duc) bash $S/lane_m13.sh $DUSPEC du_m13c $D/tc/m13c $R > $O/duc_lane.out 2>&1; log "du m13c lane rc=$?"; lanesum du_m13c
        finals "du_m12 (the patched step)" $O/du_m12
        rcmp duc_cmp $O/du_m12/lane/sizer/bq_divmodu_1 $O/du_m13c/lane/sizer/bq_divmodu_1
        bash $D/repo/npnr/tools/prune_lane.sh $O/du_m13c 2>&1 | while read -r l; do log "  $l"; done ;;
    prc) cp=0; if [ ! -d $R/build/frontend/prime ]; then cp -r $R/research/data/validation/fixtures/frontend/prime $R/build/frontend/prime && cp=1 && log "  copied prime's fixture frontend into runs/rw/res/build/frontend/prime (again)"; fi
        bash $S/lane_m13.sh $PRSPEC pr_m13c $D/tc/m13c $R > $O/prc_lane.out 2>&1; log "pr m13c lane rc=$?"; lanesum pr_m13c
        finals "pr_m12 (the patched step)" $O/pr_m12; finals "pr_m13 (flow)" $O/pr_m13
        rcmp prc_cmp $O/pr_m12/lane/sizer/bq_prime_1 $O/pr_m13c/lane/sizer/bq_prime_1
        [ $cp = 1 ] && rm -rf $R/build/frontend/prime && log "  deleted the prime fixture copy again"
        bash $D/repo/npnr/tools/prune_lane.sh $O/pr_m13c 2>&1 | while read -r l; do log "  $l"; done ;;
    prune) mkdir -p $O/d_keep; for v in fix off; do cp $D/runs/holddyn/m13_m152_$v/result.txt $O/d_keep/${v}_result.txt 2>/dev/null
             cp $D/runs/holddyn/m13_m152_$v/hold_fix.txt $O/d_keep/${v}_hold_fix.txt 2>/dev/null; cp $D/runs/holddyn/m13_m152_$v/info.txt $O/d_keep/${v}_info.txt 2>/dev/null; done
           cp $D/runs/holddyn/manifest_local.txt $O/d_keep/ 2>/dev/null
           for L in tm_m13c tm_m13t_e4 du_m13_c2d4 du_m13 du_m12 pr_m13 pr_m12; do [ -d $O/$L ] && [ ! -e $O/$L/KEEP ] && bash $D/repo/npnr/tools/prune_lane.sh $O/$L 2>&1 | while read -r l; do log "  $l"; done; done ;;
  esac
  log "#### $step done"
done
[ -e $O/lanes.done ] || touch $O/lanes.done
