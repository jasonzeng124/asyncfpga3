#!/bin/bash
# hsplit_rtl.sh K ARM(on|off): oracle + rtl_bench.sh of K's bench (flow v17 bdc env, BDC_AUTO=1), BDC_MEM_HOSTSPLIT per ARM
K=$1; A=$2; R=/tmp/bot/repo; W=/tmp/bot/runs/hsplit/rtl/${K}_$A; rm -rf $W; mkdir -p $W
cd $R
V=kernels/$K/vec.hex; [ -f "$V" ] || V=research/data/suite/vec/$K.hex
[ -f research/data/suite/vec/${K}_rtl.hex ] && V=research/data/suite/vec/${K}_rtl.hex
export RTL_OPTIN=1 BDC_MEM_FASTFALL=2 BDC_MEM_2PORT=1 BDC_SHIFT_MASK=1 BDC_STORE_LOOPTOKEN=2 BDC_MEM_TOKLINK=1 BDC_STORE_LOOPTOKEN_FIFO=3 BDC_STORE_OPLINK=2 BDC_MEM_TOKLINK_DEPTH=2 BDC_AUTO_REWRITES=0 BDC_AUTO=1
[ "$A" = on ] && export BDC_MEM_HOSTSPLIT=1
ORACLE_RUNS=2 ORACLE_MEMOUT=$W/memexp.txt research/tools/suite/oracle_mem.sh $K $V > $W/exp.txt 2> $W/oracle.err || { echo "$K $A NO-ORACLE $(head -1 $W/oracle.err)"; exit 0; }
r=$(timeout 3600 research/tools/suite/rtl_bench.sh $K $V $W/exp.txt $W/work $W/memexp.txt 2>&1 | tail -1)
echo "$K $A $(basename $V) $(grep -c uhreq $W/work/build/gen/${K}_kernel_bench.v 2>/dev/null) $r"
