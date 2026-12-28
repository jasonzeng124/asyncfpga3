#!/bin/bash
# run.sh -- the IR-level differential (exitmerge helper 2026-12-22), as run: in a scratch tree with HEAD's bdc + kernels +
# fe_exitmerge.patch, src/* copied to kernels/, dynamatic linked; per kernel K and tag (base = no step 4h; rolled = 4h with
# FE_UNROLL_MEMOK_FALLBACK=1 so 4d leaves the loop rolled; negexit / negnexti = FE_EXITMERGE_NEG), the frontend's
# comp/clang.opt.ll is saved as K_TAG.ll (ir/), compiled with Dynamatic's clang (main renamed), linked with the C
# compiled as K_ref (stub Integration.h: CALL_KERNEL empty) and mkdrv.py's driver; irdiff.txt is the output.
CL=${CL:-dynamatic/build/llvm-project/bin/clang}
run() { K=$1; KIND=$2; NN=$3; TR=$4; tag=$5
  $CL -O1 -fwrapv -w -I stub -I kernels/$K -D$K=${K}_ref -Dmain=ref_main_unused -c kernels/$K/$K.c -o bin/${K}_ref.o
  sed 's/@main(/@ir_main_unused(/' ${K}_$tag.ll > bin/${K}_$tag.x.ll; $CL -O1 -w -c bin/${K}_$tag.x.ll -o bin/${K}_$tag.o
  python3 mkdrv.py $K $KIND $NN $TR > bin/drv_$K.c; $CL -O1 -w bin/drv_$K.c bin/${K}_ref.o bin/${K}_$tag.o -o bin/drv_${K}_$tag
  echo "[$tag] $(./bin/drv_${K}_$tag | tail -1)"; }
for tag in base rolled negexit negnexti; do for spec in "t_bso xa 101" "t_bse xa 100" "t_reti xa 101" "t_acc xa 64" "t_down xa 50" "t_varn xna 64" "t_pol xa 64" "binary_search xa 101"; do
  set -- $spec; run $1 $2 $3 200000 $tag; done; run ns_search ns 625 20000 $tag; done
# Also run (other scratch trees): ns_search with prefetch's 4g hunk + fe_prefetch.py (copied read-only from helper prefetch's
# worktree, md5 f4c17c8e) -> ir/ns_search_pfonly.ll, ir/ns_search_compose.ll (FE_PREFETCH=1 [FE_EXITMERGE=1]), same driver;
# t_ifem (src/t_ifem) with research/data/ifconv/ifconv.patch + fe_exitmerge.patch -> ir/t_ifem_{both,ifconv_only}.ll,
# driver drv_t_ifem.c (x = the running sum at a random trip, so the break fires).
