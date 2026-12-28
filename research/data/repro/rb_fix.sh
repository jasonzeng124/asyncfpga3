#!/usr/bin/env bash
# rb_fix.sh SPEC TAG -- the PATCHED board_rebuild.sh (wt_repro = origin/claude/research HEAD + the patch) on a pinned SPEC,
# private run dir / lane / rcache.  Prints one line.
set -uo pipefail
SPEC=$1; TAG=$2; W=/tmp/bot/tmp/wt_repro; RUN=/tmp/bot/tmp/repro_runs/$TAG
export TC=$SHARED/research_tc/npnr_a18 RCACHE_DIR=/tmp/bot/tmp/repro_rcache_fix BQ_RUNS=$RUN BQ_LANE=rf_$TAG JOBS=2
export TMPDIR=/tmp/bot/tmp/repro_tmp
mkdir -p "$RCACHE_DIR" "$RUN"; t0=$(date +%s)
( cd "$W" && taskset -c ${CPUS:-24,25} research/tools/suite/board_rebuild.sh ${FRESH:+--fresh} "$SPEC" ) > "$RUN/rb.txt" 2>&1
rc=$?
K=$(sed -n 's/^K=//p' "$W/$SPEC"); S=$(sed -n 's/^SEED=//p' "$W/$SPEC")
sdf=$(md5sum < "$RUN/hw/bq_${K}_$S/${K}_bench_gen.sdf" 2>/dev/null | cut -c1-8)
echo "$(date -u +%FT%TZ) $TAG FIX rc=$rc sdf=${sdf:-none} want=$(sed -n 's/^SDF=//p' "$W/$SPEC") wall=$(( $(date +%s) - t0 ))s :: $(grep -h '^board_rebuild: code of\|REFUSED' "$RUN/rb.txt" | head -1 | cut -c1-140) :: $(tail -1 "$RUN/rb.txt" | cut -c1-200)"
