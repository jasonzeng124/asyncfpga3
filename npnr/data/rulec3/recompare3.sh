#!/bin/bash
# recompare3.sh OUTDIR -- compare3.py again over a finished corpus3.sh run (same TSVs, new summary.txt.new)
set -u
OUT=$1; N=~/dev2/proj/afpga-npnr; SRC=${RULEC_SRC:-$N/runs/rulec3/src}
: > "$OUT/summary.txt.new"
for t in "$OUT"/*.tsv; do
  id=$(basename "$t" .tsv); b=${id##*_}; r=${id%_*}
  case $r in cyc4_*) top=cyc4; rest=${r#cyc4_};; cyc_*) top=cyc; rest=${r#cyc_};; esac
  rd=${rest%_r*}; rn=r${rest##*_r}
  d=$(ls -d $N/runs/$top/fx/$rd/sizer/bq_countloop_*/$rn/ca/rule_$b 2>/dev/null | head -1)
  res=$(python3 "$N/scratch/rulec3/compare3.py" "$SRC" "$d" "$t" "$OUT/$id.err" 2>&1)
  echo "$res" > "$OUT/$id.cmp"
  echo "$id $(echo "$res" | head -1) | $(grep '^time' "$OUT/$id.err" | sed 's/^time *//')" >> "$OUT/summary.txt.new"
done
mv "$OUT/summary.txt.new" "$OUT/summary.txt"
