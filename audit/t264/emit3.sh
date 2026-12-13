#!/usr/bin/env bash
# T264: emission only (copy of t263/emit1.sh + arm S3 = TF + BDC_TRIP_SPLIT=3), at research RS: emit3.sh K FXTAG ARM
# -> $W/emit/K_FXTAG/ARM/{auto.mlir,dut.v,emit.log}; one line "K FXTAG ARM | EMIT ok|REFUSED | fallback 0/1 | dut=md5"
# (the md5 is run1.sh's: md5sum < dut.v, first 10 hex) to $W/emit.txt.
K=$1; FX=$2; ARM=$3; RS=${RS:-/tmp/bot/rs}; W=${W:-/tmp/bot/t262}
FLOW="BDC_AUTO=1 BDC_AUTO_REWRITES=0 BDC_MEM_FASTFALL=2 BDC_SHIFT_MASK=1 BDC_STORE_LOOPTOKEN=2 BDC_MEM_TOKLINK=1 BDC_STORE_LOOPTOKEN_FIFO=3 BDC_MEM_2PORT=1 BDC_STORE_OPLINK=2 BDC_MEM_TOKLINK_DEPTH=2 BDC_STORE_LOOPTOKEN_MC=1"
case $ARM in BASE) A="BDC_TRIP_FUSE=0";; TF) A="BDC_TRIP_FUSE=1";; S3) A="BDC_TRIP_FUSE=1 BDC_TRIP_SPLIT=3";; NEG) A="BDC_TRIP_FUSE=1 BDC_TRIP_FUSE_NEGCTL=1";; *) exit 2;; esac
D=$W/emit3/${K}_$FX/$ARM; rm -rf $D; mkdir -p $D
( cd $RS && env $FLOW $A python3 bdc/auto.py $W/fx/${K}_$FX.mlir $D/auto.mlir > $D/auto.log 2>&1 && \
  env $FLOW $A python3 bdc/emit.py $D/auto.mlir --no-top --host-mem -o $D/dut.v > $D/emit.log 2>&1 )
if [ $? = 0 ]; then s="EMIT ok"; else s="REFUSED $(grep -h 'Error' $D/emit.log $D/auto.log | tail -1 | cut -c1-200)"; fi
fb=$(grep -c "fused as without the knob" $D/emit.log $D/auto.log 2>/dev/null | awk -F: '{s+=$2} END{print s+0}')
md=$(md5sum < $D/dut.v 2>/dev/null | cut -c1-10)
echo "$K $FX $ARM | $s | fallback $fb | dut=$md" >> $W/emit3.txt
