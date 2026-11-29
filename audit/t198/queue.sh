#!/usr/bin/env bash
cd $(dirname $0)
for K in collatz64 lfsrfind fold64 quadrec; do until grep -q DONE $K.log; do sleep 20; done; done
for K in collatz64 lfsrfind fold64 quadrec; do grep -q "sdf $(sed -n 's/.*want sdf \([0-9a-f]*\).*/\1/p' $K.log) " $K.log || { echo "$K SDF MISMATCH" >> ${K}_gls.log; continue; }
  (REGION=0 ONE="bandP0 band 0.21 0.288 1 0" ./one.sh $K) & sleep 20
  (REGION=0 BAND_CELL_SPEC=CARRY4=0.365,SELMUX2_1=0.32,SLICE_FFX=0.2305,RAMB18E1_RAMB18E1=0.2305 ONE="meas band 0.2305 0.2305 1 0" ./one.sh $K) & sleep 20
  (REGION=0 ONE="slowmax max" ./one.sh $K) & sleep 20
  [ $K = lfsrfind ] && wait
done
wait; echo T198DONE >> /tmp/bot/repo/audit/t198/queue.done
