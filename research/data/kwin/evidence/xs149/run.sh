#!/bin/bash
D=/tmp/bot/tmp/xs149; cd $D/wt; T0=$(date +%s)
TASK=149 OUT=$D/out RUNS=$D/runs JOBS=2 TMPDIR=$D/tmp GENSIM_SHADOW=force bash research/cluster/requests/kwin_ship.sh > $D/body.log 2>&1
echo "rc=$? wall=$(( $(date +%s) - T0 ))s"; head -c 600 $D/out/result.txt; echo; cat $D/out/verdict_smax.txt 2>/dev/null | head -3
