#!/bin/bash
#CLUSTER array=1-1 cores=2 mem=24G time=480
# sc_v24s1 (2026-12-07 by research): the corner sanity check (research/tools/corner/splitcorner.sh, slow x 1.0 / lines
# 0.854 and fast x 0.046 / lines 0.0) on flow v24's one new seed-1 route: video_filter s1 with BDC_STORE_LOOPTOKEN_MC=1
# (suite13t_s5a_v23mc task 5, sdf a61b0305; spec research/data/suite/board/v24/video_filter_s1.spec, FASM 35ed74a1
# from a local rebuild that matched the sdf). The body is sc_v22s1r's with the list changed and 24 GB instead of 12:
# v22's video_filter s1 fast point died on the farm at 12 GB, then passed locally, its largest process at 8.23 GB RSS
# with the slow point running beside it (research/data/corner/sc_v22s1r_vf/README.md).
# Local check before filing: none of this body (it is sc_v22s1r's, unchanged but for the list); the spec's rebuild was
# checked locally (board_rebuild OK -- sdf a61b0305, trimmed fasm 35ed74a1; /tmp/bot/runs/oe24s1, 2026-12-07 21:49 UTC).
# PREDICTION: PASS at both points, EQUIVALENT, runts 0 / 0 / 0 (v22's 70 / 70 seed-1 routes all passed both points).
set -uo pipefail
export TC=$SHARED/research_tc/npnr_a18 BQ_FASM_REPORT=1; unset NEXTPNR_ASYNC_GRAPH   # BQ_FASM_REPORT: the spec's FASM is filled (35ed74a1, from the local edge run's rebuild); this only reports it
[ "$(sha256sum "$TC/openxc7/bin/nextpnr-xilinx" | cut -c1-16)" = "8eb763d9512916cd" ] || { echo "npnr_a18 is not 8eb763d9512916cd" > "$OUT/rows.tsv"; exit 0; }
mapfile -t SP < <(grep -v '^#' research/data/suite/board/sc_v24s1_list.txt)
L=$RUNS/list.txt; echo "${SP[$(( TASK - 1 ))]}" > "$L"
PNR_TIMEOUT=21600 RB_LOCKDIR=$RUNS/rb_locks research/tools/corner/splitcorner.sh "$L" $TASK "$RUNS/sc" > "$OUT/splitcorner.log" 2>&1
cat "$RUNS/sc"/rows_*.tsv > "$OUT/rows.tsv" 2>/dev/null
cp "$RUNS/sc"/bq/*.rebuild.txt "$OUT/" 2>/dev/null
exit 0
