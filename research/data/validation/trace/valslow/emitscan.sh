#!/bin/bash
# emitscan.sh OUTDIR -- bdc/emit.py on every kernel's fixture (the 37 of headline38/ours_v30.tsv + the validation set),
# BDC_AUTO=1 plus the validation specs' BDC knobs (the flow's), stderr kept: the emitter's own decisions per kernel
# (BDC_STORE_LOOPTOKEN per-block join kept / loop token; BDC_MEM_2PORT one / two ports; link fast fall; ...).
# Fixture: the validation one for validation kernels (form x2 unless named), cloud/fixtures/frontend for the 37
# (x2 fixture: the per-kernel form's handshake is not used, so x4 / p8 kernels' unrolled memory shape may differ).
R=$SHARED/helpers/valslow/wt; O=$1; mkdir -p $O; cd $R/cells
ENVK="BDC_AUTO=1 BDC_AUTO_REWRITES=0 BDC_MEM_FASTFALL=2 BDC_SHIFT_MASK=1 BDC_STORE_LOOPTOKEN=2 BDC_MEM_TOKLINK=1 BDC_STORE_LOOPTOKEN_FIFO=3 BDC_MEM_2PORT=1 BDC_STORE_OPLINK=2 BDC_MEM_TOKLINK_DEPTH=2 BDC_STORE_LOOPTOKEN_MC=1"
V=$(ls $R/research/data/validation/specs/x2/ | sed "s/_s[0-9].*//" | sort -u)
H=$(awk -F'\t' 'NR>1{print $4}' $R/research/data/headline38/ours_v30.tsv | sort -u)
for K in $V $H; do
  M=$R/research/data/validation/fixtures/frontend/$K/comp/handshake_transformed.mlir; set=val
  [ -f $M ] || { M=$R/cloud/fixtures/frontend/$K/comp/handshake_transformed.mlir; set=h37; }
  [ -f $M ] || { echo "$K: no fixture" >> $O/missing.txt; continue; }
  env $ENVK timeout 300 python3 ../bdc/emit.py $M --no-top --host-mem -o $O/$K.v > /dev/null 2> $O/$K.err
  echo "$set $K rc=$?" >> $O/rc.txt
done
