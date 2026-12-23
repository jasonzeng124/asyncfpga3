#!/usr/bin/env bash
# fbone.sh TREE_A ENV_A TREE_B ENV_B KERNEL TAG : compile KERNEL in tree A with env A and in tree B with env B,
# copy each build/frontend/K to /tmp/fb/TAG/K/{a,b}, and diff them (ignoring exitmerge.txt and temp paths).
set -u
TA=$1; EA=$2; TB=$3; EB=$4; K=$5; TAG=$6; D=/tmp/fb/$TAG/$K; rm -rf $D; mkdir -p $D
( cd $TA && env -u FE_EXITMERGE $EA bash bdc/frontend.sh $K > $D/a.log 2>&1; echo $? > $D/a.rc; cp -r build/frontend/$K $D/a 2>/dev/null )
( cd $TB && env -u FE_EXITMERGE $EB bash bdc/frontend.sh $K > $D/b.log 2>&1; echo $? > $D/b.rc; cp -r build/frontend/$K $D/b 2>/dev/null )
nd=$(diff -r -x exitmerge.txt -I '/tmp/' -I 'ModuleID' $D/a $D/b 2>&1 | grep -c '^diff\|^Only\|^[<>]')
fb=$(grep -c 'compiling again without 4h' $D/a.log)
em=$(grep '^fe_exitmerge:' $D/a.log | tail -1 | cut -c1-90)
echo "$K rcA=$(cat $D/a.rc) rcB=$(cat $D/b.rc) fallback=$fb difflines=$nd :: $em"
