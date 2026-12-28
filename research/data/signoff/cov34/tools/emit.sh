#!/usr/bin/env bash
# emit.sh K FORM -- bdc emission of K's form fixture as flow v34 (v32_emit's knobs), kept in /tmp/bot/tmp/cov34/emit/K_FORM/
set -euo pipefail
K=$1; F=$2; cd /tmp/bot/tmp/wt_cov34
FX=cloud/fixtures/frontend/$K/comp/handshake_transformed.mlir; [ "$F" = x2 ] || FX=cloud/fixtures/frontend_$F/$K/comp/handshake_transformed.mlir
W=/tmp/bot/tmp/cov34/emit/${K}_$F; mkdir -p $W
( for v in $(compgen -e | grep '^BDC_'); do unset "$v"; done
  export BDC_AUTO_REWRITES=0 BDC_MEM_FASTFALL=2 BDC_SHIFT_MASK=1 BDC_STORE_LOOPTOKEN=2 BDC_MEM_TOKLINK=1 \
    BDC_STORE_LOOPTOKEN_FIFO=3 BDC_MEM_2PORT=1 BDC_STORE_OPLINK=2 BDC_MEM_TOKLINK_DEPTH=2 BDC_STORE_LOOPTOKEN_MC=1
  python3 bdc/auto.py "$FX" "$W/auto.mlir" > "$W/log" 2>&1 && BDC_AUTO=1 python3 bdc/emit.py "$W/auto.mlir" --no-top -o "$W/kernel.v" >> "$W/log" 2>&1 )
echo "$K $F emits $(tail -n +2 $W/kernel.v | md5sum | cut -c1-8)"
