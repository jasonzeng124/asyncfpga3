#!/bin/bash
#CLUSTER array=1-13 cores=4 mem=16G time=600
# bqfill_v22 (2026-12-07 by research): the trimmed-bit md5 of every route of two new board items, and the check that flow
# v22 rebuilds each one byte for byte (the sdf must be the farm-judged one):
#   research/data/suite/board/v22/ -- flow v22's new routes for the 12 kernels criterion C unrolls (fir image_resize
#     mul_example share_test_2 sumi3_mem stencil_2d test_bitint test_flatten_array sobel test_stdint vector_rescale
#     video_filter), from the A/B arms that judged them: suite13t_s5a_v21um_a (seeds 1-2) / _um_b (3-4), image_resize from
#     suite13t_s5a_v21bk (mk_board_specs.py --all --inplace --stagefix --part-env <the arm's request>). Each arm's fixture is
#     byte-identical to v22's cloud/fixtures/frontend (md5 checked, 12 / 12) and its knob (BDC_MEM_BANK=1) is v22's code, so
#     a spec that rebuilds to its sdf here IS v22's route; one that does not is a finding (the adoption changed a netlist).
#   research/data/suite/board/tree/ -- tree_cov's 32 routes (8 kernels x 4 seeds, flow v21, 32 / 32 PASS rule-clean
#     EQUIVALENT): the arbiter tree (N - 1 bd_arbiters per controller with more than 2 accessors) and the deps-list token
#     chain, never yet on silicon. MLIR= names the FORCE-MC fixture (research/data/tree/fixtures) where tree_cov used one.
# Each task rebuilds 6 of the specs whose FASM is still 00000000 at this checkout (sorted over both dirs) with
# board_rebuild.sh INPLACE=1 (nextpnr's sizer, BQ_FASM_REPORT=1) on $SHARED/research_tc/npnr_a18 (8eb763d9512916cd), one
# line per spec in OUT/fill.txt. Nothing is judged here. 79 specs made, 77 left at filing (sobel s4 and fill's 4 come later).
# Local check before filing (2026-12-06 23:4x UTC, a worktree at flow v22 = HEAD + dumpsplit2.patch, npnr_a18): tree/test_memory_10_s1
#   OK -- sdf 7ceeadcd (the spec's), trimmed fasm ceea329e; v22/fir_s1 OK -- sdf 8de98764, trimmed fasm a5bc7ff0; 8 min each. Both are
#   filled in, so 77 specs are left for this request (13 tasks).
# The body is bqfill_v20's with the spec list widened to the two dirs.
set -uo pipefail
export TC=$SHARED/research_tc/npnr_a18
[ "$(sha256sum "$TC/openxc7/bin/nextpnr-xilinx" | cut -c1-16)" = "8eb763d9512916cd" ] || { echo "npnr_a18 is not 8eb763d9512916cd" > "$OUT/fill.txt"; exit 0; }
unset NEXTPNR_ASYNC_GRAPH
mapfile -t SP < <(grep -l '^FASM=00000000$' research/data/suite/board/v22/*.spec research/data/suite/board/tree/*.spec | sort)
for i in 0 1 2 3 4 5; do
  j=$(( 6 * (TASK - 1) + i )); [ "$j" -lt "${#SP[@]}" ] || continue
  S=${SP[$j]}; n=$(basename "$S" .spec)
  out=$(BQ_FASM_REPORT=1 BQ_RUNS=$RUNS/bq_$n BQ_LANE=bq_$n research/tools/suite/board_rebuild.sh "$S" 2>&1 | tail -1)
  echo "$n :: $out" >> "$OUT/fill.txt"
  rm -rf "$RUNS/bq_$n"; git worktree prune
done
exit 0
