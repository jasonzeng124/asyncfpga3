#!/usr/bin/env bash
# T259: one run. run1.sh K ARM MODE. Emission = the flow's exact form (bdc/auto.py, then BDC_AUTO=1 + flow v24's BDC_
# switches, as suite_one.sh with suite13t_s5a_v24u4r's env); ARM adds: X nothing (BDC_MEM_XBLOCK is on by default),
# NEGJ BDC_MEM_XBLOCK_NEG=1, NEG NEG+NOJOIN, OFF BDC_MEM_XBLOCK=0, MC0 BDC_STORE_LOOPTOKEN_MC=0, NOSLT BDC_STORE_LOOPTOKEN=0.
# MODE: plain | slow | vslow | sl | jN.  Verdict: the audit's own oracle (cmp.py) on every result and every word read back.
K=$1; ARM=$2; MODE=$3; RS=${RS:-/tmp/bot/rs}; W=${W:-/tmp/bot/t259}; T=$(dirname $(readlink -f $0))
FLOW="BDC_AUTO=1 BDC_AUTO_REWRITES=0 BDC_MEM_FASTFALL=2 BDC_SHIFT_MASK=1 BDC_STORE_LOOPTOKEN=2 BDC_MEM_TOKLINK=1 BDC_STORE_LOOPTOKEN_FIFO=3 BDC_MEM_2PORT=1 BDC_STORE_OPLINK=2 BDC_MEM_TOKLINK_DEPTH=2 BDC_STORE_LOOPTOKEN_MC=1"
case $ARM in X) A="";; NEGJ) A="BDC_MEM_XBLOCK_NEG=1";; NEG) A="BDC_MEM_XBLOCK_NEG=1 BDC_MEM_XBLOCK_NOJOIN=1";;
  XN) A="BDC_MEM_XBLOCK_NOJOIN=1";; NH) A="";; SNJ) A="BDC_STORE_NOJOIN=1";; SNJ0) A="BDC_STORE_NOJOIN=1 BDC_STORE_LOOPTOKEN=0";; OFF) A="BDC_MEM_XBLOCK=0";; MC0) A="BDC_STORE_LOOPTOKEN_MC=0";; NOSLT) A="BDC_STORE_LOOPTOKEN=0";;
  *) echo bad arm; exit 2;; esac
case $MODE in plain) O="";; slow) O="--ram-slow 40";; vslow) O="--ram-slow 200";; vsl) O="--ram-slow 200 --store-late";; sl) O="--ram-slow 40 --store-late";; j*) O="--jitter ${MODE#j}:30";; *) echo bad mode; exit 2;; esac
D=$W/runs/$K/${ARM}_$MODE; rm -rf $D; mkdir -p $D
FX=$RS/build/frontend/$K/comp/handshake_transformed.mlir
t0=$(date +%s)
( cd $RS && env $FLOW $A python3 bdc/auto.py $FX $D/auto.mlir > $D/auto.log 2>&1 && \
  if [ $ARM = NH ]; then env $FLOW BDC=$RS/bdc python3 $T/emit_nh.py $D/auto.mlir --no-top --host-mem -o $D/dut.v > $D/emit.log 2>&1
  else env $FLOW $A python3 bdc/emit.py $D/auto.mlir --no-top --host-mem -o $D/dut.v > $D/emit.log 2>&1; fi )
if [ $? != 0 ]; then
  s="EMIT-REFUSED $(grep -h 'Error' $D/emit.log $D/auto.log | tail -1 | cut -c1-220)"
else
  ( cd $RS && env $FLOW $A MTB_R=$RS timeout 3600 python3 $T/mtb.py $K $W/vec/$K.hex --dut $D/dut.v --runs 2 --timeout-us 3000 $O --out $D > $D/mtb.log 2>&1 )
  rm -f $D/tb_memtb.vvp
  s="$(python3 $T/cmp.py $W/exp/$K.txt $D/mtb.log) | $(grep 'MEMTB SUMMARY' $D/mtb.log | tail -1 | cut -c1-80)"
fi
x=$(grep -c 'BDC_MEM_XBLOCK.*one program-order token' $D/emit.log 2>/dev/null); l=$(grep -o 'stores \[[^]]*\] of block [0-9]* complete into a loop-carried' $D/emit.log 2>/dev/null | wc -l)
echo "$K $ARM $MODE | $s | xtok=$x slt=$l | $(( $(date +%s) - t0 ))s" | tee -a $W/results.txt
