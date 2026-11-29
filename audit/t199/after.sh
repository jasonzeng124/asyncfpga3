#!/usr/bin/env bash
cd $(dirname $0)
until grep -q DONE i49.log && [ -f ../t198/queue.done ]; do sleep 30; done
grep -q 'sdf 2a5c5247 ' i49.log && grep -q 'fasm 90341a4b ' i49.log || { echo "i49 build does not match the spec" >> i49_gls.log; exit 1; }
HSUF=_bandP0 REGION=0 ONE="bandP0 band 0.21 0.288 1 0" ./one.sh i49 & sleep 20
HSUF=_meas REGION=0 BAND_CELL_SPEC=CARRY4=0.365,SELMUX2_1=0.32,SLICE_FFX=0.2305,RAMB18E1_RAMB18E1=0.2305 ONE="meas band 0.2305 0.2305 1 0" ./one.sh i49 & sleep 20
HSUF=_slowmax REGION=0 ONE="slowmax max" ./one.sh i49 & sleep 20
HSUF=_fastmin ONE="fastmin min" ./one.sh i49 & sleep 20
HSUF=_worst ONE="worst band" ./one.sh i49 &
wait; echo T199DONE >> i49_gls.log
