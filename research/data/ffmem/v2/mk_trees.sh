#!/bin/bash
# mk_trees.sh REPO [OUT] -- the five bdc trees em5.sh compares (helper ffm2): H = REPO's HEAD, HV1 = H + ffmem/ffm.patch,
# F2 = H + ffmem/v2/ffm2.patch, V0 = 8b5a9d81c4 (ffm_ab2's checkout), V1 = V0 + ffm.patch; fxV0 = 8b5a9d81c4's fixtures.
# Then: EM_TREES=OUT EM_HROOT=<a checkout at REPO's HEAD> xargs -P 2 -L 1 em5.sh < fxlist.txt  (fxlist: "TAG RELPATH")
set -eu; R=$1; T=${2:-/tmp/bot/tmp/ffm2/trees}; rm -rf $T; mkdir -p $T/H $T/V0 $T/fxV0
git -C $R archive HEAD bdc | tar -x -C $T/H
git -C $R archive 8b5a9d81c4 bdc | tar -x -C $T/V0
git -C $R archive 8b5a9d81c4 cloud/fixtures research/data/validation/fixtures research/data/autorw research/data/unroll8/fixtures | tar -x -C $T/fxV0
for p in HV1:H:research/data/ffmem/ffm.patch F2:H:research/data/ffmem/v2/ffm2.patch V1:V0:research/data/ffmem/ffm.patch; do
  IFS=: read -r t b f <<< "$p"; mkdir -p $T/$t; cp -r $T/$b/bdc $T/$t/; (cd $T/$t && patch -p1 -s < $R/$f); done
for t in H HV1 F2; do ln -sfn $R/cloud $T/$t/cloud; done; for t in V0 V1; do ln -sfn $T/fxV0/cloud $T/$t/cloud; done
echo "trees in $T"
