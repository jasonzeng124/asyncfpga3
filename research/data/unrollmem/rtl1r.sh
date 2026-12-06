#!/bin/bash
# rtl1r.sh K -- the ROLLED control of rtl1.sh K flow500: the flow's own fixture (cloud/fixtures/frontend/K), same vectors,
# same knobs, 500 ps per arc, 1 run per call; the latmin difference against the unrolled run is the predictor (same fills)
K=$1; R=/tmp/bot/repo; O=/tmp/bot/unr/rtl; cd $R
V=research/data/suite/vec; f=$V/$K.hex; [ -f kernels/$K/vec.hex ] && f=kernels/$K/vec.hex; [ -f $V/${K}_rtl.hex ] && f=$V/${K}_rtl.hex
mem=$O/exp_$K.mem; [ -s $mem ] || mem=""
FE="BDC_AUTO=1 BDC_AUTO_REWRITES=0 BDC_SHIFT_MASK=1 BDC_MEM_FASTFALL=2 BDC_STORE_LOOPTOKEN=2 BDC_STORE_LOOPTOKEN_FIFO=3 BDC_MEM_2PORT=1 BDC_STORE_OPLINK=2 BDC_MEM_TOKLINK=1 BDC_MEM_TOKLINK_DEPTH=2 RTL_OPTIN=1"
line=$(env $FE RTL_MLIR=$R/cloud/fixtures/frontend/$K/comp/handshake_transformed.mlir GATE_NRUNS=1 RTL_ROUTE_PS=500 timeout 3600 research/tools/suite/rtl_bench.sh $K $f $O/exp_$K.exp $O/w_${K}_rolled500 $mem 2>$O/w_${K}_rolled500.err | tail -1)
echo "$K rolled500 :: $line"
