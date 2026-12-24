#!/usr/bin/env bash
# rb_at.sh COMMIT SPEC TAG -- board_rebuild.sh as it was at COMMIT, in a worktree at COMMIT (build/frontend = that
# commit's cloud/fixtures/frontend, as the farm fills it), private run dir / lane / rcache.  Prints one line.
set -uo pipefail
C=$1; SPEC=$2; TAG=$3
W=/tmp/bot/tmp/repro_wt/$TAG; RUN=/tmp/bot/tmp/repro_runs/$TAG
mkdir -p /tmp/bot/tmp/repro_wt /tmp/bot/tmp/repro_runs
if [ ! -d "$W" ]; then
  git -C /tmp/bot/repo worktree add -q --detach --no-checkout "$W" "$C" || exit 1
  git -C "$W" sparse-checkout set --no-cone '/*' '!/research/data/' '!/research/board/' "/$(dirname "$SPEC")/" \
     '/research/data/autorw/' '/research/data/suite/' '/research/data/validation/fixtures/' && git -C "$W" checkout -q || exit 1
fi
rm -rf "$W/build/frontend"; mkdir -p "$W/build"; cp -r "$W/cloud/fixtures/frontend" "$W/build/frontend"
export TC=$SHARED/research_tc/npnr_a18 RCACHE_DIR=/tmp/bot/tmp/repro_rcache_$TAG BQ_RUNS=$RUN BQ_LANE=rp_$TAG JOBS=2
export TMPDIR=/tmp/bot/tmp/repro_tmp
mkdir -p "$RCACHE_DIR" "$RUN"
t0=$(date +%s)
( cd "$W" && taskset -c ${CPUS:-24,25} research/tools/suite/board_rebuild.sh "$SPEC" ) > "$RUN/rb.txt" 2>&1
rc=$?
K=$(sed -n 's/^K=//p' "$W/$SPEC"); S=$(sed -n 's/^SEED=//p' "$W/$SPEC")
sdf=$(md5sum < "$RUN/hw/bq_${K}_$S/${K}_bench_gen.sdf" 2>/dev/null | cut -c1-8)
echo "$(date -u +%FT%TZ) $TAG commit=$C rc=$rc sdf=${sdf:-none} want=$(sed -n 's/^SDF=//p' "$W/$SPEC") wall=$(( $(date +%s) - t0 ))s :: $(tail -1 "$RUN/rb.txt" | cut -c1-160)"
