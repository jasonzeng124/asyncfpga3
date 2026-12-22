#!/bin/bash
# bl_edge.sh -- edge_task.sh (switched tree + earlystop patch, $WD/wt; its judge() sets GATE_STOP_FIRST=1) on branchloop s3
# (research/data/suite/board/v28/branchloop_s3.spec; farm results/tfedge_v28/7: EDGE d1 / FIRST_FAIL d2, d2 META 0 FAIL 6/14,
# first failing batch 2 = a wrong odata, then 4 HANG batches), as tfedge_v28.sh's body runs it, OE_J=2 CA_JOBS=2, npnr_a18.
set -uo pipefail
SHARED=/orcd/scratch/orcd/012/zjason/afpga/shared; WD=$SHARED/helpers/earlystop; cd $WD/wt || exit 1
export TMPDIR=/tmp/bot/tmp/earlystop TC=$SHARED/research_tc/npnr_a18 BQ_FASM_REPORT=1; unset NEXTPNR_ASYNC_GRAPH GATE_STOP_FIRST
O=/tmp/bot/tmp/earlystop/bl; mkdir -p $O
TC=$TC BD_TOOLCHAIN_LOG=/dev/null cells/verify/toolchain.sh > $O/toolchain.txt 2>&1 || { echo "toolchain.sh FAILED"; exit 1; }
echo "$(date -u +%FT%TZ) toolchain ok: nextpnr $(sha256sum "$TC/openxc7/bin/nextpnr-xilinx" | cut -c1-16)"
python3 research/tools/prof/phase_prof.py $$ "$O/phases.txt" 2 & PP=$!
OE_J=2 CA_JOBS=2 research/tools/ouredge/edge_task.sh research/data/suite/board/v28/branchloop_s3.spec $O/oe > $O/edge.log 2>&1
kill $PP 2>/dev/null; wait $PP 2>/dev/null
echo "$(date -u +%FT%TZ) edge_task done"; cat $O/oe/result.txt; cat $O/oe/rows.tsv
