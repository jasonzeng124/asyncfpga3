#!/bin/bash
# rebuild.sh NAME [REPO] -- board_rebuild.sh of the firffm spec research/data/ffmem/firffm/specs/NAME.spec, run from REPO
# (default: the arm worktree /tmp/bot/tmp/firffm/wt_ffm = 8b5a9d81c4 + ffm.patch committed locally, as ffm_ab.sh's arm;
# its build/frontend/edn_fir = research/data/validation/fixtures/frontend_u4/edn_fir, the u4 form's MLIR).
# INPLACE sizer, TC=npnr_a18, BQ_FASM_REPORT=1 (the specs name no fasm: the bits are checked by P at the flow's
# column, pc.sh worst). Work: /tmp/bot/tmp/firffm/bq/NAME. Appends the sdf check to $WD/rebuild.log.
set -uo pipefail
SHARED=${SHARED:-/orcd/scratch/orcd/012/zjason/afpga/shared}; WD=$SHARED/helpers/firffm
N=$1; REPO=${2:-/tmp/bot/tmp/firffm/wt_ffm}; SPEC=research/data/ffmem/firffm/specs/$N.spec
cd $REPO || exit 1
export TC=$SHARED/research_tc/npnr_a18 TMPDIR=/tmp/bot/tmp/firffm/tmp BQ_FASM_REPORT=1; mkdir -p $TMPDIR
unset NEXTPNR_ASYNC_GRAPH BDC_LINK_FASTFALL
B=/tmp/bot/tmp/firffm/bq/$N; rm -rf $B; mkdir -p $B
t0=$(date -u +%s)
BQ_RUNS=$B BQ_LANE=ff_$N research/tools/suite/board_rebuild.sh $SPEC > $B/rebuild.txt 2>&1 < /dev/null
K=$(sed -n 's/^K=//p' $SPEC); S=$(sed -n 's/^SEED=//p' $SPEC); WS=$(sed -n 's/^SDF=//p' $SPEC); H=$B/hw/bq_${K}_$S
got=$(md5sum < $H/${K}_bench_gen.sdf 2>/dev/null | cut -c1-8)
echo "$(date -u +%FT%TZ) $N repo $(git -C $REPO log -1 --format=%h) spec_sdf=$WS got=$got $( [ "$got" = "$WS" ] && echo MATCH || echo MISMATCH) $(( $(date -u +%s) - t0 ))s :: $(tail -1 $B/rebuild.txt | cut -c1-200)" >> $WD/rebuild.log
