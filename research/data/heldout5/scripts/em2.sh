#!/bin/bash
# em2.sh WT K FIXTURE OUTDIR -- the flow's emission (v32_emit's knobs + --host-mem) of one fixture, ctl and arm
# (BDC_MEM_TREE2P=1); prints rc, the port decision and the md5 of each.
WT=$1; K=$2; M=$3; W=$4; mkdir -p $W; cd $WT || exit 2
export TMPDIR=/tmp/bot/tmp/h5t
export BDC_AUTO_REWRITES=0 BDC_MEM_FASTFALL=2 BDC_SHIFT_MASK=1 BDC_STORE_LOOPTOKEN=2 BDC_MEM_TOKLINK=1 \
  BDC_STORE_LOOPTOKEN_FIFO=3 BDC_MEM_2PORT=1 BDC_STORE_OPLINK=2 BDC_MEM_TOKLINK_DEPTH=2 BDC_STORE_LOOPTOKEN_MC=1
for arm in ctl t2p; do X=0; [ $arm = t2p ] && X=1
  BDC_MEM_TREE2P=$X python3 bdc/auto.py $M $W/auto_$arm.mlir > $W/$arm.log 2>&1 \
    && BDC_MEM_TREE2P=$X BDC_AUTO=1 python3 bdc/emit.py $W/auto_$arm.mlir --no-top --host-mem -o $W/$arm.v >> $W/$arm.log 2>&1
  rc=$?; echo "$K $arm rc=$rc md5=$(tail -n +2 $W/$arm.v 2>/dev/null | md5sum | cut -c1-8) $(grep 'BDC_MEM_2PORT' $W/$arm.log | cut -c1-140)"
done
