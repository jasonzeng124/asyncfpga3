#!/usr/bin/env bash
cd $(dirname $0)
until grep -q DONE unp.log && grep -q DONE pad.log; do sleep 20; done
for N in unp pad; do grep -q "sdf $(sed -n 's/.*want sdf \([0-9a-f]*\).*/\1/p' $N.log) " $N.log || { echo "$N: SDF MISMATCH, not run" >> ${N}_gls.log; continue; }
  (REGION=0 BAND_CELL_SPEC=CARRY4=0.365,SELMUX2_1=0.32,SLICE_FFX=0.2305,RAMB18E1_RAMB18E1=0.2305 ONE="meas band 0.2305 0.2305 1 0" ./one.sh $N) & sleep 30
  (REGION=0 BAND_CELL_SPEC=CARRY4=0.34,SELMUX2_1=0.30,SLICE_FFX=0.222,RAMB18E1_RAMB18E1=0.222 ONE="c0 band 0.222 0.222 1 0" ./one.sh $N) & sleep 30
done
wait; echo T196DONE >> unp_gls.log; echo T196DONE >> pad_gls.log
