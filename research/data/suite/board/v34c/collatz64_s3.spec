# collatz64 s3 p8: flow v34.1c route (farm results v34c2_m/2) it 0, row 200; rule code f21ecea3e632, flow_code=c8694ee0c33b, nextpnr 9bddef0ae9102339; emits p8:30f390a3; ship source spec (mk_v34_specs.py, BOARD-QUEUE item 80)
# shipped bits (attach_bits.py): research/data/boardtool/bits/item80/collatz64_s3.bit.xz from results/ship_v34c/14 (ship.txt: tree df5d5f93bc, nextpnr 9bddef0ae9102339, prjxray segbits d2da37c18c381f99; fasm = the spec's)
K=collatz64
SEED=3
SIZES=research/data/suite/board/v34c/src/collatz64_s3_start.vh
TRIMS=research/data/suite/board/v34c/src/collatz64_s3_trims.txt
MLIR=cloud/fixtures/frontend_p8/collatz64/comp/handshake_transformed.mlir
ENV=CA_JOBS=2 DRAW_JOBS=2 PNR_TIMEOUT=21600 BDC_AUTO_REWRITES=0 CA_BENCHCAP=1 AUTO_TRIM=1 AUTO_TRIM_SCOPE=cycle AUTO_RACE_Z=4.5 AUTO_PROVED_RW=cache AUTO_OVERBUILD=3 AUTO_OVERBUILD_LATE=4 TRIM_STAGEFIX=1 AUTO_RACE_KEEP=1 AUTO_PROVED_RW_CACHE=research/data/autorw/cache_v11.tsv AUTO_LATE_AFTER_SEARCH=1 AUTO_RACE_KAPPA=0.13 BDC_MEM_FASTFALL=2 AUTO_TRIM_PORTS=1 AUTO_CKPT=1 AUTO_SEARCH_KEEPDEPTH=1 AUTO_SEARCH_OVERBUILD=4 BDC_SHIFT_MASK=1 DRAW_MODEL=m50 CA_CELL_BAND=m36 AUTO_PNR_RETRY=1 BDC_STORE_LOOPTOKEN=2 BDC_MEM_TOKLINK=1 BDC_STORE_LOOPTOKEN_FIFO=3 BDC_MEM_2PORT=1 BDC_STORE_OPLINK=2 BDC_MEM_TOKLINK_DEPTH=2 CA_PAD_STALL_PS=10 SUITE_NRUNS_NONDEGEN=1 AUTO_SEED_TRIES=1 BDC_STORE_LOOPTOKEN_MC=1
INPLACE=1
SDF=2a52485d
FASM=49b4e444
BUILD=31767cc1c38079340292d986ee59cdf857d3fc4b
PIN=mlir:4737e089 sizes:8ffb9054 trims:d9bd53ea
BIT=research/data/boardtool/bits/item80/collatz64_s3.bit.xz
BITCFG=d2c6cc965da93efb4d77903f49587e01
NEXTPNR=9bddef0ae9102339
