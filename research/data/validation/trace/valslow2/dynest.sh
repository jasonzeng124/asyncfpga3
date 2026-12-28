#!/bin/bash
# dynest.sh -- dynamatic_est.py on the four kernels, the form Dynamatic's table row uses (x2 fixture: validation
# frontend; u4: frontend_u4), vectors = kernels/<K>/vec.hex -> $WD/dyn/<K>_<form>.est.txt
WD=$SHARED/helpers/valslow2; cd $WD/wt; FX=research/data/validation/fixtures
export TMPDIR=/tmp/bot/tmp/valslow2
for kf in "usqrt u4" "usqrt x2" "crcu8 x2" "crcu8 u4" "crc32buf x2"; do
  set -- $kf; d=$FX/frontend; [ $2 = u4 ] && d=$FX/frontend_u4
  timeout 3000 python3 research/tools/suite/dynamatic_est.py --fixtures $d $1 kernels/$1/vec.hex > $WD/dyn/$1_$2.est.txt 2>&1
done
echo done > $WD/dyn/DONE
