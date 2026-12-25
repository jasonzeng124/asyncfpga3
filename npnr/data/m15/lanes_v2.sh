#!/usr/bin/env bash
# lanes_v2.sh [STEP...] -- m15 checks 3, 4 and 5 (scratch/m15pre/lanes_m15.sh with m15's toolchains tc/m15{,c,t} and
# research's landed tree runs/m15/res2 = 6b2bd388111); lanes in runs/m15/v2/NAME, each under scratch/arm.lock (lane_m15.sh /
# run_task.sh / gate_local.sh take it), LANE_CPUS (default 4,5), nice 10; pruned once their rows are logged.  Log
# runs/m15/v2/lanes.log.
#   if3s3  check 3a: if_loop_3 x2 s3, tc/m15c in-process: round 1's rule_slow proposal against research's gate-only rerun
#          (research/data/signoff/v341d/census/r1_sizer/gate_*: sizes 931e7a81 = HEAD's), route identity by arcs.tsv c7141c40
#   tm     check 3b: test_memory_10 s2, tc/m15c (compat) in-process
#   tm14   check 3b: the same with tc/m14 (refuses 6b2bd388111 by hash: every round is the step = research's Python); cmp_round
#   tmf    the same with tc/m15 (the flow build): its own roundings allowed; against the step
#   e      check 4: the test build's faults, tc/m15t: XRAY_RC_NEGCTL=unresolved + NEXTPNR_SIZER_INPROC_FAIL=3:nojson; against tm
#   d      check 4: mul_example s2 (task 152) with tc/m15, no environment and NEXTPNR_HOLD_FIX=1 (scratch/v34b/stage_m152.sh)
#   gate   check 5: scratch/farmcopy/gate_local.sh tc/m15 m15 (binary_search s1, sizer off: sdf 27c6fabb at 91.02 MHz); the gate
#          part of deliver.sh only (no literal list, never copy_tc.sh)
set -u
D=$HOME/dev2/proj/afpga-npnr; S=$D/scratch/m15pre; O=$D/runs/m15/v2; R=$D/runs/m15/res2; M=$D/repo/npnr/data
export LANE_CPUS=${LANE_CPUS:-4,5}
log() { echo "$(date -u +%T) $*" >> $O/lanes.log; }
. ~/.venvs/afpga/bin/activate
export XRAY_DB=$HOME/dev2/lib/xray/prjxray-db/zynq7 PYTHONDONTWRITEBYTECODE=1
TMSPEC=$R/research/data/suite/board/tree/test_memory_10_s2.spec
lanesum() {
  local L=$O/$1; log "$1: $(tail -1 $L/info.txt | cut -c1-200)"; grep -E "^final|^round" $L/info.txt | while read -r l; do log "  $l"; done
  log "  $(grep -h -E 'in-process rounds: ' $L/pnr.log | tail -1 | sed "s#$D/##g" | cut -c1-200)"
  grep -h -E "IN-PROCESS ROUND FAILED" $L/pnr.log | sed "s#$D/##g" | cut -c1-480 | while read -r l; do log "  $l"; done
  grep -h -E "TEST BUILD|xray in-process: .* did not resolve" $L/pnr.log | cut -c1-240 | head -3 | while read -r l; do log "  $l"; done
  log "  W / F' rows in the rounds' verdict.tsv (both corners): $(cat $L/lane/sizer/*/r*/ca/rule_*/verdict.tsv 2>/dev/null | grep -c '^W') / $(cat $L/lane/sizer/*/r*/ca/rule_*/verdict.tsv 2>/dev/null | grep -c "F'")"
  log "  $(cat $L/time.txt 2>/dev/null)"
}
rcmp() { python3 $D/scratch/m5b/cmp_round.py $2 $3 > $O/$1.txt 2>&1; log "  cmp_round $1: rc=$? $(tail -1 $O/$1.txt | cut -c1-200)"
  grep -E "^r[0-9]" $O/$1.txt | head -8 | cut -c1-400 | while read -r l; do log "    $l"; done; }
finals() { log "  $1: $(grep -E '^final' $2/info.txt)"; }
prune() { for L in "$@"; do [ -d $O/$L ] && [ ! -e $O/$L/KEEP ] && bash $D/repo/npnr/tools/prune_lane.sh $O/$L 2>&1 | sed "s#$D/##g" | while read -r l; do log "  $l"; done; done; log "  runs/ $(du -sh $D/runs | cut -f1), runs/m15 $(du -sh $D/runs/m15 | cut -f1)"; }
TM=lane/sizer/bq_test_memory_10_2
dropwt() { local W=$O/$1/lane/wt/vb_lane; [ -d $W ] && git -C $D/repo worktree remove --force $W && log "  removed the lane checkout of $1"; }
for step in ${@:-if3s3 tm tm14 tmf e d gate}; do
  log "#### $step start ($(uptime | sed 's/.*load/load/'))"
  case $step in
    if3s3) bash $S/lane_m15.sh $R/research/data/validation/specs/x2/if_loop_3_s3.spec v2/if3s3_c $D/tc/m15c $R > $O/if3s3_lane.out 2>&1
        log "if3s3 lane rc=$?"; lanesum if3s3_c; dropwt if3s3_c
        Z=$O/if3s3_c/lane/sizer/bq_if_loop_3_3/r1; G=$R/research/data/signoff/v341d/census/r1_sizer; K=$O/if3s3_r1; mkdir -p $K
        cp $Z/ca/rule_slow/sizes.vh $Z/ca/rule_slow/lines.tsv $Z/ca/rule_slow/negative_sized.tsv $Z/ca/rule_slow/signoff_rows.tsv $Z/ca/rule_slow/verdict.tsv $K/ 2>/dev/null
        log "  r1 route: routed.json md5 $(md5sum < $Z/routed.json | cut -c1-8) (research f2a50ced; creator-masked $(sed -E 's/"creator": "[^"]*"/"creator": ""/' $Z/routed.json | md5sum | cut -c1-8)), arcs.tsv $(md5sum < $Z/arcs.tsv | cut -c1-8) (research c7141c40)"
        log "  r1 rule_slow sizes.vh defines vs research gate_sizes.vh (931e7a81 = HEAD's): $(diff <(grep '^`define' $G/gate_sizes.vh) <(grep '^`define' $K/sizes.vh) > $K/sizes_vs_gate.diff && echo SAME || echo "DIFFER ($(grep -c '^[<>]' $K/sizes_vs_gate.diff) lines)"); vs full (F' sized, f18fdf88): $(diff <(grep '^`define' $G/full_sizes.vh) <(grep '^`define' $K/sizes.vh) > $K/sizes_vs_full.diff && echo SAME || echo "DIFFER ($(grep -c '^[<>]' $K/sizes_vs_full.diff) lines)")"
        for f in lines.tsv negative_sized.tsv signoff_rows.tsv; do log "  r1 rule_slow $f vs gate_$f: $(cmp -s $G/gate_$f $K/$f && echo SAME || echo "DIFFER ($(diff $G/gate_$f $K/$f | grep -c '^[<>]') lines)")"; done
        prune if3s3_c ;;
    tm) bash $S/lane_m15.sh $TMSPEC v2/tm_c $D/tc/m15c $R > $O/tm_lane.out 2>&1; log "tm lane rc=$?"; lanesum tm_c; dropwt tm_c ;;
    tm14) bash $S/lane_m15.sh $TMSPEC v2/tm_s $D/tc/m14 $R > $O/tm14_lane.out 2>&1; log "tm14 lane rc=$?"; lanesum tm_s; dropwt tm_s
        log "  rounds refused by hash: $(grep -c 'IN-PROCESS ROUND FAILED (not supported: SZ_R .*: .*differs from research' $O/tm_s/pnr.log)"
        finals "tm_c" $O/tm_c; rcmp tm14_cmp $O/tm_s/$TM $O/tm_c/$TM ;;
    tmf) bash $S/lane_m15.sh $TMSPEC v2/tm_f $D/tc/m15 $R > $O/tmf_lane.out 2>&1; log "tmf lane rc=$?"; lanesum tm_f; dropwt tm_f
        finals "tm_s (the step)" $O/tm_s; rcmp tmf_cmp $O/tm_s/$TM $O/tm_f/$TM; prune tm_f ;;
    e)  bash $S/lane_m15.sh $TMSPEC v2/tm_t_e4 $D/tc/m15t $R XRAY_RC_NEGCTL=unresolved NEXTPNR_SIZER_INPROC_FAIL=3:nojson > $O/e4_lane.out 2>&1
        log "e4 lane rc=$?"; lanesum tm_t_e4; dropwt tm_t_e4; finals "tm_c" $O/tm_c
        rcmp e4_cmp $O/tm_c/$TM $O/tm_t_e4/$TM; prune tm_t_e4 ;;
    d)  [ -e $D/runs/holddyn ] && { log "  runs/holddyn exists and is not this run's: d skipped"; continue; }
        bash $D/scratch/v34b/stage_m152.sh > $O/stage_m152.out 2>&1; log "ds: $(tr '\n' ' ' < $O/stage_m152.out | cut -c1-300)"
        for v in fix off; do
          E=(); [ $v = fix ] && E=(NEXTPNR_HOLD_FIX=1 NEXTPNR_HOLD_REPORT=$D/runs/holddyn/m15_m152_fix/hold_np.tsv)
          ( env | grep -E '^(NEXTPNR|RULEC|XRAY_RC|BD_)' || echo "no NEXTPNR_ / RULEC_ / XRAY_RC_ / BD_ variable" ) > $O/d_${v}_env.txt
          taskset -c $LANE_CPUS bash $M/holddyn/run_task.sh "m15_m152_$v" 152 "$D/tc/m15" "${E[@]}" > $O/d_$v.out 2>&1
          log "d $v: $(tr '\n' ' ' < $O/d_$v.out | sed "s#$D/##g" | cut -c1-700)"
          log "d $v vs m14's (runs/m14/d_keep/${v}_result.txt, nextpnr= masked): $(diff <(sed 's/nextpnr=[0-9a-f]* //' $D/runs/m14/d_keep/${v}_result.txt) <(sed 's/nextpnr=[0-9a-f]* //' $D/runs/holddyn/m15_m152_$v/result.txt) > /dev/null && echo SAME || echo DIFFER)"
        done
        mkdir -p $O/d_keep; for v in fix off; do for f in result.txt hold_fix.txt info.txt; do cp $D/runs/holddyn/m15_m152_$v/$f $O/d_keep/${v}_$f 2>/dev/null; done; done
        cp $D/runs/holddyn/manifest_local.txt $O/d_keep/ 2>/dev/null
        if [ -d $D/runs/holddyn/rtree ]; then git -C $D/repo worktree remove --force $D/runs/holddyn/rtree && log "  removed worktree runs/holddyn/rtree"; fi
        rm -rf $D/runs/holddyn && log "  deleted runs/holddyn (made by this step's stage_m152.sh)" ;;
    gate) mkdir -p $D/runs/gate
        if [ -e $D/runs/gate/m15 ]; then log "  runs/gate/m15 exists (not this run's): gate skipped"; continue; fi
        flock $D/scratch/arm.lock nice -n 10 taskset -c $LANE_CPUS $D/scratch/farmcopy/gate_local.sh $D/tc/m15 m15 > $O/gate_m15.txt 2>&1
        cp $O/gate_m15.txt $D/runs/gate/gate_m15.txt
        while read -r l; do log "  gate: $(echo "$l" | sed "s#$D/##g")"; done < $O/gate_m15.txt
        W=$(git -C $D/repo worktree list | grep -o "$D/runs/gate/m15/[^ ]*" | head -1); [ -n "$W" ] && git -C $D/repo worktree remove --force "$W" && log "  removed the gate checkout"
        rm -rf $D/runs/gate/m15 ;;
  esac
  log "#### $step done"
done
prune tm_c tm_s
touch $O/lanes.done
