#!/bin/bash
# em3.sh FIXTURE_MLIR TAG -- memtree's em.sh with base = /tmp/bot/repo (HEAD) and b = /tmp/bot/runs/m3land (HEAD + mt3.patch)
FX=$1; T=$2; O=/tmp/bot/runs/m3land_em/$T; mkdir -p $O/a $O/b; rm -f $O/a/fail $O/b/fail
export BDC_AUTO_REWRITES=0 BDC_MEM_FASTFALL=2 BDC_SHIFT_MASK=1 BDC_STORE_LOOPTOKEN=2 BDC_MEM_TOKLINK=1 BDC_STORE_LOOPTOKEN_FIFO=3 BDC_MEM_2PORT=1 BDC_STORE_OPLINK=2 BDC_MEM_TOKLINK_DEPTH=2 BDC_STORE_LOOPTOKEN_MC=1
for s in a:/tmp/bot/repo b:/tmp/bot/runs/m3land; do d=${s%%:*}; R=${s#*:}
  ( python3 $R/bdc/auto.py "$FX" $O/$d/auto.mlir > $O/$d/log 2>&1 && BDC_AUTO=1 python3 $R/bdc/emit.py $O/$d/auto.mlir --no-top -o $O/$d/kernel.v >> $O/$d/log 2>&1 ) || echo FAIL > $O/$d/fail; done
ma=$(tail -n +2 $O/a/kernel.v 2>/dev/null | md5sum | cut -c1-8); mb=$(tail -n +2 $O/b/kernel.v 2>/dev/null | md5sum | cut -c1-8)
st=SAME; [ "$ma" != "$mb" ] && st=CHANGED; [ -f $O/a/fail ] && st="A-FAIL"; [ -f $O/b/fail ] && st="$st B-FAIL"
tl=$(grep -c 'toklink' $O/b/kernel.v 2>/dev/null); tla=$(grep -c 'toklink' $O/a/kernel.v 2>/dev/null)
echo "$T $ma $mb toklink:$tla->$tl $st"
