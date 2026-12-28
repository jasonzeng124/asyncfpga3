#!/bin/bash
# NEG-X: a crashed audit must not be CLEAN -- memsum s1's rebuilt route (task 45) with its prjxray SDF cut to its first
# half (an SDF that ends mid-cell); rejudge_rule.sh must answer RULE-FAILED (or NOT-CLEAN), never CLEAN
set -uo pipefail
cd /tmp/bot/tmp/wt_ra
export TC=$SHARED/research_tc/npnr_a18 TMPDIR=/tmp/bot/tmp/ra COLUMNS=1000
S=/tmp/bot/runs/ra/t45x/runs/bq; X=/tmp/bot/runs/ra/negx; rm -rf $X; mkdir -p $X/runs/bq/hw $X/runs/bq/r
cp -r $S/hw/bq_memsum_1 $X/runs/bq/hw/; cp -r $S/r/bq_memsum_1 $X/runs/bq/r/
RD=$X/runs/bq/r/bq_memsum_1; n=$(wc -c < $RD/xray.sdf); head -c $((n / 2)) $RD/xray.sdf > $RD/x && mv $RD/x $RD/xray.sdf
RUNS=$X/runs taskset -c 16-18 research/tools/static/rejudge_rule.sh $X/runs/bq/hw/bq_memsum_1 $RD research/data/tripfuse/board_cutall/memsum_s1.spec $X/out "neg=sdf-cut-half" > $X/rule.out 2>&1
st=$(sed -n 's/^status=\([^ ]*\).*/\1/p' $X/out/result.txt)
case $st in CLEAN|"") echo "NEG-X FAILED (not caught): status=${st:-none}"; exit 1;; *) echo "NEG-X CAUGHT: $(cut -c1-300 $X/out/result.txt)";; esac
