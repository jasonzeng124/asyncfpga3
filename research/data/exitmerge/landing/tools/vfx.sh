#!/bin/bash
# vfx.sh LANE K F -- research/data/validation/genfx.sh's run (same scratch path /tmp/bot/tmp/vfx/K_F, same env, same
# TMPDIR), but on the lane's tree ($T/src/LANE.tar: HEAD 91c8d404a9 + the variant's landing patch) and writing nothing in
# the repo: comp/ and frontend.log go to $T/vfx/LANE/K_F/, to be placed into the variant's worktree (place.sh).
LANE=$1; K=$2; F=$3; T=/tmp/bot/tmp/emland; W=/tmp/bot/tmp/vfx/${K}_$F
case $F in x2) E=;; u4) E=FE_UNROLL_N=4;; p8) E=FE_PRED_K=8;; u8) E=FE_UNROLL_N=8;; *) echo "$K $F BAD-FORM"; exit 1;; esac
[ -e $W ] && { echo "$K $F BUSY: $W exists (someone else's genfx run?)"; exit 1; }
mkdir -p $W; tar -x -C $W -f $T/src/$LANE.tar; ln -s /tmp/bot/repo/dynamatic $W/dynamatic
cd $W; env $E TMPDIR=/tmp/bot/tmp timeout 1800 bash bdc/frontend.sh $K > log.txt 2>&1; rc=$?
H=build/frontend/$K/comp/handshake_transformed.mlir
O=$T/vfx/$LANE/${K}_$F; rm -rf $O; mkdir -p $O; echo $rc > $O/rc
[ $rc = 0 ] && [ -s $H ] && { cp -r build/frontend/$K/comp $O/comp; cp log.txt $O/frontend.log; }
echo "$LANE $K $F rc=$rc md5=$([ -s $H ] && md5sum < $H | cut -c1-8) :: $(tail -1 build/frontend/$K/comp/exitmerge.txt 2>/dev/null | cut -c1-200)"
cd /; rm -rf $W
