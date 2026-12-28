#!/bin/bash
# rebuild.sh SPEC K S -- board_rebuild.sh of a shipped v30 spec (ours_v30.tsv's spec column, a repo path) in the helper
# worktree (INPLACE sizer, spec ENV, TC=npnr_a18); checks the sdf md5 against the spec -> $WD/rebuild.log.
# trace37's script with one change: the work (BQ_RUNS, incl. the ~35k-file lane worktree) is on local /tmp
# (/tmp/bot/tmp/trace38/bq/K_sS, scratch has a file-count quota); afterwards hw/ and the sizer's last round are copied to
# $WD/bq/K_sS (what mkedge.sh reads) and the lane worktree is removed (rm + git worktree prune on one line).
# Needs $WD/wt/build/frontend (untracked; copied from /tmp/bot/repo/build/frontend, identical to cloud/fixtures/frontend
# for the five kernels; the spec's MLIR overrides the kernel's handshake_transformed.mlir).
set -uo pipefail
WD=$SHARED/helpers/trace38; SPEC=$1; K=$2; S=$3
cd $WD/wt
export TC=$SHARED/research_tc/npnr_a18 TMPDIR=/tmp/bot/tmp/trace38 BQ_FASM_REPORT=1
unset NEXTPNR_ASYNC_GRAPH
L=/tmp/bot/tmp/trace38/bq/${K}_s$S; B=$WD/bq/${K}_s$S; mkdir -p $L $B
BQ_RUNS=$L BQ_LANE=t38_${K}_$S research/tools/suite/board_rebuild.sh $SPEC > $B/rebuild.txt 2>&1 < /dev/null
WS=$(sed -n 's/^SDF=//p' $SPEC); H=$L/hw/bq_${K}_$S
got=$(md5sum < $H/${K}_bench_gen.sdf | cut -c1-8)
mkdir -p $B/hw $B/sizer; cp -r $H $B/hw/; ZL=$(ls -d $L/sizer/bq_${K}_$S/r[0-9]* 2>/dev/null | sort -V | tail -1)
[ -n "$ZL" ] && cp $ZL/sizes.vh $B/sizer/sizes_$(basename $ZL).vh 2>/dev/null
cp $L/*.build.txt $B/ 2>/dev/null
rm -rf $L/wt; git -C /tmp/bot/repo worktree prune
echo "$(date -u +%FT%TZ) $K s$S spec_sdf=$WS got=$got $( [ "$got" = "$WS" ] && echo MATCH || echo MISMATCH) $(tail -1 $B/rebuild.txt | cut -c1-200)" >> $WD/rebuild.log
