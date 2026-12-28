# collatz seed 1, role ship: flow v16's shipped route exactly as BOARD-QUEUE item 63 ran it (research/data/suite/board/v16/collatz_s1.spec, copied verbatim below)
# collatz seed 1, shipped route su_collatz_1_8 (farm results suite13t_s5a_v16_1a/2): rule CLEAN, PASS 4/4 draws, bits EQUIVALENT, ffmux-clean; P=14835; rw=eq2_pass(memo@5b4c68912)
K=collatz
SEED=1
SIZES=research/data/suite/board/v16/collatz_s1_sizes.vh
TRIMS=research/data/suite/board/v16/collatz_s1_trims.txt
MLIR=research/data/autorw/collatz.mlir
ENV=NEXTPNR_LUT_PIN_DELAY=1 NEXTPNR_LUT_A6=1 NEXTPNR_ASYNC_DPATH=1 NEXTPNR_ASYNC_DPATH_ALL=1 NEXTPNR_ASYNC_CTRL=0.95 BDC_AUTO_REWRITES=0 BDC_MEM_FASTFALL=2 BDC_SHIFT_MASK=1 BDC_STORE_LOOPTOKEN=2 BDC_MEM_TOKLINK=1 BDC_STORE_LOOPTOKEN_FIFO=3 BDC_MEM_2PORT=1 BDC_STORE_OPLINK=2 BDC_MEM_TOKLINK_DEPTH=2 BDC_FORK_OUT_LINK=n17__0 TRIM_STAGEFIX=1
SDF=25453421
FASM=7401c82e
