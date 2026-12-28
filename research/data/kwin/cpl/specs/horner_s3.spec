# horner seed 3, shipped route u8_horner_3_1 (farm results local/u8b_t11): rule CLEAN, PASS 4/4 draws, bits EQUIVALENT, ffmux-clean; P=59056; rw=none(memo@unroll8) [MLIR set to the x8 fixture as research/data/unroll8/local_tools/mkspec.sh does; spec made 2026-12-23 by helper complete from research/data/unroll8/local (mk_board_specs.py --inplace --all --stagefix --part-env u8b_v30.sh --cache cache_v11.tsv)]
K=horner
SEED=3
SIZES=research/data/kwin/cpl/specs/horner_s3_start.vh
TRIMS=-
MLIR=research/data/unroll8/fixtures/horner.mlir
ENV=CA_JOBS=2 DRAW_JOBS=2 PNR_TIMEOUT=21600 BDC_AUTO_REWRITES=0 CA_BENCHCAP=1 AUTO_TRIM=1 AUTO_TRIM_SCOPE=cycle AUTO_RACE_Z=4.5 AUTO_PROVED_RW=cache AUTO_OVERBUILD=3 AUTO_OVERBUILD_LATE=4 TRIM_STAGEFIX=1 AUTO_RACE_KEEP=1 AUTO_PROVED_RW_CACHE=research/data/autorw/cache_v11.tsv AUTO_LATE_AFTER_SEARCH=1 AUTO_GUARD_E=0.90,1.10 AUTO_RACE_KAPPA=0.13 BDC_MEM_FASTFALL=2 AUTO_TRIM_PORTS=1 AUTO_CKPT=1 AUTO_SEARCH_KEEPDEPTH=1 AUTO_SEARCH_OVERBUILD=4 BDC_SHIFT_MASK=1 DRAW_MODEL=m50 CA_CELL_BAND=m36 AUTO_PNR_RETRY=1 BDC_STORE_LOOPTOKEN=2 BDC_MEM_TOKLINK=1 BDC_STORE_LOOPTOKEN_FIFO=3 BDC_MEM_2PORT=1 BDC_STORE_OPLINK=2 BDC_MEM_TOKLINK_DEPTH=2 CA_PAD_STALL_PS=10 SUITE_NRUNS_NONDEGEN=1 AUTO_SEED_TRIES=1 BDC_STORE_LOOPTOKEN_MC=1 BDC_FORK_OUT_LINK=n111__0,n112,n113__5,n147__0,n157,n158,n160__0,n161,n37__0,n40,n57__0 TRIM_STAGEFIX=1
INPLACE=1
SDF=8fc60623
FASM=00000000
BUILD=5582a3614d4faec64b24677f9a3776ac05cf8c97
PIN=mlir:abca1d71 sizes:8ec04a0c trims:- npnr:8eb763d9512916cd
