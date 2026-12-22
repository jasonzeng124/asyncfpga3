#!/bin/bash
# sc1.sh LANE K F -- bdc/simcheck.py --c-oracle on formal's adv.hex (32 vectors, --timeout-us 400, as formal's rtl1.sh)
# of the lane's final handshake for formal's kernel K (tools/fe1x.sh output $T/fe/xk_LANE/K_F), in a scratch tree of
# HEAD 91c8d404a9's bdc / cells / research/tools/suite / kernels + formal's kernels (the C oracle reads kernels/K/K.c).
LANE=$1; K=$2; F=$3; T=/tmp/bot/tmp/emland; H=$T/fe/xk_$LANE/${K}_$F/comp/handshake_transformed.mlir
S=$T/sc_${LANE}_${K}_$F; rm -rf $S; cp -r $T/sctree $S; cd $S
TMPDIR=$T python3 bdc/simcheck.py $H --c-oracle --vecfile $T/adv.hex --timeout-us 400 > log.txt 2>&1; rc=$?
cp log.txt $T/fe/xk_$LANE/${K}_$F/simcheck.txt
echo "$LANE $K $F hs=$(md5sum < $H | cut -c1-8) rc=$rc :: $(grep -E '^(PASS|FAIL)' log.txt | head -1) $(grep -m2 'FAIL vector' log.txt | tr '\n' ' ' | cut -c1-200)"
cd /; rm -rf $S
