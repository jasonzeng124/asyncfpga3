#!/bin/bash
# negctl4.sh -- M4's negative controls on cyc4 sel_s1 r1 (py-round, CPython orders: EXACT against corner_audit):
#   prop1: band 0.20's final proposal for ULINK_N127_FOLINK one element longer (bound with 28 ps left: not NEAR)
#          -> rulec_cmp must report TRACE on rule_0.20/sizes.vh (and lines.tsv / EXACT differ)
#   skip0: UCMPI1's sensitivity run (both bands) made WITHOUT zeroing the line -> no measured constraint on it
#          -> the proposal changes (TRACE / DIFF)
# Starts when one test lane is done (one core).  Output: runs/rulec4/neg/.
set -u
N=~/dev2/proj/afpga-npnr
S=$N/scratch/rulec4
W=$N/runs/rulec4
BIN=$W/rulec_size.v3
. ~/.venvs/afpga/bin/activate
until grep -q "LANE DONE" $W/drive.log; do sleep 60; done
echo "$(date +%H:%M:%S) negctl start" >> $W/drive.log
r=$N/runs/cyc4/fx/sel_s1/sizer/bq_countloop_1/r1
ref=$W/ref/cyc4_sel_s1_r1
O=$W/neg
rm -rf $O; mkdir -p $O
COMMON=(--mode incr --threads 1 --py-round --line-order cpython --set-order cpython)
run() { # name band extra...
  local nm=$1 b=$2; shift 2
  nice -n 10 $BIN --sdf $r/ca/rule_$b/soak.sdf --json $r/routed.json --sizes $r/ca/seed1/pnr/sizes.vh --band $b \
    --out $O/$nm/rule_$b --route $O/$nm/seed1 "${COMMON[@]}" "$@" > $O/$nm/stdout_$b.err 2>&1
}
for nm in prop1 skip0; do mkdir -p $O/$nm; done
run prop1 0.20 --sens-cache $W/sens_py/cyc4_sel_s1_r1_0.20.sens --neg-prop BD_SZ_BRIDGE_I_UDUT_ULINK_N127_FOLINK 1
run prop1 0.31 --sens-cache $W/sens_py/cyc4_sel_s1_r1_0.31.sens
run skip0 0.20 --neg-skip-zero BD_SZ_BRIDGE_I_UDUT_UCMPI1
run skip0 0.31 --neg-skip-zero BD_SZ_BRIDGE_I_UDUT_UCMPI1
for nm in prop1 skip0; do
  mkdir -p $O/$nm/rule
  $BIN --merge $O/$nm/rule $O/$nm/rule_0.20 $O/$nm/rule_0.31
  { python3 $S/rulec_cmp.py $ref $O/$nm -v; echo "exit $?"; python3 $S/cmp4.py $r/ca $O/$nm; } > $O/$nm/cmp.txt 2>&1
done
echo "$(date +%H:%M:%S) negctl done: prop1 $(grep -o 'OUTCOME=[^ ]*' $O/prop1/cmp.txt | tail -1) skip0 $(grep -o 'OUTCOME=[^ ]*' $O/skip0/cmp.txt | tail -1)" >> $W/drive.log
