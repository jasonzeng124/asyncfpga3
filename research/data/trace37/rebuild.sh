#!/bin/bash
# rebuild.sh SPEC K S -- board_rebuild.sh of a shipped v30 spec (ours_v30.tsv's spec column, a repo path) in the helper
# worktree (INPLACE sizer, spec ENV, TC=npnr_a18); checks the sdf md5 against the spec -> $WD/rebuild.log.
# Work: $WD/bq/K_sS. TMPDIR local (yosys abc hangs with TMPDIR on the scratch NFS). Adapted from valslow's rebuild.sh.
set -uo pipefail
WD=$SHARED/helpers/trace37; SPEC=$1; K=$2; S=$3
cd $WD/wt
export TC=$SHARED/research_tc/npnr_a18 TMPDIR=/tmp/bot/tmp/trace37 BQ_FASM_REPORT=1
unset NEXTPNR_ASYNC_GRAPH
B=$WD/bq/${K}_s$S; mkdir -p $B
BQ_RUNS=$B BQ_LANE=t37_${K}_$S research/tools/suite/board_rebuild.sh $SPEC > $B/rebuild.txt 2>&1 < /dev/null
WS=$(sed -n 's/^SDF=//p' $SPEC); H=$B/hw/bq_${K}_$S
got=$(md5sum < $H/${K}_bench_gen.sdf | cut -c1-8)
echo "$(date -u +%FT%TZ) $K s$S spec_sdf=$WS got=$got $( [ "$got" = "$WS" ] && echo MATCH || echo MISMATCH) $(tail -1 $B/rebuild.txt | cut -c1-200)" >> $WD/rebuild.log
