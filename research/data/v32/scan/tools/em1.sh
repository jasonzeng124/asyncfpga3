#!/bin/bash
# em1.sh TREE FIXTURE OUTDIR -- v31_emit's emission (research/data/v31/v31_code.sh): bdc/auto.py + BDC_AUTO=1 bdc/emit.py --no-top
# under flow v30's BDC_* knobs, every other BDC_* unset; prints md5 (8 hex) of kernel.v less line 1, or FAIL.
TR=$1; FX=$2; O=$3; mkdir -p "$O"
( for v in $(compgen -e | grep '^BDC_'); do unset "$v"; done; unset NEXTPNR_ASYNC_GRAPH
  export BDC_AUTO_REWRITES=0 BDC_MEM_FASTFALL=2 BDC_SHIFT_MASK=1 BDC_STORE_LOOPTOKEN=2 BDC_MEM_TOKLINK=1 \
    BDC_STORE_LOOPTOKEN_FIFO=3 BDC_MEM_2PORT=1 BDC_STORE_OPLINK=2 BDC_MEM_TOKLINK_DEPTH=2 BDC_STORE_LOOPTOKEN_MC=1
  cd "$O" && timeout 900 python3 $TR/bdc/auto.py "$FX" "$O/auto.mlir" > "$O/log" 2>&1 \
    && BDC_AUTO=1 timeout 900 python3 $TR/bdc/emit.py "$O/auto.mlir" --no-top -o "$O/kernel.v" >> "$O/log" 2>&1 ) \
  && tail -n +2 "$O/kernel.v" | md5sum | cut -c1-8 || echo FAIL
