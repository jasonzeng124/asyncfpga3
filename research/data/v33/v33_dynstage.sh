#!/bin/bash
# v33_dynstage.sh FORM K... -- research/data/v32/v32_dynstage.sh for flow v33: stage Dynamatic's side of v33's changed inputs at
# $SHARED/dyn38/front_v33[_FORM]/K with research/tools/dynsame/front_same.sh (Dynamatic built from the SAME input as ours:
# PROGRAM 4.2; steps 4g / 4h rewrite the LLVM IR before Dynamatic's own lowering, so Dynamatic takes that input as it is).
# The input is the fixture flow v33 builds, committed at this checkout (a validation kernel's from
# research/data/validation/fixtures[_FORM], else cloud/fixtures[_FORM]); its md5 must be research/data/v33/dyn_tasks.txt's.
# Run where Dynamatic is built (not the farm), at a flow-v33 commit (it checks out HEAD in a scratch worktree).
# Writes K/input_md5.txt, the sha256 manifest research/data/v33/dyn/front_v33[_FORM]_manifest.sha256 and front_same.sh's
# lines in research/data/v33/dyn/front_v33[_FORM].txt. V33_STAGE_ROOT (default $SHARED/dyn38) moves the output root.
set -uo pipefail
F=$1; shift; R=$(cd "$(dirname "$0")/../../.." && pwd); V=$R/research/data/validation; D=$R/research/data/v33
SUF=; [ "$F" = x2 ] || SUF=_$F; OR=${V33_STAGE_ROOT:-$SHARED/dyn38}/front_v33$SUF
WT=${TMPDIR:-/tmp}/v33stage_$F; KS="$*"; [ -n "$KS" ] || { echo "usage: v33_dynstage.sh FORM K..."; exit 1; }
cd $R; rm -rf $WT; git worktree prune; git worktree add -q --detach $WT HEAD || exit 1
for K in $KS; do
  want=$(awk -v k=$K -v f=$F '$1 == k && $3 == f {print $5; exit}' $D/dyn_tasks.txt)
  if [ -d "$V/fixtures/frontend/$K" ]; then FD=$V/fixtures; else FD=$R/cloud/fixtures; fi
  mkdir -p $WT/build/frontend/$K/comp
  cp $FD/frontend/$K/comp/* $WT/build/frontend/$K/comp/ && { [ "$F" = x2 ] || cp $FD/frontend_$F/$K/comp/handshake_transformed.mlir $WT/build/frontend/$K/comp/; } || exit 1
  got=$(md5sum < $WT/build/frontend/$K/comp/handshake_transformed.mlir | cut -c1-8)
  [ -n "$want" ] && [ "$got" = "$want" ] || { echo "$K $F: input $got, dyn_tasks.txt wants '${want}': not staged"; continue; }
  [ -f $V/vec/$K.hex ] && cp $V/vec/$K.hex $WT/research/data/suite/vec/$K.hex
  [ -f $V/vec/$K.dyn.hex ] && { if [ -d $WT/kernels/$K ]; then cp $V/vec/$K.dyn.hex $WT/kernels/$K/vec.hex; else cp $V/vec/$K.dyn.hex $WT/research/data/suite/vec/$K.hex; fi; }
  echo $K >> $WT/ks.txt
done
[ -s $WT/ks.txt ] || { echo "nothing to stage"; exit 1; }
KS=$(cat $WT/ks.txt | tr '\n' ' ')
mkdir -p $D/dyn $OR; L=$D/dyn/front_v33${SUF}.txt; touch $L
( cd $WT && DYN=${DYN:-$HOME/dynamatic} DYN38_J=${DYN38_J:-2} bash research/tools/dynsame/front_same.sh $OR $KS ) > $L.new
for K in $KS; do md5sum < $WT/build/frontend/$K/comp/handshake_transformed.mlir | cut -c1-8 > $OR/$K/input_md5.txt; grep -v "^$K |" $L > $L.tmp; mv $L.tmp $L; done
sort $L $L.new > $L.tmp; mv $L.tmp $L; rm -f $L.new
( cd $OR && find . -type f | sort | xargs sha256sum ) > $D/dyn/front_v33${SUF}_manifest.sha256
echo "$F: $(grep -c '| ok |' $L) ok of $(grep -c . $L) staged at $OR; manifest $(wc -l < $D/dyn/front_v33${SUF}_manifest.sha256) lines"
cd $R; git worktree remove --force $WT; git worktree prune
