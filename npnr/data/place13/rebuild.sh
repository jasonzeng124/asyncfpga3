#!/bin/bash
# rebuild.sh SPEC... -- npnr place13: rebuild h13b's v34c routes (flow v34.1c, npnr m13) on the desk with research's
# board_rebuild.sh (the route's BUILD commit's code, nextpnr's in-place sizer; exit 0 only when the SDF and the trimmed
# FASM md5 are the farm's), then keep the routed JSON and the SDF of each route that rebuilt OK.
# Run from the top of a claude/research checkout (research/tools/suite/board_rebuild.sh, research/data/h13b/).
# Env: TC (the m13 toolchain), BQ_RUNS (work tree; its src/$BQ_LANE must already be a worktree at the spec's BUILD:
# board_rebuild.sh would otherwise prune the repository's worktree list), KEEP (where the routed files go).
set -u
: "${TC:?}" "${BQ_RUNS:?}" "${KEEP:?}"
export BQ_LANE=${BQ_LANE:-place13} COLUMNS=1000 JOBS=${JOBS:-2}
[ -e "$BQ_RUNS/src/$BQ_LANE/.git" ] || { echo "rebuild.sh: no worktree $BQ_RUNS/src/$BQ_LANE (make it first)"; exit 2; }
cells/verify/toolchain.sh 2>&1 | tail -3
mkdir -p "$KEEP"
for sp in "$@"; do
  K=$(sed -n 's/^K=//p' "$sp"); S=$(sed -n 's/^SEED=//p' "$sp"); b=$(basename "$sp" .spec)
  t0=$(date +%s)
  nice -n 10 research/tools/suite/board_rebuild.sh "$sp" > "$KEEP/$b.rebuild.log" 2>&1
  rc=$?
  H=$BQ_RUNS/hw/bq_${K}_$S
  echo "$(date -u +%FT%TZ) $b rc=$rc $(( $(date +%s) - t0 ))s: $(tail -1 "$KEEP/$b.rebuild.log" | cut -c1-200)"
  if [ $rc = 0 ]; then
    mkdir -p "$KEEP/$b"
    cp "$H/${K}_bench_gen_routed.json" "$H/${K}_bench_gen.sdf" "$KEEP/$b/"
    [ -f "$BQ_RUNS/r/bq_${K}_$S/xray.sdf" ] && cp "$BQ_RUNS/r/bq_${K}_$S/xray.sdf" "$KEEP/$b/"
    ( cd "$KEEP/$b" && md5sum ./* > md5.txt )
  fi
done
