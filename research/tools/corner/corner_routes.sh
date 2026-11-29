#!/usr/bin/env bash
# corner_routes.sh LIST WID OUTROOT CORNER... -- one worker of the corner restatement (research/data/corner/README.md).
# LIST: board_rebuild.sh specs, one path per line.  For each: rebuild the route byte for byte (board_rebuild.sh: sdf and
# trimmed fasm must equal the spec's, else no row), then research/tools/corner/p_corner.sh at every CORNER, in parallel,
# on the kernel's period vector as suite_one.sh picks it (its "case $K in ... esac" block, read from suite_one.sh as
# board_suite.sh reads it, so the two cannot drift); VEC=all (env) runs the gate's vector file instead (for kernels
# whose P is a fit of call latency on trip count).  Appends one line per route to OUTROOT/rows_WID.tsv:
#   K  SEED  spec's recorded P  then  corner=P  for each corner  (P=NA: no period found)
# Work: OUTROOT/bq (builds; worktree lane cw_WID), OUTROOT/pc/K_S_CORNER (runs).  Needs cells/verify/toolchain.sh passing
# (board_rebuild.sh checks it before every build).
set -uo pipefail
LIST=$1; WID=$2; OR=$3; shift 3; CORNERS=("$@")
R=$(cd "$(dirname "$0")/../../.." && pwd)
mkdir -p "$OR/bq" "$OR/pc"; OR=$(cd "$OR" && pwd)
CASE=$(sed -n '/^case \$K in$/,/^esac$/p' "$R/research/tools/suite/suite_one.sh")
[ -n "$CASE" ] || { echo "corner_routes: no vector block in suite_one.sh"; exit 2; }
while read -r SPEC; do
  [ -n "$SPEC" ] || continue
  K=$(sed -n 's/^K=//p' "$SPEC" | head -1); S=$(sed -n 's/^SEED=//p' "$SPEC" | head -1)
  PR=$(head -1 "$SPEC" | grep -oP '(?<=P=)\S+(?=;)' || echo NA)
  # at most RB_SLOTS rebuilds at once on the machine (default 3, slot = WID mod RB_SLOTS, a lock under RB_LOCKDIR): nextpnr
  # runs as many threads as the machine has, so a dozen at once never finish inside build_bench.sh's per-seed limit;
  # that limit is raised as suite_one.sh raises it
  # resume (2026-11-29): a route with a row in any rows_*.tsv is done; a rebuild whose log says OK and whose sdf still
  # has the spec's md5 is kept; a corner whose .out has a numeric P is kept
  grep -qP "^\Q$K\E\t$S\t" "$OR"/rows_*.tsv 2>/dev/null && continue
  HW=$OR/bq/hw/bq_${K}_$S; WS=$(sed -n 's/^SDF=//p' "$SPEC" | head -1)
  if ! { grep -q "board_rebuild: $K seed $S OK" "$OR/bq/${K}_$S.rebuild.txt" 2>/dev/null &&
         [ "$(md5sum < "$HW/${K}_bench_gen.sdf" 2>/dev/null | cut -c1-8)" = "$WS" ]; }; then
    SL=$(( WID % ${RB_SLOTS:-3} )); LD=${RB_LOCKDIR:-/tmp/bot/rb_locks}; mkdir -p "$LD"
    ( cd "$R" && PNR_TIMEOUT=${PNR_TIMEOUT:-3600} BQ_RUNS=$OR/bq BQ_LANE=cw_$WID \
        flock "$LD/rb_$SL.lock" research/tools/suite/board_rebuild.sh "$SPEC" ) > "$OR/bq/${K}_$S.rebuild.txt" 2>&1 < /dev/null
  fi
  if ! grep -q "board_rebuild: $K seed $S OK" "$OR/bq/${K}_$S.rebuild.txt"; then
    printf '%s\t%s\t%s\tREBUILD-FAILED %s\n' "$K" "$S" "$PR" "$(tail -1 "$OR/bq/${K}_$S.rebuild.txt" | cut -c1-120)" >> "$OR/rows_$WID.tsv"
    continue
  fi
  # suite_one.sh's block assigns V, PV and OR (its oracle command): evaluated in a subshell, so that it cannot overwrite
  # this script's OR (the output root; until 2026-11-29 it did, and every route after a worker's first went nowhere)
  read -r V PV <<< "$(eval "$CASE"; echo "$V $PV")"
  VF=$PV; [ "${VEC:-period}" = all ] && VF=$V
  for C in "${CORNERS[@]}"; do
    # a corner is kept if it ran to the end: a numeric P, or (VEC=all: the fit kernels, whose P is NA) its BENCHRES
    # lines; never one whose run log shows a kill (2026-11-29: four compiles out of memory at the job's 64 GB)
    f=$OR/pc/${K}_${S}_$C
    if [ -s "$f.out" ] && ! grep -qE '^Killed|Unable to open input file' "$f.run.log" 2>/dev/null &&
       { grep -qE '^P=[0-9]' "$f.out" || { [ "${VEC:-period}" = all ] && grep -q '^BENCHRES' "$f.out"; }; }; then
      continue
    fi
    ( cd "$R" && research/tools/corner/p_corner.sh "$HW" "$K" "$OR/pc/${K}_${S}_$C" "$R/$VF" "$C" ) > "$OR/pc/${K}_${S}_$C.out" 2>&1 < /dev/null &
  done
  wait
  row="$K\t$S\t$PR"
  for C in "${CORNERS[@]}"; do
    p=$(grep -oP '^P=\K\S+' "$OR/pc/${K}_${S}_$C.out" | head -1); row="$row\t$C=${p:-NA}"
  done
  printf "$row\n" >> "$OR/rows_$WID.tsv"
  rm -rf "$HW"/*.frames "$HW"/*.untrimmed.* 2>/dev/null
done < "$LIST"
echo "worker $WID done" >> "$OR/rows_$WID.tsv.done"
