#!/usr/bin/env bash
# T266: frontend of one fuzz8 kernel in the scratch worktree RS (ca6b90703a's bdc/frontend.sh): the default form (FE_PRED_K
# unset: predicated loops K = 4, counted x2) and the p8 form (FE_PRED_K=8), into $W/fx/K_def.mlir and K_p8.mlir; prints
# "K pred=<loops step 4e predicated> def=<md5> p8=<md5> lsq=..".  Each kernel's build/frontend/K is its own.
K=$1; RS=${RS:-/tmp/bot/w_fe2}; W=${W:-/tmp/bot/t266/p8}; mkdir -p $W/fx $W/felog
cd $RS || exit 1
for f in def p8; do
  if [ $f = p8 ]; then FE_PRED_K=8 bash bdc/frontend.sh $K > $W/felog/${K}_$f.log 2>&1; else env -u FE_PRED_K bash bdc/frontend.sh $K > $W/felog/${K}_$f.log 2>&1; fi \
    || { echo "$K $f FRONTEND-FAILED $(tail -1 $W/felog/${K}_$f.log | cut -c1-120)"; exit 1; }
  cp build/frontend/$K/comp/handshake_transformed.mlir $W/fx/${K}_$f.mlir
done
pr=$(grep -h "^fe_predicate: $K [0-9]* loop(s) predicated" $W/felog/${K}_p8.log | awk '{print $3}')
echo "$K pred=${pr:-0} def=$(md5sum < $W/fx/${K}_def.mlir | cut -c1-8) p8=$(md5sum < $W/fx/${K}_p8.mlir | cut -c1-8) lsq=$(grep -c lsq $W/fx/${K}_p8.mlir)"
