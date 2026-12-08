#!/usr/bin/env bash
# T259: MIRS on one fixture with bdc from worktree RSX, in the flow's exact form (auto.py, then BDC_AUTO=1 + flow v24's
# switches + any extra env given). usage: mirs_run.sh RSX FIXTURE.mlir TAG [ENV...]
T=$(dirname $(readlink -f $0)); RSX=$1; FX=$2; TAG=$3; shift 3
FLOW="BDC_AUTO=1 BDC_AUTO_REWRITES=0 BDC_MEM_FASTFALL=2 BDC_SHIFT_MASK=1 BDC_STORE_LOOPTOKEN=2 BDC_MEM_TOKLINK=1 BDC_STORE_LOOPTOKEN_FIFO=3 BDC_MEM_2PORT=1 BDC_STORE_OPLINK=2 BDC_MEM_TOKLINK_DEPTH=2 BDC_STORE_LOOPTOKEN_MC=1"
D=/tmp/bot/t259/mirs/$TAG; mkdir -p $D
( cd $RSX && env $FLOW "$@" python3 bdc/auto.py $FX $D/auto.mlir > $D/auto.log 2>&1 ) || { echo "MIRS $TAG: auto.py failed"; exit 0; }
( cd $RSX && env $FLOW "$@" BDC=$RSX/bdc python3 $T/mirs.py $D/auto.mlir ) | sed "s|MIRS auto.mlir|MIRS $TAG|; s|MIRS $TAG|MIRS $TAG|"
