#!/usr/bin/env bash
# T266: fusion_caps.py over every fixture of DIR (default: NEW's cloud/fixtures/*/*) x the 64 combinations of the six
# fusion-affecting flags (BDC_CONST_DATA, BDC_FORK_FUSION, BDC_CAST_FUSE, BDC_FORK_DEDUP, BDC_RING_FUSE 0/2, BDC_SIBLING_FUSE)
# on top of the flow env (BDC_AUTO=1 ...).  auto.py (reads only BDC_AUTO / BDC_AUTO_REWRITES) runs once per fixture.
# usage: fc_all.sh OUTFILE [GLOB]   (P parallel, default 14; COMBOS=flow: the flow's combination only)
O=$1; G=${2:-/tmp/bot/w_new/cloud/fixtures/*/*/comp/handshake_transformed.mlir}; P=${P:-14}
NEW=/tmp/bot/w_new; T=$(dirname $(readlink -f $0)); W=/tmp/bot/t266/fc; mkdir -p $W
FLOW="BDC_AUTO=1 BDC_AUTO_REWRITES=0 BDC_MEM_FASTFALL=2 BDC_SHIFT_MASK=1 BDC_STORE_LOOPTOKEN=2 BDC_MEM_TOKLINK=1 BDC_STORE_LOOPTOKEN_FIFO=3 BDC_MEM_2PORT=1 BDC_STORE_OPLINK=2 BDC_MEM_TOKLINK_DEPTH=2 BDC_STORE_LOOPTOKEN_MC=1"
for fx in $G; do
  case $fx in */comp/handshake_transformed.mlir) n=$(echo $fx | awk -F/ '{print $(NF-3)"/"$(NF-2)}');; *) n=fz/$(basename $fx .mlir);; esac
  a=$W/$(echo $n | tr / _).auto.mlir
  [ -s $a ] || (cd $NEW && env -i PATH=$PATH HOME=$HOME $FLOW python3 bdc/auto.py $fx $a > /dev/null 2>&1) || { echo "$n|auto | AUTO-FAILED" >> $O; continue; }
  if [ "${COMBOS:-all}" = flow ]; then echo "$a $n|cd0.ff1.cf1.dd0.rf2.sf1 BDC_CONST_DATA=0 BDC_FORK_FUSION=1 BDC_CAST_FUSE=1 BDC_FORK_DEDUP=0 BDC_RING_FUSE=2 BDC_SIBLING_FUSE=1"; continue; fi
  for cd in 0 1; do for ff in 0 1; do for cf in 0 1; do for dd in 0 1; do for rf in 0 2; do for sf in 0 1; do
    echo "$a $n|cd$cd.ff$ff.cf$cf.dd$dd.rf$rf.sf$sf BDC_CONST_DATA=$cd BDC_FORK_FUSION=$ff BDC_CAST_FUSE=$cf BDC_FORK_DEDUP=$dd BDC_RING_FUSE=$rf BDC_SIBLING_FUSE=$sf"
  done; done; done; done; done; done
done > $W/jobs.$(basename $O)
cat $W/jobs.$(basename $O) | xargs -P $P -L1 bash -c 'a=$0; tag=$1; shift; env -i PATH=$PATH HOME=$HOME '"$FLOW"' "$@" timeout 900 python3 '"$T"'/fusion_caps.py '"$NEW"' $a "$tag" 2>/dev/null | tail -1 || echo "$tag | TIMEOUT"' >> $O
echo FCDONE >> $O
