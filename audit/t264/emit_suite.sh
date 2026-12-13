#!/usr/bin/env bash
# T264: emission of one suite kernel-form in the flow's exact BDC env (request bodies tripcut_a.sh / x4all_a.sh), at a
# given research worktree.  emit_suite.sh WT K FORM(x2|u4) CFG(cut|comp) OUTDIR
#   cut  = tripcut_a's emission env: flow v28 BDC_* + BDC_TRIP_FUSE=1 (BD_SKEW_GATE_LAPS_OFF is read by cells/verify/skew.py only)
#   comp = the v29 candidate's: cut + BDC_TRIP_SPLIT=3 (X4_ALWAYS is read by suite_x4.sh only)
# Fixture: WT/cloud/fixtures/frontend[_u4]/K/comp/handshake_transformed.mlir (what the request copies into build/frontend).
# Prints "K FORM CFG | ok|REFUSED | fallback N | dut=md5 | auto=md5"
WT=$1; K=$2; FORM=$3; CFG=$4; OUT=$5
FLOW="BDC_AUTO=1 BDC_AUTO_REWRITES=0 BDC_MEM_FASTFALL=2 BDC_SHIFT_MASK=1 BDC_STORE_LOOPTOKEN=2 BDC_MEM_TOKLINK=1 BDC_STORE_LOOPTOKEN_FIFO=3 BDC_MEM_2PORT=1 BDC_STORE_OPLINK=2 BDC_MEM_TOKLINK_DEPTH=2 BDC_STORE_LOOPTOKEN_MC=1 BDC_TRIP_FUSE=1"
case $CFG in cut) A="";; comp) A="BDC_TRIP_SPLIT=3";; *) exit 2;; esac
case $FORM in x2) FX=$WT/cloud/fixtures/frontend/$K/comp/handshake_transformed.mlir;; u4) FX=$WT/cloud/fixtures/frontend_u4/$K/comp/handshake_transformed.mlir;; esac
D=$OUT/${K}_$FORM/$CFG; rm -rf $D; mkdir -p $D
( cd $WT && env -u BDC_TRIP_SPLIT -u BDC_FORK_DEDUP $FLOW $A python3 bdc/auto.py $FX $D/auto.mlir > $D/auto.log 2>&1 && \
  env -u BDC_TRIP_SPLIT -u BDC_FORK_DEDUP $FLOW $A python3 bdc/emit.py $D/auto.mlir --no-top --host-mem -o $D/dut.v > $D/emit.log 2>&1 )
if [ $? = 0 ]; then s=ok; else s="REFUSED $(grep -h Error $D/emit.log $D/auto.log | tail -1 | cut -c1-150)"; fi
fb=$(cat $D/emit.log $D/auto.log | grep -c "fused as without the knob")
echo "$K $FORM $CFG | $s | fallback $fb | dut=$(md5sum < $D/dut.v 2>/dev/null | cut -c1-12) | auto=$(md5sum < $D/auto.mlir 2>/dev/null | cut -c1-12)"
