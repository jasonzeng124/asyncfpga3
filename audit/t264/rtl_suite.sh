#!/usr/bin/env bash
# T264: RTL of one emitted suite netlist (emit_suite.sh's /tmp/bot/es/new/K_FORM/CFG/dut.v) on research's vectors, judged
# by the audit's own oracle (suite_orc.py -> /tmp/bot/so).  rtl_suite.sh K FORM CFG MODE (plain | jN: BD_JITTER seed N, 30 %)
K=$1; FORM=$2; CFG=$3; MODE=$4; RS=${RS:-/tmp/bot/rs}; T=/tmp/bot/repo/audit/t262; SO=/tmp/bot/so
FLOW="BDC_AUTO=1 BDC_AUTO_REWRITES=0 BDC_MEM_FASTFALL=2 BDC_SHIFT_MASK=1 BDC_STORE_LOOPTOKEN=2 BDC_MEM_TOKLINK=1 BDC_STORE_LOOPTOKEN_FIFO=3 BDC_MEM_2PORT=1 BDC_STORE_OPLINK=2 BDC_MEM_TOKLINK_DEPTH=2 BDC_STORE_LOOPTOKEN_MC=1 BDC_TRIP_FUSE=1"
case $CFG in cut) A="";; comp) A="BDC_TRIP_SPLIT=3";; esac
case $MODE in plain) O="";; j*) O="--jitter ${MODE#j}:30";; esac
DUT=/tmp/bot/es/new/${K}_$FORM/$CFG/dut.v; D=/tmp/bot/sr/${K}_$FORM/${CFG}_$MODE; rm -rf $D; mkdir -p $D
( cd $RS && env $FLOW $A MTB_R=$RS timeout 3600 python3 $T/mtb.py $K $SO/vec/$K.hex --dut $DUT --runs 2 --timeout-us 5000 --resp-ps 1000 $O --out $D > $D/mtb.log 2>&1 ); rc=$?
rm -f $D/tb_memtb.vvp
echo "$K $FORM $CFG $MODE | $(python3 $T/cmp.py $SO/exp/$K.txt $D/mtb.log) | $(grep 'MEMTB SUMMARY' $D/mtb.log | tail -1 | cut -c1-90) | rc=$rc"
