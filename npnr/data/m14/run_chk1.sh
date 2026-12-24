#!/usr/bin/env bash
# run_chk1.sh -- check 1 again after the first pass (runs/m14/first_pass_no_prjxray: refm14.sh / round14.sh had TC=tc/m9,
# which is gone, so the in-net split could not import prjxray and failed closed on both sides); TC=tc/m14 now.
# The backslash fixture first, then tm r1-4, prime r1-6, countloop r1 / r4.  Log runs/m14/run.log.
set -u
D=$HOME/dev2/proj/afpga-npnr; O=$D/runs/m14; S=$D/scratch/m14
echo "$(date -u +%T) chk1 start ($(uptime | sed 's/.*load/load/'))" >> $O/run.log
bash $S/chk1_14.sh a1_r1 tm_r1 tm_r2 tm_r3 tm_r4 pr_r1 pr_r2 pr_r3 pr_r4 pr_r5 pr_r6 cl_r1 cl_r4
echo "$(date -u +%T) #### chk1 done" >> $O/run.log; touch $O/chk1.done
