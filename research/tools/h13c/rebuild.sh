#!/bin/bash
# rebuild.sh NAME LANE CPUS -- board_rebuild.sh on bfspec/NAME.spec (wt_h13e) in lane LANE, pinned to CPUS, with the
# nextpnr the route was built with (a21 for v34 wave 1 builds, m11 for wave 2), as benchfall's rebuild.sh
set -uo pipefail
N=$1; L=$2; C=$3; WT=/tmp/bot/tmp/wt_h13e; SP=$WT/bfspec/$N.spec
SH=/orcd/scratch/orcd/012/zjason/afpga/shared
case $(sed -n 's/^BUILD=//p' "$SP") in 76f27c5b1|07769fc05) export TC=$SH/research_tc/npnr_a21;; *) export TC=$SH/npnr/tc/m11;; esac
export SHARED=$SH BD_NPNR_REQUIRE=a21 BQ_RUNS=/tmp/bot/tmp/h13c/bq_$L BQ_LANE=$L TMPDIR=/tmp/bot/tmp/h13c_t/$L COLUMNS=1000
mkdir -p "$BQ_RUNS" "$TMPDIR" /tmp/bot/tmp/h13c/rblog
cd "$WT" && { echo "rebuild $N lane $L cpus $C TC $TC nextpnr $(sha256sum $TC/openxc7/bin/nextpnr-xilinx | cut -c1-16) start $(date -u +%FT%TZ)";
  taskset -c "$C" nice -n 5 research/tools/suite/board_rebuild.sh "$SP"; echo "rc=$? end $(date -u +%FT%TZ)"; } > /tmp/bot/tmp/h13c/rblog/rb_$N.log 2>&1
