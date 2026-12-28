# varshift seed 1, shipped route u8_varshift_1_1 (farm results local/t4): rule CLEAN, PASS 4/4 draws, bits EQUIVALENT, ffmux-clean; P=42900; rw=none(memo@unroll8) [MLIR set by hand to the x8 fixture: mk_board_specs.py gives "-" for rw=none; spec made 2026-12-18 from research/data/unroll8/local/t4 by mkspec.sh]
# FASM (2026-12-22, helper u8board): the trimmed fasm md5 that research/data/unroll8/edge_local/varshift_s1's own board_rebuild.sh printed at this spec's sdf (BQ_FASM_REPORT=1, nextpnr 8eb763d9512916cd); its measured-band GLS ship run judged the same md5
K=varshift
SEED=1
SIZES=research/data/unroll8/specs/varshift_s1_start.vh
TRIMS=-
MLIR=research/data/unroll8/fixtures/varshift.mlir
ENV=CA_JOBS=2 DRAW_JOBS=2 PNR_TIMEOUT=21600 BDC_AUTO_REWRITES=0 CA_BENCHCAP=1 AUTO_TRIM=1 AUTO_TRIM_SCOPE=cycle AUTO_RACE_Z=4.5 AUTO_PROVED_RW=cache AUTO_OVERBUILD=3 AUTO_OVERBUILD_LATE=4 TRIM_STAGEFIX=1 AUTO_RACE_KEEP=1 AUTO_PROVED_RW_CACHE=research/data/autorw/cache_v11.tsv AUTO_LATE_AFTER_SEARCH=1 AUTO_GUARD_E=0.90,1.10 AUTO_RACE_KAPPA=0.13 BDC_MEM_FASTFALL=2 AUTO_TRIM_PORTS=1 AUTO_CKPT=1 AUTO_SEARCH_KEEPDEPTH=1 AUTO_SEARCH_OVERBUILD=4 BDC_SHIFT_MASK=1 DRAW_MODEL=m50 CA_CELL_BAND=m36 AUTO_PNR_RETRY=1 BDC_STORE_LOOPTOKEN=2 BDC_MEM_TOKLINK=1 BDC_STORE_LOOPTOKEN_FIFO=3 BDC_MEM_2PORT=1 BDC_STORE_OPLINK=2 BDC_MEM_TOKLINK_DEPTH=2 CA_PAD_STALL_PS=10 SUITE_NRUNS_NONDEGEN=1 AUTO_SEED_TRIES=1 BDC_STORE_LOOPTOKEN_MC=1 BDC_FORK_OUT_LINK=n208__0,n209,n210__5,n245__0,n268,n269,n271__0,n272,n40__0,n43,n63__0 TRIM_STAGEFIX=1
INPLACE=1
SDF=e8d7fa2a
FASM=57a96819
