#!/bin/bash
# the one two-candidate kernel the repo's candidates make: ns_search under exitmerge (4h) + prefetch (4g, research/data/prefetch/
# fe_prefetch.patch at c19292fa1c, e91ca190). Frontend x2 in trees pf / empf / all5 (+ the NEG control), emission, then RTL.
W=/tmp/bot/tmp/retime; O=$W/pfscan; export TMPDIR=$W
fe() { local t=$1 tag=$2; shift 2; ( cd $W/trees/$t && rm -rf build/frontend/ns_search && env "$@" timeout 600 bash bdc/frontend.sh ns_search > $O/log_$tag.txt 2>&1; rc=$?
  mkdir -p $O/fx/$tag; cp build/frontend/ns_search/comp/handshake_transformed.mlir build/frontend/ns_search/comp/prefetch.txt build/frontend/ns_search/comp/exitmerge.txt $O/fx/$tag/ 2>/dev/null
  echo "$tag tree=$t env=$* rc=$rc md5=$(md5sum < build/frontend/ns_search/comp/handshake_transformed.mlir 2>/dev/null | cut -c1-8) cond_br=$(grep -c cond_br build/frontend/ns_search/comp/handshake_transformed.mlir) :: $(grep -h 'fe_prefetch' $O/log_$tag.txt | head -1 | cut -c1-140) || $(grep -h 'fe_exitmerge' $O/log_$tag.txt | head -1 | cut -c1-120)"
  rm -rf build/frontend/ns_search ); }
{ fe pf pf FE_PREFETCH=1
  fe empf empf FE_PREFETCH=1 FE_EXITMERGE=1
  fe all5 all5 FE_PREFETCH=1 FE_EXITMERGE=1
  fe empf empf_neg FE_PREFETCH=1 FE_EXITMERGE=1 FE_PREFETCH_NEG=1
  fe empf empf_u4 FE_PREFETCH=1 FE_EXITMERGE=1 FE_UNROLL_N=4
  fe empf empf_p8 FE_PREFETCH=1 FE_EXITMERGE=1 FE_PRED_K=8; } > $O/fe.txt
for tag in pf empf all5 empf_neg; do l="$tag"; for t in base all; do l="$l $t:$($W/em1.sh $W/trees/$t $O/fx/$tag/handshake_transformed.mlir $W/pfscan/o/$t/$tag)"; done; echo "$l"; done > $O/em.txt
echo done > $O/done_fe
# prefetch on top of the other frontend candidates' outputs: the 9 kernels whose IR at step 4g differs from HEAD's (ifconv's 7,
# exitmerge's 2) through the all-five frontend; every other kernel reaches 4g with HEAD's IR, where prefetch's own scan
# (research/data/prefetch/scan_out.txt) found ns_search only
cd $W/trees/all5
for K in brhash cmpchain countnegative nested_conditionals_1 nested_conditionals_2 test_loop_free xbingcd binary_search ns_search; do
  for F in x2 u4 p8; do case $F in x2) E=;; u4) E=FE_UNROLL_N=4;; p8) E=FE_PRED_K=8;; esac
    rm -rf build/frontend/$K; env FE_EXITMERGE=1 FE_PREFETCH=1 $E timeout 600 bash bdc/frontend.sh $K > $O/log_all5_${K}_$F.txt 2>&1
    m=$(md5sum < build/frontend/$K/comp/handshake_transformed.mlir 2>/dev/null | cut -c1-8)
    a=$(awk -v k=$K -v f=$F '$2 == k && $3 == f {print $4}' $W/fescan/scan_all.txt)
    echo "all5 $K $F md5=$m all4 $a :: $(grep -h 'fe_prefetch' $O/log_all5_${K}_$F.txt | head -1 | cut -c1-150)"
    rm -rf build/frontend/$K
  done
done > $O/fe_all5.txt
echo done > $O/done_all5
