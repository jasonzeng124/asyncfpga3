#!/bin/bash
# em_fof.sh FIXTURE_MLIR TAG -- emit one input with four bdc trees under flow v30's bdc environment (the BDC_* knobs of
# the export line of if_ab.sh / ffm_ab.sh; BDC_AUTO=1 on emit.py, as suite_one.sh's compile step), as v31prep's em31.sh:
#   h  = HEAD's bdc (f3c7be6ebc, flow v30 + M3)          f  = h + research/data/fofall/fofall.patch
#   m  = h + research/data/ffmem/ffm.patch               mf = m + fofall.patch
# plus two cross-checks on the same input:
#   f0 = tree f with BDC_FORK_OUT_FASTFALL=0 set (must equal h: a spec made before keeps its text by adding it)
#   hk = tree h with the old knob BDC_FORK_OUT_FASTFALL=1 set (equals f wherever the function has no memory port)
# Prints: TAG md5(h f m mf) folinks:N rfast(h->f, m->mf) STATUS(h->f) STATUS(m->mf) f0:SAME|DIFF hk:SAME|DIFF memport:N
# Line 1 of kernel.v (the source path) is ignored.
FX=$1; T=$2; E=${EM_ROOT:-/tmp/bot/tmp/fofall}; O=$E/em/$T; mkdir -p $O/h $O/f $O/m $O/mf $O/f0 $O/hk; rm -f $O/*/fail
export BDC_AUTO_REWRITES=0 BDC_MEM_FASTFALL=2 BDC_SHIFT_MASK=1 BDC_STORE_LOOPTOKEN=2 BDC_MEM_TOKLINK=1 BDC_STORE_LOOPTOKEN_FIFO=3 BDC_MEM_2PORT=1 BDC_STORE_OPLINK=2 BDC_MEM_TOKLINK_DEPTH=2 BDC_STORE_LOOPTOKEN_MC=1
unset BDC_LINK_FASTFALL NEXTPNR_ASYNC_GRAPH BDC_SELECT_PADS BDC_FORK_OUT_FASTFALL
run() { local d=$1 R=$E/trees/$2; shift 2
  ( env "$@" python3 $R/bdc/auto.py "$FX" $O/$d/auto.mlir > $O/$d/log 2>&1 && env "$@" BDC_AUTO=1 python3 $R/bdc/emit.py $O/$d/auto.mlir --no-top -o $O/$d/kernel.v >> $O/$d/log 2>&1 ) || echo FAIL > $O/$d/fail; }
run h rh X_=1; run f rf X_=1; run m rm X_=1; run mf rmf X_=1; run f0 rf BDC_FORK_OUT_FASTFALL=0; run hk rh BDC_FORK_OUT_FASTFALL=1
m() { [ -f $O/$1/fail ] && echo FAIL || tail -n +2 $O/$1/kernel.v | md5sum | cut -c1-8; }
cmpx() { if [ "$1" = FAIL ] && [ "$2" = FAIL ]; then echo BOTH-FAIL; elif [ "$1" = FAIL ]; then echo NEWLY-EMITS; elif [ "$2" = FAIL ]; then echo NEWLY-REFUSED; elif [ "$1" = "$2" ]; then echo SAME; else echo CHANGED; fi; }
fl() { grep -c '^ *bd_link #(.*) ulink_.*_folink (' $O/$1/kernel.v 2>/dev/null; }
flr() { grep '^ *bd_link #(.*) ulink_.*_folink (' $O/$1/kernel.v 2>/dev/null | grep -c 'RFAST(1)'; }
rf() { grep -c 'RFAST(1)\|FASTFALL(1)' $O/$1/kernel.v 2>/dev/null; }
mh=$(m h); mf=$(m f); mm=$(m m); mmf=$(m mf); m0=$(m f0); mk=$(m hk)
mem=$(grep -c '^ *bd_mem' $O/h/kernel.v 2>/dev/null)
echo "$T $mh $mf $mm $mmf folinks:$(fl h)/$(fl m) folinkRFAST:h$(flr h)->f$(flr f),m$(flr m)->mf$(flr mf) rfast:h$(rf h)->f$(rf f),m$(rf m)->mf$(rf mf) HEAD:$(cmpx $mh $mf) FFM:$(cmpx $mm $mmf) f0:$([ "$m0" = "$mh" ] && echo SAME || echo DIFF) hk:$([ "$mk" = "$mf" ] && echo SAME || echo DIFF) memport:${mem:-0}"
