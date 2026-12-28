#!/bin/bash
# portcensus.sh WT OUT -- the flow's emission (v32_emit's knobs: bdc/auto.py then BDC_AUTO=1 bdc/emit.py) of every
# fixture under WT/cloud/fixtures/frontend{,_u4,_p8,_u8}/K/comp, stderr kept; lists the BDC_MEM_2PORT port decisions.
WT=$1; OUT=$2; mkdir -p "$OUT"; cd "$WT" || exit 2
export TMPDIR=/tmp/bot/tmp/h5t BDC_MEM_TREE2P=${TREE2P:-0}
export BDC_AUTO_REWRITES=0 BDC_MEM_FASTFALL=2 BDC_SHIFT_MASK=1 BDC_STORE_LOOPTOKEN=2 BDC_MEM_TOKLINK=1 \
  BDC_STORE_LOOPTOKEN_FIFO=3 BDC_MEM_2PORT=1 BDC_STORE_OPLINK=2 BDC_MEM_TOKLINK_DEPTH=2 BDC_STORE_LOOPTOKEN_MC=1
for FD in frontend frontend_u4 frontend_p8 frontend_u8; do
  for M in cloud/fixtures/$FD/*/comp/handshake_transformed.mlir; do
    K=$(basename $(dirname $(dirname $M))); W=$(mktemp -d); E=$OUT/${FD}__$K.err
    timeout 300 python3 bdc/auto.py "$M" "$W/auto.mlir" > "$W/log" 2>&1 \
      && BDC_AUTO=1 timeout 300 python3 bdc/emit.py "$W/auto.mlir" --no-top -o "$W/kernel.v" >> "$W/log" 2>&1
    echo "rc=$?" >> "$W/log"
    cp "$W/log" "$E"; [ -f "$W/kernel.v" ] && tail -n +2 "$W/kernel.v" | md5sum | cut -c1-8 > "$OUT/${FD}__$K.md5"
    rm -rf "$W"
  done
done
grep -H "BDC_MEM_2PORT\|BDC_MEM_BANK" "$OUT"/*.err | sed "s|$OUT/||" > "$OUT/ports.txt"
