#!/bin/bash
# chainR1a: the routes for the R1 pass, built / unpacked by the R1 tree (/tmp/bot/tmp/wt_rulefast = ec90a65008 + R1 stack)
RF=/tmp/bot/tmp/rf; T=/tmp/bot/tmp/wt_rulefast; C=$T/research/data/tripfuse/board_cutall
echo "il3 start $(date -u +%T)" >> $RF/chainR1a.log
( $RF/bin/rb.sh $T $T/research/data/v31/specs/x2/if_loop_3_s1.spec $RF/runs/il3/o rfil3 fresh; echo "il3 done $(date -u +%T)" >> $RF/chainR1a.log ) &
for k in bs:binary_search mul:mul_example ms:memsum; do
  echo "${k%%:*} start $(date -u +%T)" >> $RF/chainR1a.log
  $RF/bin/rb.sh $T $C/${k#*:}_s1.spec $RF/runs/${k%%:*}/o rf${k%%:*}
  echo "${k%%:*} done $(date -u +%T) $(tail -n 1 $RF/runs/${k%%:*}/o/rebuild.txt)" >> $RF/chainR1a.log
done
wait
echo "chainR1a done $(date -u +%T)" >> $RF/chainR1a.log
