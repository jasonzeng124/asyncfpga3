#!/bin/bash
# chainR1d: prime s1 rebuilt by R1's tree (spec copy without BUILD/PIN: R1's bdc/compute.py), then after chainR1c:
# R1 vs R1F (S, J; CA_DEBUG_FOREIGN per arm) and NEG-c in mode S.  prime's A'j walks reach the walk_floor wrapper's cut
# branch (divack3 evidence: 'ACKCUT-walk_floor: cut 1 arc(s) into [...udivui0.uhold$LUT5]').
RF=/tmp/bot/tmp/rf; cd $RF; T=/tmp/bot/tmp/wt_rulefast; SP=$RF/specs/prime_s1_nobuild.spec
export OT=$T NT=$RF/new
echo "pr build start $(date -u +%T)" >> chainR1d.log
$RF/bin/rb.sh $T $SP $RF/runs/pr/o rfpr fresh
echo "pr build done $(date -u +%T) $(tail -n 1 runs/pr/o/rebuild.txt)" >> chainR1d.log
until grep -q '^chainR1c done' chainR1c.log; do sleep 20; done
echo "pr start $(date -u +%T)" >> chainR1d.log
bin/prep_cmp3.sh $SP runs/pr/o prime 1 pr SJ
echo "pr done $(date -u +%T)" >> chainR1d.log
echo "negc_pr start $(date -u +%T)" >> chainR1d.log
NT=$RF/negc bin/cmp_rule3.sh $(grep -q REBUILT cmp/pr/route.txt && echo cmp/pr/spec_untrimmed.spec || echo $SP) runs/pr/o/hw/bq_prime_1 runs/pr/o/r/bq_prime_1 $RF/cmp/negc_pr S
echo "chainR1d done $(date -u +%T)" >> chainR1d.log
