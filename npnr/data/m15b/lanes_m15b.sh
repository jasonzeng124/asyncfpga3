#!/usr/bin/env bash
# lanes_m15b.sh [STEP...] -- m15b check e's lanes: scratch/m15pre/lanes_m15.sh's steps d and e on the rebuilt pre-builds,
# bulk and log in runs/m15b (lanes.log), each against m15pre's records (runs/m15/d_keep, runs/m15/tm_m15t_e4 and
# runs/m15/tm_m15c, both pruned: routed.json / arcs.tsv / sdf / fasm by their outputs.md5).  Each flow lane under
# scratch/arm.lock (lane_m15b.sh / run_task.sh / stage_m152.sh take it), LANE_CPUS (default 4,5), nice 10; pruned after.
#   d   no environment: stage mul_example (scratch/v34b/stage_m152.sh: runs/holddyn/rtree), then mul_example s2 (task 152)
#       with tc/m15pre: hold fix on and off (no NEXTPNR_* at all); results kept in runs/m15b/d_keep; runs/holddyn removed
#   e   the test build's faults, tc/m15pret: XRAY_RC_NEGCTL=unresolved + NEXTPNR_SIZER_INPROC_FAIL=3:nojson, test_memory_10
#       s2 at the combined tree; against m15pre's e4 lane and tm_m15c
set -u
D=$HOME/dev2/proj/afpga-npnr; S=$D/scratch/m15b; O=$D/runs/m15b; P15=$D/runs/m15; R=$D/runs/m15/res; M=$D/repo/npnr/data
export LANE_CPUS=${LANE_CPUS:-4,5}
log() { echo "$(date -u +%T) $*" >> $O/lanes.log; }
. ~/.venvs/afpga/bin/activate
export XRAY_DB=$HOME/dev2/lib/xray/prjxray-db/zynq7 PYTHONDONTWRITEBYTECODE=1
TMSPEC=$R/research/data/suite/board/tree/test_memory_10_s2.spec
TM=lane/sizer/bq_test_memory_10_2
lanesum() { # NAME: the lane's rows
  local L=$O/$1; log "$1: $(tail -1 $L/info.txt | cut -c1-200)"; grep -E "^final|^round" $L/info.txt | while read -r l; do log "  $l"; done
  log "  $(grep -h -E 'in-process rounds: ' $L/pnr.log | tail -1 | sed "s#$D/##g" | cut -c1-200)"
  grep -h -E "IN-PROCESS ROUND FAILED" $L/pnr.log | sed "s#$D/##g" | cut -c1-480 | while read -r l; do log "  $l"; done
  grep -h -E "TEST BUILD|xray in-process: .* did not resolve" $L/pnr.log | cut -c1-240 | head -3 | while read -r l; do log "  $l"; done
  log "  W / F' rows in the rounds' verdict.tsv (both corners): $(cat $L/lane/sizer/*/r*/ca/rule_*/verdict.tsv 2>/dev/null | grep -c '^W') / $(cat $L/lane/sizer/*/r*/ca/rule_*/verdict.tsv 2>/dev/null | grep -c "F'")"
  log "  $(cat $L/time.txt 2>/dev/null)"
}
rcmp() { # TAG A_SIZER B_SIZER: cmp_round.py
  python3 $D/scratch/m5b/cmp_round.py $2 $3 > $O/$1.txt 2>&1
  log "  cmp_round $1: rc=$? $(tail -1 $O/$1.txt | cut -c1-200)"
  grep -E "^r[0-9]" $O/$1.txt | head -8 | cut -c1-400 | while read -r l; do log "    $l"; done
}
finals() { log "  $1: $(grep -E '^final' $2/info.txt)"; }
md5s() { # NAME: the lane's final outputs' md5 against m15pre's outputs.md5 of REF
  local L=$O/$1 ref=$2 n=0 bad=0
  while read -r m sz f; do
    case $f in *routed.json|*.fasm|*.sdf|*.bit|*/arcs.tsv) ;; *) continue ;; esac
    [ -e $L/$f ] || continue; n=$((n+1)); [ "$(md5sum < $L/$f | cut -c1-32)" = "$m" ] || { bad=$((bad+1)); log "    md5 differs: $f"; }
  done < $ref/outputs.md5
  log "  $1 outputs vs $(basename $ref)'s outputs.md5: $n compared, $bad differ"
}
prune() { for L in "$@"; do [ -d $O/$L ] && [ ! -e $O/$L/KEEP ] && bash $D/repo/npnr/tools/prune_lane.sh $O/$L 2>&1 | sed "s#$D/##g" | while read -r l; do log "  $l"; done; done; log "  runs/ $(du -sh $D/runs | cut -f1), runs/m15b $(du -sh $O | cut -f1)"; }
dropwt() { local W=$O/$1/lane/wt/vb_lane; [ -d $W ] && git -C $D/repo worktree remove --force $W && log "  removed the lane checkout of $1"; }
for step in ${@:-d e}; do
  log "#### $step start ($(uptime | sed 's/.*load/load/'))"
  case $step in
    e)  bash $S/lane_m15b.sh $TMSPEC tm_m15t_e4 $D/tc/m15pret $R XRAY_RC_NEGCTL=unresolved NEXTPNR_SIZER_INPROC_FAIL=3:nojson > $O/e4_lane.out 2>&1
        log "e4 lane rc=$?"; lanesum tm_m15t_e4; dropwt tm_m15t_e4
        finals "m15pre's tm_m15t_e4" $P15/tm_m15t_e4; finals "m15pre's tm_m15c" $P15/tm_m15c
        md5s tm_m15t_e4 $P15/tm_m15t_e4; md5s tm_m15t_e4 $P15/tm_m15c
        rcmp e4_cmp_e4pre $P15/tm_m15t_e4/$TM $O/tm_m15t_e4/$TM; rcmp e4_cmp_m15c $P15/tm_m15c/$TM $O/tm_m15t_e4/$TM
        prune tm_m15t_e4 ;;
    d)  [ -e $D/runs/holddyn ] && { log "  runs/holddyn exists and is not this run's: d skipped"; continue; }
        bash $D/scratch/v34b/stage_m152.sh > $O/stage_m152.out 2>&1; log "ds: $(tr '\n' ' ' < $O/stage_m152.out | cut -c1-300)"
        for v in fix off; do
          E=(); [ $v = fix ] && E=(NEXTPNR_HOLD_FIX=1 NEXTPNR_HOLD_REPORT=$D/runs/holddyn/m15_m152_fix/hold_np.tsv)
          ( env | grep -E '^(NEXTPNR|RULEC|XRAY_RC|BD_)' || echo "no NEXTPNR_ / RULEC_ / XRAY_RC_ / BD_ variable" ) > $O/d_${v}_env.txt
          taskset -c $LANE_CPUS bash $M/holddyn/run_task.sh "m15_m152_$v" 152 "$D/tc/m15pre" "${E[@]}" > $O/d_$v.out 2>&1
          log "d $v: $(tr '\n' ' ' < $O/d_$v.out | sed "s#$D/##g" | cut -c1-700)"
          log "d $v vs m15pre's (runs/m15/d_keep/${v}_result.txt, nextpnr= masked): $(diff <(sed 's/nextpnr=[0-9a-f]* //' $P15/d_keep/${v}_result.txt) <(sed 's/nextpnr=[0-9a-f]* //' $D/runs/holddyn/m15_m152_$v/result.txt) > /dev/null && echo SAME || echo DIFFER)"
          log "d $v vs m14's (runs/m14/d_keep/${v}_result.txt, nextpnr= masked): $(diff <(sed 's/nextpnr=[0-9a-f]* //' $D/runs/m14/d_keep/${v}_result.txt) <(sed 's/nextpnr=[0-9a-f]* //' $D/runs/holddyn/m15_m152_$v/result.txt) > /dev/null && echo SAME || echo DIFFER)"
        done
        mkdir -p $O/d_keep; for v in fix off; do for f in result.txt hold_fix.txt info.txt; do cp $D/runs/holddyn/m15_m152_$v/$f $O/d_keep/${v}_$f 2>/dev/null; done; done
        cp $D/runs/holddyn/manifest_local.txt $O/d_keep/ 2>/dev/null
        if [ -d $D/runs/holddyn/rtree ]; then git -C $D/repo worktree remove --force $D/runs/holddyn/rtree && log "  removed worktree runs/holddyn/rtree"; fi
        rm -rf $D/runs/holddyn && log "  deleted runs/holddyn (made by this step's stage_m152.sh)" ;;
  esac
  log "#### $step done"
done
touch $O/lanes.done
