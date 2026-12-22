#!/bin/bash
# finish.sh: when the fresh vvp of d6 META 0 ends, record it in $WD (persistent), compare it byte for byte with the
# generator's (HEAD, HEAD + held, the farm's), make the corrected reference and run gs_task.sh on it (expect SAME)
set -u
X=/tmp/bot/runs/gen_x7; WD=/orcd/scratch/orcd/012/zjason/afpga/shared/helpers/gen_x7; L=$WD/keep/late; mkdir -p $L/vvp_d6_m0
until grep -q 'vvp d6 META 0 done' $X/d6.log; do sleep 60; done
V=$X/vvp/d6_m0
cp $V/verdict.txt $V/benchres.txt $V/benchres_edge.txt $L/vvp_d6_m0/; cp $V/meas/env/run.log $L/vvp_d6_m0/run.log
{ echo "fresh vvp d6 META 0 (margin_gate.sh meas, GATE_TBATCH 62784; started $(grep 'vvp d6 META 0 start' $X/d6.log | cut -c1-20), ended $(grep 'vvp d6 META 0 done' $X/d6.log | cut -c1-20)): $(head -1 $V/verdict.txt)"
  for g in gen_head/d6_m0 gen_held/d6_m0 farm13/g/d6_m0 gs_trims/g/d6_m0; do
    printf '%-20s verdict %s benchres %s\n' $g "$(cmp -s $V/verdict.txt $X/$g/verdict.txt && echo IDENTICAL || echo DIFFERS)" "$(cmp -s $V/benchres.txt $X/$g/benchres.txt && echo IDENTICAL || echo DIFFERS)"
  done
  echo "reference row: $(grep '^verdict d6_m0' $X/ref_trims.ref)"; } > $L/cmp_d6.txt
python3 $X/mkfixref.py $WD/wt/research/data/speed/gen/suite/ref/fold64_s1_x4.ref - d6_m0=$V > $L/fold64_s1_x4.ref.fixed
python3 $X/mkfixref.py $WD/wt/research/data/speed/gen/suite/ref/fold64_s1_x4.ref $X/rungs d6_m0=$V > $X/ref_fixed.ref
cp $X/ref_fixed.ref $L/
echo "$(date -u +%FT%TZ) vvp d6 recorded; gs_task on ref_fixed.ref starting" >> $L/finish.log
until ! grep -L '^exit' $X/gs_*.wall | grep -q .; do sleep 60; done
J=2 $X/gs.sh fixed $X/ref_fixed.ref
mkdir -p $L/gs_fixed; for f in result.txt rows.tsv notes.txt edge.txt log.txt; do cp $X/gs_fixed/$f $L/gs_fixed/ 2>/dev/null; done; cp $X/gs_fixed.wall $L/gs_fixed/
{ echo; echo "## Late result ($(date -u +%FT%TZ), written by finish.sh)"; sed 's/^/- /' $L/cmp_d6.txt
  echo "- gs_task.sh (held tree) on the corrected reference (d6_m0 = this fresh vvp's verdict + benchres md5): $(cut -c1-260 $L/gs_fixed/result.txt)"; } >> $WD/REPORT.md
echo "$(date -u +%FT%TZ) done" >> $L/finish.log
