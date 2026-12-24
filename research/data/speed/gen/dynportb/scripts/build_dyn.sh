#!/bin/bash
# build_dyn.sh FRONT K SEED [PORTB] -- build38 + gls38 into $WD/dyn/K_sSEED at this worktree (nextpnr = $HOME's TC,
# 6e5d224472232d5d); WRAP38_PORTB=1 when PORTB=1. TMPDIR on local /tmp (yosys-abc stalls on scratch).
SHARED=/orcd/scratch/orcd/012/zjason/afpga/shared; WD=$SHARED/helpers/gen_dyn; FR=$1; K=$2; S=$3
export TMPDIR=/tmp/bot/tmp/gen_dyn; mkdir -p $TMPDIR
if [ "${4:-0}" = 1 ]; then export WRAP38_PORTB=1; else unset WRAP38_PORTB; fi
B=$WD/dyn/${K}_s$S; rm -rf $B $B.status
t0=$(date +%s)
$WD/wt/research/tools/dyn38/build38.sh $SHARED/dyn38/$FR/$K $K $B $S > $B.build.log 2>&1
echo "build rc=$? $(( $(date +%s)-t0 ))s" >> $B.status
$WD/wt/research/tools/dyn38/gls38.sh $B $B/gls > $B.gls.log 2>&1
echo "gls rc=$? $(( $(date +%s)-t0 ))s" >> $B.status
