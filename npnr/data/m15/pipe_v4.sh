#!/usr/bin/env bash
# pipe_v4.sh -- replaces pipe_v3.sh's tail at 13:23 UTC: the lanes wait on scratch/arm.lock (another session's smoke row), so
# stream D (pr_r2 pr_r3 pr_r4, CPUs 4,5) starts now instead of after the lanes; then, after stream C, neg_unsorted.sh.
# pipe_v3's 17:05 deadline subshell (deadline.pid) still stops streams C / D and the lanes by their pid files.
D=$HOME/dev2/proj/afpga-npnr; O=$D/runs/m15/v2; S=$D/scratch/m15; L6=$D/runs/m15/land/6b2bd388111
log() { echo "$(date -u +%T) $*" >> $O/pipe.log; }
log "pipe_v4 start: stream D now on 4,5"
bash $S/rows_stream.sh 4,5 pr_r2 pr_r3 pr_r4 > $O/streamD.out 2>&1 &
echo $! > $O/streamD.pid; DP=$!
C=$(cat $O/streamC.pid); LP=$(cat $O/lanes.pid)
while kill -0 $C 2>/dev/null; do sleep 20; done; log "stream C done"
[ -s $L6/ref/cl_r1/status.txt ] && sed -i 's/CPUS=2-5/CPUS=2,3/' $S/neg_unsorted.sh && taskset -c 2,3 bash $S/neg_unsorted.sh > $O/neg_unsorted.log 2>&1 && log "neg_unsorted done"
wait $DP; log "stream D done"
while kill -0 $LP 2>/dev/null; do sleep 20; done; log "lanes done"
DL=$(cat $O/deadline.pid); pkill -P $DL 2>/dev/null; kill $DL 2>/dev/null
touch $O/pipe.done
