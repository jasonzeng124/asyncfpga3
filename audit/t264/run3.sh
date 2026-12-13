#!/usr/bin/env bash
# T264: one RTL run (copy of t262/run1.sh + ARM S3 = TF + BDC_TRIP_SPLIT=3). run3.sh K FXTAG ARM MODE
# Emission = the flow's exact form (bdc/auto.py, then BDC_AUTO=1 + flow v28's BDC_ switches, tripfuse_a.sh's env);
# ARM: BASE nothing; TF BDC_TRIP_FUSE=1 (the arm); NEG TF + BDC_TRIP_FUSE_NEGCTL=1 (its cast negative control).
# MODE: plain | jN (BD_JITTER seed N, 30 %) | slow (RAM 40) | sl (RAM 40 + store-late).
# Verdict: the audit's own oracle (gen.py, cmp.py) on every result and every word read back; a hang is MEMTB TIMEOUT.
K=$1; FX=$2; ARM=$3; MODE=$4; RS=${RS:-/tmp/bot/rs}; W=${W:-/tmp/bot/t262}; T=/tmp/bot/repo/audit/t262
FLOW="BDC_AUTO=1 BDC_AUTO_REWRITES=0 BDC_MEM_FASTFALL=2 BDC_SHIFT_MASK=1 BDC_STORE_LOOPTOKEN=2 BDC_MEM_TOKLINK=1 BDC_STORE_LOOPTOKEN_FIFO=3 BDC_MEM_2PORT=1 BDC_STORE_OPLINK=2 BDC_MEM_TOKLINK_DEPTH=2 BDC_STORE_LOOPTOKEN_MC=1"
case $ARM in BASE) A="BDC_TRIP_FUSE=0";; TF) A="BDC_TRIP_FUSE=1";; S3) A="BDC_TRIP_FUSE=1 BDC_TRIP_SPLIT=3";; NEG) A="BDC_TRIP_FUSE=1 BDC_TRIP_FUSE_NEGCTL=1";;
  *) echo bad arm; exit 2;; esac
case $MODE in plain) O="";; slow) O="--ram-slow 40";; sl) O="--ram-slow 40 --store-late";; j*) O="--jitter ${MODE#j}:30";; *) echo bad mode; exit 2;; esac
D=$W/runs3/${K}_$FX/${ARM}_$MODE; rm -rf $D; mkdir -p $D
M=$W/fx/${K}_$FX.mlir
t0=$(date +%s)
( cd $RS && env $FLOW $A python3 bdc/auto.py $M $D/auto.mlir > $D/auto.log 2>&1 && \
  env $FLOW $A python3 bdc/emit.py $D/auto.mlir --no-top --host-mem -o $D/dut.v > $D/emit.log 2>&1 )
if [ $? != 0 ]; then
  s="EMIT-REFUSED $(grep -h 'Error' $D/emit.log $D/auto.log | tail -1 | cut -c1-260)"
else
  ( cd $RS && env $FLOW $A MTB_R=$RS timeout ${TMO:-2400} python3 $T/mtb.py $K $W/vec/$K.hex --dut $D/dut.v --runs 2 --timeout-us ${TUS:-3000} --resp-ps ${RESP:-1000} $O --out $D > $D/mtb.log 2>&1 )
  rc=$?; rm -f $D/tb_memtb.vvp
  s="$(python3 $T/cmp.py $W/exp/$K.txt $D/mtb.log) | $(grep 'MEMTB SUMMARY' $D/mtb.log | tail -1 | cut -c1-80)"; [ $rc = 124 ] && s="WALLTIMEOUT $s"
fi
md=$(md5sum < $D/dut.v 2>/dev/null | cut -c1-10)
echo "$K $FX $ARM $MODE | $s | dut=$md | $(( $(date +%s) - t0 ))s" | tee -a $W/results3.txt
