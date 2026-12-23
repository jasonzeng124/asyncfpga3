#!/bin/bash
# corpus.sh BIN OUTDIR [EXTRA rulec_cli args...] -- rulec_cli on every kept countloop sizer round (both bands) and
# compare.py against the round's kept tighten.log + report.txt.  One line per (round, band) in OUTDIR/summary.txt.
set -u
BIN=$1; OUT=$2; shift 2
N=~/dev2/proj/afpga-npnr
SRC=${RULEC_SRC:-$N/runs/rulec/src}   # a checkout of claude/research at 664229dd5e (README section 10)
mkdir -p "$OUT"
: > "$OUT/summary.txt"
for r in $N/runs/cyc4/fx/*/sizer/bq_countloop_*/r[1-6] $N/runs/cyc/fx/*/sizer/bq_countloop_*/r*; do
  [ -d "$r/ca" ] || continue
  for b in 0.20 0.31; do
    d=$r/ca/rule_$b
    id=$(echo "${r#$N/runs/}" | sed 's#/fx/#_#; s#/sizer/bq_countloop_[0-9]*/#_#')_$b
    if [ ! -f "$d/soak.sdf" ] || [ ! -f "$d/tighten.log" ]; then
      echo "$id MISSING" >> "$OUT/summary.txt"; continue
    fi
    nice -n 10 "$BIN" --sdf "$d/soak.sdf" --json "$r/routed.json" --rows "$OUT/$id.tsv" "$@" 2> "$OUT/$id.err"
    res=$(python3 "$N/scratch/rulec/compare.py" "$SRC" "$d" "$OUT/$id.tsv" 2>&1)
    echo "$res" > "$OUT/$id.cmp"
    t=$(grep '^time' "$OUT/$id.err" | sed 's/^time *//')
    o=$(grep -c '^order' "$OUT/$id.err")
    echo "$id $(echo "$res" | head -1) | order-notes $o | $t" >> "$OUT/summary.txt"
  done
done
