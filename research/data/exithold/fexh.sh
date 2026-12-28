#!/bin/bash
# fesp.sh K MODE [ENV...] -- the frontend (working-copy bdc/) in a scratch tree /tmp/bot/xh/MODE/K, with ENV set
K=$1; M=$2; shift 2; W=/tmp/bot/xh/$M/$K; R=/tmp/bot/repo
rm -rf $W; mkdir -p $W; cd $R; git archive HEAD kernels | tar -x -C $W; cp -r bdc $W/bdc; ln -s $R/dynamatic $W/dynamatic
cd $W; env X=1 "$@" timeout 1200 bash bdc/frontend.sh $K > log.txt 2>&1; rc=$?
F=build/frontend/$K/comp/handshake_transformed.mlir; C=$R/cloud/fixtures/frontend/$K/comp/handshake_transformed.mlir
u=$(tail -1 build/frontend/$K/comp/predicate.txt 2>/dev/null | cut -c1-150)
if [ $rc != 0 ]; then echo "$K $M FAIL rc=$rc $(tail -1 log.txt)"; else cmp -s $F $C && s=same-as-flow || s=DIFF; echo "$K $M $s lsq=$(grep -c ' = lsq\[' $F) :: $u"; fi
