#!/usr/bin/env bash
# T259: frontend for one audit kernel in the scratch research worktree RS; FMC=1 kernels get Dynamatic's force-mc
# fixture (dyn_forcemc.sh, deps kept), copied over build/frontend/K/comp/handshake_transformed.mlir (what memtb reads)
T=$(dirname $(readlink -f $0)); K=$1; RS=${RS:-/tmp/bot/rs}; W=${W:-/tmp/bot/t259}
cd $RS && bash bdc/frontend.sh $K > $W/fe_$K.log 2>&1 || { echo "$K FRONTEND-FAILED $(tail -1 $W/fe_$K.log)"; exit 1; }
cp build/frontend/$K/comp/handshake_transformed.mlir build/frontend/$K/comp/hs_plain.mlir
if [ "$(cd $T && python3 -c "from kernels import K; print(int(K['$K']['fmc']))")" = 1 ]; then
  bash research/tools/suite/dyn_forcemc.sh $W/fmc $K >> $W/fe_$K.log 2>&1 || { echo "$K FORCEMC-FAILED"; exit 1; }
  cp $W/fmc/$K/handshake_transformed.mlir build/frontend/$K/comp/handshake_transformed.mlir
fi
echo "$K fixture $(md5sum < build/frontend/$K/comp/handshake_transformed.mlir | cut -c1-12)"
