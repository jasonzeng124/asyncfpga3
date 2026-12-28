#!/bin/bash
#CLUSTER array=1-31 cores=4 mem=16G time=600
# bqfill_v20 (2026-12-05): the trimmed-bit md5 of every flow v20 route still missing one, for the v20 suite's board item.
# research/data/suite/board/v20/ (mk_board_specs.py --all --inplace --stagefix, one --part-env per group: flow v18's parts
# 1a-4b and resumes + v19x's sobel s1 for the 41 kernels v19 / v20 leave alone; v19u_1-4 for the 12 unrolled; v18pr's arm +
# v20pr_r for the 9 predicated; 246 of the 248 (kernel, seed), twoloops s1 and sobel s4 still running). 60 already carry
# their trimmed fasm md5 (the same routes rebuilt locally: v18s1, v18mem, the sizer-reach rebuilds). Each task rebuilds 6 of
# the rest (the specs whose FASM is still 00000000 at this checkout, sorted) byte for byte with board_rebuild.sh INPLACE=1
# (nextpnr's sizer, BQ_FASM_REPORT=1: the sdf must be the recorded one; the trimmed fasm md5 is reported) on
# $SHARED/research_tc/npnr_a18 (8eb763d9512916cd), one line per spec in OUT/fill.txt. Nothing is judged here: the farm's
# draws judged these routes; this names the bits the board must program. cores=4: the sizer's rule runs two corners at
# CA_JOBS=2.
set -uo pipefail
export TC=$SHARED/research_tc/npnr_a18
[ "$(sha256sum "$TC/openxc7/bin/nextpnr-xilinx" | cut -c1-16)" = "8eb763d9512916cd" ] || { echo "npnr_a18 is not 8eb763d9512916cd" > "$OUT/fill.txt"; exit 0; }
unset NEXTPNR_ASYNC_GRAPH
mapfile -t SP < <(grep -l '^FASM=00000000$' research/data/suite/board/v20/*.spec | sort)
for i in 0 1 2 3 4 5; do
  j=$(( 6 * (TASK - 1) + i )); [ "$j" -lt "${#SP[@]}" ] || continue
  S=${SP[$j]}; n=$(basename "$S" .spec)
  out=$(BQ_FASM_REPORT=1 BQ_RUNS=$RUNS/bq_$n BQ_LANE=bq_$n research/tools/suite/board_rebuild.sh "$S" 2>&1 | tail -1)
  echo "$n :: $out" >> "$OUT/fill.txt"
  rm -rf "$RUNS/bq_$n"; git worktree prune
done
exit 0
