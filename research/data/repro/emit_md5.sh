#!/usr/bin/env bash
# emit_md5.sh COMMIT SPEC -- bdc emission of SPEC's kernel with the code (and fixture) at COMMIT, as build_bench.sh runs
# it under board_rebuild.sh (BDC_AUTO=1, BDC_AUTO_REWRITES=0, the spec's ENV).  Prints: commit mlir-md5 auto-md5 v-md5
set -uo pipefail
C=$1; SPEC=$2; G=/tmp/bot/repo
get() { sed -n "s/^$1=//p" "$SPEC" | head -1; }
K=$(get K); M=$(get MLIR); XE=$(get ENV)
D=$(mktemp -d /tmp/bot/tmp/repro_tmp/emit.XXXXXX)
git -C $G archive "$C" bdc research/tools/fifteen | tar -x -C "$D"
if [ -n "$M" ] && [ "$M" != - ]; then P=$M; else P=${FXROOT:-cloud/fixtures/frontend}/$K/comp/handshake_transformed.mlir; fi
git -C $G show "$C:$P" > "$D/in.mlir" 2>/dev/null || { echo "$C NO-MLIR($P)"; rm -rf "$D"; exit 1; }
( cd "$D" && env $XE BDC_AUTO=1 BDC_AUTO_REWRITES=0 python3 bdc/auto.py in.mlir auto.mlir > auto.log 2>&1 &&
  env $XE BDC_AUTO=1 BDC_AUTO_REWRITES=0 python3 bdc/emit.py auto.mlir --no-top --host-mem -o k.v > emit.log 2>&1 ) \
  || { echo "$C EMIT-FAILED $(tail -1 $D/auto.log $D/emit.log | tr '\n' ' ' | cut -c1-200)"; rm -rf "$D"; exit 1; }
echo "$C mlir=$(md5sum < $D/in.mlir | cut -c1-8) auto=$(md5sum < $D/auto.mlir | cut -c1-8) v=$(md5sum < $D/k.v | cut -c1-8)"
[ -n "${KEEP_EMIT:-}" ] && { mkdir -p "$KEEP_EMIT"; cp "$D/k.v" "$KEEP_EMIT/${K}_$(echo $C | cut -c1-10).v"; }
rm -rf "$D"
