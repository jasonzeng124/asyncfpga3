#!/bin/bash
# (c) part 4 (after run3): the em tree (exitmerge alone) at x2 / u4 / u8 for the 10 + brhash; brhash's x8 / x4 fixtures under
# the if / all trees saved (ifconv gives brhash an x8 form: its x8 differs from its x4) and emitted under the bdc trees
W=/tmp/bot/tmp/retime; O=$W/u8chk; export TMPDIR=$W
while [ ! -f $O/done3 ]; do sleep 10; done
run() { local t=$1 K=$2 F=$3; shift 3; rm -rf build/frontend/$K; env "$@" timeout 900 bash bdc/frontend.sh $K > $O/log4_${t}_${K}_$F.txt 2>&1
  mkdir -p $O/fx4/$t/$F; cp build/frontend/$K/comp/handshake_transformed.mlir $O/fx4/$t/$F/$K.mlir 2>/dev/null
  md5sum < build/frontend/$K/comp/handshake_transformed.mlir 2>/dev/null | cut -c1-8; rm -rf build/frontend/$K; }
cd $W/trees/em
for K in countloop fold64 horner iterative_sqrt lfsrfind nested quadrec twoloops varshift xorshift brhash nest3; do
  a=$(run em $K x2 FE_EXITMERGE=1); b=$(run em $K u4 FE_EXITMERGE=1 FE_UNROLL_N=4); c=$(run em $K u8 FE_EXITMERGE=1 FE_UNROLL_N=8)
  echo "em $K x2=$a u4=$b u8=$c"; done > $O/fe4.txt
for t in base if all all5; do cd $W/trees/$t; E="FE_EXITMERGE=1"; [ $t = all5 ] && E="FE_EXITMERGE=1 FE_PREFETCH=1"
  for K in brhash nest3; do a=$(run $t $K x2 $E); b=$(run $t $K u4 $E FE_UNROLL_N=4); c=$(run $t $K u8 $E FE_UNROLL_N=8); echo "$t $K x2=$a u4=$b u8=$c"; done; done >> $O/fe4.txt
l="u8if_brhash"; for t in v30 base dv so all; do l="$l $t:$($W/em1.sh $W/trees/$t $O/fx4/if/u8/brhash.mlir $O/o4/$t/brhash)"; rm -f $O/o4/$t/brhash/auto.mlir; done; echo "$l" > $O/em4.txt
echo done > $O/done4
