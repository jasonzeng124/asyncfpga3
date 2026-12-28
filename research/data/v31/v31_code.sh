#!/bin/bash
# v31_code.sh -- sourced by research/data/v31/v31_build.sh and v31_edge.sh, from the checkout's root: is this checkout
# flow v31's code (flow v30 + M3, fcb428e871 + ffm, research/data/ffmem/ffm.patch)?
#   v31_check            0 if so; else prints the reason and returns 1.
#   v31_emit FIXTURE     the md5 (8 hex) of the kernel.v this checkout's bdc emits from FIXTURE, line 1 (the source path)
#                        ignored, under flow v30's bdc environment (the BDC_* knobs of its export line; BDC_AUTO=1 on
#                        emit.py, as suite_one.sh's compile step), every other BDC_* unset; "FAIL" if bdc refuses it.
# The check is by EMISSION, not by grepping the source, so a landing commit that words ffm.patch differently still
# passes and any other bdc change fails it (research/data/v31/README.md "Which kernels change": keep/scan/emscan_v31.txt):
#   test_memory_10 (M3 and ffm): v30 42281b4c, v30 + M3 (HEAD at 2106402e04) 9056abb5, v30 + ffm (ffm_ab2's arm) 921d6c1a,
#                                 v31 464f87da;
#   fill (ffm): v30 02ae7ff1, v31 6cb2375a;   collatz (neither): 2799bb06 in every version.
v31_emit() {
  local FX=$1 W; W=$(mktemp -d "${TMPDIR:-/tmp}/v31em.XXXXXX")
  ( for v in $(compgen -e | grep '^BDC_'); do unset "$v"; done
    export BDC_AUTO_REWRITES=0 BDC_MEM_FASTFALL=2 BDC_SHIFT_MASK=1 BDC_STORE_LOOPTOKEN=2 BDC_MEM_TOKLINK=1 \
      BDC_STORE_LOOPTOKEN_FIFO=3 BDC_MEM_2PORT=1 BDC_STORE_OPLINK=2 BDC_MEM_TOKLINK_DEPTH=2 BDC_STORE_LOOPTOKEN_MC=1
    python3 bdc/auto.py "$FX" "$W/auto.mlir" > "$W/log" 2>&1 \
      && BDC_AUTO=1 python3 bdc/emit.py "$W/auto.mlir" --no-top -o "$W/kernel.v" >> "$W/log" 2>&1 ) \
    && tail -n +2 "$W/kernel.v" | md5sum | cut -c1-8 || echo FAIL
  rm -rf "$W"
}
v31_check() {
  # flow v30's code outside bdc's fast-fall line (as research/data/unroll8/u8_v30.sh and ffm_ab.sh check it)
  grep -q "^TRIP_FUSE = True" bdc/emit.py && grep -q "^def _sink_classes" bdc/emit.py \
    && grep -q "The lap cut (the rule since flow v29" cells/verify/skew.py && ! grep -q 'X4_ALWAYS:-0' research/tools/suite/suite_x4.sh \
    && grep -q 'BDC_MAX_FUSE_NODES", "128"' bdc/emit.py && grep -q 'for f in u4:x4 p8:p8' research/tools/suite/suite_x4.sh \
    || { echo "not flow v30's code outside bdc's fast fall"; return 1; }
  local fx md5 want got
  for fx in research/data/validation/fixtures/frontend/test_memory_10:464f87da cloud/fixtures/frontend/fill:6cb2375a \
            cloud/fixtures/frontend/collatz:2799bb06; do
    want=${fx#*:}; got=$(v31_emit "${fx%%:*}/comp/handshake_transformed.mlir")
    [ "$got" = "$want" ] || { echo "not flow v31's bdc: $(basename "${fx%%:*}") emits $got, v31 emits $want (v30 + M3 only: test_memory_10 9056abb5, fill 02ae7ff1)"; return 1; }
  done
  return 0
}
