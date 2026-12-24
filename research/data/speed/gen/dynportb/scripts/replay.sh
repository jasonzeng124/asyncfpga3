#!/bin/bash
# replay.sh B SIM REF_SWEEP_SORTED OUTDIR -- every (period, META) row of the reference with the generator; writes
# OUTDIR/sweep.tsv in sweep38.sh's format (wall_s = the generator's) and OUTDIR/rows_cmp.tsv (columns 1-12 vs the ref)
B=$1; SIM=$2; REF=$3; OD=$4; mkdir -p $OD; : > $OD/sweep.tsv
D=$(dirname "$0")
while IFS=$'\t' read -r p m rest; do
  t0=$(date +%s.%N)
  h=$($D/run_gen.sh $B $SIM $p $m $OD)
  grep -q "VERDICT PASS" <<< "$h" || rm -rf $OD/mem_p${p}_m$m
  printf '%s\t%s\t%s\t%s\t%s\t%s\t%s\t%s\t%s\t%s\t%s\t%s\t%s\n' "$p" "$m" \
    "$(grep -oP 'VERDICT \K\w+' <<< "$h")" "$(grep -oP 'calls=\K\d+' <<< "$h")" "$(grep -oP 'right=\K\d+' <<< "$h")" \
    "$(grep -oP 'wrong_result=\K\d+' <<< "$h")" "$(grep -oP 'wrong_cycles=\K\d+' <<< "$h")" \
    "$(grep -oP 'hang=\K\d+' <<< "$h")" "$(grep -oP 'echo_bad=\K\d+' <<< "$h")" "$(grep -oP 'collision=\K\d+' <<< "$h")" \
    "$(grep -oP 'wrong_array=\K\d+' <<< "$h")" "$(grep -oP 'ran=\K\d+' <<< "$h")" "$(python3 -c "import time; print('%.2f' % (time.time() - $t0))")" >> $OD/sweep.tsv
done < $REF
paste <(cut -f1-12 $REF) <(cut -f1-12 $OD/sweep.tsv) | awk -F'\t' '{a=""; b=""; for (i=1;i<=12;i++) {a=a $i " "; b=b $(i+12) " "} print (a==b ? "SAME" : "DIFF") "\t" a "\t" b}' > $OD/rows_cmp.tsv
echo "rows $(wc -l < $REF) same $(grep -c ^SAME $OD/rows_cmp.tsv) diff $(grep -c ^DIFF $OD/rows_cmp.tsv)"
