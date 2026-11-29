#!/usr/bin/env bash
# T189: item 43 (xorshift v10 s1) same-vector GLS at the P convention, meas and SLOW_MAX, one at a time, once its build
# is DONE and the T187 batch has freed its cores.
cd $(dirname $0)
until grep -q DONE i43.log && grep -q BATCHDONE /tmp/bot/t187_all.out; do sleep 30; done
export KK=xorshift VV=xor19.hex OO=oracle_xorshift.py
HSUF=_bandP0 REGION=0 ONE="bandP0 band 0.21 0.288 1 0" ./one_k.sh i43
HSUF=_meas REGION=0 BAND_CELL_SPEC=CARRY4=0.365,SELMUX2_1=0.32,SLICE_FFX=0.2305,RAMB18E1_RAMB18E1=0.2305 ONE="meas band 0.2305 0.2305 1 0" ./one_k.sh i43
HSUF=_slowmax REGION=0 ONE="slowmax max" ./one_k.sh i43
echo T189DONE >> i43_gls.log
