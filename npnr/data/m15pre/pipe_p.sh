#!/usr/bin/env bash
# pipe_p.sh -- m15pre stage P on CPUs 6,7: after reference chain A (run_a.sh) and the builds: post_build15.sh, chk1_15.sh
# on prime r1-6 and tm r1-4, drv15.sh, then lanes_m15.sh (LANE_CPUS 6,7).  Marker runs/m15/pipe_p.done.
D=$HOME/dev2/proj/afpga-npnr; O=$D/runs/m15; S=$D/scratch/m15pre
while [ ! -e $O/refA.done ] || [ ! -e $O/builds.done ]; do sleep 30; done
CPUS=6,7 bash $S/post_build15.sh > $O/post_build.log 2>&1
CPUS=6,7 bash $S/chk1_15.sh pr_r1 pr_r2 pr_r3 pr_r4 pr_r5 pr_r6 tm_r1 tm_r2 tm_r3 tm_r4 > $O/chk1_p.out 2>&1
CPUS=6,7 bash $S/drv15.sh > $O/drv.out 2>&1
LANE_CPUS=6,7 bash $S/lanes_m15.sh > $O/lanes.out 2>&1
touch $O/pipe_p.done
