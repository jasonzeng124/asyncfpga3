#!/bin/bash
# rebuild.sh SPEC_REL TAG -- board_rebuild.sh of one shipped spec in the research worktree at 61d6c3a6bd
# (/tmp/bot/t271/rs), npnr_a18; work under /tmp/bot/t271/bq_TAG. Prints board_rebuild's verdict to logs/rebuild_TAG.log.
WT=${WT:-/tmp/bot/t271/rs}; SP=$1; TAG=$2; O=/tmp/bot/t271; cd "$WT" || exit 1
for f in /tmp/bot/t271/rs/${SP%.spec}*; do r=${f#/tmp/bot/t271/rs/}; [ -f "$r" ] || { mkdir -p "$(dirname "$r")"; cp "$f" "$r"; }; done
K=$(sed -n "s/^K=//p" $SP)
mkdir -p build/frontend/$K/comp && cp -n cloud/fixtures/frontend/$K/comp/handshake_transformed.mlir build/frontend/$K/comp/ 2>/dev/null
export TMPDIR=$O/tmp_$TAG TC=$SHARED/research_tc/npnr_a18 BQ_FASM_REPORT=1 BQ_RUNS=$O/bq_$TAG BQ_LANE=t271_$TAG
mkdir -p "$TMPDIR" "$BQ_RUNS"
{ echo "start $(date -u +%FT%TZ) head $(git log -1 --format=%h) spec $SP"
  BD_TOOLCHAIN_LOG=/dev/null cells/verify/toolchain.sh > $O/logs/toolchain_$TAG.txt 2>&1 && echo "toolchain.sh OK" || { echo "toolchain.sh FAILED"; exit 1; }
  timeout 7000 research/tools/suite/board_rebuild.sh "$SP" 2>&1 | tail -n 12
  echo "exit ${PIPESTATUS[0]} $(date -u +%FT%TZ); spec SDF $(sed -n 's/^SDF=//p' "$SP") FASM $(sed -n 's/^FASM=//p' "$SP")"
} > $O/logs/rebuild_$TAG.log 2>&1
