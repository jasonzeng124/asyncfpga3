# iterative_sqrt seed 2, shipped route u8_iterative_sqrt_2_0 (farm results local/u8b_t7): rule CLEAN, PASS 4/4 draws, bits EQUIVALENT, ffmux-clean; P=NA; rw=none(memo@unroll8) [MLIR set by hand to the x8 fixture: mk_board_specs.py gives "-" for rw=none; spec made 2026-12-20 from research/data/unroll8/local/u8b_t7 by mkspec.sh]
# FASM (2026-12-22, helper u8board): the trimmed fasm md5 that research/data/unroll8/farm/edge_iterative_sqrt_s2's own board_rebuild.sh printed at this spec's sdf (BQ_FASM_REPORT=1, nextpnr 8eb763d9512916cd); its measured-band GLS ship run judged the same md5
K=iterative_sqrt
SEED=2
SIZES=research/data/unroll8/specs/iterative_sqrt_s2_start.vh
TRIMS=-
MLIR=research/data/unroll8/fixtures/iterative_sqrt.mlir
ENV=CA_JOBS=2 DRAW_JOBS=2 PNR_TIMEOUT=21600 BDC_AUTO_REWRITES=0 CA_BENCHCAP=1 AUTO_TRIM=1 AUTO_TRIM_SCOPE=cycle AUTO_RACE_Z=4.5 AUTO_PROVED_RW=cache AUTO_OVERBUILD=3 AUTO_OVERBUILD_LATE=4 TRIM_STAGEFIX=1 AUTO_RACE_KEEP=1 AUTO_PROVED_RW_CACHE=research/data/autorw/cache_v11.tsv AUTO_LATE_AFTER_SEARCH=1 AUTO_GUARD_E=0.90,1.10 AUTO_RACE_KAPPA=0.13 BDC_MEM_FASTFALL=2 AUTO_TRIM_PORTS=1 AUTO_CKPT=1 AUTO_SEARCH_KEEPDEPTH=1 AUTO_SEARCH_OVERBUILD=4 BDC_SHIFT_MASK=1 DRAW_MODEL=m50 CA_CELL_BAND=m36 AUTO_PNR_RETRY=1 BDC_STORE_LOOPTOKEN=2 BDC_MEM_TOKLINK=1 BDC_STORE_LOOPTOKEN_FIFO=3 BDC_MEM_2PORT=1 BDC_STORE_OPLINK=2 BDC_MEM_TOKLINK_DEPTH=2 CA_PAD_STALL_PS=10 SUITE_NRUNS_NONDEGEN=1 AUTO_SEED_TRIES=1 BDC_STORE_LOOPTOKEN_MC=1 TRIM_STAGEFIX=1
INPLACE=1
SDF=17bf97cb
FASM=380d8151
BUILD=5582a3614d4faec64b24677f9a3776ac05cf8c97
PIN=mlir:b6e66efe sizes:c8ecaba2 trims:- npnr:8eb763d9512916cd
