#!/bin/bash
# one.sh FIXTURE: auto.py + emit.py (--no-top / --no-top --host-mem) in 4 trees; prints md5s or FAIL
f=$1; S=/tmp/bot/t270/so; R=/tmp/bot/t270/research; k=$(echo "$f" | tr '/' '_'); o=$S/out/$k; mkdir -p $o
export BDC_AUTO_REWRITES=0 BDC_MEM_FASTFALL=2 BDC_SHIFT_MASK=1 BDC_STORE_LOOPTOKEN=2 BDC_MEM_TOKLINK=1 BDC_STORE_LOOPTOKEN_FIFO=3 BDC_MEM_2PORT=1 BDC_STORE_OPLINK=2 BDC_MEM_TOKLINK_DEPTH=2 BDC_STORE_LOOPTOKEN_MC=1
line="$f"
for t in BASE ARM LAND HEAD; do
  ( cd $S/trees/$t/bdc && timeout 600 python3 auto.py $R/$f $o/$t.a.mlir ) > $o/$t.auto.log 2>&1 || { line="$line $t:AUTOFAIL"; continue; }
  for form in nt hm; do fl="--no-top"; [ $form = hm ] && fl="--no-top --host-mem"
    ( cd $S/trees/$t/bdc && BDC_AUTO=1 timeout 600 python3 emit.py $o/$t.a.mlir $fl -o $o/$t.$form.v ) > $o/$t.$form.log 2>&1
    if [ $? -eq 0 ]; then m=$(tail -n +2 $o/$t.$form.v | md5sum | cut -c1-8); else m=FAIL; fi
    r=$(grep -c 'no operand links\|refused' $o/$t.$form.log); s=$(grep -c 'store-only controller' $o/$t.$form.log)
    line="$line $t.$form:$m:so$s:ref$r"
  done
done
echo "$line"
