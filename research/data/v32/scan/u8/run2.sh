#!/bin/bash
# (c) part 2: the x8 frontend in tree all5 (all four + prefetch, FE_PREFETCH=1) and the committed x8 fixtures through bdc of HEAD + divack, HEAD + storeonly
W=/tmp/bot/tmp/retime; O=$W/u8chk; export TMPDIR=$W
KS="countloop fold64 horner iterative_sqrt lfsrfind nested quadrec twoloops varshift xorshift"
cd $W/trees/all5; for K in $KS; do rm -rf build/frontend/$K; env FE_EXITMERGE=1 FE_PREFETCH=1 FE_UNROLL_N=8 timeout 1200 bash bdc/frontend.sh $K > $O/log_all5_$K.txt 2>&1; rc=$?
  m=$(md5sum < build/frontend/$K/comp/handshake_transformed.mlir 2>/dev/null | cut -c1-8); c=$(md5sum < $O/$K.mlir | cut -c1-8)
  echo "all5 $K u8 rc=$rc md5=$m committed=$c $([ "$m" = "$c" ] && echo SAME || echo DIFF) :: $(grep -h 'fe_prefetch' $O/log_all5_$K.txt | head -1 | cut -c1-150)"; rm -rf build/frontend/$K; done >> $O/fe.txt
for K in $KS; do l="u8_$K"; for t in dv so; do l="$l $t:$($W/em1.sh $W/trees/$t $O/$K.mlir $O/o/$t/$K)"; rm -f $O/o/$t/$K/auto.mlir; done; echo "$l"; done > $O/em2.txt
echo done > $O/done2
