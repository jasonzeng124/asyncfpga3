#!/usr/bin/env bash
# run_m14.sh -- the m14 pipeline, one step after another on CPUs 4,5 (nice 10): builds (m14c, m14, m14t; the drivers were
# built first, by hand), post_build.sh (toolchain.sh, warnings, literals, srcchk), prep_a1.sh, check 1 (chk1_14.sh: the
# backslash fixture first, then tm r1-4, prime r1-6, countloop r1 / r4).  Log runs/m14/run.log.
set -u
D=$HOME/dev2/proj/afpga-npnr; O=$D/runs/m14; S=$D/scratch/m14
log() { echo "$(date -u +%T) $*" >> $O/run.log; }
log "start ($(uptime | sed 's/.*load/load/'))"
bash $S/builds.sh m14c m14 m14t >> $O/builds.log 2>&1; log "builds: $(tr '\n' ' ' < $O/builds.log | cut -c1-900)"
bash $S/post_build.sh > $O/post_build.log 2>&1; log "post_build done"
bash $S/prep_a1.sh > $O/prep_a1.log 2>&1; log "prep_a1: $(tr '\n' ' ' < $O/prep_a1.log)"
bash $S/chk1_14.sh a1_r1 tm_r1 tm_r2 tm_r3 tm_r4 pr_r1 pr_r2 pr_r3 pr_r4 pr_r5 pr_r6 cl_r1 cl_r4; log "chk1 done"
log "#### run_m14 done"; touch $O/run.done
