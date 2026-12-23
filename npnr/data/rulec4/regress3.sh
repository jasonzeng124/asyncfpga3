#!/bin/bash
# regress3.sh BIN OUTDIR -- the M2/M3 rows (rulec_cli, default options) on every kept countloop band audit, compared
# byte for byte with M3's final rows (runs/rulec3/final/<id>.tsv, each SAME against the Python in M3).
set -u
BIN=$1; OUT=$2
N=~/dev2/proj/afpga-npnr
mkdir -p "$OUT"; : > "$OUT/summary.txt"
for r in $N/runs/cyc4/fx/*/sizer/bq_countloop_*/r[1-6] $N/runs/cyc/fx/*/sizer/bq_countloop_*/r*; do
  [ -d "$r/ca" ] || continue
  for b in 0.20 0.31; do
    d=$r/ca/rule_$b
    id=$(echo "${r#$N/runs/}" | sed 's#/fx/#_#; s#/sizer/bq_countloop_[0-9]*/#_#')_$b
    [ -f "$d/soak.sdf" ] || { echo "$id MISSING" >> "$OUT/summary.txt"; continue; }
    nice -n 10 "$BIN" --sdf "$d/soak.sdf" --json "$r/routed.json" --rows "$OUT/$id.tsv" 2> "$OUT/$id.err"
    if cmp -s "$OUT/$id.tsv" "$N/runs/rulec3/final/$id.tsv"; then v=SAME; else v=DIFF; fi
    echo "$id $v" >> "$OUT/summary.txt"
  done
done
