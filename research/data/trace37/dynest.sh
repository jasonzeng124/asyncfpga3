#!/bin/bash
# dynest.sh -- dynamatic_est.py (Dynamatic's cycle model, verbose: per-block / per-iteration cycles) on the four kernels,
# in the form Dynamatic's form-matched v30 row uses (x2: cloud/fixtures/frontend; twoloops x4: cloud/fixtures/frontend_u4),
# vectors = the bench's (kernels/K/vec.hex, or research/data/suite/vec/K.hex for a Dynamatic test kernel) -> $WD/dyn/K_FORM.est.txt
WD=$SHARED/helpers/trace37; cd $WD/wt; export TMPDIR=/tmp/bot/tmp/trace37
for kf in "loop_path x2" "binary_search x2" "fill x2" "twoloops u4" "twoloops x2"; do
  set -- $kf; d=cloud/fixtures/frontend; [ $2 = u4 ] && d=cloud/fixtures/frontend_u4
  V=kernels/$1/vec.hex; [ -f $V ] || V=research/data/suite/vec/$1.hex
  timeout 3000 python3 research/tools/suite/dynamatic_est.py -v --fixtures $d --work $WD/dyn/work_$1_$2 $1 $V > $WD/dyn/$1_$2.est.txt 2>&1
done
echo done > $WD/dyn/DONE
