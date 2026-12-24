#!/usr/bin/env bash
# run_m12.sh -- the m12 checks in order of value, one after another (CPUs 4-5, nice 10; lanes under scratch/arm.lock):
# c2d4.sh must have finished (started by hand after the drivers' build); dack12.sh (divmodu / divui standalone + the
# parallel-arc control on a real route), post_build.sh (waits for the three builds), lanes_m12.sh (tm, mul_example staging
# and hold fix / no env, divmodu, prime + prime12, horner, divui x2, the test-build faults, the parallel-arc lane, A/B,
# prune), after.sh (the flow round on the other 10), tests_m12.sh.  Log runs/m12/run.log.
set -u
D=$HOME/dev2/proj/afpga-npnr; S=$D/scratch/m12; O=$D/runs/m12
log() { echo "$(date -u +%T) $*" >> $O/run.log; }
while ! grep -q 'c2d4 rc=' $O/c2d4.out 2>/dev/null; do sleep 15; done
log "dack12 start"; bash $S/dack12.sh > $O/dack12.out 2>&1; log "dack12 rc=$?"
log "post_build start"; bash $S/post_build.sh > $O/post_build.log 2>&1; log "post_build rc=$?"
log "lanes start"; bash $S/lanes_m12.sh ${LANES:-tm ds d du pr hn dvc dv e pa ab prune} > $O/lanes.out 2>&1; log "lanes rc=$?"
log "after start"; bash $S/after.sh > $O/after.out 2>&1; log "after rc=$?"
log "tests start"; bash $S/tests_m12.sh > $O/tests.out 2>&1; log "tests rc=$?"
touch $O/run.done
