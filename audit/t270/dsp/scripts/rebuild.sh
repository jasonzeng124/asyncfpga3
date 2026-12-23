#!/bin/bash
# rebuild.sh WT SPEC_REL TAG -- board_rebuild.sh of one shipped v30 spec in worktree WT (at the farm record's commit),
# npnr_a18 ($SHARED/research_tc/npnr_a18), work under /tmp/bot/t270/dsp/bq_TAG. Spec files copied from research HEAD
# (4e068edbed, /tmp/bot/t270/research) when the worktree lacks them. Prints board_rebuild's verdict.
WT=$1; SP=$2; TAG=$3; O=/tmp/bot/t270/dsp; cd "$WT" || exit 1
K=$(sed -n 's/^K=//p' /tmp/bot/t270/research/$SP)
for f in $(ls /tmp/bot/t270/research/${SP%.spec}* ); do r=${f#/tmp/bot/t270/research/}; [ -f "$r" ] || { mkdir -p "$(dirname "$r")"; cp "$f" "$r"; }; done
mkdir -p build/frontend/$K/comp && cp cloud/fixtures/frontend/$K/comp/handshake_transformed.mlir build/frontend/$K/comp/
export TMPDIR=$O/tmp_$TAG TC=$SHARED/research_tc/npnr_a18 BQ_FASM_REPORT=1 BQ_RUNS=$O/bq_$TAG BQ_LANE=dsp_$TAG
mkdir -p "$TMPDIR" "$BQ_RUNS"
{ echo "start $(date -u +%FT%TZ) head $(git log -1 --format=%h) spec $SP"
  BD_TOOLCHAIN_LOG=/dev/null cells/verify/toolchain.sh > $O/logs/toolchain_$TAG.txt 2>&1 && echo "toolchain.sh OK" || { echo "toolchain.sh FAILED"; exit 1; }
  timeout 5400 research/tools/suite/board_rebuild.sh "$SP" 2>&1 | tail -n 8
  echo "exit ${PIPESTATUS[0]} $(date -u +%FT%TZ); spec SDF $(sed -n 's/^SDF=//p' "$SP") FASM $(sed -n 's/^FASM=//p' "$SP")"
} > $O/logs/rebuild_$TAG.log 2>&1
