#!/bin/bash
# dynest38.sh -- dynamatic_est.py -v (Dynamatic's cycle model: per-block / per-iteration cycles) on the five kernels, in
# the form of Dynamatic's form-matched v30 row (x4: cloud/fixtures/frontend_u4; collatz64 p8: cloud/fixtures/frontend_p8),
# searched BEFORE build/frontend (dynest_first.py, trace37's), vectors = the bench's (suite_one.sh's case block:
# kernels/K/vec.hex; collatz64 research/data/eventgraph/gate/c6419.hex) -> $WD/dyn/K_FORM.est.txt
WD=$SHARED/helpers/trace38; cd $WD/wt; export TMPDIR=/tmp/bot/tmp/trace38
for kf in "varshift u4" "quadrec u4" "fold64 u4" "countloop u4" "collatz64 p8"; do
  set -- $kf; d=cloud/fixtures/frontend_$2
  V=kernels/$1/vec.hex; [ $1 = collatz64 ] && V=research/data/eventgraph/gate/c6419.hex
  timeout 3000 python3 $WD/keep/dynest_first.py $d $1 $V -v --work $WD/dyn/work_$1_$2 > $WD/dyn/$1_$2.est.txt 2>&1
  echo "$(date -u +%FT%TZ) $1 $2 rc=$?" >> $WD/dyn/log.txt
done
echo done > $WD/dyn/DONE
