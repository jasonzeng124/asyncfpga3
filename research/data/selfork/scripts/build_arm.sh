#!/bin/bash
# build_arm.sh TAG SPEC -- the flow's INPLACE rebuild of SPEC (board_rebuild_nc.sh: sdf / fasm reported, not checked)
# from the selfork worktree commit (lane2.sh checks out its HEAD), toolchain checked first; log in OUT/TAG/.
set -uo pipefail
TAG=$1; SPEC=$(readlink -f $2); B=/tmp/bot/tmp/selfork; R=$B/wt
export TMPDIR=$B/tmp TC=$SHARED/research_tc/npnr_a18
mkdir -p $TMPDIR
export BQ_RUNS=$B/runs_$TAG BQ_LANE=sf$TAG BQ_FASM_REPORT=1 RUNS=$B/runs_$TAG
O=$B/out/$TAG; mkdir -p $O
echo "$(date -u +%FT%TZ) start $TAG $SPEC wt $(git -C $R rev-parse --short HEAD)" >> $O/log.txt
TC=$TC BD_TOOLCHAIN_LOG=/dev/null $R/cells/verify/toolchain.sh > $O/toolchain.txt 2>&1 || { echo "toolchain FAILED" >> $O/log.txt; exit 1; }
echo "toolchain ok nextpnr $(sha256sum $TC/openxc7/bin/nextpnr-xilinx | cut -c1-16)" >> $O/log.txt
nice -n 5 $R/research/tools/suite/board_rebuild_nc.sh $SPEC > $O/rebuild.txt 2>&1; rc=$?
echo "$(date -u +%FT%TZ) rebuild rc=$rc $(tail -2 $O/rebuild.txt | tr '\n' ' ')" >> $O/log.txt
