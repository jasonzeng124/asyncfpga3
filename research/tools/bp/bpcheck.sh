#!/usr/bin/env bash
# bpcheck.sh LIST WID OUTDIR -- the back-pressure check: research/tools/corner/splitcorner.sh's run (same rebuild, vectors,
# C oracle, points, runt monitor, verdict) with the kernel's output acknowledge held by a slow consumer in the GLS
# (research/tools/bp/gen_bp_force.py as PS_MON_GEN; research/tools/bp/README.md). Rows in OUTDIR/rows_WID.tsv as
# splitcorner's; each point's run.log holds the BPREL / BPLOST / BPSUMMARY lines, and OUTDIR/bp_WID.tsv gets one line per
# route and point with the last BPSUMMARY (held released waited late lost). BP_HOLD (ps, default 4000000): how long the
# acknowledge is held from the moment it is forced. SC_POINTS as splitcorner's; use "fast:0.046:0.0 mid:0.29:0.29"
# (README: at x 1.0 the bench harness misses its own clock).
set -uo pipefail
R=$(cd "$(dirname "$0")/../../.." && pwd)
export PS_MON_GEN=$R/research/tools/bp/gen_bp_force.py
export GATE_PLUSARGS="${GATE_PLUSARGS:-} +BP_HOLD=${BP_HOLD:-4000000}"
"$R/research/tools/corner/splitcorner.sh" "$@"; rc=$?
LIST=$1; WID=$2; OR=$3
while read -r SPEC; do
  [ -n "$SPEC" ] || continue
  K=$(sed -n 's/^K=//p' "$R/$SPEC"); S=$(sed -n 's/^SEED=//p' "$R/$SPEC")
  for d in "$OR/run/${K}_$S"/*/; do
    [ -f "$d/env/run.log" ] || continue
    printf '%s\t%s\t%s\t%s\n' "$K" "$S" "$(basename "$d")" "$(grep BPSUMMARY "$d/env/run.log" | tail -n 1)"
  done
done < "$LIST" >> "$OR/bp_$WID.tsv"
exit $rc
