#!/bin/bash
# ferp.sh K MODE -- the frontend (working-copy bdc/) in a scratch tree; MODE raw (FE_PRED_RAWPHI=1) or unset; compare
K=$1; M=$2; W=/tmp/bot/rp/rp_$M/$K; R=/tmp/bot/repo
rm -rf $W; mkdir -p $W; cd $R; git archive HEAD kernels | tar -x -C $W; cp -r bdc $W/bdc; ln -s $R/dynamatic $W/dynamatic
cd $W; e="X=1"; [ $M = raw ] && e="FE_PRED_RAWPHI=1"; [ $M = neg ] && e="FE_PRED_RAWPHI=neg"
env $e timeout 1200 bash bdc/frontend.sh $K > log.txt 2>&1; rc=$?
F=build/frontend/$K/comp/handshake_transformed.mlir; C=$R/cloud/fixtures/frontend/$K/comp/handshake_transformed.mlir
u=$(tail -1 build/frontend/$K/comp/predicate.txt 2>/dev/null | cut -c1-130)
if [ $rc != 0 ]; then echo "$K $M FAIL rc=$rc"; else mkdir -p /tmp/bot/rp/fx_$M; cp $F /tmp/bot/rp/fx_$M/$K.mlir; cmp -s $F $C && s=same-as-flow || s=DIFF; echo "$K $M $s selects=$(grep -c ' = select' $F) :: $u"; fi
