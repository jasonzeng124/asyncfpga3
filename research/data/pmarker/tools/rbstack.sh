#!/bin/bash
# rbstack.sh NAME REPO -- rebuild the route of spec $WD/keep/specs/NAME.spec with research/tools/suite/board_rebuild.sh
# from REPO (INPLACE sizer, TC = npnr_a18, BQ_FASM_REPORT=1: the specs name no fasm), check its sdf against the farm's,
# then the flow's own full stack on it, as auto_size.sh's l2run runs it: research/tools/fifteen/lane2_run.sh NAME K VEC
# (VEC = REPO/kernels/K/vec.hex, else research/data/suite/vec/K.hex: suite_one.sh's PV for these kernels). Prints
# lane2's line to $T/bq/NAME/line.txt; the graph's files (check.txt, nodes.tsv, benchres.txt) are copied to
# $WD/keep/out/graphs/NAME. Work: /tmp/bot/tmp/pmarker/bq/NAME. Log: $WD/rbstack.log.
set -uo pipefail
SHARED=${SHARED:-/orcd/scratch/orcd/012/zjason/afpga/shared}; WD=$SHARED/helpers/pmarker; T=/tmp/bot/tmp/pmarker
N=$1; REPO=$2; SPEC=research/data/pmarker/specs/$N.spec
cd $REPO || exit 1
mkdir -p research/data/pmarker/specs && cp $WD/keep/specs/${N}* research/data/pmarker/specs/
export TC=$SHARED/research_tc/npnr_a18 TMPDIR=$T/tmp BQ_FASM_REPORT=1; mkdir -p $TMPDIR
unset NEXTPNR_ASYNC_GRAPH BDC_LINK_FASTFALL
K=$(sed -n 's/^K=//p' $SPEC); S=$(sed -n 's/^SEED=//p' $SPEC); WS=$(sed -n 's/^SDF=//p' $SPEC)
B=$T/bq/$N; rm -rf $B; git -C $REPO worktree prune; mkdir -p $B
t0=$(date -u +%s)
echo "$(date -u +%FT%TZ) $N rebuild start (repo $REPO $(git -C $REPO log -1 --format=%h))" >> $WD/rbstack.log
BQ_RUNS=$B BQ_LANE=pm_$N research/tools/suite/board_rebuild.sh $SPEC > $B/rebuild.txt 2>&1 < /dev/null
H=$B/hw/bq_${K}_$S; got=$(md5sum < $H/${K}_bench_gen.sdf 2>/dev/null | cut -c1-8)
echo "$(date -u +%FT%TZ) $N spec_sdf=$WS got=$got $( [ "$got" = "$WS" ] && echo MATCH || echo MISMATCH) $(( $(date -u +%s) - t0 ))s :: $(tail -1 $B/rebuild.txt | cut -c1-200)" >> $WD/rbstack.log
[ "$got" = "$WS" ] || exit 1
mv $H $B/hw/$N
VEC=$REPO/kernels/$K/vec.hex; [ -f $VEC ] || VEC=$REPO/research/data/suite/vec/$K.hex
t1=$(date -u +%s)
RUNS=$B research/tools/fifteen/lane2_run.sh $N $K $VEC > $B/l2run.log 2>&1
tail -1 $B/l2run.log > $B/line.txt
G=$REPO/research/data/eventgraph/graphs/$N; mkdir -p $WD/keep/out/graphs/$N
cp $G/check.txt $G/nodes.tsv $G/benchres.txt $WD/keep/out/graphs/$N/ 2>/dev/null; cp $B/line.txt $WD/keep/out/graphs/$N/line.txt
cp $B/r/$N/eventgraph.log $WD/keep/out/graphs/$N/ 2>/dev/null; cp $B/r/$N/eventgraph_s2.log $WD/keep/out/graphs/$N/ 2>/dev/null
echo "$(date -u +%FT%TZ) $N stack $(( $(date -u +%s) - t1 ))s :: $(cat $B/line.txt | cut -c1-160) :: $(grep -m1 'auto marker' $B/r/$N/eventgraph.log)" >> $WD/rbstack.log
