#!/bin/bash
# the rebuild samples, as the desk runs them: board_rebuild.sh on the spec (its BUILD's code), an empty routed-file cache;
# one lane = a CPU set + its own BQ_RUNS / rcache; routes run one after another
LANE=$1; CPUS=$2; shift 2
W=/tmp/bot/tmp/b80_wt; cd $W || exit 1
export TC=$SHARED/npnr/tc/m13 BD_NPNR_REQUIRE=a21 TMPDIR=/tmp/bot/tmp/b80_t BQ_RUNS=/tmp/bot/tmp/b80r_$LANE BQ_LANE=b80$LANE JOBS=2
export RCACHE_DIR=$BQ_RUNS/rcache
for N in "$@"; do
  L=/tmp/bot/tmp/b80w/sample_$N.log
  mkdir -p $RCACHE_DIR
  { echo "sample $N start $(date -u +%FT%TZ) TC=\$SHARED/npnr/tc/m13 nextpnr $(sha256sum $TC/openxc7/bin/nextpnr-xilinx | cut -c1-16) lane $LANE cpus $CPUS"
    cells/verify/toolchain.sh > /tmp/bot/tmp/b80w/sample_${N}_toolchain.txt 2>&1; echo "toolchain.sh rc=$?"
    /usr/bin/time -v taskset -c $CPUS research/tools/suite/board_rebuild.sh research/data/suite/board/v34c/src/$N.spec 2> /tmp/bot/tmp/b80w/sample_${N}_time.txt
    echo "rc=$? end $(date -u +%FT%TZ)"; grep -E 'Maximum resident|Elapsed' /tmp/bot/tmp/b80w/sample_${N}_time.txt; } > $L 2>&1
  K=$(sed -n 's/^K=//p' research/data/suite/board/v34c/src/$N.spec); S=$(sed -n 's/^SEED=//p' research/data/suite/board/v34c/src/$N.spec)
  rm -rf $BQ_RUNS/hw/bq_${K}_$S $BQ_RUNS/r/bq_${K}_$S $BQ_RUNS/sizer/bq_${K}_$S $RCACHE_DIR
done
echo "lane $LANE done $(date -u +%FT%TZ)"
