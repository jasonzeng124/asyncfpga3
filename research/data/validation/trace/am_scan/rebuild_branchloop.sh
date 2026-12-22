#!/bin/bash
# rebuild_branchloop.sh -- hl37 branchloop s3 x2 (su_branchloop_3_0, farm tripcut_a/7, sdf f85c9d49; the 37's largest A'm
# share of a critical cycle) rebuilt by board_rebuild.sh, to read its final sizer round's full rule report (every A'm row's
# launch).  The spec is research/data/tripfuse/board_cutall/branchloop_s3.spec with CA_JOBS=1 (2 cores: two corners x 1;
# CA_JOBS changes no result).  Worktree /orcd/scratch/orcd/012/zjason/afpga/shared/helpers/amscan/wt (HEAD of claude/research), x2 fixture = cloud/fixtures/frontend/branchloop.
# TMPDIR on local /tmp: with TMPDIR on scratch, yosys hung in its ABC pass for 10 min (02:48-02:58 UTC, 0 CPU).
set -uo pipefail
WD=/orcd/scratch/orcd/012/zjason/afpga/shared/helpers/amscan
export TC=$SHARED/research_tc/npnr_a18 BQ_FASM_REPORT=1 TMPDIR=/tmp/bot/tmp/amscan
unset NEXTPNR_ASYNC_GRAPH
cd $WD/wt
[ "$(sha256sum "$TC/openxc7/bin/nextpnr-xilinx" | cut -c1-16)" = 8eb763d9512916cd ] || { echo "not npnr_a18"; exit 1; }
cells/verify/toolchain.sh > $WD/bq/toolchain.txt 2>&1 || { echo "toolchain.sh FAILED"; exit 1; }
echo "toolchain.sh ok $(date -u +%T)"
BQ_RUNS=$WD/bq BQ_LANE=amscan research/tools/suite/board_rebuild.sh $WD/keep/branchloop_s3_cajobs1.spec > $WD/bq/rebuild.txt 2>&1 < /dev/null
echo "board_rebuild rc=$? $(date -u +%T)"; tail -3 $WD/bq/rebuild.txt
md5sum < $WD/bq/hw/bq_branchloop_3/branchloop_bench_gen.sdf | cut -c1-8
