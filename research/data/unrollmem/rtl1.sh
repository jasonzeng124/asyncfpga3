#!/bin/bash
# rtl1.sh K MODE -- rtl_bench on the census's unrolled fixture of K (/tmp/bot/unr/fx/K), against the C, 1 run per call
K=$1; M=$2; R=/tmp/bot/repo; O=/tmp/bot/unr/rtl; cd $R
V=research/data/suite/vec; f=$V/$K.hex; [ -f kernels/$K/vec.hex ] && f=kernels/$K/vec.hex; [ -f $V/${K}_rtl.hex ] && f=$V/${K}_rtl.hex
[ -f $O/exp_$K.exp ] || ORACLE_RUNS=1 ORACLE_MEMOUT=$O/exp_$K.mem research/tools/suite/oracle_mem.sh $K $f > $O/exp_$K.exp 2>/dev/null
mem=$O/exp_$K.mem; [ -s $mem ] || mem=""
FE="BDC_AUTO=1 BDC_AUTO_REWRITES=0 BDC_SHIFT_MASK=1 BDC_MEM_FASTFALL=2 BDC_STORE_LOOPTOKEN=2 BDC_STORE_LOOPTOKEN_FIFO=3 BDC_MEM_2PORT=1 BDC_STORE_OPLINK=2 BDC_MEM_TOKLINK=1 BDC_MEM_TOKLINK_DEPTH=2 RTL_OPTIN=1"
case $M in plain) e="X=1"; ps=0;; flow) e=$FE; ps=0;; flow500) e=$FE; ps=500;; negflow) e="$FE BDC_TREE_NEG=nochain"; ps=0;; bank) e="$FE BDC_MEM_BANK=1"; ps=0;; bank500) e="$FE BDC_MEM_BANK=1"; ps=500;; bankneg) e="$FE BDC_MEM_BANK=1 BDC_MEM_BANK_NEG=keepbit"; ps=0;; esac
line=$(env $e RTL_MLIR=/tmp/bot/unr/fx/$K/handshake_transformed.mlir GATE_NRUNS=1 RTL_ROUTE_PS=$ps timeout 3600 research/tools/suite/rtl_bench.sh $K $f $O/exp_$K.exp $O/w_${K}_$M $mem 2>$O/w_${K}_$M.err | tail -1)
o=$(cat $O/w_${K}_$M/*.log 2>/dev/null | grep -c 'FAIL bdc tree chain\|FAIL bdc_memport'); c=$(cat $O/w_${K}_$M/*.log 2>/dev/null | grep -ci collision)
echo "$K $M order/excl-fail=$o collision=$c :: $line"
