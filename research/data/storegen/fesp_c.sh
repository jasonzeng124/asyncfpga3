#!/bin/bash
# fesp_c.sh K MODE SED ENV... -- as fesp.sh, with the kernel's C edited by the sed expression SED first (a proof negative)
K=$1; M=$2; SED=$3; shift 3; W=/tmp/bot/sp/$M/$K; R=/tmp/bot/repo
rm -rf $W; mkdir -p $W; cd $R; git archive HEAD kernels | tar -x -C $W; cp -r bdc $W/bdc; ln -s $R/dynamatic $W/dynamatic
cd $W; sed -i "$SED" kernels/$K/$K.c; env X=1 "$@" timeout 1200 bash bdc/frontend.sh $K > log.txt 2>&1; rc=$?
F=build/frontend/$K/comp/handshake_transformed.mlir
echo "$K $M rc=$rc lsq=$(grep -c ' = lsq\[' $F) selects=$(grep -c ' = select' $F) md5=$(md5sum < $F | cut -c1-8) :: $(grep -E 'FE_PRED_STORE|fe_pstore|not proven' log.txt | tr '\n' '|' | cut -c1-300)"
