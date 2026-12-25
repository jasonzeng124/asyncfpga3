#!/usr/bin/env bash
# pipe_v2.sh STREAM_A_PID -- after the builds: check-1 stream B (CPUs 2,3) and the NEG builds (CPUs 2,3, -O0); after stream A
# (PID) exits: the lanes (lanes_v2.sh, CPUs 4,5); after both streams: the row-level NEG 'unsorted' (neg_unsorted.sh).
D=$HOME/dev2/proj/afpga-npnr; O=$D/runs/m15/v2; S=$D/scratch/m15; A=$1
while [ ! -e $O/builds.done ]; do sleep 20; done
bash $S/rows_stream.sh 2,3 cl_r4 if3_r1 a1_r1 lf_r1 tm_r2 tm_r3 tm_r4 > $O/streamB.out 2>&1 &
B=$!
CPUS=2-3 bash $S/unit/negs.sh > $O/negs.log 2>&1
while kill -0 $A 2>/dev/null; do sleep 20; done
echo "stream A done $(date -u +%T)" >> $O/pipe.log
LANE_CPUS=4,5 bash $S/lanes_v2.sh >> $O/pipe.log 2>&1
wait $B; echo "stream B done $(date -u +%T)" >> $O/pipe.log
bash $S/neg_unsorted.sh > $O/neg_unsorted.log 2>&1
touch $O/pipe.done
