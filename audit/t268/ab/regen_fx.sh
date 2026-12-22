#!/bin/bash
# regen_fx.sh SRC K FORM VARIANT -- audit T268: regenerate one if_ab fixture independently of research's gen_fx.sh.
#   SRC: a clean checkout (here a git worktree at the if_ab farm commit 4205b40357, /tmp/bot/t268/ab/rs_4205)
#   FORM: x2 (no env), u4 (FE_UNROLL_N=4), p8 (FE_PRED_K=8)  -- the flow's form recipes (suite_x4.sh header)
#   VARIANT: arm (SRC's bdc + research/data/ifconv/ifconv.patch, applied with patch(1)) or base (SRC's bdc as is)
# Copies SRC's bdc/ and kernels/ into a scratch dir, links Dynamatic, runs bdc/frontend.sh, prints one line:
#   K FORM VARIANT rc md5(handshake_transformed.mlir) selects=N
# The output fixture is kept under OUTROOT/K_FORM_VARIANT/ for diffs.
set -u
SRC=$1; K=$2; F=$3; V=$4
OUTROOT=${OUTROOT:-/tmp/bot/t268/ab/regen}
DYN=/tmp/bot/repo/dynamatic
W=$OUTROOT/${K}_${F}_$V
rm -rf "$W"; mkdir -p "$W"
cp -r "$SRC/bdc" "$SRC/kernels" "$W/" && ln -s "$(readlink -f $DYN)" "$W/dynamatic"
cd "$W" || exit 1
if [ "$V" = arm ]; then
  patch -p1 -s < "$SRC/research/data/ifconv/ifconv.patch" > patch.log 2>&1 || { echo "$K $F $V PATCH-FAILED"; exit 0; }
fi
case $F in x2) E=;; u4) E=FE_UNROLL_N=4;; p8) E=FE_PRED_K=8;; esac
env -u FE_UNROLL_N -u FE_PRED_K -u FE_IFCONV_NEG $E bash bdc/frontend.sh "$K" > log.txt 2>&1; rc=$?
H=build/frontend/$K/comp/handshake_transformed.mlir
if [ -s "$H" ]; then
  cp "$H" "$W/out.mlir"
  echo "$K $F $V rc=$rc md5=$(md5sum < "$H" | cut -c1-32) selects=$(grep -c ' = select ' "$H")"
else
  echo "$K $F $V rc=$rc NO-OUTPUT $(tail -1 log.txt | cut -c1-120)"
fi
