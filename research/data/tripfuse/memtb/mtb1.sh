#!/bin/bash
# mtb1.sh K ARM(0|1) RESP OUTROOT -- flow v28 emission of cloud/fixtures/frontend/K (auto.py + v28 BDC_ env, BDC_TRIP_FUSE=ARM), memtb RTL vs the C
K=$1; ARM=$2; RESP=$3; D=$4/${K}_tf${ARM}_r$RESP; rm -rf $D; mkdir -p $D; cd /tmp/bot/repo
E="BDC_AUTO=1 BDC_AUTO_REWRITES=0 BDC_MEM_FASTFALL=2 BDC_SHIFT_MASK=1 BDC_STORE_LOOPTOKEN=2 BDC_MEM_TOKLINK=1 BDC_STORE_LOOPTOKEN_FIFO=3 BDC_MEM_2PORT=1 BDC_STORE_OPLINK=2 BDC_MEM_TOKLINK_DEPTH=2 BDC_STORE_LOOPTOKEN_MC=1"
M=cloud/fixtures/frontend/$K/comp/handshake_transformed.mlir; t0=$(date +%s)
python3 bdc/auto.py $M $D/a.mlir > $D/auto.log 2>&1 || cp $M $D/a.mlir
env $E BDC_TRIP_FUSE=$ARM python3 bdc/emit.py $D/a.mlir --no-top --host-mem -o $D/dut.v > $D/emit.log 2>&1 || { echo "$K tf$ARM r$RESP EMIT-FAILED $(tail -1 $D/emit.log | cut -c1-120)"; exit 0; }
env $E BDC_TRIP_FUSE=$ARM TMPDIR=/tmp/bot/tmp timeout 3600 python3 research/tools/suite/memtb.py $K research/data/suite/vec/$K.hex --dut $D/dut.v --runs 2 --timeout-us 3000 --resp-ps $RESP --out $D > $D/mtb.log 2>&1
echo "$K tf$ARM r$RESP rc=$? $(grep 'MEMTB SUMMARY' $D/mtb.log | tail -1 | cut -c1-110) dut=$(md5sum < $D/dut.v | cut -c1-8) $(( $(date +%s) - t0 ))s"
