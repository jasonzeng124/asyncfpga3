#!/bin/bash
# build_dyn.sh FRONT K -- build38 + gls38 seed 1 into $WD/dyn/K_s1 (gen_cover's script; this worktree)
WD=$SHARED/helpers/gen_s5; FR=$1; K=$2; export TMPDIR=/tmp/bot/gs5_tmp
rm -rf $WD/dyn/${K}_s1 $WD/dyn/${K}_s1.status
t0=$(date +%s)
$WD/wt/research/tools/dyn38/build38.sh $SHARED/dyn38/$FR/$K $K $WD/dyn/${K}_s1 1 > $WD/dyn/${K}_s1.build.log 2>&1
echo "build rc=$? $(( $(date +%s)-t0 ))s" >> $WD/dyn/${K}_s1.status
$WD/wt/research/tools/dyn38/gls38.sh $WD/dyn/${K}_s1 $WD/dyn/${K}_s1/gls > $WD/dyn/${K}_s1.gls.log 2>&1
echo "gls rc=$? $(( $(date +%s)-t0 ))s" >> $WD/dyn/${K}_s1.status
