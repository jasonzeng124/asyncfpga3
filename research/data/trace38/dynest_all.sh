#!/bin/bash
# dynest_all.sh -- dynest38.sh on every headline kernel's shipped seed-1 form (scan/K.form: x4 -> cloud/fixtures/frontend_u4,
# p8 -> frontend_p8, x2 -> build/frontend), vectors as suite_one.sh's case block -> $WD/dynall/K.est.txt
WD=$SHARED/helpers/trace38; cd $WD/wt; export TMPDIR=/tmp/bot/tmp/trace38; mkdir -p $WD/dynall
for f in $WD/scan/*.form; do
  K=$(basename $f .form); F=$(cut -d' ' -f1 $f)
  case $F in x4) d=cloud/fixtures/frontend_u4;; p8) d=cloud/fixtures/frontend_p8;; *) d=build/frontend;; esac
  case $K in xorshift) V=research/data/eventgraph/gate/xor19.hex;; collatz) V=research/data/eventgraph/gate/col18.hex;;
    collatz64) V=research/data/eventgraph/gate/c6419.hex;; ipow) V=research/data/eventgraph/gate/ipow17.hex;;
    *) V=kernels/$K/vec.hex; [ -f $V ] || V=research/data/suite/vec/$K.hex;; esac
  [ -s $WD/dynall/$K.est.txt ] && continue
  timeout 900 python3 $WD/keep/dynest_first.py $d $K $V -v --work $WD/dynall/work_$K > $WD/dynall/$K.est.txt 2>&1
  echo "$(date -u +%FT%TZ) $K $F $d $V rc=$?" >> $WD/dynall/log.txt
done
echo done > $WD/dynall/DONE
