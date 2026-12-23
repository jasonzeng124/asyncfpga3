#!/bin/bash
# rescue_il3.sh RBPID -- if chainR1a's il3 rebuild (rb.sh RBPID, under a tool timeout) dies without writing its rc line,
# build it again (detached), and write chainR1a's 'il3 done' line that chainR1c waits for
RF=/tmp/bot/tmp/rf; T=/tmp/bot/tmp/wt_rulefast; P=$1
while kill -0 "$P" 2>/dev/null; do sleep 15; done
sleep 5
grep -q '^rc=' $RF/runs/il3/o/rb_task.txt && { echo "rescue: not needed $(date -u +%T)" >> $RF/rescue.log; exit 0; }
echo "rescue: rb.sh $P died without rc; rebuilding $(date -u +%T)" >> $RF/rescue.log
mv $RF/runs/il3/o/rebuild.txt $RF/runs/il3/o/rebuild_killed.txt 2>/dev/null
$RF/bin/rb.sh $T $T/research/data/v31/specs/x2/if_loop_3_s1.spec $RF/runs/il3/o rfil3 fresh
grep -q '^il3 done' $RF/chainR1a.log || echo "il3 done $(date -u +%T) (rescue)" >> $RF/chainR1a.log
echo "rescue: done $(date -u +%T)" >> $RF/rescue.log
