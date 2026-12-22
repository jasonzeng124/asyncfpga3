#!/bin/bash
# rebuild_prime.sh -- val prime s1 x2 (su_prime_1_0, farm val_build_s1/2, sdf 8a83762f): its UCMPI4 line (E-bound, 128 ns, half of P)
# (E-bound at cond_br12's select, 515 elements, ~128 ns, half of the period) sits right after the divider's output link n46:
# rebuilt by board_rebuild.sh to read the sizer's full rule report (the binding E row's launch).  Spec: research/data/validation/
# specs/x2/prime_s1.spec with CA_JOBS=1 (CA_JOBS changes no result); worktree $WD/wt, x2 fixture from research/data/validation/fixtures/frontend/prime.
# TMPDIR on local /tmp: with TMPDIR on scratch, yosys hung in its ABC pass for 10 min (02:48-02:58 UTC, 0 CPU).
set -uo pipefail
WD=/orcd/scratch/orcd/012/zjason/afpga/shared/helpers/amscan
export TC=$SHARED/research_tc/npnr_a18 BQ_FASM_REPORT=1 TMPDIR=/tmp/bot/tmp/amscan
unset NEXTPNR_ASYNC_GRAPH
cd $WD/wt
[ "$(sha256sum "$TC/openxc7/bin/nextpnr-xilinx" | cut -c1-16)" = 8eb763d9512916cd ] || { echo "not npnr_a18"; exit 1; }
cells/verify/toolchain.sh > $WD/bq/toolchain.txt 2>&1 || { echo "toolchain.sh FAILED"; exit 1; }
echo "toolchain.sh ok $(date -u +%T)"
BQ_RUNS=$WD/bq BQ_LANE=amscan research/tools/suite/board_rebuild.sh $WD/keep/prime_s1_cajobs1.spec > $WD/bq/rebuild_prime.txt 2>&1 < /dev/null
echo "board_rebuild rc=$? $(date -u +%T)"; tail -3 $WD/bq/rebuild_prime.txt
md5sum < $WD/bq/hw/bq_prime_1/prime_bench_gen.sdf | cut -c1-8
