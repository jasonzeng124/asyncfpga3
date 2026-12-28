#!/bin/bash
# rtl_rawphi.sh K MODE -- rtl_bench on the FE_PRED_RAWPHI=1 fixture (/tmp/bot/rp/fx_raw/K.mlir; MODE plain / flow / flow500),
# the FE_PRED_RAWPHI=neg one (MODE neg, flow knobs at 0 ps) or the K = 4 flow fixture (MODE k4_500), against the C, with the
# flow's own vectors and oracle (as research/tools/suite/suite_one.sh)
K=$1; M=$2; R=/tmp/bot/repo; O=/tmp/bot/rp/rtl; mkdir -p $O; cd $R
case $K in
  collatz) V=research/data/eventgraph/gate/col18.hex; OR="research/tools/fifteen/kernel_oracle.sh collatz";;
  collatz64) V=research/data/eventgraph/gate/c6419.hex; OR="research/tools/fifteen/kernel_oracle.sh collatz64";;
  ipow) V=research/data/eventgraph/gate/ipow17.hex; OR="research/tools/fifteen/kernel_oracle.sh ipow";;
  isprime) V=research/data/alltable/isp17.hex; OR="research/tools/fifteen/kernel_oracle.sh isprime";;
  gcd) V=research/data/suite/vec/gcd8.hex; OR="research/data/gcd_draws/gcd_oracle.sh";;
  *) V=kernels/$K/vec.hex; [ -f "$V" ] || V=research/data/suite/vec/$K.hex; OR="research/tools/suite/oracle.sh $K";; esac
MEM=""
if head -1 $V | grep -q '^// benchvec'; then   # a v2 vector file: the memory oracle and the arrays' read-back (as suite_one.sh)
  [ -s $O/exp_$K.exp ] || { ORACLE_RUNS=1 ORACLE_MEMOUT=$O/exp_$K.mem research/tools/suite/oracle_mem.sh $K $V > $O/exp_$K.tmp 2>/dev/null && mv $O/exp_$K.tmp $O/exp_$K.exp; }
  MEM=$O/exp_$K.mem
else
  [ -s $O/exp_$K.exp ] || { $OR < $V > $O/exp_$K.tmp 2>/dev/null && mv $O/exp_$K.tmp $O/exp_$K.exp; }
fi
FE="BDC_AUTO=1 BDC_AUTO_REWRITES=0 BDC_SHIFT_MASK=1 BDC_MEM_FASTFALL=2 BDC_STORE_LOOPTOKEN=2 BDC_STORE_LOOPTOKEN_FIFO=3 BDC_MEM_2PORT=1 BDC_STORE_OPLINK=2 BDC_MEM_TOKLINK=1 BDC_MEM_TOKLINK_DEPTH=2 RTL_OPTIN=1"
F=/tmp/bot/rp/fx_raw/$K.mlir
case $M in neg) e=$FE; ps=0; F=/tmp/bot/rp/fx_neg/$K.mlir;; plain) e="X=1"; ps=0;; flow) e=$FE; ps=0;; flow500) e=$FE; ps=500;; k4_500) e=$FE; ps=500; F=$R/cloud/fixtures/frontend/$K/comp/handshake_transformed.mlir;; esac
line=$(env $e RTL_MLIR=$F GATE_NRUNS=1 RTL_ROUTE_PS=$ps timeout 3600 research/tools/suite/rtl_bench.sh $K $V $O/exp_$K.exp $O/w_${K}_$M $MEM 2>$O/w_${K}_$M.err | tail -1)
echo "$K $M :: $line"
