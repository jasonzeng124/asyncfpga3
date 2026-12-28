#!/bin/bash
# (c) do ifconv / the other candidates / M3 change the unroll8 kernels' x8 fixtures or netlists?
# frontend at FE_UNROLL_N=8 (FE_EXITMERGE=1 always, as fescan.sh) in trees base / if / all vs the committed research/data/unroll8/fixtures/K.mlir;
# then the committed x8 fixtures through bdc of v30, HEAD and HEAD + all four (em1.sh)
W=/tmp/bot/tmp/retime; O=$W/u8chk; export TMPDIR=$W
KS="countloop fold64 horner iterative_sqrt lfsrfind nested quadrec twoloops varshift xorshift"
fe() { local t=$1; cd $W/trees/$t; for K in $KS; do rm -rf build/frontend/$K; env FE_EXITMERGE=1 FE_UNROLL_N=8 timeout 1200 bash bdc/frontend.sh $K > $O/log_${t}_$K.txt 2>&1; rc=$?
  m=$(md5sum < build/frontend/$K/comp/handshake_transformed.mlir 2>/dev/null | cut -c1-8); c=$(md5sum < $O/$K.mlir | cut -c1-8)
  echo "$t $K u8 rc=$rc md5=$m committed=$c $([ "$m" = "$c" ] && echo SAME || echo DIFF) :: $(grep -h 'fe_ifconv\|fe_unroll:' $O/log_${t}_$K.txt | tail -2 | tr '\n' ' ' | cut -c1-200)"; rm -rf build/frontend/$K; done; }
em() { for K in $KS; do l="u8_$K"; for t in "$@"; do l="$l $t:$($W/em1.sh $W/trees/$t $O/$K.mlir $O/o/$t/$K)"; rm -f $O/o/$t/$K/auto.mlir; done; echo "$l"; done; }
case $1 in
  fe) { fe base; fe if; fe all; } > $O/fe.txt; echo done > $O/done_fe;;
  em) em v30 base all > $O/em.txt; echo done > $O/done_em;;
esac
