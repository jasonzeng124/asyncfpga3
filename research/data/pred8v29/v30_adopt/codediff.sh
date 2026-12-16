#!/bin/bash
# codediff.sh OUTDIR OLDCOMMIT SPEC... -- emit.py of OLDCOMMIT (a copy of bdc/ with its emit.py) against the working tree's,
# no caps in the environment, for each unique (MLIR, BDC_* env) of the specs (MLIR=- is the kernel's
# cloud/fixtures/frontend fixture) plus every suite form (frontend, frontend_u4, frontend_p8 of kernels.txt) with no knob;
# auto.py output shared. Prints same|DIFF per item.
R=/tmp/bot/repo; O=$1; C=$2; shift 2; mkdir -p $O
rm -rf $O/oldbdc; cp -r $R/bdc $O/oldbdc; git -C $R show $C:bdc/emit.py > $O/oldbdc/emit.py
{
for s in "$@"; do
  K=$(grep '^K=' $s | cut -d= -f2); M=$(grep '^MLIR=' $s | cut -d= -f2-)
  [ "$M" = - ] && M=cloud/fixtures/frontend/$K/comp/handshake_transformed.mlir
  E=$(grep '^ENV=' $s | cut -d= -f2- | tr ' ' '\n' | grep '^BDC_' | grep -v '^BDC_MAX_FUSE_NODES=\|^BDC_RING_FUSE_MAX=' | tr '\n' ' ')
  echo "$M|$E|$s"
done | sort -t'|' -k1,2 -u
for K in $(awk '{print $1}' $R/research/tools/suite/kernels.txt | grep -v '^#' | sort -u); do
  for F in frontend frontend_u4 frontend_p8; do X=cloud/fixtures/$F/$K/comp/handshake_transformed.mlir; [ -f $R/$X ] && echo "$X||$F/$K"; done
done
} > $O/items.txt
one() {
  IFS='|' read -r M E S <<< "$1"; h=$(echo "$M $E" | md5sum | cut -c1-10); d=$O/$h; mkdir -p $d
  cd $R/bdc
  env -u BDC_MAX_FUSE_NODES -u BDC_RING_FUSE_MAX $E python3 auto.py $R/$M $d/auto.mlir > $d/log 2>&1 || { echo "AUTO-FAILED $S"; return; }
  env -u BDC_MAX_FUSE_NODES -u BDC_RING_FUSE_MAX $E BDC_AUTO=1 python3 emit.py $d/auto.mlir --no-top -o $d/new.v >> $d/log 2>&1 || { echo "EMIT-FAILED $S"; return; }
  (cd $O/oldbdc && env -u BDC_MAX_FUSE_NODES -u BDC_RING_FUSE_MAX $E BDC_AUTO=1 python3 emit.py $d/auto.mlir --no-top -o $d/old.v >> $d/log 2>&1) || { echo "OLD-EMIT-FAILED $S"; return; }
  if cmp -s <(tail -n +2 $d/old.v) <(tail -n +2 $d/new.v); then echo "same $S"; else echo "DIFF $S links $(grep -c '^ *bd_link' $d/old.v) -> $(grep -c '^ *bd_link' $d/new.v)"; fi
}
export -f one; export R O
tr '\n' '\0' < $O/items.txt | xargs -0 -P 3 -I{} bash -c 'one "$1"' _ {}
