#!/bin/bash
#CLUSTER array=1-57 cores=2 mem=12G time=300
# sc_v16s1 (2026-12-03): the owner's corner sanity check (PROGRAM.md 2026-12-01, "once per flow version, on its seed-1
# routes"; not a gate) on flow v16's 57 judged seed-1 routes, one route per task: research/tools/corner/splitcorner.sh
# = board_rebuild.sh to the spec's sdf and trimmed fasm (TC = research's copy of the a13 toolchain, the binary that routed
# v16), then two full-stack gate runs with every arc at one prjxray corner and the delay lines 10 % faster than the rest
# (slow: everything at SLOW_MAX, lines at 0.900 of it; fast: everything at 1.10 x FAST_MIN, lines at FAST_MIN). The two
# task patches applied first, as in v16's own tasks (port B in the GLS). Flow v14's run of this check (local, 12-01
# 21:44) had 27 of 55 routes in, all PASS at both points, when its job ended; v16 is the flow that ships now.
# PREDICTION, written before filing: at least 55 of 57 routes PASS at each point (v14's 27 / 27 so far; the LUT lines
# gain on carry data paths from the sizing corners to SLOW_MAX, and at the fast corner the carries shrink more than the
# LUTs). A failure is reported (which race, by how much) before anything changes.
set -uo pipefail
for P in research/data/twoport/gls_rule_portb.patch research/data/padstall/corner_audit_padstall.patch; do git apply --reverse --check "$P" 2>/dev/null || git apply "$P" || { echo "git apply $P failed" > "$OUT/rows.tsv"; exit 0; }; done   # as flow v16's own tasks: port B in the GLS (two-port routes), unset-inert otherwise
export TC=$SHARED/research_tc/npnr_a13; unset NEXTPNR_ASYNC_GRAPH
mapfile -t SP < <(ls research/data/suite/board/v16/*_s1.spec | sort)
L=$RUNS/list.txt; echo "${SP[$(( TASK - 1 ))]}" > "$L"
RB_LOCKDIR=$RUNS/rb_locks research/tools/corner/splitcorner.sh "$L" $TASK "$RUNS/sc" > "$OUT/splitcorner.log" 2>&1
cat "$RUNS/sc"/rows_*.tsv > "$OUT/rows.tsv" 2>/dev/null
exit 0
