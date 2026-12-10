#!/usr/bin/env bash
# run1.sh K ARM MODE -- one memtb run. ARM: X (BDC_MEM_XBLOCK=1), XN (+NOJOIN), NEG (BDC_MEM_XBLOCK_NEG=1 + NOJOIN),
# NEGJ (BDC_MEM_XBLOCK_NEG=1, joins kept), XD / NEGD (+NOJOIN +DECOUPLE=8). MODE: plain | slow (--ram-slow 40) | vslow (200) | sl (--ram-slow 40 --store-late) | j1 j2 j3 (--jitter S:30)
K=$1; ARM=$2; MODE=$3
case $ARM in
  X) E="BDC_MEM_XBLOCK=1";; XN) E="BDC_MEM_XBLOCK=1 BDC_MEM_XBLOCK_NOJOIN=1";;
  NEG) E="BDC_MEM_XBLOCK_NEG=1 BDC_MEM_XBLOCK_NOJOIN=1";; NEGJ) E="BDC_MEM_XBLOCK_NEG=1";;
  XD32) E="BDC_MEM_XBLOCK=1 BDC_MEM_XBLOCK_NOJOIN=1 BDC_MEM_XBLOCK_DECOUPLE=32";; NEGD32) E="BDC_MEM_XBLOCK_NEG=1 BDC_MEM_XBLOCK_NOJOIN=1 BDC_MEM_XBLOCK_DECOUPLE=32";;
  XD) E="BDC_MEM_XBLOCK=1 BDC_MEM_XBLOCK_NOJOIN=1 BDC_MEM_XBLOCK_DECOUPLE=8";; NEGD) E="BDC_MEM_XBLOCK_NEG=1 BDC_MEM_XBLOCK_NOJOIN=1 BDC_MEM_XBLOCK_DECOUPLE=8";;
  *) echo "bad arm"; exit 2;;
esac
case $MODE in plain) O="";; sl) O="--ram-slow 40 --store-late";; slow) O="--ram-slow 40";; vslow) O="--ram-slow 200";; j*) O="--jitter ${MODE#j}:30";; *) echo "bad mode"; exit 2;; esac
case $K in
  gemver|polyn_mult|kernel_2mm|kernel_3mm|covariance) TO=30000;; cnn) TO=100000;; *) TO=3000;;
esac
D=/tmp/bot/scratch/xblock/runs/$K/${ARM}_$MODE; rm -rf $D; mkdir -p $D
cd /tmp/bot/wtxb
t0=$(date +%s)
env $E timeout 14400 python3 research/tools/suite/memtb.py $K /tmp/bot/scratch/xblock/vec/$K.hex --runs 2 --timeout-us $TO $O --out $D > $D/memtb.log 2>&1
rc=$?
rm -f $D/tb_memtb.vvp
s=$(grep "MEMTB SUMMARY" $D/memtb.log | tail -1)
[ -z "$s" ] && s="NO SUMMARY rc=$rc: $(grep -v '^MEMTB\|^emit:' $D/memtb.log | tail -2 | tr '\n' ' ' | cut -c1-300)"
echo "$K $ARM $MODE | $s | wall $(( $(date +%s) - t0 ))s" | tee -a /tmp/bot/scratch/xblock/runs/results.txt
