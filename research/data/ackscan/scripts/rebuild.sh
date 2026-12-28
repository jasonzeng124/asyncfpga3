#!/bin/bash
# rebuild.sh K S -- board_rebuild.sh of the shipped validation route K seed S (x2), spec copy with CA_JOBS=1 only
# (keep/specs), from the helper's UNPATCHED worktree $WD/wt (HEAD 2106402e04 + the validation fixture copied into
# build/frontend), npnr_a18; work on local /tmp (BQ_RUNS=/tmp/bot/runs/ackscan), TMPDIR local.
set -uo pipefail
K=$1; S=$2
SHARED=/orcd/scratch/orcd/012/zjason/afpga/shared; WD=$SHARED/helpers/ackscan
export TC=$SHARED/research_tc/npnr_a18 BQ_FASM_REPORT=1 TMPDIR=/tmp/bot/tmp/ackscan/rb_$K$S
mkdir -p $TMPDIR /tmp/bot/runs/ackscan
unset NEXTPNR_ASYNC_GRAPH
cd $WD/wt
[ "$(sha256sum "$TC/openxc7/bin/nextpnr-xilinx" | cut -c1-16)" = 8eb763d9512916cd ] || { echo "not npnr_a18"; exit 1; }
cells/verify/toolchain.sh > $WD/rebuild_${K}_s$S.toolchain.txt 2>&1 || { echo "toolchain.sh FAILED"; exit 1; }
echo "toolchain.sh ok $(date -u +%T) head $(git rev-parse --short HEAD)"
BQ_RUNS=/tmp/bot/runs/ackscan BQ_LANE=ack$K$S research/tools/suite/board_rebuild.sh $WD/specs/${K}_s${S}_cajobs1.spec \
  > $WD/rebuild_${K}_s$S.txt 2>&1 < /dev/null
echo "board_rebuild rc=$? $(date -u +%T)"; tail -3 $WD/rebuild_${K}_s$S.txt
md5sum < /tmp/bot/runs/ackscan/hw/bq_${K}_$S/${K}_bench_gen.sdf | cut -c1-8
grep '^SDF=' $WD/specs/${K}_s${S}_cajobs1.spec
