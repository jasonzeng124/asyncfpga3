#!/bin/bash
# diff_all.sh OUT: every fixture under cloud/fixtures/frontend*/ through bdc/auto.py + emit.py (BDC_AUTO=1, the v30 memory
# knobs), BDC_SEL_INIT unset vs =1: identical? how many headers converted? (one line per fixture in OUT/diff.tsv)
OUT=$1; W=/tmp/bot/tmp/selfork/wt; mkdir -p $OUT; export TMPDIR=/tmp/bot/tmp/selfork/tmp
export BDC_AUTO=1 BDC_AUTO_REWRITES=0 BDC_MEM_FASTFALL=2 BDC_SHIFT_MASK=1 BDC_STORE_LOOPTOKEN=2 BDC_MEM_TOKLINK=1 \
  BDC_STORE_LOOPTOKEN_FIFO=3 BDC_MEM_2PORT=1 BDC_STORE_OPLINK=2 BDC_MEM_TOKLINK_DEPTH=2 BDC_STORE_LOOPTOKEN_MC=1 BDC_TRIP_FUSE=1
echo -e "fixture\tcompiles\ton_eq_off\tconverted\trefused\tjoins\tinit_links_in_text" > $OUT/diff.tsv
for f in $W/cloud/fixtures/frontend*/*/comp/handshake_transformed.mlir; do
  t=$(echo ${f#$W/cloud/fixtures/} | cut -d/ -f1,2 | tr / _); O=$OUT/$t; mkdir -p $O
  python3 $W/bdc/auto.py $f $O/auto.mlir > $O/auto.log 2>&1 || { echo -e "$t\tno(auto)\t-\t-\t-\t-\t-" >> $OUT/diff.tsv; continue; }
  python3 $W/bdc/emit.py $O/auto.mlir --no-top -o $O/off.v > $O/off.log 2>&1 || { echo -e "$t\tno($(grep -m1 -o 'Error: .\{0,60\}' $O/off.log))\t-\t-\t-\t-\t-" >> $OUT/diff.tsv; continue; }
  BDC_SEL_INIT=1 python3 $W/bdc/emit.py $O/auto.mlir --no-top -o $O/on.v > $O/on.log 2>&1 || { echo -e "$t\tyes\tONFAIL($(grep -m1 -o 'Error: .\{0,60\}' $O/on.log))\t-\t-\t-\t-" >> $OUT/diff.tsv; continue; }
  eq=no; cmp -s <(tail -n +2 $O/off.v) <(tail -n +2 $O/on.v) && eq=yes
  c=$(grep -c "BDC_SEL_INIT: .* -> ulink_" $O/on.log); r=$(grep "BDC_SEL_INIT: .* bb" $O/on.log | grep -v -- "-> ulink_" | grep -vc "not a loop header"); j=$(grep -c "not a loop header" $O/on.log)
  echo -e "$t\tyes\t$eq\t$c\t$r\t$j\t$(grep -c '^    bdc_pipe_init #' $O/on.v)" >> $OUT/diff.tsv
  rm -f $O/auto.mlir
done
echo DONE >> $OUT/diff.tsv
