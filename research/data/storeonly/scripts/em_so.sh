#!/bin/bash
# em_so.sh FIXTURE_MLIR TAG -- emission of one fixture by base (A = $SO_BASE, HEAD) and patched (B = $SO_PATCHED, HEAD +
# storeonly.patch), flow v30's bdc ENV (as memtree's em3.sh) + BDC_AUTO=1, --no-top --host-mem (build_bench.sh's form);
# line 1 of kernel.v (the generator's path) ignored. Prints: TAG md5A md5B so-links:<B's store-only line> SAME|CHANGED
FX=$1; T=$2; O=${SO_EMOUT:-/tmp/bot/tmp/storeonly/em}/$T; mkdir -p $O/a $O/b; rm -f $O/a/fail $O/b/fail
export BDC_AUTO_REWRITES=0 BDC_MEM_FASTFALL=2 BDC_SHIFT_MASK=1 BDC_STORE_LOOPTOKEN=2 BDC_MEM_TOKLINK=1 BDC_STORE_LOOPTOKEN_FIFO=3 BDC_MEM_2PORT=1 BDC_STORE_OPLINK=2 BDC_MEM_TOKLINK_DEPTH=2 BDC_STORE_LOOPTOKEN_MC=1
for s in a:$SO_BASE b:$SO_PATCHED; do d=${s%%:*}; R=${s#*:}
  ( python3 $R/bdc/auto.py "$FX" $O/$d/auto.mlir > $O/$d/log 2>&1 && BDC_AUTO=1 python3 $R/bdc/emit.py $O/$d/auto.mlir --no-top --host-mem -o $O/$d/kernel.v >> $O/$d/log 2>&1 ) || echo FAIL > $O/$d/fail; done
ma=$(tail -n +2 $O/a/kernel.v 2>/dev/null | md5sum | cut -c1-8); mb=$(tail -n +2 $O/b/kernel.v 2>/dev/null | md5sum | cut -c1-8)
st=SAME; [ "$ma" != "$mb" ] && st=CHANGED; [ -f $O/a/fail ] && st="A-FAIL"; [ -f $O/b/fail ] && st="$st B-FAIL"
so=$(grep -h 'emit: store-only controller' $O/b/log 2>/dev/null | sed 's/.*stage(s) on //' | tr -d ' ' | paste -sd';'); so=${so:--}
slt=$(grep -h 'BDC_STORE_LOOPTOKEN: .*complete into a loop-carried token' $O/a/log 2>/dev/null | grep -v 'in-place' | sed -E "s/.*: ([^:]+): stores (\[[^]]*\]).*/\1=\2/" | tr -d " '" | paste -sd';'); slt=${slt:--}
echo "$T $ma $mb so:$so slt_storeonly:$slt $st"
