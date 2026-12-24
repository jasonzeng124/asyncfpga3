#!/usr/bin/env bash
# flow1.sh K MODE -- BDC_MEM_XBLOCK=1 under the flow's env (auto.py, then emit with the v22 flow switches), memtb --dut.
# MODE: plain | slow (--ram-slow 40) | sl (--ram-slow 40 --store-late) | jN (--jitter N:30). Arm name in results: F.
K=$1; MODE=$2
case $MODE in plain) O="";; slow) O="--ram-slow 40";; sl) O="--ram-slow 40 --store-late";; j*) O="--jitter ${MODE#j}:30";; *) echo "bad mode"; exit 2;; esac
case $K in
  gemver|polyn_mult|kernel_2mm|kernel_3mm|covariance) TO=30000;; cnn) TO=100000;; *) TO=3000;;
esac
D=/tmp/bot/scratch/xblock/runs/$K/F_$MODE; rm -rf $D; mkdir -p $D
cd /tmp/bot/wtxb
t0=$(date +%s)
python3 bdc/auto.py build/frontend/$K/comp/handshake_transformed.mlir $D/auto.mlir > $D/auto.log 2>&1
rc=$?
if [ $rc = 0 ]; then
  env BDC_AUTO_REWRITES=0 BDC_MEM_FASTFALL=2 BDC_SHIFT_MASK=1 BDC_STORE_LOOPTOKEN=2 BDC_MEM_TOKLINK=1 BDC_STORE_LOOPTOKEN_FIFO=3 \
      BDC_MEM_2PORT=1 BDC_STORE_OPLINK=2 BDC_MEM_TOKLINK_DEPTH=2 BDC_MEM_BANK=1 BDC_MEM_XBLOCK=1 \
      python3 bdc/emit.py $D/auto.mlir --no-top --host-mem -o $D/flow_dut.v > $D/emit.log 2>&1
  rc=$?
fi
if [ $rc = 0 ]; then
  env BDC_AUTO_REWRITES=0 BDC_MEM_FASTFALL=2 BDC_SHIFT_MASK=1 BDC_STORE_LOOPTOKEN=2 BDC_MEM_TOKLINK=1 BDC_STORE_LOOPTOKEN_FIFO=3 \
      BDC_MEM_2PORT=1 BDC_STORE_OPLINK=2 BDC_MEM_TOKLINK_DEPTH=2 BDC_MEM_BANK=1 BDC_MEM_XBLOCK=1 \
      timeout 14400 python3 research/tools/suite/memtb.py $K /tmp/bot/scratch/xblock/vec/$K.hex --runs 2 --timeout-us $TO $O \
      --dut $D/flow_dut.v --out $D > $D/memtb.log 2>&1
  rc=$?
  rm -f $D/tb_memtb.vvp
  s=$(grep "MEMTB SUMMARY" $D/memtb.log | tail -1)
  [ -z "$s" ] && s="NO SUMMARY rc=$rc: $(grep -v '^MEMTB\|^emit:' $D/memtb.log | tail -2 | tr '\n' ' ' | cut -c1-300)"
else
  s="EMIT REFUSED rc=$rc: $(grep -v '^  \|^Traceback' $D/emit.log $D/auto.log 2>/dev/null | tail -1 | cut -c1-300)"
fi
echo "$K F $MODE | $s | wall $(( $(date +%s) - t0 ))s" | tee -a /tmp/bot/scratch/xblock/runs/results.txt
