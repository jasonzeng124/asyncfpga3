#!/bin/bash
# build_dyn_seed.sh FRONT K SEED -- build38 + gls38 with placer seed SEED into $WD/dyn/K_sSEED (build_dyn.sh with a seed)
WD=$SHARED/helpers/gen_s5; FR=$1; K=$2; S=$3; export TMPDIR=/tmp/bot/gs5_tmp
rm -rf $WD/dyn/${K}_s$S $WD/dyn/${K}_s$S.status
t0=$(date +%s)
$WD/wt/research/tools/dyn38/build38.sh $SHARED/dyn38/$FR/$K $K $WD/dyn/${K}_s$S $S > $WD/dyn/${K}_s$S.build.log 2>&1
echo "build rc=$? $(( $(date +%s)-t0 ))s" >> $WD/dyn/${K}_s$S.status
$WD/wt/research/tools/dyn38/gls38.sh $WD/dyn/${K}_s$S $WD/dyn/${K}_s$S/gls > $WD/dyn/${K}_s$S.gls.log 2>&1
echo "gls rc=$? $(( $(date +%s)-t0 ))s" >> $WD/dyn/${K}_s$S.status
