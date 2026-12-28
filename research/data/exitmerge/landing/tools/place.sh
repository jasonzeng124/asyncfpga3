#!/bin/bash
# place.sh LANE WT -- (emland helper; iflanding's place.sh adapted) put the variant's frontend output where the flow
# reads it, in the variant's worktree WT:
#  suite kernels ($SUITE_K, cloud/fixtures): every file the committed comp dir holds, replaced by the lane's same file
#    ($T/fe/LANE/K_x2/comp, tools/fe1.sh); a form dir (frontend_u4 / _p8) written where the form differs from x2,
#    removed where it does not.
#  validation kernels ($VAL_K, research/data/validation/fixtures): genfx.sh's layout -- x2: comp/ = the whole comp dir,
#    frontend.log = the run's log, both from tools/vfx.sh (genfx.sh's scratch path); a form dir only where the form's
#    handshake differs from x2 (u4 / p8 / u8: comp/handshake_transformed.mlir + frontend.log).
set -eu
LANE=$1; R=$2; T=/tmp/bot/tmp/emland
for K in ${SUITE_K:-}; do
  C=$R/cloud/fixtures/frontend/$K/comp; N=$T/fe/$LANE/${K}_x2/comp
  for f in $(cd $C && ls); do cp $N/$f $C/$f; done; echo "write $C ($(ls $C | wc -l) files)"
  for F in u4 p8; do
    D=$R/cloud/fixtures/frontend_$F/$K; NF=$T/fe/$LANE/${K}_$F/comp/handshake_transformed.mlir
    if cmp -s $NF $N/handshake_transformed.mlir; then [ -e $D ] && { echo "remove $D (same as x2 now)"; rm -rf $D; }; true
    else mkdir -p $D/comp; cp $NF $D/comp/handshake_transformed.mlir; echo "write $D"; fi
  done
done
for K in ${VAL_K:-}; do
  V=$R/research/data/validation/fixtures
  for F in x2 u4 p8 u8; do
    D=$V/frontend; [ $F = x2 ] || D=${D}_$F; S=$T/vfx/$LANE/${K}_$F
    [ -d $S/comp ] || { echo "MISSING $S"; exit 1; }
    if [ $F != x2 ] && cmp -s $S/comp/handshake_transformed.mlir $T/vfx/$LANE/${K}_x2/comp/handshake_transformed.mlir; then
      [ -e $D/$K ] && { echo "remove $D/$K (same as x2 now)"; rm -rf $D/$K; }; continue; fi
    mkdir -p $D/$K; rm -rf $D/$K/comp
    if [ $F = x2 ]; then cp -r $S/comp $D/$K/comp
    else mkdir -p $D/$K/comp; cp $S/comp/handshake_transformed.mlir $D/$K/comp/; fi
    cp $S/frontend.log $D/$K/frontend.log; echo "write $D/$K"
  done
done
