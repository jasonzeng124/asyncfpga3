#!/bin/bash
# rebuild.sh WT K S: board_rebuild.sh of v32's x2 spec of (K,S) at research 4e068edbed (a clean worktree WT), npnr_a18;
# my own check: md5 of the rebuilt SDF against the spec's SDF= and the so_ab arm task's result sdf.
WT=$1; K=$2; S=$3; O=/tmp/bot/t270/so/rebuild; mkdir -p $O; cd $WT || exit 1
export TMPDIR=/tmp/bot/t270/so/tmp_${K}$S TC=$SHARED/research_tc/npnr_a18 BQ_FASM_REPORT=1 BQ_RUNS=/tmp/bot/t270/so/bq_${K}_$S BQ_LANE=au_$K$S
mkdir -p $TMPDIR build/frontend/$K/comp && cp cloud/fixtures/frontend/$K/comp/handshake_transformed.mlir build/frontend/$K/comp/
{ echo "start $(date -u +%FT%TZ) head $(git log -1 --format='%h' ) fixture $(md5sum < build/frontend/$K/comp/handshake_transformed.mlir | cut -c1-8) emit.py $(md5sum < bdc/emit.py | cut -c1-8)"
  BD_TOOLCHAIN_LOG=/dev/null cells/verify/toolchain.sh > $O/toolchain_$K$S.txt 2>&1 && echo "toolchain.sh OK ($(grep sha256 $O/toolchain_$K$S.txt | tr -s ' '))" || { echo "toolchain.sh FAILED"; exit 1; }
  timeout 3600 research/tools/suite/board_rebuild.sh research/data/v32/specs/x2/${K}_s$S.spec 2>&1 | tail -n 8
  echo "exit ${PIPESTATUS[0]} $(date -u +%FT%TZ); spec SDF $(sed -n 's/^SDF=//p' research/data/v32/specs/x2/${K}_s$S.spec)"
  echo "sdf files under BQ_RUNS:"; find $BQ_RUNS -name '*.sdf' -newer $O/toolchain_$K$S.txt -exec sh -c 'echo "$(md5sum < "$1" | cut -c1-8) $1"' _ {} \; | head -20; } > $O/rebuild_${K}_s$S.log 2>&1
