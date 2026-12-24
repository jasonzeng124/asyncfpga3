#!/usr/bin/env bash
# lanes_m10.sh [STEP...] -- m10's lanes and nextpnr checks, one after another, each flow lane under scratch/arm.lock
# (lane_m10.sh / run_task.sh take it), pinned to CPUs 6-7, nice 10.  Waits for runs/m10/builds.done.  Log:
# runs/m10/lanes.log.  Steps (default all):
#   tm     test_memory_10 s2, research c100d8aad5 (runs/m9/res1a), tc/m10c, no environment (the round is in-process
#          always since v34): against M5d's tm_pQ (the Python step every round): cmp_round.py, the final route md5s, the
#          routed JSON with tm_pQ's creator line ("Version 0.9.2-175-gaf4c829c", tc/m5d's) put back
#   hn     horner x8 s2, tc/m10 (flow), alone on CPUs 6-7 (runs/m10/pause holds checks_m10.sh between steps): round
#          times against m9's hn_m9, the route against hn_m9's, the residue lines
#   ds     stage mul_example (scratch/v34b/stage_m152.sh: runs/holddyn/rtree, a repo worktree at ec1908c88c + dynsta)
#   d      mul_example s2 (task 152) with tc/m10: hold fix on (NEXTPNR_HOLD_FIX=1 + NEXTPNR_HOLD_REPORT) and off (no
#          NEXTPNR_* at all: the no-env claim against tc/a21's fasm e71f3953af2f / npsdf cae4c5558502)
#   e      the test build's faults, tc/m10t: XRAY_RC_NEGCTL=unresolved (round 1: no in-process xray) +
#          NEXTPNR_SIZER_INPROC_FAIL=3:nojson (round 3: the sign-off's band, run_so, finds no routed JSON) on tm s2:
#          both rounds fall back to the step, the route and round files = tm's
#   prune  d's result files to runs/m10/d_keep; prune_lane.sh on the three lanes (after their rows are written)
set -u
D=$HOME/dev2/proj/afpga-npnr; S=$D/scratch/m10; O=$D/runs/m10; R=$D/runs/m9/res1a; M=$D/repo/npnr/data
log() { echo "$(date -u +%T) $*" >> $O/lanes.log; }
. ~/.venvs/afpga/bin/activate
export XRAY_DB=$HOME/dev2/lib/xray/prjxray-db/zynq7 PYTHONDONTWRITEBYTECODE=1
TMSPEC=$R/research/data/suite/board/tree/test_memory_10_s2.spec; HNSPEC=$R/research/data/suite/board/u8s1/horner_s2.spec
while [ ! -e $O/builds.done ]; do sleep 20; done
lanesum() { # NAME: the lane's rows
  local L=$O/$1; log "$1: $(tail -1 $L/info.txt | cut -c1-200)"; grep -E "^final|^round" $L/info.txt | while read -r l; do log "  $l"; done
  log "  $(grep -h -E 'in-process rounds: ' $L/pnr.log | tail -1 | cut -c1-200)"
  grep -h -E "IN-PROCESS ROUND FAILED" $L/pnr.log | cut -c1-260 | while read -r l; do log "  $l"; done
  grep -h -E "floating-point residue|residue \(full precision\)" $L/pnr.log $L/lane/sizer/*/r*/ca/rule_*/report.txt 2>/dev/null | cut -c1-300 | sort | uniq -c | while read -r l; do log "  residue: $l"; done
  log "  residue lines: pnr.log $(grep -c 'floating-point residue' $L/pnr.log), report.txt $(cat $L/lane/sizer/*/r*/ca/rule_*/report.txt 2>/dev/null | grep -c 'residue (full precision)')"
}
creator_md5() { # FILE VERSION: md5 of FILE with its creator line's version replaced
  sed '0,/"creator": /s/(Version [^)]*)/(Version '"$2"')/' "$1" | md5sum | cut -c1-8; }
for step in ${@:-tm hn ds d e prune}; do
  log "#### $step start ($(uptime | sed 's/.*load/load/'))"
  case $step in
    tm) bash $S/lane_m10.sh $TMSPEC tm_m10c $D/tc/m10c $R > $O/tm_lane.out 2>&1; log "tm lane rc=$?"; lanesum tm_m10c
        H=$O/tm_m10c/lane/hw/bq_test_memory_10_2; B=test_memory_10_bench_gen
        log "  routed.untrimmed with tm_pQ's creator line: $(creator_md5 $H/${B}_routed.untrimmed.json 0.9.2-175-gaf4c829c) (tm_pQ 523ffb8d); own creator: $(grep -m1 '"creator"' $H/${B}_routed.untrimmed.json | cut -c1-100)"
        python3 $D/scratch/m5b/cmp_round.py $D/runs/m5d/tm_pQ/lane/sizer/bq_test_memory_10_2 $O/tm_m10c/lane/sizer/bq_test_memory_10_2 > $O/tm_cmp.txt 2>&1
        log "  cmp_round vs tm_pQ: rc=$? $(grep -c -i 'differ\|only in' $O/tm_cmp.txt) differ/only lines; $(tail -1 $O/tm_cmp.txt | cut -c1-200)"
        grep -i "differ\|only in" $O/tm_cmp.txt | head -20 | while read -r l; do log "    $l"; done
        for r in 1 2 3 4; do for f in rule/sizes.vh rule_slow/sizes.vh rule_fast/sizes.vh; do
          a=$D/runs/m5d/tm_pQ/lane/sizer/bq_test_memory_10_2/r$r/ca/$f; b=$O/tm_m10c/lane/sizer/bq_test_memory_10_2/r$r/ca/$f
          if cmp -s <(sed "s|$D/runs/m5d/tm_pQ/lane/sizer/bq_test_memory_10_2/r$r|<RD>|g" $a) <(sed "s|$O/tm_m10c/lane/sizer/bq_test_memory_10_2/r$r|<RD>|g" $b); then x=SAME; else x=DIFFER; fi
          log "  r$r ca/$f vs tm_pQ (round dir masked): $x"; done; done ;;
    hn) touch $O/pause; while [ -e $O/step.running ]; do sleep 5; done; log "hn: checks paused ($(uptime | sed 's/.*load/load/'))"
        bash $S/lane_m10.sh $HNSPEC hn_m10 $D/tc/m10 $R > $O/hn_lane.out 2>&1; log "hn lane rc=$?"; rm -f $O/pause
        lanesum hn_m10; cat $O/hn_m10/time.txt >> $O/lanes.log
        grep -E "in-process round: |band (slow|fast):|xray in-process" $O/hn_m10/rounds.txt | cut -c1-240 > $O/hn_rounds.txt
        grep "in-process round: " $O/hn_m10/rounds.txt | sed 's/.*round \([0-9]*\): in-process round: \([^;]*\);.*/r\1 \2/' | head -8 | while read -r l; do log "  m10 $l"; done
        grep "in-process round: " $D/runs/m9/hn_m9/rounds.txt | sed 's/.*round \([0-9]*\): in-process round: \([^;]*\);.*/r\1 \2/' | head -8 | while read -r l; do log "  m9  $l"; done
        grep -h "in-process round: " $O/hn_m10/rounds.txt | grep -o "rule [0-9.]*s" | tr '\n' ' ' | sed 's/^/  m10 rule stage: /' >> $O/lanes.log; echo >> $O/lanes.log
        grep -h "in-process round: " $D/runs/m9/hn_m9/rounds.txt | grep -o "rule [0-9.]*s" | tr '\n' ' ' | sed 's/^/  m9  rule stage: /' >> $O/lanes.log; echo >> $O/lanes.log
        log "  hn_m9: $(grep '^final' $D/runs/m9/hn_m9/info.txt)" ;;
    ds) bash $D/scratch/v34b/stage_m152.sh > $O/stage_m152.out 2>&1; log "ds: $(tr '\n' ' ' < $O/stage_m152.out | cut -c1-600)" ;;
    d)  for v in fix off; do
          E=(); [ $v = fix ] && E=(NEXTPNR_HOLD_FIX=1 NEXTPNR_HOLD_REPORT=$D/runs/holddyn/m10_m152_fix/hold_np.tsv)
          ( env | grep -E '^(NEXTPNR|RULEC|XRAY_RC|BD_)' || echo "no NEXTPNR_ / RULEC_ / XRAY_RC_ / BD_ variable" ) > $O/d_${v}_env.txt
          taskset -c 6,7 bash $M/holddyn/run_task.sh "m10_m152_$v" 152 "$D/tc/m10" "${E[@]}" > $O/d_$v.out 2>&1
          log "d $v: $(tr '\n' ' ' < $O/d_$v.out | cut -c1-700)"
          F=$(ls $D/runs/holddyn/m10_m152_$v/dyn38/*/route/*.fasm 2>/dev/null | head -1); P=$(ls $D/runs/holddyn/m10_m152_$v/dyn38/*/route/*nextpnr*.sdf $D/runs/holddyn/m10_m152_$v/dyn38/*/route/*.sdf 2>/dev/null | head -3 | tr '\n' ' ')
          log "d $v files: fasm $F $( [ -n "$F" ] && md5sum < $F | cut -c1-12); sdfs: $(for p in $P; do echo "$(basename $p) $(md5sum < $p | cut -c1-12)"; done | tr '\n' ' ')"
          grep -h -E "fasm|npsdf|md5" $D/runs/holddyn/m10_m152_$v/result.txt 2>/dev/null | cut -c1-400 | while read -r l; do log "  $l"; done
        done ;;
    e)  bash $S/lane_m10.sh $TMSPEC tm_m10t_e4 $D/tc/m10t $R XRAY_RC_NEGCTL=unresolved NEXTPNR_SIZER_INPROC_FAIL=3:nojson > $O/e4_lane.out 2>&1
        log "e4 lane rc=$?"; lanesum tm_m10t_e4
        python3 $D/scratch/m5b/cmp_round.py $O/tm_m10c/lane/sizer/bq_test_memory_10_2 $O/tm_m10t_e4/lane/sizer/bq_test_memory_10_2 > $O/e4_cmp.txt 2>&1
        log "  cmp_round vs tm_m10c: rc=$? $(grep -c -i 'differ\|only in' $O/e4_cmp.txt) differ/only lines; $(tail -1 $O/e4_cmp.txt | cut -c1-200)"
        grep -i "differ\|only in" $O/e4_cmp.txt | head -10 | while read -r l; do log "    $l"; done
        grep -h -E "xray in-process: .* did not resolve|TEST BUILD" $O/tm_m10t_e4/pnr.log | cut -c1-260 | head -4 | while read -r l; do log "  $l"; done ;;
    prune) mkdir -p $O/d_keep; for v in fix off; do cp $D/runs/holddyn/m10_m152_$v/result.txt $O/d_keep/${v}_result.txt 2>/dev/null
             cp $D/runs/holddyn/m10_m152_$v/hold_fix.txt $O/d_keep/${v}_hold_fix.txt 2>/dev/null; cp $D/runs/holddyn/m10_m152_$v/info.txt $O/d_keep/${v}_info.txt 2>/dev/null; done
           cp $D/runs/holddyn/manifest_local.txt $O/d_keep/ 2>/dev/null
           bash $D/repo/npnr/tools/prune_lane.sh $O/tm_m10c $O/hn_m10 $O/tm_m10t_e4 2>&1 | while read -r l; do log "  $l"; done ;;
  esac
  log "#### $step done"
done
touch $O/lanes.done
