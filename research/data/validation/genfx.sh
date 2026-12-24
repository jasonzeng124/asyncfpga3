#!/bin/bash
# genfx.sh K FORM -- one validation kernel's frontend output in one form, as the flow's fixtures are made (fe4.sh / fe8.sh /
# pred8's recipe), in a scratch tree from HEAD's bdc + kernels, so neither build/frontend nor cloud/fixtures is touched.
# FORM: x2 (default, nothing set), u4 (FE_UNROLL_N=4), p8 (FE_PRED_K=8), u8 (FE_UNROLL_N=8).  The comp/ folder goes to
# research/data/validation/fixtures/frontend[_FORM]/K/ when FORM is x2, or when the form's handshake differs from x2's
# (as cloud/fixtures/frontend_u4 / _p8 hold only kernels the step changes).  Prints one line.
K=$1; F=$2; R=/tmp/bot/repo; V=$R/research/data/validation/fixtures; W=/tmp/bot/tmp/vfx/${K}_$F
case $F in x2) E=;; u4) E=FE_UNROLL_N=4;; p8) E=FE_PRED_K=8;; u8) E=FE_UNROLL_N=8;; *) echo "$K $F BAD-FORM"; exit 1;; esac
rm -rf $W; mkdir -p $W; cd $R; git archive HEAD bdc kernels | tar -x -C $W; ln -s $R/dynamatic $W/dynamatic
cd $W; env $E TMPDIR=/tmp/bot/tmp timeout 1800 bash bdc/frontend.sh $K > log.txt 2>&1; rc=$?
H=build/frontend/$K/comp/handshake_transformed.mlir; u=$(grep -h 'fe_unroll\|predicat' log.txt | tail -2 | tr '\n' ' ' | cut -c1-200)
[ $rc = 0 ] && [ -s $H ] || { echo "$K $F FRONTEND-FAILED rc=$rc :: $(tail -1 log.txt | cut -c1-150)"; exit 0; }
D=$V/frontend; [ $F = x2 ] || D=${D}_$F
if [ $F != x2 ] && cmp -s $H $V/frontend/$K/comp/handshake_transformed.mlir; then echo "$K $F same-as-x2 :: $u"; rm -rf $W; exit 0; fi
mkdir -p $D/$K; rm -rf $D/$K/comp; cp -r build/frontend/$K/comp $D/$K/comp; cp log.txt $D/$K/frontend.log
echo "$K $F KEPT lsq=$(grep -c lsq $H) md5=$(md5sum < $H | cut -c1-8) :: $u"; rm -rf $W
