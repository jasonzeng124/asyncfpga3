#!/bin/bash
# RTL check (research/tools/suite/rtl_bench.sh, BDC_AUTO=1 + flow v30's BDC_* knobs, zero wire delay) of ns_search's fixtures:
# base (HEAD), em (exitmerge alone), pf (prefetch alone), empf (both: the two-candidate kernel), empf_neg (FE_PREFETCH_NEG=1:
# must FAIL). Vectors: kernels/ns_search/vec.hex + vec.exp (the C oracle remakes vec.exp byte for byte: exitmerge README) and
# research/data/exitmerge/rtl/ns_ext.hex + ns_ext.exp (10 extreme calls, expected values by oracle_mem.sh from the C).
W=/tmp/bot/tmp/retime; O=$W/pfscan; T=$W/dr/rtl; export TMPDIR=$W
cd $T || exit 1
for v in $(compgen -e | grep '^BDC_'); do unset "$v"; done
export RTL_OPTIN=1 BDC_AUTO=1 BDC_AUTO_REWRITES=0 BDC_MEM_FASTFALL=2 BDC_SHIFT_MASK=1 BDC_STORE_LOOPTOKEN=2 BDC_MEM_TOKLINK=1 \
  BDC_STORE_LOOPTOKEN_FIFO=3 BDC_MEM_2PORT=1 BDC_STORE_OPLINK=2 BDC_MEM_TOKLINK_DEPTH=2 BDC_STORE_LOOPTOKEN_MC=1
declare -A FX=([base]=$T/research/data/validation/fixtures/frontend/ns_search/comp/handshake_transformed.mlir
               [em]=$T/research/data/exitmerge/fixtures_x2/ns_search/handshake_transformed.mlir
               [pf]=$O/fx/pf/handshake_transformed.mlir [empf]=$O/fx/empf/handshake_transformed.mlir [empf_neg]=$O/fx/empf_neg/handshake_transformed.mlir)
# gen_bench.py reads the kernel's signature from build/frontend/ns_search (the same for every arm): HEAD's fixture, staged once
[ -f build/frontend/ns_search/comp/handshake_transformed.mlir ] || { mkdir -p build/frontend/ns_search/comp; cp research/data/validation/fixtures/frontend/ns_search/comp/* build/frontend/ns_search/comp/; }
for a in ${ARMS:-base em pf empf empf_neg}; do
  for vs in default ext; do
    if [ $vs = default ]; then V=kernels/ns_search/vec.hex; E=kernels/ns_search/vec.exp; M=kernels/ns_search/vec.memexp; else V=research/data/exitmerge/rtl/ns_ext.hex; E=research/data/exitmerge/rtl/ns_ext.exp; M=; fi
    echo "$a $vs fixture $(md5sum < ${FX[$a]} | cut -c1-8): $(RTL_MLIR=${FX[$a]} timeout 3600 bash research/tools/suite/rtl_bench.sh ns_search $V $E $O/rtl/${a}_$vs $M 2>&1 | tail -1)"
  done
done > $O/rtl_${TAG:-all}.txt
echo done > $O/done_rtl_${TAG:-all}
