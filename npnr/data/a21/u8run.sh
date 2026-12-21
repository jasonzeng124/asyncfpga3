#!/bin/bash
# dsp: reproduce research's DSP48E1 legaliser failure (FOR-NPNR 12-20 20:40): flow v30 (5582a3614d) x8 iterative_sqrt,
# seed $1, nextpnr $2 (tc dir), as u8b_v30.sh runs it; RUNS=runs/dsp/$3.
P=~/dev2/proj/afpga-npnr; R=$P/wt/v30; cd $R
. ~/.venvs/afpga/bin/activate; export XRAY_DB=$HOME/dev2/lib/xray/prjxray-db/zynq7 TC=$2
rm -rf build/frontend && mkdir -p build && cp -r cloud/fixtures/frontend build/frontend
cp research/data/unroll8/fixtures/iterative_sqrt.mlir build/frontend/iterative_sqrt/comp/handshake_transformed.mlir
rm -rf research/data/eventgraph/graphs/su_* research/data/eventgraph/graphs/u4_* research/data/eventgraph/graphs/p8_* research/data/eventgraph/graphs/u8_*
unset NEXTPNR_ASYNC_GRAPH
export CA_JOBS=2 DRAW_JOBS=2 PNR_TIMEOUT=21600 BDC_AUTO_REWRITES=0 CA_BENCHCAP=1 AUTO_TRIM=1 AUTO_TRIM_SCOPE=cycle AUTO_RACE_Z=4.5 AUTO_PROVED_RW=cache AUTO_OVERBUILD=3 AUTO_OVERBUILD_LATE=4 TRIM_STAGEFIX=1 AUTO_RACE_KEEP=1 AUTO_PROVED_RW_CACHE=research/data/autorw/cache_v11.tsv AUTO_LATE_AFTER_SEARCH=1 AUTO_GUARD_E=0.90,1.10 AUTO_RACE_KAPPA=0.13 BDC_MEM_FASTFALL=2 AUTO_TRIM_PORTS=1 AUTO_CKPT=1 AUTO_SEARCH_KEEPDEPTH=1 AUTO_SEARCH_OVERBUILD=4 BDC_SHIFT_MASK=1 DRAW_MODEL=m50 SUITE_CORNERS="slowmax meas" CA_CELL_BAND=m36 AUTO_PNR_RETRY=1 BDC_STORE_LOOPTOKEN=2 BDC_MEM_TOKLINK=1 BDC_STORE_LOOPTOKEN_FIFO=3 BDC_MEM_2PORT=1 BDC_STORE_OPLINK=2 BDC_MEM_TOKLINK_DEPTH=2 CA_PAD_STALL_PS=10 SUITE_NRUNS_NONDEGEN=1 AUTO_SEED_TRIES=1
export BDC_STORE_LOOPTOKEN_MC=1 RUNS=$P/runs/dsp/$3
echo "start $(date -u)"
SUITE_TAG=u8 nice -n 10 research/tools/suite/suite_one.sh iterative_sqrt $1 4 4
echo "DONE $(date -u)"
