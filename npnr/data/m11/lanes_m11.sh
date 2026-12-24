#!/usr/bin/env bash
# lanes_m11.sh [STEP...] -- m11's lanes and nextpnr checks (scratch/m10/lanes_m10.sh at research c2d4f478bc3), one
# after another, each flow lane under scratch/arm.lock (lane_m11.sh / run_task.sh take it), pinned to CPUs 6-7, nice 10.
# Waits for runs/m11/builds.done and runs/m11/c2d4.done.  Log: runs/m11/lanes.log.  Steps (default all):
#   tm     test_memory_10 s2, research c2d4f478bc3 (runs/v341b/res), tc/m11c, no environment: against v341b's tm_cxx2
#          (tc/v341bc, pruned: its sizer tree's text files + outputs.md5) and tm_py (the Python step every round): the
#          final route md5s, the routed JSON with tm_cxx2's creator line (0.9.2-224-g0951e291) put back, cmp_round.py,
#          ca/rule*/sizes.vh whole files
#   hn     horner x8 s2, tc/m11 (flow), no environment: rounds ok / fell back, round times, the residue lines
#   ab     A/B timing: standalone rulec_size --signoff (flow semantics) on cl_r1 at c2d4f478bc3, v341b / m11 alternated
#   dv     test_divui s1 (v20 spec, the fixture runs/v341b/divui's), tc/m11: every round must refuse on uhold$LUT5 and fall
#          back; the route and rounds against the fixture's
#   ds     stage mul_example (scratch/v34b/stage_m152.sh: runs/holddyn/rtree, a repo worktree at ec1908c88c + dynsta)
#   d      mul_example s2 (task 152) with tc/m11: hold fix on and off (no NEXTPNR_* at all)
#   e      the test build's faults, tc/m11t: XRAY_RC_NEGCTL=unresolved + NEXTPNR_SIZER_INPROC_FAIL=3:nojson on tm s2
#   prune  d's result files to runs/m11/d_keep; prune_lane.sh on the lanes (after their rows are written)
set -u
D=$HOME/dev2/proj/afpga-npnr; S=$D/scratch/m11; O=$D/runs/m11; R=$D/runs/v341b/res; M=$D/repo/npnr/data; V=$D/runs/v341b
log() { echo "$(date -u +%T) $*" >> $O/lanes.log; }
. ~/.venvs/afpga/bin/activate
export XRAY_DB=$HOME/dev2/lib/xray/prjxray-db/zynq7 PYTHONDONTWRITEBYTECODE=1
TMSPEC=$R/research/data/suite/board/tree/test_memory_10_s2.spec; HNSPEC=$R/research/data/suite/board/u8s1/horner_s2.spec
DVSPEC=$R/research/data/suite/board/v20/test_divui_s1.spec
while [ ! -e $O/builds.done ] || [ ! -e $O/c2d4.done ]; do sleep 20; done
lanesum() { # NAME: the lane's rows
  local L=$O/$1; log "$1: $(tail -1 $L/info.txt | cut -c1-200)"; grep -E "^final|^round" $L/info.txt | while read -r l; do log "  $l"; done
  log "  $(grep -h -E 'in-process rounds: ' $L/pnr.log | tail -1 | cut -c1-200)"
  grep -h -E "IN-PROCESS ROUND FAILED" $L/pnr.log | cut -c1-300 | while read -r l; do log "  $l"; done
  grep -h -E "floating-point residue|residue \(full precision\)" $L/pnr.log $L/lane/sizer/*/r*/ca/rule_*/report.txt 2>/dev/null | cut -c1-300 | sort | uniq -c | while read -r l; do log "  residue: $l"; done
  log "  residue lines: pnr.log $(grep -c 'floating-point residue' $L/pnr.log), report.txt $(cat $L/lane/sizer/*/r*/ca/rule_*/report.txt 2>/dev/null | grep -c 'residue (full precision)')"
}
creator_md5() { sed '0,/"creator": /s/(Version [^)]*)/(Version '"$2"')/' "$1" | md5sum | cut -c1-8; }
for step in ${@:-tm hn ab dv ds d e prune}; do
  log "#### $step start ($(uptime | sed 's/.*load/load/'))"
  case $step in
    tm) bash $S/lane_m11.sh $TMSPEC tm_m11c $D/tc/m11c $R > $O/tm_lane.out 2>&1; log "tm lane rc=$?"; lanesum tm_m11c
        H=$O/tm_m11c/lane/hw/bq_test_memory_10_2; B=test_memory_10_bench_gen
        log "  tm_cxx2: $(grep '^final' $V/tm_cxx2/info.txt)"
        log "  routed.untrimmed with tm_cxx2's creator line: $(creator_md5 $H/${B}_routed.untrimmed.json 0.9.2-224-g0951e291) (tm_cxx2 abca1247); routed: $(creator_md5 $H/${B}_routed.json 0.9.2-224-g0951e291); own creator: $(grep -m1 -o '"creator": "[^"]*"' $H/${B}_routed.untrimmed.json)"
        A=$V/tm_cxx2/lane/sizer/bq_test_memory_10_2; P=$V/tm_py/lane/sizer/bq_test_memory_10_2; Bq=$O/tm_m11c/lane/sizer/bq_test_memory_10_2
        python3 $D/scratch/m5b/cmp_round.py $A $Bq > $O/tm_cmp.txt 2>&1
        log "  cmp_round vs tm_cxx2: rc=$? $(grep -c -i 'differ\|only in' $O/tm_cmp.txt) differ/only lines; $(tail -1 $O/tm_cmp.txt | cut -c1-200)"
        grep -i "differ\|only in" $O/tm_cmp.txt | head -20 | while read -r l; do log "    $l"; done
        python3 $D/scratch/m5b/cmp_round.py $P $Bq > $O/tm_cmp_py.txt 2>&1
        log "  cmp_round vs tm_py: rc=$? $(grep -c -i 'differ\|only in' $O/tm_cmp_py.txt) differ/only lines; $(tail -1 $O/tm_cmp_py.txt | cut -c1-200)"
        grep -i "differ\|only in" $O/tm_cmp_py.txt | head -20 | while read -r l; do log "    $l"; done
        m() { sed -E 's#corner_audit.py [^:]*:#corner_audit.py <RD>:#' "$1"; }
        for r in 1 2 3 4; do for f in rule/sizes.vh rule_slow/sizes.vh rule_fast/sizes.vh; do
          log "  r$r ca/$f (round dir masked): vs tm_py $(diff <(m $P/r$r/ca/$f) <(m $Bq/r$r/ca/$f) > /dev/null && echo SAME || echo DIFFER), vs tm_cxx2 $(diff <(m $A/r$r/ca/$f) <(m $Bq/r$r/ca/$f) > /dev/null && echo SAME || echo DIFFER)"; done; done ;;
    hn) bash $S/lane_m11.sh $HNSPEC hn_m11 $D/tc/m11 $R > $O/hn_lane.out 2>&1; log "hn lane rc=$?"
        lanesum hn_m11; cat $O/hn_m11/time.txt >> $O/lanes.log
        grep -E "in-process round: |band (slow|fast):|xray in-process|corner (slow|fast)" $O/hn_m11/rounds.txt | cut -c1-260 > $O/hn_rounds.txt
        grep "in-process round: " $O/hn_m11/rounds.txt | sed 's/.*round \([0-9]*\): in-process round: \([^;]*\);.*/r\1 \2/' | head -8 | while read -r l; do log "  m11 $l"; done
        grep "in-process round: " $D/runs/m10/hn_m10/rounds.txt | sed 's/.*round \([0-9]*\): in-process round: \([^;]*\);.*/r\1 \2/' | head -8 | while read -r l; do log "  m10 (c100d8aad5) $l"; done
        grep -h "in-process round: " $O/hn_m11/rounds.txt | grep -o "rule [0-9.]*s" | tr '\n' ' ' | sed 's/^/  m11 rule stage: /' >> $O/lanes.log; echo >> $O/lanes.log
        grep -h "in-process round: " $D/runs/m10/hn_m10/rounds.txt | grep -o "rule [0-9.]*s" | tr '\n' ' ' | sed 's/^/  m10 rule stage: /' >> $O/lanes.log; echo >> $O/lanes.log ;;
    ab) bash $S/ab_time.sh cl_r1 slow 2 > $O/ab_cl_r1_slow.txt 2>&1; bash $S/ab_time.sh cl_r1 fast 2 > $O/ab_cl_r1_fast.txt 2>&1
        cat $O/ab_cl_r1_slow.txt $O/ab_cl_r1_fast.txt | while read -r l; do log "  $l"; done ;;
    dv) bash $S/lane_m11.sh $DVSPEC dv_m11 $D/tc/m11 $R > $O/dv_lane.out 2>&1; log "dv lane rc=$?"; lanesum dv_m11
        log "  fixture: $(grep -E '^final' $V/divui/info.txt)"; grep -E '^round' $V/divui/info.txt | while read -r l; do log "  fixture $l"; done
        log "  fixture: $(grep -h -E 'in-process rounds: ' $V/divui/pnr.log | tail -1 | cut -c1-200)"
        grep -h "ack-cut site" $O/dv_m11/pnr.log | cut -c1-260 | sort | uniq -c | while read -r l; do log "  $l"; done
        python3 $D/scratch/m5b/cmp_round.py $V/divui/lane/sizer/bq_test_divui_1 $O/dv_m11/lane/sizer/bq_test_divui_1 > $O/dv_cmp.txt 2>&1
        log "  cmp_round vs the fixture: rc=$? $(grep -c -i 'differ\|only in' $O/dv_cmp.txt) differ/only lines; $(tail -1 $O/dv_cmp.txt | cut -c1-200)"
        grep -i "differ\|only in" $O/dv_cmp.txt | head -20 | while read -r l; do log "    $l"; done ;;
    ds) bash $D/scratch/v34b/stage_m152.sh > $O/stage_m152.out 2>&1; log "ds: $(tr '\n' ' ' < $O/stage_m152.out | cut -c1-600)" ;;
    d)  for v in fix off; do
          E=(); [ $v = fix ] && E=(NEXTPNR_HOLD_FIX=1 NEXTPNR_HOLD_REPORT=$D/runs/holddyn/m11_m152_fix/hold_np.tsv)
          ( env | grep -E '^(NEXTPNR|RULEC|XRAY_RC|BD_)' || echo "no NEXTPNR_ / RULEC_ / XRAY_RC_ / BD_ variable" ) > $O/d_${v}_env.txt
          taskset -c 6,7 bash $M/holddyn/run_task.sh "m11_m152_$v" 152 "$D/tc/m11" "${E[@]}" > $O/d_$v.out 2>&1
          log "d $v: $(tr '\n' ' ' < $O/d_$v.out | cut -c1-700)"
          F=$(ls $D/runs/holddyn/m11_m152_$v/dyn38/*/route/*.fasm 2>/dev/null | head -1)
          log "d $v files: fasm $F $( [ -n "$F" ] && md5sum < $F | cut -c1-12)"
          grep -h -E "fasm|npsdf|md5" $D/runs/holddyn/m11_m152_$v/result.txt 2>/dev/null | cut -c1-400 | while read -r l; do log "  $l"; done
        done ;;
    e)  bash $S/lane_m11.sh $TMSPEC tm_m11t_e4 $D/tc/m11t $R XRAY_RC_NEGCTL=unresolved NEXTPNR_SIZER_INPROC_FAIL=3:nojson > $O/e4_lane.out 2>&1
        log "e4 lane rc=$?"; lanesum tm_m11t_e4
        python3 $D/scratch/m5b/cmp_round.py $O/tm_m11c/lane/sizer/bq_test_memory_10_2 $O/tm_m11t_e4/lane/sizer/bq_test_memory_10_2 > $O/e4_cmp.txt 2>&1
        log "  cmp_round vs tm_m11c: rc=$? $(grep -c -i 'differ\|only in' $O/e4_cmp.txt) differ/only lines; $(tail -1 $O/e4_cmp.txt | cut -c1-200)"
        grep -i "differ\|only in" $O/e4_cmp.txt | head -10 | while read -r l; do log "    $l"; done
        grep -h -E "xray in-process: .* did not resolve|TEST BUILD" $O/tm_m11t_e4/pnr.log | cut -c1-260 | head -4 | while read -r l; do log "  $l"; done ;;
    prune) mkdir -p $O/d_keep; for v in fix off; do cp $D/runs/holddyn/m11_m152_$v/result.txt $O/d_keep/${v}_result.txt 2>/dev/null
             cp $D/runs/holddyn/m11_m152_$v/hold_fix.txt $O/d_keep/${v}_hold_fix.txt 2>/dev/null; cp $D/runs/holddyn/m11_m152_$v/info.txt $O/d_keep/${v}_info.txt 2>/dev/null; done
           cp $D/runs/holddyn/manifest_local.txt $O/d_keep/ 2>/dev/null
           for L in tm_m11c hn_m11 dv_m11 tm_m11t_e4; do [ -d $O/$L ] && bash $D/repo/npnr/tools/prune_lane.sh $O/$L 2>&1 | while read -r l; do log "  $l"; done; done ;;
  esac
  log "#### $step done"
done
touch $O/lanes.done
