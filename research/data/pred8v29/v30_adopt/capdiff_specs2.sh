#!/bin/bash
# capdiff_specs2.sh OUTDIR SPEC... -- for each unique (kernel, MLIR, BDC_* env) among the specs (MLIR=- is the kernel's
# cloud/fixtures/frontend fixture): auto.py + emit.py (BDC_AUTO=1 --no-top) at the default caps and at
# BDC_MAX_FUSE_NODES=128 BDC_RING_FUSE_MAX=128, the two netlists compared less their header line
R=/tmp/bot/repo; O=$1; shift; mkdir -p $O
for s in "$@"; do
  K=$(grep '^K=' $s | cut -d= -f2); M=$(grep '^MLIR=' $s | cut -d= -f2-)
  [ "$M" = - ] && M=cloud/fixtures/frontend/$K/comp/handshake_transformed.mlir
  E=$(grep '^ENV=' $s | cut -d= -f2- | tr ' ' '\n' | grep '^BDC_' | tr '\n' ' ')
  echo "$M|$E|$s"
done | sort -t'|' -k1,2 -u > $O/tuples.txt
one() {
  IFS='|' read -r M E S <<< "$1"; h=$(echo "$M $E" | md5sum | cut -c1-10); d=$O/$h; mkdir -p $d
  cd $R/bdc
  env $E python3 auto.py $R/$M $d/auto.mlir > $d/log 2>&1 || { echo "AUTO-FAILED $S"; return; }
  env $E BDC_AUTO=1 python3 emit.py $d/auto.mlir --no-top -o $d/a.v >> $d/log 2>&1 || { echo "EMIT-FAILED $S"; return; }
  env $E BDC_AUTO=1 BDC_MAX_FUSE_NODES=128 BDC_RING_FUSE_MAX=128 python3 emit.py $d/auto.mlir --no-top -o $d/b.v >> $d/log 2>&1 || { echo "EMIT128-FAILED $S"; return; }
  if cmp -s <(tail -n +2 $d/a.v) <(tail -n +2 $d/b.v); then echo "same $(md5sum < $d/a.v | cut -c1-8) $S"; else echo "DIFF $S"; fi
}
export -f one; export R O
tr '\n' '\0' < $O/tuples.txt | xargs -0 -P 2 -I{} bash -c 'one "$1"' _ {}
