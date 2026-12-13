#!/usr/bin/env bash
# T264: emission of one of research's 181 fixtures (cloud/fixtures/SET/K) under TF (the arm) or S3 (arm + BDC_TRIP_SPLIT=3),
# the flow's BDC env, at worktree WT.  emit_fx.sh WT SET K ARM OUT  -> "SET K ARM | ok|REFUSED | fallback n | dut=md5(no header)"
WT=$1; SET=$2; K=$3; ARM=$4; OUT=$5
FLOW="BDC_AUTO=1 BDC_AUTO_REWRITES=0 BDC_MEM_FASTFALL=2 BDC_SHIFT_MASK=1 BDC_STORE_LOOPTOKEN=2 BDC_MEM_TOKLINK=1 BDC_STORE_LOOPTOKEN_FIFO=3 BDC_MEM_2PORT=1 BDC_STORE_OPLINK=2 BDC_MEM_TOKLINK_DEPTH=2 BDC_STORE_LOOPTOKEN_MC=1 BDC_TRIP_FUSE=1"
case $ARM in TF) A="";; S3) A="BDC_TRIP_SPLIT=3";; *) exit 2;; esac
D=$OUT/$SET/$K/$ARM; rm -rf $D; mkdir -p $D
( cd $WT && env -u BDC_TRIP_SPLIT -u BDC_FORK_DEDUP $FLOW $A python3 bdc/auto.py cloud/fixtures/$SET/$K/comp/handshake_transformed.mlir $D/auto.mlir > $D/auto.log 2>&1 && \
  env -u BDC_TRIP_SPLIT -u BDC_FORK_DEDUP $FLOW $A python3 bdc/emit.py $D/auto.mlir --no-top --host-mem -o $D/dut.v > $D/emit.log 2>&1 )
if [ $? = 0 ]; then s=ok; else s="REFUSED $(grep -h Error $D/emit.log $D/auto.log | tail -1 | cut -c1-120)"; fi
echo "$SET $K $ARM | $s | fallback $(cat $D/emit.log $D/auto.log | grep -c 'fused as without the knob') | dut=$(tail -n +2 $D/dut.v 2>/dev/null | md5sum | cut -c1-12)"
