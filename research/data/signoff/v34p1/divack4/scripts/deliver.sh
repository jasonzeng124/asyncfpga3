#!/bin/bash
# deliver.sh -- copy the final artifacts into keep/ (MANIFEST.txt is written separately, LAST, by manifest.sh)
set -eu
D=/tmp/bot/tmp/dv4; K=/orcd/scratch/orcd/012/zjason/afpga/shared/helpers/divack4/keep; R=$K/results
mkdir -p $R/n6_wip $R/final7 $K/tests $K/scripts
# superseded n6-era results -> results/n6_wip/ (old 15-case test output dropped)
for f in realneg.txt unit_n6main.txt unit_n6maind12.txt unit_cmp.txt rule_code_detail_head_main.txt rule_code_detail_n6_main.txt rule_code_detail_n6_main_d12.txt v33_check.txt; do
  [ -f $R/$f ] && mv $R/$f $R/n6_wip/$f; done
rm -f $R/ackcut_test.txt
cp $D/divack4_main.patch $D/divack4_d12.patch $K/
cp /tmp/bot/tmp/wt_dv4/research/data/signoff/tests/ackcut_checks_test.py $D/ix_d12_test.py $K/tests/
for f in $D/final7/*; do case $(basename $f) in run_unit_*.log) [ -s $f ] && cp $f $R/final7/;; *) cp $f $R/final7/;; esac; done
for t in n7 n7_main n7_d12; do cp $D/l34/out/unit_$t.txt $R/final7/unit_full_$t.txt; done
cp $D/apply_check.txt $D/hdup_check.txt $R/
cp $D/rule_codes.txt $R/rule_codes.txt
cp $D/rule_code_detail_8cca_main.txt $D/rule_code_detail_8cca_main_d12.txt $D/rule_code_detail_n7*.txt $R/ 2>/dev/null || true
{ echo "# v33_check (research/data/v33/v33_code.sh), $(date -u +%FT%TZ)"; echo "754cda21975 + n7: $(tail -n 1 $D/v33_wt_dv4n0.txt)"; echo "754cda21975 + n7 + main: $(tail -n 1 $D/v33_wt_dv4n.txt)";
  echo "NEG 754cda21975 + n7 with main's fingerprints.txt but n7's unpatched code: $(cut -c1-160 $D/v33_neg_n7.txt | tr '\n' ' ')"; } > $R/v33_check.txt
for a in N70 N7M N7D; do for n in il3 pr; do S=$D/rj/${a}_$n/out; T=$R/rejudge/${a}_$n; mkdir -p $T
  cp $S/gating.tsv $S/negative_slow.tsv $S/negative_fast.tsv $S/result.txt $S/verdict_slow.tsv $S/verdict_fast.tsv $T/
  for c in slow fast; do grep '^ACKCUT' $S/ca_$c.txt > $T/ackcut_$c.txt || true; done; done; done
{ echo "# n7 arms (final patches main 6add8ca1 / d12 3b80f9b0) on 754cda21975 + land341b stacks/n7 (d255e44a), same routes and SDFs, $(date -u +%FT%TZ):"
  for a in N70 N7M N7D; do for n in il3 pr; do echo "${a}_$n: $(sed 's/ race=[^ ]* / ... /' $R/rejudge/${a}_$n/result.txt)"; done; done; } > $D/summary_n7.txt
grep -q '^# n7 arms' $R/rejudge/SUMMARY.txt || cat $D/summary_n7.txt >> $R/rejudge/SUMMARY.txt
cp $D/scripts/final7.sh $D/scripts/final.sh $D/scripts/rj.sh $D/scripts/probe.py $D/scripts/probe_neg.py $D/scripts/run_unit_dv4.sh $D/scripts/sp.txt $D/scripts/emitcmp.sh $D/scripts/hdup_check.py $D/scripts/manifest.sh $D/scripts/deliver.sh $K/scripts/
cp $D/mut/mk.sh $K/scripts/mut_mk.sh
echo delivered
