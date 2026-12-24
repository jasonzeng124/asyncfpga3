#!/bin/bash
# job_edge.sh NAME -- our GLS edge (edge_task.sh) on research/data/unroll8/specs/NAME.spec, worktree at the repo's HEAD
# when launched, TC = npnr_a18.
N=$1; R=/tmp/bot/repo; W=/tmp/bot/edge/wt_$N; O=/tmp/bot/edge/$N; NT=$SHARED/research_tc/npnr_a18; C=$(git -C $R rev-parse HEAD)
rm -rf $O $W; git -C $R worktree prune; mkdir -p $O
git -C $R worktree add -q --detach $W $C || exit 1; mkdir -p $W/build && cp -r $R/cloud/fixtures/frontend $W/build/frontend
echo "edge $N at ${C:0:10} nextpnr $(sha256sum $NT/openxc7/bin/nextpnr-xilinx | cut -c1-16) start $(date -u +%FT%TZ)" > $O/task.txt
( cd $W && BQ_FASM_REPORT=1 TC=$NT OE_J=2 timeout -k 120 86400 research/tools/ouredge/edge_task.sh research/data/unroll8/specs/$N.spec $O ) > $O/edge.log 2>&1
echo "$(date -u +%FT%TZ) edge $N :: $(grep -h status= $O/result.txt 2>/dev/null | head -1)" >> /tmp/bot/edge/results.txt
mkdir -p $SHARED/local_parts/u8_v30/edge_$N && cp $O/result.txt $O/rows.tsv $O/task.txt $SHARED/local_parts/u8_v30/edge_$N/ 2>/dev/null
