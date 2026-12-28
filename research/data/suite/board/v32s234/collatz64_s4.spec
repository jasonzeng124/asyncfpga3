# collatz64 seed 4, shipped route p8_collatz64_4_0 (local part pred8c128 task 12, /tmp/bot/lp/pred8c128/12; caps 128 in the task environment, added to ENV): rule CLEAN, PASS 4/4 draws, bits EQUIVALENT, ffmux-clean; P=42334; rw=none(memo@pred8)
# shipped bits (attach_bits.py): research/data/boardtool/bits/item79/collatz64_s4.bit.xz from results/ship_v32s234/5 (ship.txt: tree 9108505565, nextpnr 8eb763d9512916cd, prjxray segbits d2da37c18c381f99; fasm filled from the ship's rebuild)
K=collatz64
SEED=4
SIZES=research/data/pred8v29/specs/collatz64_s4_start.vh
TRIMS=research/data/pred8v29/specs/collatz64_s4_trims.txt
MLIR=cloud/fixtures/frontend_p8/collatz64/comp/handshake_transformed.mlir
ENV=CA_JOBS=2 DRAW_JOBS=2 PNR_TIMEOUT=21600 BDC_AUTO_REWRITES=0 CA_BENCHCAP=1 AUTO_TRIM=1 AUTO_TRIM_SCOPE=cycle AUTO_RACE_Z=4.5 AUTO_PROVED_RW=cache AUTO_OVERBUILD=3 AUTO_OVERBUILD_LATE=4 TRIM_STAGEFIX=1 AUTO_RACE_KEEP=1 AUTO_PROVED_RW_CACHE=research/data/autorw/cache_v11.tsv AUTO_LATE_AFTER_SEARCH=1 AUTO_GUARD_E=0.90,1.10 AUTO_RACE_KAPPA=0.13 BDC_MEM_FASTFALL=2 AUTO_TRIM_PORTS=1 AUTO_CKPT=1 AUTO_SEARCH_KEEPDEPTH=1 AUTO_SEARCH_OVERBUILD=4 BDC_SHIFT_MASK=1 DRAW_MODEL=m50 CA_CELL_BAND=m36 AUTO_PNR_RETRY=1 BDC_STORE_LOOPTOKEN=2 BDC_MEM_TOKLINK=1 BDC_STORE_LOOPTOKEN_FIFO=3 BDC_MEM_2PORT=1 BDC_STORE_OPLINK=2 BDC_MEM_TOKLINK_DEPTH=2 CA_PAD_STALL_PS=10 SUITE_NRUNS_NONDEGEN=1 AUTO_SEED_TRIES=1 BDC_STORE_LOOPTOKEN_MC=1 TRIM_STAGEFIX=1 BDC_MAX_FUSE_NODES=128 BDC_RING_FUSE_MAX=128
INPLACE=1
SDF=e3b21540
FASM=f85d2f5f
BIT=research/data/boardtool/bits/item79/collatz64_s4.bit.xz
BITCFG=dcbc10c145edd079715ca8d6fab64737
NEXTPNR=8eb763d9512916cd
BUILD=ad0d044d9356e85d565e47c1b337e2dadbe9b2ae
PIN=mlir:4737e089 sizes:8ffb9054 trims:f24d1c0d
