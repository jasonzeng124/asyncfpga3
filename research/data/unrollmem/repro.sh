#!/bin/bash
# repro.sh K -- HEAD's frontend.sh (with the LSQ fallback) under FE_UNROLL_MEMOK=1 in a scratch worktree per kernel;
# compare with research/data/unrollmem/fixtures/K.mlir (the 21) or cloud/fixtures/frontend (the LSQ fallbacks)
K=$1; W=/tmp/bot/unr/rp/$K; R=/tmp/bot/repo
rm -rf $W; mkdir -p $W; cd $R; git archive HEAD bdc kernels | tar -x -C $W; cp bdc/frontend.sh $W/bdc/frontend.sh
[ -d dynamatic ] && ln -s $R/dynamatic $W/dynamatic; [ -d circt ] && ln -s $R/circt $W/circt
cd $W; FE_UNROLL_MEMOK=1 timeout 1200 bash bdc/frontend.sh $K > log.txt 2>&1; rc=$?
F=build/frontend/$K/comp/handshake_transformed.mlir; X=$R/research/data/unrollmem/fixtures/$K.mlir; C=$R/cloud/fixtures/frontend/$K/comp/handshake_transformed.mlir
fb=$(grep -c 'made again rolled' log.txt)
if [ $rc != 0 ]; then echo "$K FAIL rc=$rc"; elif [ -f $X ] && cmp -s $F $X; then echo "$K = unrollmem fixture (fallback $fb)"; elif cmp -s $F $C; then echo "$K = cloud fixture (fallback $fb)"; else echo "$K DIFFERS from both (fallback $fb)"; fi
