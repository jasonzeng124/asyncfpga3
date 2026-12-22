#!/bin/bash
# rtl_own.sh TAG KERNEL CHECKOUT MLIR VEC NRUNS PS [RTL_DEFS] -- zero-delay (or PS ps/arc) RTL of one fixture through the
# cells/ sim flow (research/tools/suite/rtl_bench.sh is used only as the simulator harness: emit, gen_bench, iverilog, vvp
# with +MEMDUMP=1); the verdict is MINE: the BENCHMEM lines of run.log against scripts/oracle_tm.py's arrays.
TAG=$1 K=$2 R=$3 MLIR=$4 VEC=$5 NR=$6 PS=$7 DEFS=${8:-}
W=/tmp/bot/t268/m3/rtl/$TAG; rm -rf $W; mkdir -p $W
A=/tmp/bot/repo/audit/t268/m3/scripts
python3 -I $A/oracle_tm.py $K $VEC $NR > $W/own_mem.txt
n=$(grep -c '^// call' $VEC); for i in $(seq $n); do echo void; done > $W/exp.txt
export BDC_AUTO=1 BDC_AUTO_REWRITES=0 BDC_SHIFT_MASK=1 BDC_MEM_FASTFALL=2 BDC_STORE_LOOPTOKEN=2 BDC_STORE_LOOPTOKEN_FIFO=3 BDC_MEM_2PORT=1 BDC_STORE_OPLINK=2 BDC_MEM_TOKLINK=1 BDC_MEM_TOKLINK_DEPTH=2 BDC_STORE_LOOPTOKEN_MC=1 RTL_OPTIN=1
t0=$(date +%s)
line=$(RTL_MLIR=$MLIR GATE_NRUNS=$NR RTL_ROUTE_PS=$PS RTL_DEFS="$DEFS" bash $R/research/tools/suite/rtl_bench.sh $K $VEC $W/exp.txt $W/w $W/own_mem.txt 2> $W/err.txt | tail -1)
python3 -I $A/benchmem_cmp.py $W/w/run.log $W/own_mem.txt > $W/mine.txt
echo "$TAG $K ps=$PS nruns=$NR toklink=$(grep -c toklink $W/w/build/gen/${K}_kernel_bench.v 2>/dev/null) $(( $(date +%s) - t0 ))s MINE: $(tail -1 $W/mine.txt) | harness: $line"
