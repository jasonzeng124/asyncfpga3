# NEGATIVE CONTROL (kwin_ship_x8's NEG task, helper kwin): research/data/unroll8/specs/xorshift_s2.spec with TRIMS = neg/xorshift_s2_x8_negtrims.txt (one delay line trimmed 4 taps below the rebuilt route's 9) in place of '-'; must come out NO-CHECK (ship's bits miss the reference's rungmd5 ship 1343aab2). Not a route.
# xorshift seed 2, shipped route u8_xorshift_2_0 (farm results local/u8b_t10): rule CLEAN, PASS 4/4 draws, bits EQUIVALENT, ffmux-clean; P=15042; rw=none(memo@unroll8) [MLIR set by hand to the x8 fixture: mk_board_specs.py gives "-" for rw=none; spec made 2026-12-20 from research/data/unroll8/local/u8b_t10 by mkspec.sh]
K=xorshift
SEED=2
SIZES=research/data/unroll8/specs/xorshift_s2_start.vh
TRIMS=research/data/kwin/neg/xorshift_s2_x8_negtrims.txt
MLIR=research/data/unroll8/fixtures/xorshift.mlir
ENV=CA_JOBS=2 DRAW_JOBS=2 PNR_TIMEOUT=21600 BDC_AUTO_REWRITES=0 CA_BENCHCAP=1 AUTO_TRIM=1 AUTO_TRIM_SCOPE=cycle AUTO_RACE_Z=4.5 AUTO_PROVED_RW=cache AUTO_OVERBUILD=3 AUTO_OVERBUILD_LATE=4 TRIM_STAGEFIX=1 AUTO_RACE_KEEP=1 AUTO_PROVED_RW_CACHE=research/data/autorw/cache_v11.tsv AUTO_LATE_AFTER_SEARCH=1 AUTO_GUARD_E=0.90,1.10 AUTO_RACE_KAPPA=0.13 BDC_MEM_FASTFALL=2 AUTO_TRIM_PORTS=1 AUTO_CKPT=1 AUTO_SEARCH_KEEPDEPTH=1 AUTO_SEARCH_OVERBUILD=4 BDC_SHIFT_MASK=1 DRAW_MODEL=m50 CA_CELL_BAND=m36 AUTO_PNR_RETRY=1 BDC_STORE_LOOPTOKEN=2 BDC_MEM_TOKLINK=1 BDC_STORE_LOOPTOKEN_FIFO=3 BDC_MEM_2PORT=1 BDC_STORE_OPLINK=2 BDC_MEM_TOKLINK_DEPTH=2 CA_PAD_STALL_PS=10 SUITE_NRUNS_NONDEGEN=1 AUTO_SEED_TRIES=1 BDC_STORE_LOOPTOKEN_MC=1 TRIM_STAGEFIX=1
INPLACE=1
SDF=8d099b80
FASM=00000000
