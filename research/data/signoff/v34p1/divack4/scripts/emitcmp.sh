#!/bin/bash
# emitcmp.sh -- v32_emit (flow v30's bdc env) of every frontend fixture (cloud/fixtures/frontend + validation) on the patched tree
# (wt_dv4) vs HEAD+n6 (wt_dv40); prints kernel, head md5, patched md5, SAME/CHANGED
export TMPDIR=/tmp/bot/tmp/dv4
O=/tmp/bot/tmp/dv4/emitcmp.tsv; : > $O
for fx in /tmp/bot/tmp/wt_dv40/cloud/fixtures/frontend/*/comp/handshake_transformed.mlir /tmp/bot/tmp/wt_dv40/research/data/validation/fixtures/frontend/*/comp/handshake_transformed.mlir; do
  rel=${fx#/tmp/bot/tmp/wt_dv40/}
  h=$(cd /tmp/bot/tmp/wt_dv40 && bash -c ". research/data/v32/v32_code.sh; v32_emit $rel")
  p=$(cd /tmp/bot/tmp/wt_dv4 && bash -c ". research/data/v32/v32_code.sh; v32_emit $rel")
  [ "$h" = "$p" ] && s=SAME || s=CHANGED
  printf '%s\t%s\t%s\t%s\n' "$rel" "$h" "$p" "$s" >> $O
done
echo DONE >> $O
