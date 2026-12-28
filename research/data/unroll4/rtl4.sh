#!/bin/bash
# rtl4.sh K MODE -- rtl_bench on K's x4 fixture (/tmp/bot/u4/fx/K.mlir; MODE plain / flow / flow500) or on the flow's x2
# fixture (MODE x2_500), against the C, with the flow's own vectors and oracle (as research/tools/suite/suite_one.sh)
K=$1; M=$2; R=/tmp/bot/repo; O=/tmp/bot/u4/rtl; mkdir -p $O; cd $R
case $K in xorshift) V=research/data/eventgraph/gate/xor19.hex; OR="research/tools/fifteen/kernel_oracle.sh xorshift";;
  *) V=kernels/$K/vec.hex; [ -f "$V" ] || V=research/data/suite/vec/$K.hex; OR="research/tools/suite/oracle.sh $K";; esac
[ -s $O/exp_$K.exp ] || { $OR < $V > $O/exp_$K.tmp 2>/dev/null && mv $O/exp_$K.tmp $O/exp_$K.exp; }
FE="BDC_AUTO=1 BDC_AUTO_REWRITES=0 BDC_SHIFT_MASK=1 BDC_MEM_FASTFALL=2 BDC_STORE_LOOPTOKEN=2 BDC_STORE_LOOPTOKEN_FIFO=3 BDC_MEM_2PORT=1 BDC_STORE_OPLINK=2 BDC_MEM_TOKLINK=1 BDC_MEM_TOKLINK_DEPTH=2 RTL_OPTIN=1"
F=/tmp/bot/u4/fx/$K.mlir
case $M in plain) e="X=1"; ps=0;; flow) e=$FE; ps=0;; flow500) e=$FE; ps=500;; x2_500) e=$FE; ps=500; F=$R/cloud/fixtures/frontend/$K/comp/handshake_transformed.mlir;; esac
line=$(env $e RTL_MLIR=$F GATE_NRUNS=1 RTL_ROUTE_PS=$ps timeout 3600 research/tools/suite/rtl_bench.sh $K $V $O/exp_$K.exp $O/w_${K}_$M 2>$O/w_${K}_$M.err | tail -1)
echo "$K $M :: $line"
