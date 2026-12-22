#!/bin/bash
# emitscan38.sh OUTDIR -- the emitter on every headline kernel's SHIPPED seed-1 route (ours_v30.tsv's spec column: its
# form's MLIR and its ENV, BDC_AUTO=1 as build_bench.sh: bdc/auto.py then bdc/emit.py --no-top --host-mem), stderr kept:
# OUTDIR/K.v, K.err, K.form. (valslow's emitscan.sh on the shipped forms instead of the x2 fixtures.) No build, no route.
WD=$SHARED/helpers/trace38; O=$1; mkdir -p $O; cd $WD/wt/cells
awk -F'\t' 'NR>1 && $5==1 {print $4, $18, $19}' ../research/data/headline38/ours_v30.tsv | sort -u | while read K F SP; do
  M=$(sed -n 's/^MLIR=//p' ../$SP); XE=$(sed -n 's/^ENV=//p' ../$SP)
  [ -n "$M" ] && [ "$M" != - ] || M=build/frontend/$K/comp/handshake_transformed.mlir
  echo "$F $SP $M" > $O/$K.form
  env $XE BDC_AUTO=1 timeout 600 python3 ../bdc/auto.py ../$M $O/$K.auto.mlir > $O/$K.auto.err 2>&1 &&
  env $XE BDC_AUTO=1 timeout 600 python3 ../bdc/emit.py $O/$K.auto.mlir --no-top --host-mem -o $O/$K.v > /dev/null 2> $O/$K.err
  echo "$K $F rc=$?" >> $O/rc.txt
done
