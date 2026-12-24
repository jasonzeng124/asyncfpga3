#!/bin/bash
# emitx8.sh OUTDIR -- the emitter on the x8 specs (research/data/unroll8/specs/K_s1.spec: MLIR + ENV), as emitscan38.sh.
WD=$SHARED/helpers/trace38; O=$1; mkdir -p $O; cd $WD/wt/cells
for SP in ../research/data/unroll8/specs/{varshift,quadrec,countloop,fold64}_s1.spec ../research/data/unroll8/specs/{fold64,varshift}_s[234].spec; do
  [ -f $SP ] || continue; K=$(sed -n 's/^K=//p' $SP); [ -f $O/$K.v ] && continue
  M=$(sed -n 's/^MLIR=//p' $SP); XE=$(sed -n 's/^ENV=//p' $SP)
  env $XE BDC_AUTO=1 timeout 600 python3 ../bdc/auto.py ../$M $O/$K.auto.mlir > $O/$K.auto.err 2>&1 &&
  env $XE BDC_AUTO=1 timeout 600 python3 ../bdc/emit.py $O/$K.auto.mlir --no-top --host-mem -o $O/$K.v > /dev/null 2> $O/$K.err
  echo "$K $SP rc=$?" >> $O/rc.txt
done
