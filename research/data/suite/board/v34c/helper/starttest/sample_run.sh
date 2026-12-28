#!/bin/bash
# the rebuild sample, as the desk runs it: board_rebuild.sh on the spec, its BUILD's code, an empty routed-file cache
N=$1; W=/tmp/bot/tmp/b80_wt; L=/tmp/bot/tmp/b80w/sample_$N.log
cd $W || exit 1
export TC=$SHARED/npnr/tc/m13 BD_NPNR_REQUIRE=a21 TMPDIR=/tmp/bot/tmp/b80_t RCACHE_DIR=/tmp/bot/tmp/b80r/rcache BQ_RUNS=/tmp/bot/tmp/b80r BQ_LANE=b80r JOBS=2
{ echo "sample $N start $(date -u +%FT%TZ) TC=\$SHARED/npnr/tc/m13 nextpnr $(sha256sum $TC/openxc7/bin/nextpnr-xilinx | cut -c1-16)"
  cells/verify/toolchain.sh > /tmp/bot/tmp/b80w/sample_toolchain.txt 2>&1; echo "toolchain.sh rc=$?"
  /usr/bin/time -v taskset -c 58,60,122,124 research/tools/suite/board_rebuild.sh research/data/suite/board/v34c/src/$N.spec 2> /tmp/bot/tmp/b80w/sample_${N}_time.txt
  echo "rc=$? end $(date -u +%FT%TZ)"; grep -E 'Maximum resident|Elapsed' /tmp/bot/tmp/b80w/sample_${N}_time.txt; } > $L 2>&1
