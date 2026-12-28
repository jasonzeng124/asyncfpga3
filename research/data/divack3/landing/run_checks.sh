#!/bin/bash
# dv3land checks: knob-set audited tree (wtA) vs landed no-knob tree (wtL) on corpus rounds; landed vs the corpus reference
D=/tmp/bot/tmp/dv3land; C=/orcd/scratch/orcd/012/zjason/afpga/shared/helpers/rulepar/keep/corpus; T=/tmp/bot/repo/research/data/speed/rulec/tools
export TMPDIR=$D/tmp CA_JOBS=1
( CA_SCALE_EXACT=1 CERET_PRUNE_DEAD=1 bash $T/cand_run.sh $D/wtA $C/usqrt_s1_x2_r1.tar.xz $D/runs/A_usqrt; echo "A_usqrt done $(date -u +%T)" ) &
( bash $T/cand_run.sh $D/wtL $C/usqrt_s1_x2_r1.tar.xz $D/runs/L_usqrt; echo "L_usqrt done $(date -u +%T)" ) &
( bash $T/cand_run.sh $D/wtL $C/prime_1_0.tar.xz $D/runs/L_prime; echo "L_prime done $(date -u +%T)" ) &
wait
for r in usqrt; do python3 $T/rulec_cmp.py $C/usqrt_s1_x2_r1.tar.xz $D/runs/A_$r > $D/runs/cmp_A_$r.txt 2>&1; echo "cmp A_$r rc=$?"; done
python3 $T/rulec_cmp.py $C/usqrt_s1_x2_r1.tar.xz $D/runs/L_usqrt > $D/runs/cmp_L_usqrt.txt 2>&1; echo "cmp L_usqrt rc=$?"
python3 $T/rulec_cmp.py $C/prime_1_0.tar.xz $D/runs/L_prime > $D/runs/cmp_L_prime.txt 2>&1; echo "cmp L_prime rc=$?"
for f in rule_0.20/sizes.vh rule_0.31/sizes.vh rule/sizes.vh rule_0.20/negative_sized.tsv rule_0.31/negative_sized.tsv rule/negative_sized.tsv rule_0.20/lines.tsv rule_0.31/lines.tsv rule_0.20/verify.txt rule_0.31/verify.txt; do
  cmp -s $D/runs/A_usqrt/$f $D/runs/L_usqrt/$f && echo "A=L $f" || echo "A!=L $f"; done
echo ALLDONE $(date -u +%T)
