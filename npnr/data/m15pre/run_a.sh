#!/usr/bin/env bash
# run_a.sh -- m15pre stage A: reference chain A (prime r1-6 in order, then tm r1-4) on CPUs 6,7 while the builds run on 4,5
D=$HOME/dev2/proj/afpga-npnr; O=$D/runs/m15; S=$D/scratch/m15pre
CPUS=6,7 bash $S/refm15.sh pr_r1 pr_r2 pr_r3 pr_r4 pr_r5 pr_r6 tm_r1 tm_r2 tm_r3 tm_r4 >> $O/ref.log 2>&1
touch $O/refA.done
