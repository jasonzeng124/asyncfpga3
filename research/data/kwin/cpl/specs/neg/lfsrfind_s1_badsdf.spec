# NEGATIVE CONTROL (kwin_ship_cpl's NEG2, research/data/kwin/mkreq_cpl.py): research/data/kwin/cpl/specs/lfsrfind_s1.spec with SDF=5da96555 (the recorded a2569aaa, every bit flipped): the rebuild cannot match it, so shipref.sh must end REBUILD-FAILED and make no reference.  Not a route.
# lfsrfind seed 1, shipped route u4_lfsrfind_1_0 (farm results x4all_a/85): rule CLEAN, PASS 4/4 draws, bits EQUIVALENT, ffmux-clean; P=51739; rw=none(memo@unroll4)
K=lfsrfind
SEED=1
SIZES=research/data/kwin/cpl/specs/lfsrfind_s1_start.vh
TRIMS=-
MLIR=cloud/fixtures/frontend_u4/lfsrfind/comp/handshake_transformed.mlir
ENV=CA_JOBS=2 DRAW_JOBS=2 PNR_TIMEOUT=21600 BDC_AUTO_REWRITES=0 CA_BENCHCAP=1 AUTO_TRIM=1 AUTO_TRIM_SCOPE=cycle AUTO_RACE_Z=4.5 AUTO_PROVED_RW=cache AUTO_OVERBUILD=3 AUTO_OVERBUILD_LATE=4 TRIM_STAGEFIX=1 AUTO_RACE_KEEP=1 AUTO_PROVED_RW_CACHE=research/data/autorw/cache_v11.tsv AUTO_LATE_AFTER_SEARCH=1 AUTO_GUARD_E=0.90,1.10 AUTO_RACE_KAPPA=0.13 BDC_MEM_FASTFALL=2 AUTO_TRIM_PORTS=1 AUTO_CKPT=1 AUTO_SEARCH_KEEPDEPTH=1 AUTO_SEARCH_OVERBUILD=4 BDC_SHIFT_MASK=1 DRAW_MODEL=m50 CA_CELL_BAND=m36 AUTO_PNR_RETRY=1 BDC_STORE_LOOPTOKEN=2 BDC_MEM_TOKLINK=1 BDC_STORE_LOOPTOKEN_FIFO=3 BDC_MEM_2PORT=1 BDC_STORE_OPLINK=2 BDC_MEM_TOKLINK_DEPTH=2 CA_PAD_STALL_PS=10 SUITE_NRUNS_NONDEGEN=1 AUTO_SEED_TRIES=1 BDC_STORE_LOOPTOKEN_MC=1 BDC_TRIP_FUSE=1 BD_SKEW_GATE_LAPS_OFF=1 BDC_TRIP_SPLIT=3 X4_ALWAYS=1 TRIM_STAGEFIX=1
INPLACE=1
SDF=5da96555
FASM=00000000
BUILD=6ae9ecda73f3c282b8e336252617c98f21ef8eef
PIN=mlir:a4345f1e sizes:fde5b2c0 trims:- npnr:8eb763d9512916cd
