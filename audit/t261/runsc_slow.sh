#!/bin/bash
# runsc_slow.sh WORKTREE LIST OUTROOT -- audit T261: splitcorner.sh's slow point only (x 1.0, lines 0.854) on a list of
# v28 specs, as sc_v28s1.sh runs it (BQ_FASM_REPORT=1, npnr_a18); the gsplit verdict is in OUTROOT/rows_1.tsv and each
# point's env/ is then re-run on the whole netlist by q5_run.sh.
W=$1; L=$2; O=$3; cd "$W" || exit 1
export TC=$SHARED/research_tc/npnr_a18 BQ_FASM_REPORT=1; unset NEXTPNR_ASYNC_GRAPH
SC_POINTS="slow:1.0:0.854" PNR_TIMEOUT=21600 RB_LOCKDIR=$O/rb_locks research/tools/corner/splitcorner.sh "$L" 1 "$O" > "$O/splitcorner.log" 2>&1
date -u +%FT%TZ > "$O/end.txt"
