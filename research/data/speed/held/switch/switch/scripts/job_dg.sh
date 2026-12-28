#!/bin/bash
# job_dg.sh -- the gendyn campaign body (research/data/speed/gen/suite/dyn/dg_task.sh) at the SWITCHED tree (r2), one route:
# part a 136 = lfsrfind s1 x2 (ref dynedge38_v20s_c/5, 8acc13adfc's pipeline). It runs the tree's own gls38.sh (gensim
# build), edge38.sh + sweep38.sh as they are (switched: no patch), builds its vvp reference image itself, compares rows /
# edge / flip with the reference and a fresh vvp at EDGE / FIRST_FAIL + a net trace. Expected: status=SAME.
SHARED=/orcd/scratch/orcd/012/zjason/afpga/shared; WD=$SHARED/helpers/gen_switch; cd $WD/wt
export SHARED TMPDIR=/tmp/bot/tmp/gen_switch PATH=$WD/shim:$PATH SHIM_LOG=$WD/shim/dg.log TC=$HOME/dev2/lib/fpgatoolchain JOBS=1
O=$WD/dg/a136; rm -rf $O; mkdir -p $WD/dg
/usr/bin/time -f "%e %U %S %M" -o $WD/dg/a136.time research/data/speed/gen/suite/dyn/dg_task.sh a 136 $O > $WD/dg/a136.out 2>&1
echo "rc $?" >> $WD/dg/a136.time
echo DONE > $WD/tmp/dg.done
