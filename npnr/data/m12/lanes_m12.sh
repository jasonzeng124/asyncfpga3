#!/usr/bin/env bash
# lanes_m12.sh [STEP...] -- m12's lanes and nextpnr checks (scratch/m11/lanes_m11.sh with m12's toolchains, plus dack's
# lanes), one after another, each flow lane under scratch/arm.lock (lane_m12.sh / run_task.sh take it), pinned to CPUs
# 4-5, nice 10.  Waits for runs/m12/builds.done.  Log: runs/m12/lanes.log.  Steps:
#   tm     test_memory_10 s2, research c2d4f478bc3 (runs/v341b/res), tc/m12c, no environment: against m11's tm_m11c and
#          v341b's tm_cxx2 / tm_py (cmp_round.py, ca/rule*/sizes.vh whole files)
#   hn     horner x8 s2, tc/m12 (flow), no environment: rounds ok / fell back, round times, residue lines; vs m11's hn_m11
#   ab     A/B timing: standalone rulec_size --signoff (flow semantics) on cl_r1, m11 / m12 alternated
#   dvc    test_divui s1 (the fixture runs/v341b/divui's v20 spec), tc/m12c: every round in-process now; vs the fixture
#   dv     the same with tc/m12 (flow)
#   du     divmodu s1 (v20 spec), tc/m12c: in-process, against dack's du_py (the step, KEEP) and du_c (tc/dackc)
#   pr     prime s1 (x2 spec, research worktree runs/m12/res = c2d4f478bc3 + prime's fixture frontend), tc/m12t with
#          NEXTPNR_SIZER_XRAY_KEEP=1 (compat; the hook writes each round's xray SDF for the standalone check): against
#          dack's pr_py (the step; pruned: outputs.md5); then prime12.sh (the standalone rows) before pruning
#   ds     stage mul_example (scratch/v34b/stage_m152.sh: runs/holddyn/rtree, a repo worktree at ec1908c88c + dynsta)
#   d      mul_example s2 (task 152) with tc/m12: hold fix on and off (no NEXTPNR_* at all)
#   e      the test build's faults, tc/m12t: XRAY_RC_NEGCTL=unresolved + NEXTPNR_SIZER_INPROC_FAIL=3:nojson on tm s2
#   pa     the parallel-arc negative control in a lane: divmodu s1, tc/m12t, RULEC_NEG_ACKCUT=P: every round refuses the
#          ack-cut site and falls back to the step; the route against du_py's
#   prune  d's result files to runs/m12/d_keep; prune_lane.sh on the lanes (after their rows are written)
set -u
D=$HOME/dev2/proj/afpga-npnr; S=$D/scratch/m12; O=$D/runs/m12; R=$D/runs/v341b/res; M=$D/repo/npnr/data; V=$D/runs/v341b
M11=$D/runs/m11; DK=$D/runs/dack
log() { echo "$(date -u +%T) $*" >> $O/lanes.log; }
. ~/.venvs/afpga/bin/activate
export XRAY_DB=$HOME/dev2/lib/xray/prjxray-db/zynq7 PYTHONDONTWRITEBYTECODE=1
TMSPEC=$R/research/data/suite/board/tree/test_memory_10_s2.spec; HNSPEC=$R/research/data/suite/board/u8s1/horner_s2.spec
DVSPEC=$R/research/data/suite/board/v20/test_divui_s1.spec; DUSPEC=$R/research/data/suite/board/v20/divmodu_s1.spec
PRSPEC=$O/res/research/data/validation/specs/x2/prime_s1.spec
while [ ! -e $O/builds.done ]; do sleep 20; done
lanesum() { # NAME: the lane's rows
  local L=$O/$1; log "$1: $(tail -1 $L/info.txt | cut -c1-200)"; grep -E "^final|^round" $L/info.txt | while read -r l; do log "  $l"; done
  log "  $(grep -h -E 'in-process rounds: ' $L/pnr.log | tail -1 | cut -c1-200)"
  grep -h -E "IN-PROCESS ROUND FAILED" $L/pnr.log | cut -c1-400 | while read -r l; do log "  $l"; done
  grep -h -E "floating-point residue|residue \(full precision\)" $L/pnr.log $L/lane/sizer/*/r*/ca/rule_*/report.txt 2>/dev/null | cut -c1-300 | sort | uniq -c | while read -r l; do log "  residue: $l"; done
  log "  residue lines: pnr.log $(grep -c 'floating-point residue' $L/pnr.log), report.txt $(cat $L/lane/sizer/*/r*/ca/rule_*/report.txt 2>/dev/null | grep -c 'residue (full precision)')"
  log "  ACKCUT lines (distinct, both corners, all rounds): $(cat $L/lane/sizer/*/r*/ca_*.txt 2>/dev/null | grep '^ACKCUT' | sort -u | wc -l) ($(cat $L/lane/sizer/*/r*/ca_*.txt 2>/dev/null | grep -c '^ACKCUT CUT') CUT lines)"
}
rcmp() { # TAG A_SIZER B_SIZER: cmp_round.py
  python3 $D/scratch/m5b/cmp_round.py $2 $3 > $O/$1.txt 2>&1
  log "  cmp_round $1: rc=$? $(grep -c -i 'differ\|only in' $O/$1.txt) differ/only lines; $(tail -1 $O/$1.txt | cut -c1-200)"
  grep -i "differ\|only in" $O/$1.txt | head -12 | while read -r l; do log "    $l"; done
}
finals() { log "  $1: $(grep -E '^final' $2/info.txt)"; }
creator_md5() { sed '0,/"creator": /s/(Version [^)]*)/(Version '"$2"')/' "$1" | md5sum | cut -c1-8; }
for step in ${@:-tm hn dvc dv du pr ds d e pa ab prune}; do
  log "#### $step start ($(uptime | sed 's/.*load/load/'))"
  case $step in
    tm) bash $S/lane_m12.sh $TMSPEC tm_m12c $D/tc/m12c $R > $O/tm_lane.out 2>&1; log "tm lane rc=$?"; lanesum tm_m12c
        finals "m11 tm_m11c" $M11/tm_m11c; finals "v341b tm_cxx2" $V/tm_cxx2
        H=$O/tm_m12c/lane/hw/bq_test_memory_10_2; B=test_memory_10_bench_gen
        log "  routed.untrimmed with tm_cxx2's creator line: $(creator_md5 $H/${B}_routed.untrimmed.json 0.9.2-224-g0951e291) (tm_cxx2 abca1247); own creator: $(grep -m1 -o '"creator": "[^"]*"' $H/${B}_routed.untrimmed.json)"
        A=$V/tm_cxx2/lane/sizer/bq_test_memory_10_2; P=$V/tm_py/lane/sizer/bq_test_memory_10_2; Bq=$O/tm_m12c/lane/sizer/bq_test_memory_10_2
        rcmp tm_cmp $A $Bq; rcmp tm_cmp_py $P $Bq; rcmp tm_cmp_m11 $M11/tm_m11c/lane/sizer/bq_test_memory_10_2 $Bq
        m() { sed -E 's#corner_audit.py [^:]*:#corner_audit.py <RD>:#' "$1"; }
        for r in 1 2 3 4; do for f in rule/sizes.vh rule_slow/sizes.vh rule_fast/sizes.vh; do
          log "  r$r ca/$f (round dir masked): vs tm_py $(diff <(m $P/r$r/ca/$f) <(m $Bq/r$r/ca/$f) > /dev/null && echo SAME || echo DIFFER), vs tm_cxx2 $(diff <(m $A/r$r/ca/$f) <(m $Bq/r$r/ca/$f) > /dev/null && echo SAME || echo DIFFER)"; done; done ;;
    hn) bash $S/lane_m12.sh $HNSPEC hn_m12 $D/tc/m12 $R > $O/hn_lane.out 2>&1; log "hn lane rc=$?"
        lanesum hn_m12; cat $O/hn_m12/time.txt >> $O/lanes.log; finals "m11 hn_m11" $M11/hn_m11
        grep -E "in-process round: |band (slow|fast):|xray in-process|corner (slow|fast)" $O/hn_m12/rounds.txt | cut -c1-260 > $O/hn_rounds.txt
        grep "in-process round: " $O/hn_m12/rounds.txt | sed 's/.*round \([0-9]*\): in-process round: \([^;]*\);.*/r\1 \2/' | head -8 | while read -r l; do log "  m12 $l"; done
        grep -h "in-process round: " $O/hn_m12/rounds.txt | grep -o "in-process [0-9.]*s\|rule [0-9.]*s" | tr '\n' ' ' | sed 's/^/  m12 stages: /' >> $O/lanes.log; echo >> $O/lanes.log
        grep -h "in-process round: " $M11/hn_m11/rounds.txt | grep -o "in-process [0-9.]*s\|rule [0-9.]*s" | tr '\n' ' ' | sed 's/^/  m11 stages: /' >> $O/lanes.log; echo >> $O/lanes.log ;;
    ab) bash $S/ab_time.sh cl_r1 slow 2 m11 m12 > $O/ab_cl_r1_slow.txt 2>&1; bash $S/ab_time.sh cl_r1 fast 2 m11 m12 > $O/ab_cl_r1_fast.txt 2>&1
        cat $O/ab_cl_r1_slow.txt $O/ab_cl_r1_fast.txt | while read -r l; do log "  $l"; done ;;
    dvc|dv) t=m12; [ $step = dvc ] && t=m12c
        bash $S/lane_m12.sh $DVSPEC ${step}_$t $D/tc/$t $R > $O/${step}_lane.out 2>&1; log "$step lane rc=$?"; lanesum ${step}_$t
        finals "fixture" $V/divui; grep -E '^round' $V/divui/info.txt | while read -r l; do log "  fixture $l"; done
        rcmp ${step}_cmp $V/divui/lane/sizer/bq_test_divui_1 $O/${step}_$t/lane/sizer/bq_test_divui_1 ;;
    du) bash $S/lane_m12.sh $DUSPEC du_m12c $D/tc/m12c $R > $O/du_lane.out 2>&1; log "du lane rc=$?"; lanesum du_m12c
        finals "du_py (step)" $DK/du_py; finals "du_c (tc/dackc)" $DK/du_c
        rcmp du_cmp $DK/du_py/lane/sizer/bq_divmodu_1 $O/du_m12c/lane/sizer/bq_divmodu_1 ;;
    pr) bash $S/lane_m12.sh $PRSPEC pr_m12t $D/tc/m12t $O/res NEXTPNR_SIZER_XRAY_KEEP=1 > $O/pr_lane.out 2>&1; log "pr lane rc=$?"; lanesum pr_m12t
        finals "pr_py (step)" $DK/pr_py; finals "pr_c (tc/dackc)" $DK/pr_c
        grep -E '^round' $DK/pr_py/info.txt | while read -r l; do log "  pr_py $l"; done
        bash $S/prime12.sh > $O/prime12.txt 2>&1; log "prime12 rc=$?"; grep -E '^==|SAME|DIFFER|md5' $O/prime12.txt | cut -c1-220 | while read -r l; do log "  $l"; done ;;
    ds) bash $D/scratch/v34b/stage_m152.sh > $O/stage_m152.out 2>&1; log "ds: $(tr '\n' ' ' < $O/stage_m152.out | cut -c1-600)" ;;
    d)  for v in fix off; do
          E=(); [ $v = fix ] && E=(NEXTPNR_HOLD_FIX=1 NEXTPNR_HOLD_REPORT=$D/runs/holddyn/m12_m152_fix/hold_np.tsv)
          ( env | grep -E '^(NEXTPNR|RULEC|XRAY_RC|BD_)' || echo "no NEXTPNR_ / RULEC_ / XRAY_RC_ / BD_ variable" ) > $O/d_${v}_env.txt
          taskset -c 4,5 bash $M/holddyn/run_task.sh "m12_m152_$v" 152 "$D/tc/m12" "${E[@]}" > $O/d_$v.out 2>&1
          log "d $v: $(tr '\n' ' ' < $O/d_$v.out | cut -c1-700)"
          F=$(ls $D/runs/holddyn/m12_m152_$v/dyn38/*/route/*.fasm 2>/dev/null | head -1)
          log "d $v files: fasm $( [ -n "$F" ] && md5sum < $F | cut -c1-12)"
          grep -h -E "fasm|npsdf|md5" $D/runs/holddyn/m12_m152_$v/result.txt 2>/dev/null | cut -c1-400 | while read -r l; do log "  $l"; done
        done ;;
    e)  bash $S/lane_m12.sh $TMSPEC tm_m12t_e4 $D/tc/m12t $R XRAY_RC_NEGCTL=unresolved NEXTPNR_SIZER_INPROC_FAIL=3:nojson > $O/e4_lane.out 2>&1
        log "e4 lane rc=$?"; lanesum tm_m12t_e4
        rcmp e4_cmp $O/tm_m12c/lane/sizer/bq_test_memory_10_2 $O/tm_m12t_e4/lane/sizer/bq_test_memory_10_2
        grep -h -E "xray in-process: .* did not resolve|TEST BUILD" $O/tm_m12t_e4/pnr.log | cut -c1-260 | head -4 | while read -r l; do log "  $l"; done ;;
    pa) bash $S/lane_m12.sh $DUSPEC du_m12t_pa $D/tc/m12t $R RULEC_NEG_ACKCUT=P > $O/pa_lane.out 2>&1; log "pa lane rc=$?"; lanesum du_m12t_pa
        finals "du_py (step)" $DK/du_py
        log "  rounds refused on the parallel arc: $(grep -c 'IN-PROCESS ROUND FAILED (not supported: ack-cut site .*parallel arc' $O/du_m12t_pa/pnr.log)"
        rcmp pa_cmp $DK/du_py/lane/sizer/bq_divmodu_1 $O/du_m12t_pa/lane/sizer/bq_divmodu_1 ;;
    prune) mkdir -p $O/d_keep; for v in fix off; do cp $D/runs/holddyn/m12_m152_$v/result.txt $O/d_keep/${v}_result.txt 2>/dev/null
             cp $D/runs/holddyn/m12_m152_$v/hold_fix.txt $O/d_keep/${v}_hold_fix.txt 2>/dev/null; cp $D/runs/holddyn/m12_m152_$v/info.txt $O/d_keep/${v}_info.txt 2>/dev/null; done
           cp $D/runs/holddyn/manifest_local.txt $O/d_keep/ 2>/dev/null
           for L in tm_m12c hn_m12 dvc_m12c dv_m12 du_m12c pr_m12t tm_m12t_e4 du_m12t_pa; do [ -d $O/$L ] && bash $D/repo/npnr/tools/prune_lane.sh $O/$L 2>&1 | while read -r l; do log "  $l"; done; done ;;
  esac
  log "#### $step done"
done
touch $O/lanes.done
