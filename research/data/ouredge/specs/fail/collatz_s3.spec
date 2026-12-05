# collatz seed 3, rung d3 of the knife-edge ladder (research/data/ouredge/README.md): flow v16's shipped route (research/data/suite/board/v16/collatz_s3.spec, same SDF) with its lines trimmed by LUT INIT to research/data/ouredge/trims/collatz_s3_d3.txt; role fail; measured-band GLS: FAIL 16/17 cycles 8311
K=collatz
SEED=3
SIZES=research/data/suite/board/v16/collatz_s3_sizes.vh
TRIMS=research/data/ouredge/trims/collatz_s3_d3.txt
MLIR=research/data/autorw/collatz.mlir
ENV=NEXTPNR_LUT_PIN_DELAY=1 NEXTPNR_LUT_A6=1 NEXTPNR_ASYNC_DPATH=1 NEXTPNR_ASYNC_DPATH_ALL=1 NEXTPNR_ASYNC_CTRL=0.95 BDC_AUTO_REWRITES=0 BDC_MEM_FASTFALL=2 BDC_SHIFT_MASK=1 BDC_STORE_LOOPTOKEN=2 BDC_MEM_TOKLINK=1 BDC_STORE_LOOPTOKEN_FIFO=3 BDC_MEM_2PORT=1 BDC_STORE_OPLINK=2 BDC_MEM_TOKLINK_DEPTH=2 BDC_FORK_OUT_LINK=n17__0 TRIM_STAGEFIX=1
SDF=7c9a0f76
FASM=0826cce3
