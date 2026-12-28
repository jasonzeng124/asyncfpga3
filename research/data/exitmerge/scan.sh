#!/bin/bash
# scan.sh -- as run for scan_out.txt / earlyexit.txt (exitmerge helper 2026-12-22): in a scratch tree holding HEAD's bdc
# (+ fe_exitmerge.patch) and kernels, dynamatic linked, kernels.txt = research/data/ifconv/scan_out.txt's 125 names:
# every kernel through bdc/frontend.sh with FE_EXITMERGE=1 (x2, the flow's path incl. 4d's fallback); one line per kernel:
# rc, the handshake against the control fixture, step 4h's own line. Then the early-exit loops left in each final IR.
cd "$(dirname "$0")"; R=${REPO:-/tmp/bot/repo}; OPT=dynamatic/build/llvm-project/bin/opt
while read -r K; do
  FE_EXITMERGE=1 bash bdc/frontend.sh "$K" > log_$K.txt 2>&1; rc=$?
  C=build/frontend/$K/comp; H=$C/handshake_transformed.mlir
  V=$R/research/data/validation/fixtures/frontend/$K/comp/handshake_transformed.mlir; [ -f $V ] || V=$R/cloud/fixtures/frontend/$K/comp/handshake_transformed.mlir
  if [ -f "$V" ] && [ -s "$H" ]; then f=$(cmp -s $H $V && echo fixture=SAME || echo fixture=DIFFERS); else f="fixture=none"; fi
  l=$(cat $C/exitmerge.txt 2>/dev/null | tail -1); [ -n "$l" ] || l="(no 4h line: $(tail -1 log_$K.txt | cut -c1-120))"
  echo "$K rc=$rc $f :: $l"
  [ -s "$H" ] && cp $C/clang.opt.ll ir_$K.ll 2>/dev/null
  rm -rf build/frontend/$K
done < kernels.txt > scan_out.txt
for f in ir_*.ll; do K=${f#ir_}; K=${K%.ll}
  $OPT -disable-output -passes="internalize,globaldce,print<loops>" -internalize-public-api-list=$K $f 2>&1 | grep "Loop at depth" \
  | while read -r l; do ne=$(grep -o "<exiting>" <<< "$l" | wc -l); [ $ne -ge 2 ] && echo "$K :: $ne exiting :: $(sed 's/Loop at depth \([0-9]\) containing: /d\1 /' <<< "$l" | cut -c1-150)"; done
done > earlyexit.txt
