#!/bin/bash
#CLUSTER array=1-18 cores=2 mem=32G time=600
# ship_v32s234x8: the x8 (u8) slice of ship_v32s234 (lines 85-102 of research/data/boardtool/ship_v32s234_list.txt), the same body with LIST_OFFSET=84. mem 32G: x8 rebuilds OOM at 16G (12-20). time 600 = ~3x the farm's x8 in-place rebuild history (u8 horner ~186 min, rcache's farmcost); the cap is 720.
# FILED by research 2026-12-23T02:07:09Z from claude/research 29b26134bc. LOCAL CHECK by research (this body, TASK=27 lfsrfind_s2 of the x2 slice; no local x8 run, worktree at b417eb05a1 = boardtool landed, build/frontend = cloud/fixtures/frontend, JOBS=2, load ~80): rc 0, wall 1103 s; 'ship_bit: lfsrfind s1002 SHIPPED BITCFG a1fb6cc0d545b0331ec78fe10b84100b (115988 bytes xz; sdf 668a27e0 = the spec's, trimmed fasm f9ed58b4 NOT CHECKED: the spec names no judged fasm)'.
# PREDICTION (research, before filing): 18 / 18 SHIPPED at the spec's sdf.
LIST_OFFSET=84
# ship_v32s234 (DRAFT by helper boardtool, 2026-12-23; NOT FILED -- research files it after landing keep/ab_board_tools.patch
# and committing research/data/boardtool/ship_v32s234_list.txt): the judged bits of flow v32's 102 seed-2-4 ship routes
# that are u8m's (research/data/headline38/ours_u8m.tsv, 34 kernels; v32's other 12 come from v32r with
# keep/a_v32_route_ship.patch), shipped to the board as text so the board item (keep/c_item_DRAFT.txt)
# programs them instead of re-routing each one on the desk (PROGRAM 2026-12-22 23:16 item 7).
# Task N = line N of the list (the 84 x2 / x4 / p8 routes; the 18 x8 (u8) routes are ship_v32s234x8, the same body with
# array=1-18, mem=32G, time=300 and LIST_OFFSET=84: x8 rebuilds need 32G (16G OOM-killed the sizer silently, 12-20)).
# Each task: research/tools/suite/ship_bit.sh SPEC OUT = board_rebuild.sh (INPLACE: nextpnr's sizer; the spec's sdf
# required, every recorded trim applied, the trimmed fasm REPORTED for the 113 placeholder specs and checked for the one
# that has it) on $SHARED/research_tc/npnr_a18 (8eb763d9512916cd), then the bits as OUT/K_sS.bit.xz.b64 (xz + base64,
# ~200-300 KB of text) and OUT/ship.txt. Nothing is judged here.
# Sizing: bqfill_v28 (the same rebuild, 114 v28 seed-2-4 specs, 2 cores, 8G): median 652 s, max 4511 s, 3 OOM at 8G ->
# 16G here and the x8 slice its own request; time 240 = ~3x the max (farm-time memory: 3x history, max 720).
# LOCAL CHECK before filing (helper boardtool, 2026-12-23, sparse worktree at 0d4af59b0d + the tools patch, npnr_a18):
#   ship_bit.sh on research/data/tripfuse/board_comp/share_test_2_s2.spec -- see keep/a_dryrun_R1_ship.txt.
#   Research: run THIS body once locally with TASK=<a small x2 route> before filing (memory: farm parts check out at submit).
# PREDICTION (to be written by research before filing): 102 / 102 SHIPPED at the spec's sdf; FASM of each = the trimmed
#   fasm the route's edge task rebuilt (ouredge38_* / tfedge_* rebuild.txt), which research can compare after the fact.
set -uo pipefail
export TC=$SHARED/research_tc/npnr_a18
[ "$(sha256sum "$TC/openxc7/bin/nextpnr-xilinx" | cut -c1-16)" = "8eb763d9512916cd" ] || { echo "ship_bit: npnr_a18 is not 8eb763d9512916cd" > "$OUT/ship_status.txt"; exit 0; }
unset NEXTPNR_ASYNC_GRAPH BDC_LINK_FASTFALL PART
mapfile -t SP < <(grep -v '^#' research/data/boardtool/ship_v32s234_list.txt)
S=${SP[$(( ${LIST_OFFSET:-0} + TASK - 1 ))]}; n=$(basename "$S" .spec)
# the form's fixture is the spec's MLIR= (board_rebuild.sh / lane2.sh MLIR_OVERRIDE); build/frontend is the farm's copy
# of cloud/fixtures/frontend (research/cluster/README.md)
PNR_TIMEOUT=10800 BQ_RUNS=$RUNS/bq_$n BQ_LANE=bq_$n research/tools/suite/ship_bit.sh "$S" "$OUT" > "$OUT/ship_line.txt" 2>&1
echo "task $TASK spec $S tree $(git rev-parse --short HEAD) :: $(tail -1 "$OUT/ship_line.txt")" > "$OUT/task.txt"
rm -rf "$RUNS/bq_$n"; git worktree prune
exit 0
