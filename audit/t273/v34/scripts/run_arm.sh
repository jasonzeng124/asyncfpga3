#!/usr/bin/env bash
# run_arm.sh ROUTE SPEC_REL ARM MODE -- one arm of the rulefast differential.
#   ARM: a tree dir name under /tmp/bot/t273/v34 (post = 5b6a08845e; q = post with part 3 reversed; others: NEG trees)
#   MODE J: the tree's own research/tools/static/rejudge_rule.sh (the v34 static verdict: signoff_size.py --no-size at
#           slow + fast, merge, dip gate, race_check under the spec ENV)
#   MODE S: scripts/rj_size.sh = the same with sizing ON (rule() exactly as auto_size.sh's sizer runs it: forks)
#   MODE B: the tree's research/tools/verdict/signoff_verdict.sh on the trimmed route (suite_one's B)
# outputs: work/MODE/ROUTE/ARM (+ RUNS tree runs/MODE_ROUTE_ARM)
set -uo pipefail
RT=$1; SP=$2; ARM=$3; MODE=$4; V=/tmp/bot/t273/v34; TREE=$V/$ARM
K=$(sed -n 's/^K=//p' $TREE/$SP); D=${K}_bench_gen
HW=$V/routes/$RT/hw; RD=$V/routes/$RT/r
O=$V/work/$MODE/$RT/$ARM; RUNS=$V/runs/${MODE}_${RT}_$ARM
rm -rf $O $RUNS; mkdir -p $O $RUNS
export TC=$SHARED/research_tc/npnr_a18 RUNS TMPDIR=$V/tmp COLUMNS=1000 TREE
case $MODE in
  J) /usr/bin/time -o $O.time -f "%e s wall %U+%S cpu %M KB" $TREE/research/tools/static/rejudge_rule.sh $HW $RD $TREE/$SP $O > $O.stdout 2>&1;;
  S) /usr/bin/time -o $O.time -f "%e s wall %U+%S cpu %M KB" bash $V/scripts/rj_size.sh $HW $RD $TREE/$SP $O > $O.stdout 2>&1;;
  B) XE=$(sed -n 's/^ENV=//p' $TREE/$SP); P=$V/routes/$RT/seed1/pnr
     ( export $XE; unset NEXTPNR_ASYNC_GRAPH; /usr/bin/time -o $O.time -f "%e s wall %U+%S cpu %M KB" \
       $TREE/research/tools/verdict/signoff_verdict.sh $P/soak_routed.json $P/soak_xray.sdf $O > $O.stdout 2>&1 );;
esac
echo "$MODE $RT $ARM rc=$? $(head -1 $O.time) :: $(cut -c1-260 $O/result.txt 2>/dev/null || tail -1 $O.stdout)"
