#!/bin/bash
# rebuild.sh NAME LANE CPUS -- board_rebuild.sh on bfspec/NAME.spec in lane LANE (own BQ_RUNS), pinned to CPUS (taskset),
# with the nextpnr the route was built with (a21 for v34.1b wave 1 at 76f27c5b1, m11 for wave 2)
set -uo pipefail
N=$1; L=$2; C=$3; WT=/tmp/bot/tmp/bf/wt; SP=$WT/bfspec/$N.spec
case $(sed -n 's/^BUILD=//p' "$SP") in 76f27c5b1) export TC=$SHARED/research_tc/npnr_a21;; *) export TC=$SHARED/npnr/tc/m11;; esac
export BD_NPNR_REQUIRE=a21 BQ_RUNS=/tmp/bot/tmp/bf/bq_$L BQ_LANE=$L TMPDIR=/tmp/bot/tmp/bf/t COLUMNS=1000
mkdir -p "$BQ_RUNS" /tmp/bot/tmp/bf/log
cd "$WT" && { echo "rebuild $N lane $L cpus $C TC $TC nextpnr $(sha256sum $TC/openxc7/bin/nextpnr-xilinx | cut -c1-16) start $(date -u +%FT%TZ)";
  taskset -c "$C" nice -n 5 research/tools/suite/board_rebuild.sh "$SP"; echo "rc=$? end $(date -u +%FT%TZ)"; } > /tmp/bot/tmp/bf/log/rb_$N.log 2>&1
