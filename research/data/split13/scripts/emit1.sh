#!/bin/bash
# emit1.sh FIXTURE OUTDIR [VAR=VAL ...] -- v32_emit's environment, kernel.v kept
FX=$1; W=$2; shift 2
mkdir -p "$W"
( for v in $(compgen -e | grep '^BDC_'); do unset "$v"; done
  export BDC_AUTO_REWRITES=0 BDC_MEM_FASTFALL=2 BDC_SHIFT_MASK=1 BDC_STORE_LOOPTOKEN=2 BDC_MEM_TOKLINK=1 \
    BDC_STORE_LOOPTOKEN_FIFO=3 BDC_MEM_2PORT=1 BDC_STORE_OPLINK=2 BDC_MEM_TOKLINK_DEPTH=2 BDC_STORE_LOOPTOKEN_MC=1
  for kv in "$@"; do export "$kv"; done
  python3 bdc/auto.py "$FX" "$W/auto.mlir" > "$W/log" 2>&1 \
    && BDC_AUTO=1 python3 bdc/emit.py "$W/auto.mlir" --no-top -o "$W/kernel.v" >> "$W/log" 2>&1 ) \
  && tail -n +2 "$W/kernel.v" | md5sum | cut -c1-8 || echo FAIL
