#!/bin/bash
# fe8.sh K -- the frontend with FE_UNROLL_N=8 (working-copy frontend.sh) in a scratch tree; fixture to /tmp/bot/u8/fx/K.mlir (made from research/data/unroll4/fe4.sh)
K=$1; W=/tmp/bot/u8/rp/$K; R=/tmp/bot/repo
rm -rf $W; mkdir -p $W; cd $R; git archive HEAD bdc kernels | tar -x -C $W; cp bdc/frontend.sh $W/bdc/frontend.sh; ln -s $R/dynamatic $W/dynamatic
cd $W; FE_UNROLL_N=8 timeout 1200 bash bdc/frontend.sh $K > log.txt 2>&1; rc=$?
F=build/frontend/$K/comp/handshake_transformed.mlir; C=$R/cloud/fixtures/frontend/$K/comp/handshake_transformed.mlir
u=$(grep -h 'fe_unroll' log.txt | tail -1 | cut -c1-150)
if [ $rc != 0 ]; then echo "$K FAIL rc=$rc :: $u"; else mkdir -p /tmp/bot/u8/fx; cp $F /tmp/bot/u8/fx/$K.mlir; cmp -s $F $C && s=same-as-x2 || s=DIFF; echo "$K $s lsq=$(grep -c ' = lsq\[' $F) :: $u"; fi
