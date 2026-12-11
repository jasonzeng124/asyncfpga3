#!/bin/bash
# runsc.sh WORKTREE RUNS TASK OUT -- audit T261: sc_v28s1.sh's body (splitcorner on one listed spec) run locally
W=$1; export RUNS=$2; TASK=$3; OUT=$4; mkdir -p "$RUNS" "$OUT"; cd "$W" || exit 1
export TC=$SHARED/research_tc/npnr_a18 BQ_FASM_REPORT=1; unset NEXTPNR_ASYNC_GRAPH
TC=$TC BD_TOOLCHAIN_LOG=/dev/null cells/verify/toolchain.sh > "$OUT/toolchain.txt" 2>&1 || { echo toolchain-fail > "$OUT/rows.tsv"; exit 0; }
mapfile -t SP < <(grep -v '^#' research/data/suite/board/sc_v28s1_list.txt)
L=$RUNS/list.txt; echo "${SP[$(( TASK - 1 ))]}" > "$L"; cat "$L" > "$OUT/spec.txt"
date -u +%FT%TZ > "$OUT/start.txt"
PNR_TIMEOUT=21600 RB_LOCKDIR=$RUNS/rb_locks research/tools/corner/splitcorner.sh "$L" $TASK "$RUNS/sc" > "$OUT/splitcorner.log" 2>&1
cat "$RUNS/sc"/rows_*.tsv > "$OUT/rows.tsv" 2>/dev/null
cp "$RUNS/sc"/bq/*.rebuild.txt "$OUT/" 2>/dev/null
date -u +%FT%TZ > "$OUT/end.txt"
