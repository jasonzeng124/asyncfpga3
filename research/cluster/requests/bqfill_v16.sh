#!/bin/bash
#CLUSTER array=1-73 cores=2 mem=8G time=150
# bqfill_v16 (2026-12-02): the trimmed-bit md5 of every judged rule-CLEAN route of flow v16 (all four seeds), for the board.
# Flow v16 (the npnr bot's adopted nextpnr patch with arm TFC's five knobs) has run on silicon on two routes only (items
# 60 / 60b, both PASS). The specs in research/data/suite/board/v16/ (mk_board_specs.py --all --stagefix --part-env
# suite13t_s5a_v16_1a.sh, from the farm's v16 parts 1a-4b and their _r1 resumes; 218 routes; ENV carries the five
# NEXTPNR_* knobs) name each route's sdf but not its trimmed fasm (placeholder 00000000). Each task rebuilds 3 of them
# byte for byte with research/tools/suite/board_rebuild.sh (BQ_FASM_REPORT=1: the sdf must be the recorded one; the
# trimmed fasm md5 is reported) with TC=$SHARED/research_tc/npnr_a13 (the binary v16 ran: nextpnr sha256
# d1eac53c4368a52a), and writes one line per spec to OUT/fill.txt. Nothing is judged here: the farm's own draws judged
# these routes; this only names the bits the board must program. Research fills the specs from fill.txt.
set -uo pipefail
export TC=$SHARED/research_tc/npnr_a13
grep -aq NEXTPNR_ASYNC_DPATH "$TC/openxc7/bin/nextpnr-xilinx" || { echo "npnr_a13 lacks NEXTPNR_ASYNC_DPATH" > "$OUT/fill.txt"; exit 0; }
unset NEXTPNR_ASYNC_GRAPH
mapfile -t SP < <(ls research/data/suite/board/v16/*.spec | sort)
for i in 0 1 2; do
  j=$(( 3 * (TASK - 1) + i )); [ "$j" -lt "${#SP[@]}" ] || continue
  S=${SP[$j]}; n=$(basename "$S" .spec)
  out=$(BQ_FASM_REPORT=1 BQ_RUNS=$RUNS/bq_$n BQ_LANE=bq_$n research/tools/suite/board_rebuild.sh "$S" 2>&1 | tail -1)
  echo "$n :: $out" >> "$OUT/fill.txt"
  rm -rf "$RUNS/bq_$n"; git worktree prune
done
exit 0
