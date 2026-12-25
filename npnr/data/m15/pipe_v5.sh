#!/usr/bin/env bash
# pipe_v5.sh -- the last three rounds of check 1, if time allows: after stream D (pr_r3 pr_r4) stream E on 4,5 = a1_r1 cl_r4;
# after stream C and neg_unsorted (pipe.log "neg_unsorted done" or "stream C done" + 6 min) stream F on 2,3 = if3_r1.
# Both stopped at 17:05 UTC if still running.
D=$HOME/dev2/proj/afpga-npnr; O=$D/runs/m15/v2; S=$D/scratch/m15
log() { echo "$(date -u +%T) $*" >> $O/pipe.log; }
killtree() { local P; P=$(pstree -p $1 2>/dev/null | grep -o '([0-9]*)' | tr -d '()' | tr '\n' ' '); [ -n "$P" ] && { kill -STOP $P; kill -TERM $P; kill -CONT $P; } 2>/dev/null; }
( sleep $(( $(date -d '17:05' +%s) - $(date +%s) )); log "17:05 deadline (v5): stopping streams E / F"; for f in $O/streamE.pid $O/streamF.pid; do [ -s $f ] && killtree $(cat $f); done ) &
DL=$!
( DP=$(cat $O/streamD.pid); while kill -0 $DP 2>/dev/null; do sleep 20; done
  log "stream E start (a1_r1 cl_r4, 4,5)"; bash $S/rows_stream.sh 4,5 a1_r1 cl_r4 > $O/streamE.out 2>&1 & echo $! > $O/streamE.pid; wait; log "stream E done" ) &
EP=$!
( CP=$(cat $O/streamC.pid); while kill -0 $CP 2>/dev/null; do sleep 20; done
  t=0; while ! grep -q "neg_unsorted done" $O/pipe.log && [ $t -lt 400 ]; do sleep 20; t=$((t+20)); done
  log "stream F start (if3_r1, 2,3)"; bash $S/rows_stream.sh 2,3 if3_r1 > $O/streamF.out 2>&1 & echo $! > $O/streamF.pid; wait; log "stream F done" ) &
FP=$!
wait $EP $FP; pkill -P $DL 2>/dev/null; kill $DL 2>/dev/null; touch $O/pipe5.done
