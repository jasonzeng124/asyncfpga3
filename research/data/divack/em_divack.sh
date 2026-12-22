#!/bin/bash
# em_divack.sh FIXTURE_MLIR TAG -- emit one fixture with tree A (today's bdc) and tree B (bdc with divack.patch) under
# the flow's bdc environment (the env line of research/data/ffmem's em1.sh = ffm_ab.sh's BDC_* exports); print
# TAG md5A md5B uhold-LUT6_2-count-B status.  Line 1 of kernel.v (the source path) is ignored.
# Env: EM_A, EM_B = the two repo trees; EM_OUT = output dir.
FX=$1; T=$2; O=$EM_OUT/$T; rm -rf $O; mkdir -p $O/a $O/b
export BDC_AUTO_REWRITES=0 BDC_MEM_FASTFALL=2 BDC_SHIFT_MASK=1 BDC_STORE_LOOPTOKEN=2 BDC_MEM_TOKLINK=1 BDC_STORE_LOOPTOKEN_FIFO=3 BDC_MEM_2PORT=1 BDC_STORE_OPLINK=2 BDC_MEM_TOKLINK_DEPTH=2 BDC_STORE_LOOPTOKEN_MC=1
unset BDC_LINK_FASTFALL NEXTPNR_ASYNC_GRAPH
for s in a:$EM_A b:$EM_B; do d=${s%%:*}; R=${s#*:}
  ( cd $O/$d && timeout 900 python3 $R/bdc/auto.py "$FX" $O/$d/auto.mlir > $O/$d/log 2>&1 && BDC_AUTO=1 timeout 900 python3 $R/bdc/emit.py $O/$d/auto.mlir --no-top -o $O/$d/kernel.v >> $O/$d/log 2>&1 ) || echo FAIL > $O/$d/fail; done
ma=$(tail -n +2 $O/a/kernel.v 2>/dev/null | md5sum | cut -c1-8); mb=$(tail -n +2 $O/b/kernel.v 2>/dev/null | md5sum | cut -c1-8)
nd=$(grep -c 'LUT6_2 #(.INIT(64.hCCCC_CCCC_EEEE_EEEE)) uhold' $O/b/kernel.v 2>/dev/null)
na=$(grep -cE "^module bdc_(divsi|divui|remsi|remui)_" $O/a/kernel.v 2>/dev/null)
st=SAME; [ "$ma" != "$mb" ] && st=CHANGED; [ -f $O/a/fail ] && st="A-FAIL:$(grep -E 'Error' $O/a/log | tail -1 | cut -c1-80)"; [ -f $O/b/fail ] && st="$st B-FAIL:$(grep -E 'Error' $O/b/log | tail -1 | cut -c1-80)"
echo "$T $ma $mb divmods_A:$na uholdLUT62_B:$nd $st"
