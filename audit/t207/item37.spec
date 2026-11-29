# audit T207: board item 37 by its BOARD-QUEUE command (hand recipe, no BDC_AUTO)
K=xorshift
SEED=21
SIZES=research/data/xorshift_sizes_T3s50_fr4a_x55a10_bench.vh
TRIMS=-
MLIR=research/data/fifteen/xorshift_predec.mlir
ENV=BDC_AUTO=0 BDC_LINK_DEPTHS=ulink_n_trueResult_8=2 BDC_LINK_FASTFALL=1 BDC_MERGE_RES_LINK=ucontrol_merge0 BDC_RING_COUNT_OLINKS=1 BDC_FORK_OUT_LINK=n11__0 BDC_MERGE_OUT_LINK=ucontrol_merge0
SDF=42b4fb4c
FASM=-
