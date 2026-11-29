#!/usr/bin/env bash
# T189: when both builds are DONE, run the three corners of the corner question on each route (2 at a time).
cd $(dirname $0)
until grep -q DONE i42.log && grep -q DONE i39.log; do sleep 30; done
for c in "bandP0 band 0.21 0.288 1 0|" "meas band 0.2305 0.2305 1 0|CARRY4=0.365,SELMUX2_1=0.32,SLICE_FFX=0.2305,RAMB18E1_RAMB18E1=0.2305" "slowmax max|"; do
  ONE=${c%%|*}; SPEC=${c#*|}; TG=${ONE%% *}
  for N in i42 i39; do
    if [ -n "$SPEC" ]; then HSUF=_$TG REGION=0 BAND_CELL_SPEC=$SPEC ONE="$ONE" ./one.sh $N &
    else HSUF=_$TG REGION=0 ONE="$ONE" ./one.sh $N & fi
    sleep 30
  done
  wait
done
echo T189DONE >> i42_gls.log; echo T189DONE >> i39_gls.log
