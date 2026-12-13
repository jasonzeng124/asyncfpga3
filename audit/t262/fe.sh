#!/usr/bin/env bash
# T262: frontend for one audit kernel in the scratch research worktree RS (FORM x2 = the frontend's default, x4 =
# FE_UNROLL_N=4); writes $W/fx/K_FORM_plain.mlir (the flow's own fixture form) and, for fmc kernels, K_FORM_fmc.mlir
# (Dynamatic's force-mc: bdc's program-order token orders the accesses).
T=$(dirname $(readlink -f $0)); K=$1; FORM=${2:-x2}; RS=${RS:-/tmp/bot/rs}; W=${W:-/tmp/bot/t262}
mkdir -p $W/fx $W/felog
UN=2; [ $FORM = x4 ] && UN=4
cd $RS && FE_UNROLL_N=$UN bash bdc/frontend.sh $K > $W/felog/${K}_$FORM.log 2>&1 || { echo "$K $FORM FRONTEND-FAILED $(tail -1 $W/felog/${K}_$FORM.log | cut -c1-150)"; exit 1; }
cp build/frontend/$K/comp/handshake_transformed.mlir $W/fx/${K}_${FORM}_plain.mlir
un=$(grep -c "unrolled\|predicated" build/frontend/$K/comp/unroll.txt 2>/dev/null)
if [ "$(cd $T && python3 -c "from kernels import K; print(int(K['$K']['fmc']))")" = 1 ]; then
  bash research/tools/suite/dyn_forcemc.sh $W/fmc_$FORM $K >> $W/felog/${K}_$FORM.log 2>&1 && cp $W/fmc_$FORM/$K/handshake_transformed.mlir $W/fx/${K}_${FORM}_fmc.mlir
fi
echo "$K $FORM fixture $(md5sum < $W/fx/${K}_${FORM}_plain.mlir | cut -c1-12) lsq=$(grep -c 'lsq' $W/fx/${K}_${FORM}_plain.mlir) un=$un"
