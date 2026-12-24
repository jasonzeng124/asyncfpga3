#!/bin/bash
# one.sh FIXTURE -- auto.py then emit.py (old tree / new tree) x (--no-top / --no-top --host-mem); prints SAME / DIFF / both-fail
f=$1; E=/tmp/bot/tmp/a111em; R=/tmp/bot/repo; k=$(echo "$f" | tr '/' '_'); o=$E/out/$k; mkdir -p $o
for v in BDC_AUTO_REWRITES=0 BDC_MEM_FASTFALL=2 BDC_SHIFT_MASK=1 BDC_STORE_LOOPTOKEN=2 BDC_MEM_TOKLINK=1 BDC_STORE_LOOPTOKEN_FIFO=3 BDC_MEM_2PORT=1 BDC_STORE_OPLINK=2 BDC_MEM_TOKLINK_DEPTH=2 BDC_STORE_LOOPTOKEN_MC=1; do export $v; done
( cd $R/bdc && python3 auto.py $R/$f $o/a.mlir ) > $o/auto.log 2>&1 || { echo "AUTO-FAIL $f"; exit 0; }
res=""
for form in nt hm; do fl="--no-top"; [ $form = hm ] && fl="--no-top --host-mem"
  ( cd $E/old/bdc && BDC_AUTO=1 python3 emit.py $o/a.mlir $fl -o $o/old_$form.v ) > $o/old_$form.log 2>&1; ro=$?
  ( cd $R/bdc && BDC_AUTO=1 python3 emit.py $o/a.mlir $fl -o $o/new_$form.v ) > $o/new_$form.log 2>&1; rn=$?
  if [ $ro -ne 0 ] && [ $rn -ne 0 ]; then res="$res $form:both-refuse"
  elif [ $ro -ne $rn ]; then res="$res $form:RC-DIFF($ro/$rn)"
  elif cmp -s $o/old_$form.v $o/new_$form.v && diff -q <(grep -v "^emit: store-only" $o/old_$form.log) <(grep -v "^emit: store-only" $o/new_$form.log) >/dev/null; then res="$res $form:SAME"
  else res="$res $form:DIFF"; fi
done
echo "$res :: $f :: so_lines old $(cat $o/old_*.log | grep -c 'store-only controller') new $(cat $o/new_*.log | grep -c 'store-only controller')"
