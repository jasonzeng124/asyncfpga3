#!/usr/bin/env bash
# pipe_q.sh -- m15pre stage Q on CPUs 4,5: after reference chain B (builds.sh's tail: if3_r1 cl_r1 cl_r4 a1_r1): the lfsrfind
# tie round's reference (refm15_lf.sh lf_r1), then chk1_15.sh on if3_r1 cl_r1 cl_r4 a1_r1 lf_r1.  Marker runs/m15/pipe_q.done.
D=$HOME/dev2/proj/afpga-npnr; O=$D/runs/m15; S=$D/scratch/m15pre
while [ ! -e $O/refB.done ]; do sleep 30; done
CPUS=4,5 bash $S/refm15_lf.sh lf_r1 >> $O/refB.log 2>&1
CPUS=4,5 bash $S/chk1_15.sh a1_r1 cl_r1 lf_r1 cl_r4 if3_r1 > $O/chk1_q.out 2>&1
touch $O/pipe_q.done
