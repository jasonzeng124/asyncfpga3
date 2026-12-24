#!/bin/bash
# chainR1e: prime s1 (R1-built route), mode S, with the walk DIGEST instrumentation (pt/digest.py) in BOTH arms:
# R1+digest vs R1F+digest, then the NEG: R1+digest vs R1F+NEG-c+digest
RF=/tmp/bot/tmp/rf; cd $RF; SP=$RF/cmp/pr/spec_untrimmed.spec; H=runs/pr/o/hw/bq_prime_1; RD=runs/pr/o/r/bq_prime_1
echo "dg_pr start $(date -u +%T)" >> chainR1e.log
OT=$RF/r1i NT=$RF/r1fi bin/cmp_rule3.sh $SP $H $RD $RF/cmp/dg_pr S
echo "dg_pr done $(date -u +%T)" >> chainR1e.log
OT=$RF/r1i NT=$RF/r1fin bin/cmp_rule3.sh $SP $H $RD $RF/cmp/dgneg_pr S
echo "chainR1e done $(date -u +%T)" >> chainR1e.log
