#!/usr/bin/env bash
# run2_m12.sh -- the m12 checks on the final head 71652b66 (after 1cf94b1c's c2d4.sh and dack12.sh, whose drivers'
# behaviour 71652b66 does not change: the drivers are test builds, and 71652b66 only gates RULEC_DEBUG_FOREIGN and a
# message suffix behind NPNR_TEST_HOOKS).  Waits for runs/m12/builds.done; the fast driver checks again on the final
# drivers (research's ackcut tests, the synthetic and the real-route parallel-arc controls), post_build.sh, lanes_m12.sh,
# after.sh, tests_m12.sh.  CPUs 4-5, nice 10.  Log runs/m12/run.log.
set -u
D=$HOME/dev2/proj/afpga-npnr; S=$D/scratch/m12; O=$D/runs/m12; RC=$O/npnr/xilinx/rulec
log() { echo "$(date -u +%T) $*" >> $O/run.log; }
while [ ! -e $O/builds.done ]; do sleep 15; done
. ~/.venvs/afpga/bin/activate; export PYTHONDONTWRITEBYTECODE=1
log "final drivers: ackcut tests"
nice -n 10 taskset -c 4,5 python3 $D/scratch/dack/ackcut_tests.py $D/runs/v341b/res $RC/ackcut_cli $O/t2 > $O/t2_final.txt 2>&1
nice -n 10 taskset -c 4,5 python3 $D/scratch/dack/ixd12_tests.py $D/runs/v341b/res $RC/ackcut_cli $O/t2ix > $O/t2ix_final.txt 2>&1
log "  $(tail -n1 $O/t2_final.txt); $(tail -n1 $O/t2ix_final.txt); vs dack's: $(cmp -s $D/runs/dack/t2.txt $O/t2_final.txt && echo SAME || echo DIFFER) / $(cmp -s $D/runs/dack/t2ix.txt $O/t2ix_final.txt && echo SAME || echo DIFFER)"
nice -n 10 taskset -c 4,5 python3 $S/parallel_synth.py $D/runs/v341b/res $RC/ackcut_cli $O/pa_synth > $O/pa_synth_final.txt 2>&1
log "  pa_synth vs 1cf94b1c's: $(cmp -s $O/pa_synth.txt $O/pa_synth_final.txt && echo SAME || echo DIFFER)"
bash $S/pa_route.sh > $O/pa_route_final.txt 2>&1; log "  pa_route vs 1cf94b1c's: $(cmp -s $O/pa_route.txt $O/pa_route_final.txt && echo SAME || echo DIFFER)"
log "post_build start"; bash $S/post_build.sh > $O/post_build.log 2>&1; log "post_build rc=$?"
log "lanes start"; bash $S/lanes_m12.sh ${LANES:-tm ds d du pr hn dvc dv e pa ab prune} > $O/lanes.out 2>&1; log "lanes rc=$?"
log "after start"; bash $S/after.sh > $O/after.out 2>&1; log "after rc=$?"
log "tests start"; bash $S/tests_m12.sh > $O/tests.out 2>&1; log "tests rc=$?"
touch $O/run.done
