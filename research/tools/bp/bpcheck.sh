#!/usr/bin/env bash
# bpcheck.sh LIST WID OUTDIR -- the back-pressure check: research/tools/corner/splitcorner.sh's run (same rebuild, vectors,
# C oracle, points, runt monitor, verdict) with the kernel's output acknowledge held by a slow consumer in the GLS
# (research/tools/bp/gen_bp_force.py as PS_MON_GEN; research/tools/bp/README.md). Rows in OUTDIR/rows_WID.tsv as
# splitcorner's; each point's run.log holds the BPREL / BPSUMMARY lines. BP_HOLD (ps, default 4000000): how long after the
# next call's request the acknowledge is released. SC_POINTS as splitcorner's (default: its slow and fast points).
set -uo pipefail
R=$(cd "$(dirname "$0")/../../.." && pwd)
export PS_MON_GEN=$R/research/tools/bp/gen_bp_force.py
export GATE_PLUSARGS="${GATE_PLUSARGS:-} +BP_HOLD=${BP_HOLD:-4000000}"
exec "$R/research/tools/corner/splitcorner.sh" "$@"
