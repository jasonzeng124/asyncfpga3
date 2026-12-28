# mul_example seed 1, shipped route su_mul_example_1_10 (npnr local flow np_2p_tfc: flow v14_1b + research's two-port knobs, on claude/research 88661743b7 + research/data/twoport/gls_rule_portb.patch; nextpnr = the adopted patch with arm TFC's knobs, desktop build ~/dev2/proj/afpga-npnr/tc/a13 sha256 8f2034454667923f): rule CLEAN, PASS 4/4 draws, bits EQUIVALENT, ffmux-clean; P=18416; rw=none(memo@5b4c68912)
K=mul_example
SEED=1
SIZES=research/data/suite/board/twoport_tfc/mul_example_sizes.vh
TRIMS=research/data/suite/board/twoport_tfc/mul_example_trims.txt
MLIR=-
ENV=BDC_AUTO_REWRITES=0 BDC_MEM_FASTFALL=2 BDC_SHIFT_MASK=1 BDC_STORE_LOOPTOKEN=2 BDC_MEM_TOKLINK=1 BDC_STORE_LOOPTOKEN_FIFO=3 BDC_MEM_2PORT=1 BDC_STORE_OPLINK=2 BDC_MEM_TOKLINK_DEPTH=2 BDC_LINK_DEPTHS=ulink_n_dataResult=2,ulink_n6__0=3,ulink_n_slt_idx_mem_controller1__1=4 BDC_FORK_OUT_LINK=n17__0,n20,n6__1 TRIM_STAGEFIX=1 NEXTPNR_LUT_PIN_DELAY=1 NEXTPNR_LUT_A6=1 NEXTPNR_ASYNC_DPATH=1 NEXTPNR_ASYNC_DPATH_ALL=1 NEXTPNR_ASYNC_CTRL=0.95
SDF=958c1601
FASM=edbe868f
