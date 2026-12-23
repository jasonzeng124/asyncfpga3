#!/bin/bash
# guard.sh TREE K FORM ARM EXPECT [EXTRA_ENV...] -- replicates research/data/selab/sel_ab.sh lines 28-34, 46-56, 76-81 at
# 2f6cb8163e: copy cloud/fixtures/frontend to build/frontend, put the form's fixture over build/frontend/K/comp, emit it
# (ctl: v32_emit; sel: sel_emit = v32_emit + BDC_SEL_INIT=1), md5 of kernel.v less line 1, compare to EXPECT.
# EXTRA_ENV (NEG only): extra VAR=VAL exported inside the emission subshell after the knob list.
# Prints: K FORM ARM GOT EXPECT ACCEPT|REFUSE ; keeps kernel.v + log in $KEEP (if set).
set -uo pipefail
T=$1 K=$2 FORM=$3 ARM=$4 EXP=$5; shift 5; EXTRA=("$@")
cd "$T" || exit 2
case $FORM in x2) FD=cloud/fixtures/frontend;; x4) FD=cloud/fixtures/frontend_u4;; x8) FD=cloud/fixtures/frontend_u8;; p8) FD=cloud/fixtures/frontend_p8;; esac
rm -rf build/frontend && mkdir -p build && cp -r cloud/fixtures/frontend build/frontend
FXD=build/frontend/$K/comp
cp $FD/$K/comp/handshake_transformed.mlir "$FXD/handshake_transformed.mlir"
W=$(mktemp -d /tmp/bot/t274/c5/census/tmp/em.XXXXXX)
( for v in $(compgen -e | grep '^BDC_'); do unset "$v"; done
  export BDC_AUTO_REWRITES=0 BDC_MEM_FASTFALL=2 BDC_SHIFT_MASK=1 BDC_STORE_LOOPTOKEN=2 BDC_MEM_TOKLINK=1 \
    BDC_STORE_LOOPTOKEN_FIFO=3 BDC_MEM_2PORT=1 BDC_STORE_OPLINK=2 BDC_MEM_TOKLINK_DEPTH=2 BDC_STORE_LOOPTOKEN_MC=1
  [ "$ARM" = sel ] && export BDC_SEL_INIT=1
  for e in "${EXTRA[@]}"; do export "$e"; done
  python3 bdc/auto.py "$FXD/handshake_transformed.mlir" "$W/auto.mlir" > "$W/log" 2>&1 \
    && BDC_AUTO=1 python3 bdc/emit.py "$W/auto.mlir" --no-top -o "$W/kernel.v" >> "$W/log" 2>&1 ) \
  && GOT=$(tail -n +2 "$W/kernel.v" | md5sum | cut -c1-8) || GOT=FAIL
[ -n "${KEEP:-}" ] && { mkdir -p "$KEEP"; cp "$W/kernel.v" "$KEEP/kernel.v" 2>/dev/null; cp "$W/log" "$KEEP/log"; }
rm -rf "$W"
[ "$GOT" = "$EXP" ] && V=ACCEPT || V="REFUSE (FLOW-FAILED: emits $GOT, the census says $EXP)"
echo "$K $FORM $ARM got=$GOT expect=$EXP $V"
