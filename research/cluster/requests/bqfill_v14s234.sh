#!/bin/bash
#CLUSTER array=1-57 cores=2 mem=8G time=150
# bqfill_v14s234 (2026-11-30): the trimmed-bit md5 of every judged rule-CLEAN route of flow v14 seeds 2-4, for the board.
# The owner (PROGRAM 2026-11-30 17:3x UTC): "use the board more" -- more than one seed of a route (one route is a sample).
# Flow v14's seed-1 routes ran on silicon (items 53 / 53b / 53c / 53d: 55 of 55 PASS); seeds 2-4 have not. The specs in
# research/data/suite/board/v14s234/ (mk_board_specs.py --all --stagefix --part-env, from the farm's v14 parts 2a-4b and
# their resumes; 171 routes) name each route's sdf but not its trimmed fasm (placeholder 00000000). Each task rebuilds 3 of
# them byte for byte with research/tools/suite/board_rebuild.sh (BQ_FASM_REPORT=1: the sdf must be the recorded one; the
# trimmed fasm md5 is reported) and writes one line per spec to OUT/fill.txt. Nothing is judged here: the farm's own
# draws judged these routes; this only names the bits the board must program. Research fills the specs from fill.txt.
set -uo pipefail
mapfile -t SP < <(ls research/data/suite/board/v14s234/*.spec | sort)
for i in 0 1 2; do
  j=$(( 3 * (TASK - 1) + i )); [ "$j" -lt "${#SP[@]}" ] || continue
  S=${SP[$j]}; n=$(basename "$S" .spec)
  out=$(BQ_FASM_REPORT=1 BQ_RUNS=$RUNS/bq_$n BQ_LANE=bq_$n research/tools/suite/board_rebuild.sh "$S" 2>&1 | tail -1)
  echo "$n :: $out" >> "$OUT/fill.txt"
  rm -rf "$RUNS/bq_$n"; git worktree prune
done
exit 0
