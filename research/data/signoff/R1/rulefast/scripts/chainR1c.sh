#!/bin/bash
# chainR1c: after chainR1b, the divider route (if_loop_3 s1 rebuilt by R1's tree: bdc/compute.py's LUT6_2 uhold):
# R1 vs R1F (SJK, CA_DEBUG_FOREIGN per arm), then NEG-c (R1F + 1 ps on the launch arcs of every cut graph) in mode S
RF=/tmp/bot/tmp/rf; cd $RF; T=/tmp/bot/tmp/wt_rulefast; SP=$T/research/data/v31/specs/x2/if_loop_3_s1.spec
export OT=$T NT=$RF/new
until grep -q '^il3 done' chainR1a.log && grep -q '^chainR1b done' chainR1b.log; do sleep 20; done
echo "il3 start $(date -u +%T)" >> chainR1c.log
bin/prep_cmp3.sh $SP runs/il3/o if_loop_3 1 il3 SJK
echo "il3 done $(date -u +%T)" >> chainR1c.log
echo "negc_il3 start $(date -u +%T)" >> chainR1c.log
NT=$RF/negc bin/cmp_rule3.sh $(cat cmp/il3/route.txt | grep -q REBUILT && echo cmp/il3/spec_untrimmed.spec || echo $SP) runs/il3/o/hw/bq_if_loop_3_1 runs/il3/o/r/bq_if_loop_3_1 $RF/cmp/negc_il3 S
echo "chainR1c done $(date -u +%T)" >> chainR1c.log
