#!/bin/bash
# rebuild_so.sh K S -- board_rebuild.sh of v32's e1 spec of (K, S) (an so_ab arm route) at the dry-run head so8 (research
# ce1dacd0f9 + storeonly_landing.patch + the x8 landing + v32 for ADOPTED=ifconv,storeonly, committed in the private clone),
# as v32_edge.sh / edge_task.sh's step 1 runs it (BQ_FASM_REPORT=1, npnr_a18, toolchain.sh first). The spec's SDF is the
# so_ab arm task's; board_rebuild.sh exits 0 only when the rebuilt route's sdf is that one.
K=$1; S=$2; V=/tmp/bot/tmp/solanding/dr/so8; O=/orcd/scratch/orcd/012/zjason/afpga/shared/helpers/solanding/keep/rebuild
mkdir -p $O; cd $V || exit 1
export TMPDIR=/tmp/bot/tmp/solanding TC=/orcd/scratch/orcd/012/zjason/afpga/shared/research_tc/npnr_a18 BQ_FASM_REPORT=1 BQ_RUNS=/tmp/bot/tmp/solanding/bq_${K}_$S BQ_LANE=so_$K$S
mkdir -p build/frontend/$K/comp && cp cloud/fixtures/frontend/$K/comp/handshake_transformed.mlir build/frontend/$K/comp/
{ echo "start $(date -u +%FT%TZ) head $(git log -1 --format='%h %s' | cut -c1-120); fixture $(md5sum < build/frontend/$K/comp/handshake_transformed.mlir | cut -c1-8)"
  BD_TOOLCHAIN_LOG=/dev/null cells/verify/toolchain.sh > $O/toolchain_$K$S.txt 2>&1 && echo "toolchain.sh OK ($(grep sha256 $O/toolchain_$K$S.txt | tr -s ' '))" || { echo "toolchain.sh FAILED"; exit 1; }
  research/tools/suite/board_rebuild.sh research/data/v32/specs/x2/${K}_s$S.spec 2>&1 | tail -n 5
  echo "exit ${PIPESTATUS[0]} $(date -u +%FT%TZ); spec SDF $(sed -n 's/^SDF=//p' research/data/v32/specs/x2/${K}_s$S.spec)"; } > $O/rebuild_${K}_s$S.log 2>&1
