#!/bin/bash
# vstage.sh FORM [K...] -- stage Dynamatic's side of the validation kernels for one form (x2 / u4 / p8 / u8) at
# $SHARED/dyn38/front_val[_FORM]/K with research/tools/dynsame/front_same.sh (Dynamatic built from the SAME input as ours:
# the validation fixture placed as build/frontend/K in a scratch worktree at HEAD), then a sha256 manifest of every staged
# file, research/data/validation/dyn/front_val[_FORM]_manifest.sha256 (as front_u8b_manifest.sha256), and the
# front_same.sh lines in research/data/validation/dyn/front_val[_FORM].txt.  Kernels: every one with a fixture in that form.
set -uo pipefail
F=$1; R=/tmp/bot/repo; V=$R/research/data/validation; WT=/tmp/bot/vstage_$F
SUF=; [ "$F" = x2 ] || SUF=_$F; FD=$V/fixtures/frontend$SUF; OR=$SHARED/dyn38/front_val$SUF
shift; KS=${*:-$(ls $FD)}; [ -n "$KS" ] || { echo "no fixtures in $FD"; exit 1; }
cd $R; rm -rf $WT; git worktree prune; git worktree add -q --detach $WT HEAD || exit 1
for K in $KS; do mkdir -p $WT/build/frontend/$K/comp; cp $V/fixtures/frontend/$K/comp/* $WT/build/frontend/$K/comp/
  [ "$F" = x2 ] || cp $FD/$K/comp/handshake_transformed.mlir $WT/build/frontend/$K/comp/handshake_transformed.mlir
  [ -f $V/vec/$K.hex ] && cp $V/vec/$K.hex $WT/research/data/suite/vec/$K.hex
  # Dynamatic's pipeline reads some inputs only in another layout (vec/K.dyn.hex: the same calls; its header says why)
  [ -f $V/vec/$K.dyn.hex ] && { if [ -d $WT/kernels/$K ]; then cp $V/vec/$K.dyn.hex $WT/kernels/$K/vec.hex; else cp $V/vec/$K.dyn.hex $WT/research/data/suite/vec/$K.hex; fi; }; done
mkdir -p $V/dyn $OR; for K in $KS; do rm -rf $OR/$K; done; L=$V/dyn/front_val${SUF}.txt; touch $L
( cd $WT && DYN=$HOME/dynamatic DYN38_J=${DYN38_J:-4} TMPDIR=/tmp/bot/tmp bash research/tools/dynsame/front_same.sh $OR $KS ) > $L.new
for K in $KS; do grep -v "^$K |" $L > $L.tmp; mv $L.tmp $L; done
sort $L $L.new > $L.tmp; mv $L.tmp $L; rm -f $L.new
( cd $OR && find . -type f | sort | xargs sha256sum ) > $V/dyn/front_val${SUF}_manifest.sha256
echo "$F: $(grep -c '| ok |' $L) ok of $(grep -c . $L) staged; manifest $(wc -l < $V/dyn/front_val${SUF}_manifest.sha256) lines"
cd $R; git worktree remove --force $WT; git worktree prune
