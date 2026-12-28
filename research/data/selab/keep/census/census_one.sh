#!/bin/bash
# census_one.sh FIXTURE -- one fixture through bdc/auto.py + emit.py under v32_emit's environment (research/data/v32/v32_code.sh:
# every BDC_* unset, then the flow's export-line BDC knobs, BDC_AUTO=1 on emit.py), three ways:
#   head = HEAD's bdc (git archive of the worktree's HEAD), off = patched bdc with BDC_SEL_INIT unset, on = BDC_SEL_INIT=1.
# Prints one TSV line: fixture compiles head_eq_off on_eq_off converted refused(loop headers) joins init_links md5_head md5_on
FX=$1; W=/tmp/bot/tmp/wt_selab; H=/tmp/bot/tmp/selab/head; OUT=/tmp/bot/tmp/selab/census
t=$(echo "$FX" | sed -e 's#^research/data/validation/fixtures/#val_#' -e 's#^cloud/fixtures/##' | cut -d/ -f1,2 | tr / _)
O=$OUT/$t; mkdir -p $O
for v in $(compgen -e | grep '^BDC_'); do unset "$v"; done
export BDC_AUTO_REWRITES=0 BDC_MEM_FASTFALL=2 BDC_SHIFT_MASK=1 BDC_STORE_LOOPTOKEN=2 BDC_MEM_TOKLINK=1 \
  BDC_STORE_LOOPTOKEN_FIFO=3 BDC_MEM_2PORT=1 BDC_STORE_OPLINK=2 BDC_MEM_TOKLINK_DEPTH=2 BDC_STORE_LOOPTOKEN_MC=1
( cd $H && python3 bdc/auto.py $W/$FX $O/auto_h.mlir > $O/auto_h.log 2>&1 && BDC_AUTO=1 python3 bdc/emit.py $O/auto_h.mlir --no-top -o $O/head.v > $O/head.log 2>&1 ) || : > $O/head.v
( cd $W && python3 bdc/auto.py $FX $O/auto.mlir > $O/auto.log 2>&1 ) || { echo -e "$t\tno(auto)\t-\t-\t-\t-\t-\t-\t-\t-"; exit 0; }
cmp -s $O/auto.mlir $O/auto_h.mlir || echo "auto.mlir differs head vs patched" > $O/AUTO_DIFF
( cd $W && BDC_AUTO=1 python3 bdc/emit.py $O/auto.mlir --no-top -o $O/off.v > $O/off.log 2>&1 ) || { echo -e "$t\tno($(grep -m1 -o 'Error: .\{0,60\}' $O/off.log | tr '\t' ' '))\t$( [ -s $O/head.v ] && echo HEAD-COMPILES || echo -)\t-\t-\t-\t-\t-\t-\t-"; exit 0; }
he=no; cmp -s <(tail -n +2 $O/head.v) <(tail -n +2 $O/off.v) && he=yes
( cd $W && BDC_AUTO=1 BDC_SEL_INIT=1 python3 bdc/emit.py $O/auto.mlir --no-top -o $O/on.v > $O/on.log 2>&1 ) || { echo -e "$t\tyes\t$he\tONFAIL($(grep -m1 -o 'Error: .\{0,80\}' $O/on.log | tr '\t' ' '))\t-\t-\t-\t-\t-\t-"; exit 0; }
eq=no; cmp -s <(tail -n +2 $O/off.v) <(tail -n +2 $O/on.v) && eq=yes
c=$(grep -c "BDC_SEL_INIT: .* -> ulink_" $O/on.log); r=$(grep "BDC_SEL_INIT: .* bb" $O/on.log | grep -v -- "-> ulink_" | grep -vc "not a loop header"); j=$(grep -c "not a loop header" $O/on.log)
echo -e "$t\tyes\t$he\t$eq\t$c\t$r\t$j\t$(grep -c '^    bdc_pipe_init #' $O/on.v)\t$(tail -n +2 $O/head.v | md5sum | cut -c1-8)\t$(tail -n +2 $O/on.v | md5sum | cut -c1-8)"
rm -f $O/auto.mlir $O/auto_h.mlir
