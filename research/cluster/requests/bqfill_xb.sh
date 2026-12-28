#!/bin/bash
#CLUSTER array=1-10 cores=4 mem=16G time=600
# bqfill_xb (2026-12-08 by research): the trimmed-bit md5 of every route of the coming board item for the cross-block
# memory-order token (BDC_MEM_XBLOCK, on by default since 2d1b88e2a7), and the check that HEAD rebuilds each one byte for
# byte (the sdf must be the farm-judged one):
#   research/data/suite/board/xblock/ -- xblock_cov's 8 and xblock_cov2's 7 force-mc tests x seeds 1-4 (60 / 60 PASS 4/4
#   rule-clean EQUIVALENT, every array right after every call), made by mk_board_specs.py (its README). MLIR= names the
#   force-mc fixture (research/data/memorder/xblock/fixtures), as the tree's specs do.
# Each task rebuilds 6 of the specs whose FASM is still 00000000 at this checkout (sorted) with board_rebuild.sh INPLACE=1
# (nextpnr's sizer, BQ_FASM_REPORT=1) on $SHARED/research_tc/npnr_a18 (8eb763d9512916cd), one line per spec in OUT/fill.txt.
# Nothing is judged here. 60 specs made, 58 left at filing.
# Local check before filing (08:00 UTC, a worktree at cb9067b1f4 + these specs, npnr_a18): test_memory_14_s1 OK -- sdf
#   824c6c3e (the spec's), trimmed fasm 7ed0c50b; wrap_if_s1 OK -- sdf 0b26a8a8, trimmed fasm eb957566; both filled in.
# The body is bqfill_v22's with the spec list narrowed to this dir.
set -uo pipefail
export TC=$SHARED/research_tc/npnr_a18
[ "$(sha256sum "$TC/openxc7/bin/nextpnr-xilinx" | cut -c1-16)" = "8eb763d9512916cd" ] || { echo "npnr_a18 is not 8eb763d9512916cd" > "$OUT/fill.txt"; exit 0; }
unset NEXTPNR_ASYNC_GRAPH
mapfile -t SP < <(grep -l '^FASM=00000000$' research/data/suite/board/xblock/*.spec | sort)
for i in 0 1 2 3 4 5; do
  j=$(( 6 * (TASK - 1) + i )); [ "$j" -lt "${#SP[@]}" ] || continue
  S=${SP[$j]}; n=$(basename "$S" .spec)
  out=$(BQ_FASM_REPORT=1 BQ_RUNS=$RUNS/bq_$n BQ_LANE=bq_$n research/tools/suite/board_rebuild.sh "$S" 2>&1 | tail -1)
  echo "$n :: $out" >> "$OUT/fill.txt"
  rm -rf "$RUNS/bq_$n"; git worktree prune
done
exit 0
