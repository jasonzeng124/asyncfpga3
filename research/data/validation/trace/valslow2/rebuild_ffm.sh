#!/bin/bash
# rebuild.sh FORM K S -- board_rebuild.sh of a validation spec in the helper worktree, as vedge.sh / edge_task.sh do
# (INPLACE spec: board_rebuild.sh with the sizer); checks the sdf md5 against the spec. Work: $WD/bq/K_sS
set -uo pipefail
WD=$SHARED/helpers/valslow2; F=$1; K=$2; S=$3
cd $WD/wtf
SPEC=research/data/validation/specs/$F/${K}_s$S.spec
export TC=$SHARED/research_tc/npnr_a18 TMPDIR=/tmp/bot/tmp/valslow2 BQ_FASM_REPORT=1   # NOT on NFS: yosys 0.62 abc hangs with TMPDIR on the scratch NFS (reproduced 12-22 01:56)
unset NEXTPNR_ASYNC_GRAPH
B=$WD/bqf/${K}_s$S; mkdir -p $B
BQ_RUNS=$B BQ_LANE=vf_${K}_$S research/tools/suite/board_rebuild.sh $SPEC > $B/rebuild.txt 2>&1 < /dev/null
WS=$(sed -n 's/^SDF=//p' $SPEC); H=$B/hw/bq_${K}_$S
got=$(md5sum < $H/${K}_bench_gen.sdf | cut -c1-8)
echo "$(date -u +%FT%TZ) $F $K s$S spec_sdf=$WS got=$got $( [ "$got" = "$WS" ] && echo MATCH || echo MISMATCH) $(tail -1 $B/rebuild.txt | cut -c1-200)" >> $WD/rebuild_ffm.log
