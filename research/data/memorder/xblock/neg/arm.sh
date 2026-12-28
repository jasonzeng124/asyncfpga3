#!/bin/bash
# arm.sh K ARM MODE -- memtb (RTL) of a force-mc fixture in the flow's EXACT emit form (bdc/auto.py, then BDC_AUTO=1 +
# flow v24's BDC_ switches, as suite_one.sh), ARM = X (the default build: BDC_MEM_XBLOCK on) or NEGJ (BDC_MEM_XBLOCK_NEG=1:
# each block's first accessor takes no token, the per-block joins kept: the briefed negative control).
# MODE = plain | slow (--ram-slow 40) | j1 / j2 (--jitter N:30). One line on stdout.
K=$1; ARM=$2; MODE=$3
cd "$(dirname "$0")/../../../../.."
case $MODE in plain) O="";; slow) O="--ram-slow 40";; j*) O="--jitter ${MODE#j}:30";; esac
case $ARM in X) A="";; NEGJ) A="BDC_MEM_XBLOCK_NEG=1";; esac
D=${ARMDIR:-/tmp/bot/xbneg}/$K/${ARM}_$MODE; rm -rf $D; mkdir -p $D
FX=research/data/memorder/xblock/fixtures/$K.mlir
python3 bdc/auto.py $FX $D/auto.mlir > $D/auto.log 2>&1 && \
env BDC_AUTO=1 BDC_AUTO_REWRITES=0 BDC_MEM_FASTFALL=2 BDC_SHIFT_MASK=1 BDC_STORE_LOOPTOKEN=2 BDC_MEM_TOKLINK=1 BDC_STORE_LOOPTOKEN_FIFO=3 \
  BDC_MEM_2PORT=1 BDC_STORE_OPLINK=2 BDC_MEM_TOKLINK_DEPTH=2 BDC_STORE_LOOPTOKEN_MC=1 $A \
  python3 bdc/emit.py $D/auto.mlir --no-top --host-mem -o $D/dut.v > $D/emit.log 2>&1 || { echo "$K $ARM $MODE | EMIT-FAILED $(tail -1 $D/emit.log | cut -c1-150)"; exit 0; }
timeout 3600 python3 research/tools/suite/memtb.py $K research/data/suite/vec/$K.hex --dut $D/dut.v --runs 2 --timeout-us 3000 $O --out $D > $D/memtb.log 2>&1
s=$(grep "MEMTB SUMMARY" $D/memtb.log | tail -1); echo "$K $ARM $MODE | ${s:-NO SUMMARY} | dut $(md5sum < $D/dut.v | cut -c1-12)"
