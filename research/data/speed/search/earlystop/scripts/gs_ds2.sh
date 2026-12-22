#!/bin/bash
# gs_ds.sh: (v2: gs_task_keep.sh GS_KEEP=1, which keeps the rungs and the rebuild; gs_task.sh deletes them at the end) gs_task.sh (patched tree, $WD/wt; it never sets GATE_STOP_FIRST: full runs) on digitsum s4 x2, reference
# suite/ref/digitsum_s4_x2.ref (farm tfedge_comp4/8, vvp: FIRST_FAIL d3 "FAIL 6/18 | MISMATCH in batch(es) 2,3,7,...":
# every failing batch a wrong answer). Purpose: the route rebuilt and the rungs made (h/d3, h/d2) for the stop-vs-full runs,
# and gs_task's own verdict on the patched tree vs the vvp reference. GS_TRACE=0 (no vvp trace windows). npnr_a18.
SHARED=/orcd/scratch/orcd/012/zjason/afpga/shared; WD=$SHARED/helpers/earlystop
export SHARED TMPDIR=/tmp/bot/tmp/earlystop TC=$SHARED/research_tc/npnr_a18 BQ_FASM_REPORT=1
unset NEXTPNR_ASYNC_GRAPH PS_MON_GEN PS_RUNTS PS_BUNDLE GLS_SCATTER GLS_SCATTER_REGION GLS_SDF_BAND_INST GATE_MEMEXP GATE_STOP_FIRST
O=/tmp/bot/tmp/earlystop/ds; cd $WD/wt || exit 1
TC=$TC BD_TOOLCHAIN_LOG=/dev/null cells/verify/toolchain.sh > $O/toolchain.txt 2>&1 || { echo "toolchain.sh FAILED"; exit 1; }
echo "$(date -u +%FT%TZ) start; toolchain ok, nextpnr $(sha256sum "$TC/openxc7/bin/nextpnr-xilinx" | cut -c1-16)"
GS_KEEP=1 GS_TRACE=0 OE_J=2 CA_JOBS=2 GS_J=2 research/data/speed/gen/suite/gs_task_keep.sh research/data/tripfuse/board_comprest/digitsum_s4.spec \
  research/data/speed/gen/suite/ref/digitsum_s4_x2.ref $O/gs > $O/gs.log 2>&1
echo "$(date -u +%FT%TZ) end rc=$?"; cat $O/gs/result.txt
