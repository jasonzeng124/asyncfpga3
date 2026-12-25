#!/usr/bin/env bash
# lanes_if3.sh -- m15pre check 3, extra (after pipe_p.sh): polf's area effect in an in-process lane, the open item polf
# left (repo/npnr/data/polf/README.md 8.3): if_loop_3 x2 s1 (research/data/validation/specs/x2/if_loop_3_s1.spec), where
# research's polf evidence has ULINK_N30_UACK r1 -> r5 = 2, 1, 26, 1293, 1293 under the blind walk and 2, 1, 26, 26, 26
# under polf (research/data/signoff/polf/README.md; their route, m11).  Two lanes, each in-process all the way:
#   if3_m15c  tc/m15prec at the combined tree runs/m15/res (polf + F' + elem_arc + name orders)
#   if3_m14c  tc/m14c at m14's tree runs/m14/res (the blind walk: the control)
# Rows: rounds, elements, N30_UACK per round (both corners' rule sizes and the merged sizes.vh), final route.  Each lane
# under scratch/arm.lock (lane_m15.sh), LANE_CPUS (default 4-7), nice 10; checkout dropped and lane pruned after its rows.
# Log runs/m15/lanes.log (appended).
set -u
D=$HOME/dev2/proj/afpga-npnr; S=$D/scratch/m15pre; O=$D/runs/m15
export LANE_CPUS=${LANE_CPUS:-4-7}
log() { echo "$(date -u +%T) $*" >> $O/lanes.log; }
. ~/.venvs/afpga/bin/activate
export XRAY_DB=$HOME/dev2/lib/xray/prjxray-db/zynq7 PYTHONDONTWRITEBYTECODE=1
while [ ! -e $O/pipe_p.done ]; do sleep 30; done
Z=lane/sizer/bq_if_loop_3_1
for t in if3_m15c:$D/tc/m15prec:$D/runs/m15/res if3_m14c:$D/tc/m14c:$D/runs/m14/res; do
  n=${t%%:*}; r=${t#*:}; tc=${r%%:*}; res=${r#*:}
  log "#### $n start ($(uptime | sed 's/.*load/load/')): $(basename $tc) at $(echo $res | sed "s#$D/##")"
  bash $S/lane_m15.sh $res/research/data/validation/specs/x2/if_loop_3_s1.spec $n $tc $res > $O/${n}_lane.out 2>&1; log "$n lane rc=$?"
  L=$O/$n
  log "$n: $(tail -1 $L/info.txt | cut -c1-200)"; grep -E "^final|^round" $L/info.txt | while read -r l; do log "  $l"; done
  log "  $(grep -h -E 'in-process rounds: ' $L/pnr.log | tail -1 | sed "s#$D/##g" | cut -c1-200)"
  grep -h -E "IN-PROCESS ROUND FAILED" $L/pnr.log | sed "s#$D/##g" | cut -c1-300 | head -5 | while read -r l; do log "  $l"; done
  for rd in $(ls -d $L/$Z/r* 2>/dev/null | sort -V); do
    log "  $(basename $rd) N30_UACK: start $(grep -h 'ULINK_N30_UACK ' $rd/sizes.vh | awk '{print $3}') rule_slow $(grep -h 'ULINK_N30_UACK ' $rd/ca/rule_slow/sizes.vh 2>/dev/null | awk '{print $3}') rule_fast $(grep -h 'ULINK_N30_UACK ' $rd/ca/rule_fast/sizes.vh 2>/dev/null | awk '{print $3}') merged $(grep -h 'ULINK_N30_UACK ' $rd/ca/rule/sizes.vh 2>/dev/null | awk '{print $3}'); F' rows in verdict $(cat $rd/ca/rule_*/verdict.tsv 2>/dev/null | grep -c "F'"); status $(cat $rd/status.txt 2>/dev/null)"
  done
  log "  $(cat $L/time.txt 2>/dev/null)"
  W=$L/lane/wt/vb_lane; [ -d $W ] && git -C $D/repo worktree remove --force $W && log "  removed the lane checkout of $n"
  [ ! -e $L/KEEP ] && bash $D/repo/npnr/tools/prune_lane.sh $L 2>&1 | sed "s#$D/##g" | while read -r l; do log "  $l"; done
  log "  runs/ $(du -sh $D/runs | cut -f1), runs/m15 $(du -sh $O | cut -f1)"
  log "#### $n done"
done
touch $O/lanes_if3.done
