#!/bin/bash
#CLUSTER array=1-4 cores=2 mem=16G time=480
# sc_u4s5 (FILED 2026-12-08 by research): the corner sanity check (research/tools/corner/splitcorner.sh, slow x 1.0 / lines
# 0.854 and fast x 0.046 / lines 0.0) on flow v25's new routes, the x4 set's first seed: countloop / xorshift / twoloops /
# quadrec s5 (research/data/suite/board/u4; v25 changes only these 4 kernels' netlists), before their board item.
# The body is sc_xbs1's (= sc_v24s1's, which ran on the farm) with the list changed.
# Local check before filing: none of this run; the body is the one sc_v24s1 ran on the farm and sc_xbs1's task 15 is
#   running locally (rebuild OK at its spec, 09:38 UTC); each listed spec was rebuilt to its sdf by ouredge38_u4 (at
#   451a9c8feb; bdc's changes since are byte-identical on the 12 x4 fixtures: memorder/xblock/mirs/ident.txt, the
#   BDC_MEM_XBLOCK default census over frontend_u4). The rebuild's sdf check here says it again.
# PREDICTION: PASS at both points, EQUIVALENT, runts 0 / 0 / 0 on all 4.
set -uo pipefail
export TC=$SHARED/research_tc/npnr_a18 BQ_FASM_REPORT=1; unset NEXTPNR_ASYNC_GRAPH   # BQ_FASM_REPORT: every listed spec's FASM is filled (ouredge38_u4's rebuilds); this only reports it
[ "$(sha256sum "$TC/openxc7/bin/nextpnr-xilinx" | cut -c1-16)" = "8eb763d9512916cd" ] || { echo "npnr_a18 is not 8eb763d9512916cd" > "$OUT/rows.tsv"; exit 0; }
mapfile -t SP < <(grep -v '^#' research/data/suite/board/sc_u4s5_list.txt)
L=$RUNS/list.txt; echo "${SP[$(( TASK - 1 ))]}" > "$L"
PNR_TIMEOUT=21600 RB_LOCKDIR=$RUNS/rb_locks research/tools/corner/splitcorner.sh "$L" $TASK "$RUNS/sc" > "$OUT/splitcorner.log" 2>&1
cat "$RUNS/sc"/rows_*.tsv > "$OUT/rows.tsv" 2>/dev/null
cp "$RUNS/sc"/bq/*.rebuild.txt "$OUT/" 2>/dev/null
exit 0
