#!/bin/bash
# (as run by helper retime 2026-12-22: W=/tmp/bot/tmp/retime holds the trees of mktrees.sh; KL = the kernel list, default k125.txt)
# fescan.sh TREE -- every kernel of k125.txt through TREE's bdc/frontend.sh (FE_EXITMERGE=1 always: it is a no-op in a tree
# without step 4h), forms x2 (nothing), u4 (FE_UNROLL_N=4), p8 (FE_PRED_K=8). One line per (kernel, form): md5 of
# handshake_transformed.mlir, select / cond_br counts, rc, and steps 4f / 4h's lines. Outputs kept in out/TREE/FORM/K/.
T=$1; W=/tmp/bot/tmp/retime; TR=$W/trees/$T; O=$W/fescan/out/$T
export TMPDIR=$W
cd $TR || exit 1
while read -r K; do
  for F in x2 u4 p8; do
    case $F in x2) E=;; u4) E=FE_UNROLL_N=4;; p8) E=FE_PRED_K=8;; esac
    rm -rf build/frontend/$K
    env FE_EXITMERGE=1 $E timeout 600 bash bdc/frontend.sh "$K" > $W/fescan/log_${T}_${K}_$F.txt 2>&1; rc=$?
    C=build/frontend/$K/comp; H=$C/handshake_transformed.mlir
    if [ $rc = 0 ] && [ -s $H ]; then
      mkdir -p $O/$F/$K; for f in handshake_transformed.mlir clang.opt.ll ifconv.txt exitmerge.txt unroll.txt predicate.txt; do [ -f $C/$f ] && cp $C/$f $O/$F/$K/; done
      m=$(md5sum < $H | cut -c1-8); s=$(grep -c ' = select ' $H); cb=$(grep -c 'cond_br' $H); lsq=$(grep -c lsq $H)
      i=$(grep -h 'fe_ifconv' $W/fescan/log_${T}_${K}_$F.txt | head -1 | cut -c1-160); x=$(grep -h 'fe_exitmerge' $W/fescan/log_${T}_${K}_$F.txt | head -1 | cut -c1-160)
      echo "$T $K $F md5=$m selects=$s cond_br=$cb lsq=$lsq rc=0 :: ${i:--} || ${x:--}"
    else echo "$T $K $F md5=FAIL rc=$rc :: $(tail -1 $W/fescan/log_${T}_${K}_$F.txt | cut -c1-120)"; fi
    rm -rf build/frontend/$K
  done
done < ${KL:-$W/k125.txt} > $W/fescan/scan_$T.txt
echo done > $W/fescan/done_$T
