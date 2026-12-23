#!/bin/bash
# corpus3.sh BIN OUTDIR [EXTRA rulec_cli args...] -- rulec_cli (M3: every rule of the base audit) on every kept
# countloop sizer round, both bands, and compare3.py against the round's kept logs and report.txt.  One line per
# (round, band) in OUTDIR/summary.txt.  COMPARE=0: run only (the tie-order experiment compares two runs itself).
set -u
BIN=$1; OUT=$2; shift 2
N=~/dev2/proj/afpga-npnr
SRC=${RULEC_SRC:-$N/runs/rulec3/src}   # a checkout of claude/research at 664229dd5e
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
    t=$(grep '^time' "$OUT/$id.err" | sed 's/^time *//')
    if [ "${COMPARE:-1}" = 0 ]; then echo "$id | $t" >> "$OUT/summary.txt"; continue; fi
    res=$(python3 "$N/scratch/rulec3/compare3.py" "$SRC" "$d" "$OUT/$id.tsv" "$OUT/$id.err" 2>&1)
    echo "$res" > "$OUT/$id.cmp"
    echo "$id $(echo "$res" | head -1) | $t" >> "$OUT/summary.txt"
  done
done
