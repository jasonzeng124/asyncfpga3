#!/bin/bash
# FA arm: BDC_MEM_XBLOCK=1 in the flow's EXACT emit mode (bdc/auto.py, then BDC_AUTO=1 + flow v23's BDC_ switches, as
# suite_one.sh runs emit), memtb --dut. usage: fa.sh K MODE (plain | slow | sl | jN)
K=$1; MODE=$2
case $MODE in plain) O="";; slow) O="--ram-slow 40";; sl) O="--ram-slow 40 --store-late";; j*) O="--jitter ${MODE#j}:30";; esac
case $K in gemver|polyn_mult|kernel_2mm|kernel_3mm|covariance) TO=30000;; cnn) TO=100000;; *) TO=3000;; esac
D=/tmp/bot/scratch/xblock/runs/$K/FA_$MODE; rm -rf $D; mkdir -p $D
cd /tmp/bot/repo
t0=$(date +%s)
python3 bdc/auto.py /tmp/bot/scratch/forcemc/$K/handshake_transformed.mlir $D/auto.mlir > $D/auto.log 2>&1 && \
env BDC_AUTO=1 BDC_AUTO_REWRITES=0 BDC_MEM_FASTFALL=2 BDC_SHIFT_MASK=1 BDC_STORE_LOOPTOKEN=2 BDC_MEM_TOKLINK=1 BDC_STORE_LOOPTOKEN_FIFO=3 \
  BDC_MEM_2PORT=1 BDC_STORE_OPLINK=2 BDC_MEM_TOKLINK_DEPTH=2 BDC_MEM_XBLOCK=1 \
  python3 bdc/emit.py $D/auto.mlir --no-top --host-mem -o $D/flow_dut.v > $D/emit.log 2>&1
rc=$?
if [ $rc = 0 ]; then
  timeout 14400 python3 research/tools/suite/memtb.py $K /tmp/bot/scratch/xblock/vec/$K.hex --dut $D/flow_dut.v --runs 2 --timeout-us $TO $O --out $D > $D/memtb.log 2>&1
  rc=$?; rm -f $D/tb_memtb.vvp
  s=$(grep "MEMTB SUMMARY" $D/memtb.log | tail -1); [ -z "$s" ] && s="NO SUMMARY rc=$rc"
else s="EMIT-FAILED $(grep -h Error $D/emit.log | tail -1 | cut -c1-150)"; fi
echo "$K FA $MODE | $s | wall $(( $(date +%s) - t0 ))s" | tee -a /tmp/bot/scratch/xblock/runs/results.txt
