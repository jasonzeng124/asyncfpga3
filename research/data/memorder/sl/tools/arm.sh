#!/bin/bash
# arm.sh K ARM MODE -- memtb (RTL against the C) of a force-mc fixture (research/data/memorder/sl/fixtures) in the flow's
# EXACT emit form (bdc/auto.py, then BDC_AUTO=1 + flow v24 / v25's BDC_ switches, as suite_one.sh), ARM = X (the default
# build: the store's completion forked to the load's token) or NEG (BDC_MEM_SL_NEG=1: two plain stations, the negative
# control), or P (plain emit: bdc/emit.py with no switch). MODE = plain | slow (--ram-slow 40) | vslow (200) |
# sl (--ram-slow 40 --store-late) | j1 / j2 (--jitter N:30). One line on stdout. (research/data/memorder/xblock/neg/arm.sh's
# recipe.)
K=$1; ARM=$2; MODE=$3
cd "$(dirname "$0")/../../../../.."
case $MODE in plain) O="";; slow) O="--ram-slow 40";; vslow) O="--ram-slow 200";; sl) O="--ram-slow 40 --store-late";; j*) O="--jitter ${MODE#j}:30";; esac
case $ARM in X|P) A="";; NEG) A="BDC_MEM_SL_NEG=1";; esac
D=${ARMDIR:-/tmp/bot/sl/rtl}/$K/${ARM}_$MODE; rm -rf $D; mkdir -p $D
FX=research/data/memorder/sl/fixtures/$K.mlir
if [ "$ARM" = P ]; then
  python3 bdc/emit.py $FX --no-top --host-mem -o $D/dut.v > $D/emit.log 2>&1 || { echo "$K $ARM $MODE | EMIT-FAILED $(tail -1 $D/emit.log | cut -c1-150)"; exit 0; }
else
  python3 bdc/auto.py $FX $D/auto.mlir > $D/auto.log 2>&1 && \
  env BDC_AUTO=1 BDC_AUTO_REWRITES=0 BDC_MEM_FASTFALL=2 BDC_SHIFT_MASK=1 BDC_STORE_LOOPTOKEN=2 BDC_MEM_TOKLINK=1 BDC_STORE_LOOPTOKEN_FIFO=3 \
    BDC_MEM_2PORT=1 BDC_STORE_OPLINK=2 BDC_MEM_TOKLINK_DEPTH=2 BDC_STORE_LOOPTOKEN_MC=1 $A \
    python3 bdc/emit.py $D/auto.mlir --no-top --host-mem -o $D/dut.v > $D/emit.log 2>&1 || { echo "$K $ARM $MODE | EMIT-FAILED $(tail -1 $D/emit.log | cut -c1-150)"; exit 0; }
fi
timeout 3600 python3 research/tools/suite/memtb.py $K research/data/suite/vec/$K.hex --dut $D/dut.v --runs 2 --timeout-us 3000 $O --out $D > $D/memtb.log 2>&1
s=$(grep "MEMTB SUMMARY" $D/memtb.log | tail -1); echo "$K $ARM $MODE | ${s:-NO SUMMARY} | dut $(md5sum < $D/dut.v | cut -c1-12)"
