#!/usr/bin/env bash
# pipe_chk.sh -- m15b: chk_m15b.sh on the 15 rounds in two streams: A on CPUs 6-7 at once, B on CPUs 4-5 after the builds
# (runs/m15b/builds.done).  Markers runs/m15b/chkA.done, chkB.done.
D=$HOME/dev2/proj/afpga-npnr; O=$D/runs/m15b; S=$D/scratch/m15b
( CPUS=6-7 bash $S/chk_m15b.sh cl_r1 a1_r1 pr_r1 pr_r2 pr_r3 tm_r1 tm_r3; touch $O/chkA.done ) &
( while [ ! -e $O/builds.done ]; do sleep 15; done; CPUS=4-5 bash $S/chk_m15b.sh cl_r4 if3_r1 lf_r1 pr_r4 pr_r5 pr_r6 tm_r2 tm_r4; touch $O/chkB.done ) &
wait
