#!/bin/bash
# run.sh -- emission of every suite form (base, u4, p8 fixtures of the suite's kernels) at the default caps and at
# BDC_MAX_FUSE_NODES=128 BDC_RING_FUSE_MAX=128; prints kernel form same|DIFF (links / lines each)
R=/tmp/bot/repo; O=/tmp/bot/p8/capdiff; cd $R/bdc
one() {
  local K=$1 F=$2 FX=$3 d=$O/$2_$1; mkdir -p $d
  python3 auto.py "$FX" $d/auto.mlir > $d/log 2>&1 || { echo "$K $F auto-failed"; return; }
  BDC_AUTO=1 python3 emit.py $d/auto.mlir --no-top -o $d/a.v >> $d/log 2>&1 || { echo "$K $F emit-failed"; return; }
  BDC_AUTO=1 BDC_MAX_FUSE_NODES=128 BDC_RING_FUSE_MAX=128 python3 emit.py $d/auto.mlir --no-top -o $d/b.v >> $d/log 2>&1 || { echo "$K $F emit128-failed"; return; }
  if cmp -s <(tail -n +2 $d/a.v) <(tail -n +2 $d/b.v); then echo "$K $F same"; else echo "$K $F DIFF links $(grep -c '^ *bd_link' $d/a.v) -> $(grep -c '^ *bd_link' $d/b.v) lines $(wc -l < $d/a.v) -> $(wc -l < $d/b.v)"; fi
}
export -f one; export O
for K in $(awk '{print $1}' $R/research/tools/suite/kernels.txt | grep -v '^#' | sort -u); do
  for F in frontend frontend_u4 frontend_p8; do X=$R/cloud/fixtures/$F/$K/comp/handshake_transformed.mlir; [ -f $X ] && echo "$K $F $X"; done
done | xargs -P 3 -L1 bash -c 'one "$0" "$1" "$2"'
