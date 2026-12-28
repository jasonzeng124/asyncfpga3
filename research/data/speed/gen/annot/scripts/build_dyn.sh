#!/bin/bash
# build_dyn.sh NAME FRONT K S MANIFEST -- build38.sh of one Dynamatic route in my own dir (TC default = Dynamatic image's nextpnr)
set -uo pipefail
NAME=$1; FRONT=$2; K=$3; S=$4; MF=$5
SH=/orcd/scratch/orcd/012/zjason/afpga/shared; WT=$SH/helpers/gen_annot/wt
export TMPDIR=/tmp/bot/tmp/gen_annot
OUTD=/tmp/bot/tmp/gen_annot/dyn/$NAME; rm -rf $OUTD; mkdir -p $OUTD
cd $WT
grep " \./$K/" $MF > $OUTD/manifest_$K.sha256
( cd $SH/dyn38/$FRONT && sha256sum -c --quiet $OUTD/manifest_$K.sha256 ) > $OUTD/manifest.txt 2>&1 || { echo "MANIFEST FAILED" >> $OUTD/manifest.txt; exit 1; }
echo "start $(date -u +%FT%TZ)" > $OUTD/run.txt
research/tools/dyn38/build38.sh $SH/dyn38/$FRONT/$K $K $OUTD/dyn38/${K}_s$S $S > $OUTD/build.log 2>&1
echo "end $(date -u +%FT%TZ) rc=$?" >> $OUTD/run.txt
