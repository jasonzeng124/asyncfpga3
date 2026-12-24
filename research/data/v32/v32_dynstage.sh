#!/bin/bash
# v32_dynstage.sh FORM K... -- stage Dynamatic's side of flow v32's changed inputs (research/data/v32/README.md "Dynamatic
# side") at $SHARED/dyn38/front_v32[_FORM]/K with research/tools/dynsame/front_same.sh (Dynamatic built from the SAME input
# as ours), as research/data/validation/vstage.sh does for the validation set; run where Dynamatic is built (not the farm).
# The input is the fixture flow v32 builds: the committed one at this checkout (a validation kernel's from
# research/data/validation/fixtures[_FORM], else cloud/fixtures[_FORM]), or, before a frontend candidate has landed,
# V32_FX_FROM=DIR holding DIR/K/comp/ made by that candidate's frontend (then the md5 must still be dyn_tasks.txt's).
# V32_DYN_TASKS=FILE: take the expected md5s from FILE (a dyn_tasks.txt mk_v32.py wrote for another ADOPTED set; staging is per
# kernel and input, so a kernel staged for one set serves every set in which it has that input).
# Writes K/input_md5.txt (the input's md5, 8 hex: v32_dyn.sh refuses a staged export of another input), the sha256 manifest
# research/data/v32/dyn/front_v32[_FORM]_manifest.sha256 and front_same.sh's lines in research/data/v32/dyn/front_v32[_FORM].txt.
set -uo pipefail
F=$1; shift; R=$(cd "$(dirname "$0")/../../.." && pwd); V=$R/research/data/validation; D=$R/research/data/v32
SUF=; [ "$F" = x2 ] || SUF=_$F; OR=${V32_STAGE_ROOT:-$SHARED/dyn38}/front_v32$SUF
WT=${TMPDIR:-/tmp}/v32stage_$F; KS="$*"; [ -n "$KS" ] || { echo "usage: v32_dynstage.sh FORM K..."; exit 1; }
cd $R; rm -rf $WT; git worktree prune; git worktree add -q --detach $WT HEAD || exit 1
for K in $KS; do
  want=$(awk -v k=$K -v f=$F '$1 == k && $3 == f {print $5; exit}' ${V32_DYN_TASKS:-$D/dyn_tasks.txt})
  if [ -d "$V/fixtures/frontend/$K" ]; then FD=$V/fixtures; else FD=$R/cloud/fixtures; fi
  mkdir -p $WT/build/frontend/$K/comp
  if [ -n "${V32_FX_FROM:-}" ]; then cp "$V32_FX_FROM/$K/comp/"* $WT/build/frontend/$K/comp/ || exit 1
  else cp $FD/frontend/$K/comp/* $WT/build/frontend/$K/comp/ && { [ "$F" = x2 ] || cp $FD/frontend_$F/$K/comp/handshake_transformed.mlir $WT/build/frontend/$K/comp/; } || exit 1; fi
  got=$(md5sum < $WT/build/frontend/$K/comp/handshake_transformed.mlir | cut -c1-8)
  [ -n "$want" ] && [ "$got" = "$want" ] || { echo "$K $F: input $got, dyn_tasks.txt wants '${want}': not staged"; continue; }
  [ -f $V/vec/$K.hex ] && cp $V/vec/$K.hex $WT/research/data/suite/vec/$K.hex
  [ -f $V/vec/$K.dyn.hex ] && { if [ -d $WT/kernels/$K ]; then cp $V/vec/$K.dyn.hex $WT/kernels/$K/vec.hex; else cp $V/vec/$K.dyn.hex $WT/research/data/suite/vec/$K.hex; fi; }
  echo $K >> $WT/ks.txt
done
[ -s $WT/ks.txt ] || { echo "nothing to stage"; exit 1; }
KS=$(cat $WT/ks.txt | tr '\n' ' ')
mkdir -p $D/dyn $OR; L=$D/dyn/front_v32${SUF}.txt; touch $L
( cd $WT && DYN=${DYN:-$HOME/dynamatic} DYN38_J=${DYN38_J:-2} bash research/tools/dynsame/front_same.sh $OR $KS ) > $L.new
for K in $KS; do md5sum < $WT/build/frontend/$K/comp/handshake_transformed.mlir | cut -c1-8 > $OR/$K/input_md5.txt; grep -v "^$K |" $L > $L.tmp; mv $L.tmp $L; done
sort $L $L.new > $L.tmp; mv $L.tmp $L; rm -f $L.new
( cd $OR && find . -type f | sort | xargs sha256sum ) > $D/dyn/front_v32${SUF}_manifest.sha256
echo "$F: $(grep -c '| ok |' $L) ok of $(grep -c . $L) staged at $OR; manifest $(wc -l < $D/dyn/front_v32${SUF}_manifest.sha256) lines"
cd $R; git worktree remove --force $WT; git worktree prune
