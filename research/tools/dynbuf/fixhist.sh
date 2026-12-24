#!/bin/bash
# fixhist.sh K FIXROOT_REL STAGED_FRONT_K OUTROOT -- the fixture version (git history of FIXROOT_REL/K/comp/
# handshake_transformed.mlir, newest first) whose on-merges circuit (front.sh's four dynamatic-opt calls, cluster binary)
# equals the staged front's hw.mlir byte for byte; extracted to OUTROOT/<sha10>/K/comp/. Prints "K match <sha10> OUTROOT/<sha10>"
# or "K nomatch <n versions tried>".
set -uo pipefail
K=$1; FR=$2; REF=$3; OR=$4; R=${R:-$(cd "$(dirname "$0")/../../.." && pwd)}; DYN=${DYN:-$HOME/dynamatic}; DOPT=$DYN/build/bin/dynamatic-opt
P=$FR/$K/comp/handshake_transformed.mlir; n=0
for c in $(git -C $R log --format=%H --all -- "$P" | awk '!s[$0]++'); do
  n=$((n+1)); s=${c:0:10}; D=$OR/$s/$K/comp; mkdir -p $D
  git -C $R show "$c:$P" > $D/handshake_transformed.mlir 2>/dev/null || { git -C $R show "$c~1:$P" > $D/handshake_transformed.mlir 2>/dev/null || continue; }
  [ -s $D/handshake_transformed.mlir ] || continue
  W=$OR/$s/work; mkdir -p $W
  $DOPT $D/handshake_transformed.mlir --handshake-set-buffering-properties=version=fpga20 \
    "--handshake-place-buffers=algorithm=on-merges timing-models=$DYN/data/components.json" > $W/b.mlir 2>/dev/null \
  && $DOPT $W/b.mlir --handshake-canonicalize --handshake-hoist-ext-instances > $W/e.mlir 2>/dev/null \
  && $DOPT $W/e.mlir "--handshake-set-unit-impl-attr=timing-models=$DYN/data/components.json impl=flopoco" > $W/i.mlir 2>/dev/null \
  && $DOPT $W/i.mlir --lower-handshake-to-hw > $W/hw.mlir 2>/dev/null || continue
  if cmp -s $W/hw.mlir $REF/hw.mlir; then echo "$K match $s $OR/$s (commit $c, $n versions tried)"; exit 0; fi
done
echo "$K nomatch $n"
