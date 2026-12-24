#!/bin/bash
# (c) part 3: does a frontend candidate give one of the kernels it changes a NEW x8 form? (fe8.sh's rule: x8 is a form
# where FE_UNROLL_N=8's fixture differs from the x2 fixture.) The 9 kernels whose IR the candidates change (ifconv 7,
# exitmerge 2), trees if / all / all5, x8 against x2 and x4 of the same tree.
W=/tmp/bot/tmp/retime; O=$W/u8chk; export TMPDIR=$W
run() { local t=$1 K=$2 F=$3; shift 3; rm -rf build/frontend/$K; env "$@" timeout 900 bash bdc/frontend.sh $K > $O/log3_${t}_${K}_$F.txt 2>&1
  md5sum < build/frontend/$K/comp/handshake_transformed.mlir 2>/dev/null | cut -c1-8; rm -rf build/frontend/$K; }
for t in if all all5; do cd $W/trees/$t; E="FE_EXITMERGE=1"; [ $t = all5 ] && E="FE_EXITMERGE=1 FE_PREFETCH=1"
  for K in brhash cmpchain countnegative nested_conditionals_1 nested_conditionals_2 test_loop_free xbingcd binary_search ns_search; do
    a=$(run $t $K x2 $E); b=$(run $t $K u4 $E FE_UNROLL_N=4); c=$(run $t $K u8 $E FE_UNROLL_N=8)
    echo "$t $K x2=$a u4=$b u8=$c $([ "$c" = "$a" ] && echo 'u8 same-as-x2' || echo 'u8 DIFF') :: $(grep -h fe_unroll: $O/log3_${t}_${K}_u8.txt | head -1 | cut -c1-140)"
  done; done > $O/fe3.txt
echo done > $O/done3
