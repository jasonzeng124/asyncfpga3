#!/usr/bin/env bash
# run2.sh -- m11's checks again on the final head 3e539126 (hold_fix keeps the xray model before v34.1b): the standalone
# drivers rebuilt (build_m11.sh drivers), post_build.sh (toolchain.sh x6, literals, farm source path), c2d4.sh (check 1,
# check 2 on all 12 rounds, the flow rounds, the trees), then lanes_m11.sh tm hn ab dv d e prune (ds: the staging of the
# first run stands, runs/holddyn/rtree at ec1908c88c).  All on CPUs 6-7, nice 10.  Log runs/m11/run2.log.
set -u
D=$HOME/dev2/proj/afpga-npnr; S=$D/scratch/m11; O=$D/runs/m11
log() { echo "$(date -u +%T) $*" >> $O/run2.log; }
log "drivers start"; bash $S/build_m11.sh drivers > $O/drivers3.log 2>&1; log "drivers rc=$? $(tail -1 $O/drivers3.log) warnings $(grep -c -i warning $O/drivers3.log)"
log "post_build start"; bash $S/post_build.sh > $O/post_build.log 2>&1; log "post_build rc=$?"
log "c2d4 start"; bash $S/c2d4.sh > $O/c2d4.out 2>&1; log "c2d4 rc=$?"
log "lanes start"; bash $S/lanes_m11.sh tm hn ab dv d e prune > $O/lanes.out 2>&1; log "lanes rc=$?"
log "after start"; bash $S/after.sh > $O/after.out 2>&1; log "after rc=$?"
touch $O/run2.done
