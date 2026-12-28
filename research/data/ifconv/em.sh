#!/bin/bash
# (ifab helper, 2026-12-22 08:23Z; trees: git archive ba914fe9e3 bdc = v30, 6e2970cb5e bdc = HEAD with M3, 6e2970cb5e + research/data/ffmem/ffm.patch = ffm; md5 of kernel.v less line 1, the source path; emission.txt)
# em.sh TREE K TAG FX -- bdc emission of one fixture by one bdc tree, under the flow's BDC_* environment (suite_one.sh's commands)
TREE=$1; K=$2; TAG=$3; FX=$4; O=/tmp/bot/tmp/ifab/emk/out/$(basename $TREE)_${K}_$TAG; mkdir -p $O; cd $TREE
export BDC_AUTO_REWRITES=0 BDC_MEM_FASTFALL=2 BDC_SHIFT_MASK=1 BDC_STORE_LOOPTOKEN=2 BDC_MEM_TOKLINK=1 BDC_STORE_LOOPTOKEN_FIFO=3 BDC_MEM_2PORT=1 BDC_STORE_OPLINK=2 BDC_MEM_TOKLINK_DEPTH=2 BDC_STORE_LOOPTOKEN_MC=1
unset BDC_LINK_FASTFALL
python3 bdc/auto.py "$FX" $O/auto.mlir > $O/log 2>&1 && BDC_AUTO=1 python3 bdc/emit.py $O/auto.mlir --no-top -o $O/kernel.v >> $O/log 2>&1 || echo "EMIT-FAILED $TREE $K $TAG: $(grep -E 'Error' $O/log | tail -1 | cut -c1-120)"
