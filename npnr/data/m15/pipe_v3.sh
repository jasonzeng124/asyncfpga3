#!/usr/bin/env bash
# pipe_v3.sh -- replaces pipe_v2.sh at 13:15 UTC: research's Python at 6b2bd388111 runs ~5-6x slower than m15pre's reference
# (pr_r1 ~32 min a round, cl_r4 ~50, if3_r1 ~2 h), so the 15 rounds no longer fit by 17:30.  Order now: stop stream A after
# pr_r1's round; the lanes (lanes_v2.sh) on CPUs 4,5; after the NEG builds, stream C on 2,3 = pr_r5 pr_r6 (the prime question)
# tm_r2 tm_r3 tm_r4 lf_r1 cl_r1; after the lanes, stream D on 4,5 = pr_r2 pr_r3 pr_r4; after C, neg_unsorted.sh.  Everything
# still running at 17:05 UTC is stopped (deadline 17:30).  cl_r4, if3_r1, a1_r1 are not run.
D=$HOME/dev2/proj/afpga-npnr; O=$D/runs/m15/v2; S=$D/scratch/m15; L6=$D/runs/m15/land/6b2bd388111; A=2718190; N=2730133
log() { echo "$(date -u +%T) $*" >> $O/pipe.log; }
killtree() { local P; P=$(pstree -p $1 2>/dev/null | grep -o '([0-9]*)' | tr -d '()' | tr '\n' ' '); [ -n "$P" ] && { kill -STOP $P; kill -TERM $P; kill -CONT $P; } 2>/dev/null; }
( sleep $(( $(date -d '17:05' +%s) - $(date +%s) )); log "17:05 deadline: stopping what is left"; for f in $O/streamC.pid $O/streamD.pid $O/lanes.pid; do [ -s $f ] && killtree $(cat $f); done ) &
echo $! > $O/deadline.pid
log "pipe_v3 start; waiting for pr_r1's round to end stream A"
while ! grep -q "== pr_r1 land round" $L6/rows.log; do kill -0 $A 2>/dev/null || break; sleep 15; done
sleep 5; killtree $A; sleep 2; rm -rf $L6/ref/pr_r2; log "stream A stopped after pr_r1"
LANE_CPUS=4,5 bash $S/lanes_v2.sh >> $O/pipe.log 2>&1 &
echo $! > $O/lanes.pid; LP=$!
while kill -0 $N 2>/dev/null; do sleep 15; done; log "NEG builds done"
bash $S/rows_stream.sh 2,3 pr_r5 pr_r6 tm_r2 tm_r3 tm_r4 lf_r1 cl_r1 > $O/streamC.out 2>&1 &
echo $! > $O/streamC.pid; CP=$!
wait $LP; log "lanes done"
bash $S/rows_stream.sh 4,5 pr_r2 pr_r3 pr_r4 > $O/streamD.out 2>&1 &
echo $! > $O/streamD.pid; DP=$!
wait $CP; log "stream C done"
[ -s $L6/ref/cl_r1/status.txt ] && sed -i 's/CPUS=2-5/CPUS=2,3/' $S/neg_unsorted.sh && bash $S/neg_unsorted.sh > $O/neg_unsorted.log 2>&1 && log "neg_unsorted done"
wait $DP; log "stream D done"
kill $(cat $O/deadline.pid) 2>/dev/null; pkill -P $(cat $O/deadline.pid) 2>/dev/null
touch $O/pipe.done
