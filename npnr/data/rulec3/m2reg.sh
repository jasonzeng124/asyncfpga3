#!/bin/bash
# M2 regression: rulec_cli --no-m3 (the final binary) against the M2 binary's corpus TSVs (runs/rulec/corpus_full).
N=~/dev2/proj/afpga-npnr; BIN=$1; OUT=$N/runs/rulec3/m2reg; mkdir -p $OUT; n=0; s=0
for r in $N/runs/cyc4/fx/*/sizer/bq_countloop_*/r[1-6] $N/runs/cyc/fx/*/sizer/bq_countloop_*/r*; do
  [ -d "$r/ca" ] || continue
  for b in 0.20 0.31; do
    d=$r/ca/rule_$b; [ -f "$d/soak.sdf" ] || continue
    id=$(echo "${r#$N/runs/}" | sed 's#/fx/#_#; s#/sizer/bq_countloop_[0-9]*/#_#')_$b
    nice -n 10 "$BIN" --no-m3 --sdf "$d/soak.sdf" --json "$r/routed.json" --rows "$OUT/$id.tsv" 2>/dev/null
    n=$((n+1)); cmp -s "$OUT/$id.tsv" "$N/runs/rulec/corpus_full/$id.tsv" && s=$((s+1)) || echo "differs: $id"
  done
done
echo "M2 regression (--no-m3 vs M2 binary corpus_full TSVs): $s/$n identical"
