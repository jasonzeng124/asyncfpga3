#!/bin/bash
# run_unit2.sh TREE TAG (land341b re-made 12-23: run_unit.sh on CPUs 16,80,18,82) -- every cheap test of the land34 stack on TREE (a checkout: HEAD or the stack), one block per test:
# "[name] time / last 2 lines / exit rc" into out/unit_TAG.txt. Test FILES are always taken from the STACK tree
# (wt_l34s) so that HEAD runs the same test; the CODE under test is TREE's. R1's run_constructed.sh tests first (as
# research/data/signoff/R1/run_constructed.sh, same env), then ixrow's unit test, then sosize's cheap tests and judge's.
set -uo pipefail
TR=$(cd "$1" && pwd); TAG=$2; S=${TESTS_TREE:-/tmp/bot/tmp/wt_l34f}; L=$S/research/data/signoff
export TMPDIR=/tmp/bot/tmp/l341b/ut PYTHONDONTWRITEBYTECODE=1 COLUMNS=1000 TC=$SHARED/research_tc/npnr_a18; mkdir -p $TMPDIR
O=/tmp/bot/tmp/l341b/u_$TAG; rm -rf $O; mkdir -p $O; mkdir -p /tmp/bot/tmp/l341b/out; R=/tmp/bot/tmp/l341b/out/unit_$TAG.txt; : > $R
ENVV="BD_SKEW_MUXN=1 PYTHONHASHSEED=1 BD_RAM_GUARD_PS=400 BD_SKEW_STEER_SELF=1 CA_JOINAWARE=1 BD_SKEW_AND_JOIN=1 CA_SIZERULE=1 CA_BENCHCAP=1 CA_JOBS=1"
n=0
t() { local tag=$1; shift; n=$((n+1)); echo "[$tag] $(date -u +%T)" >> $R; env $ENVV timeout 1200 taskset -c 16,80,18,82 "$@" > $O/t$n.out 2>&1; local rc=$?; tail -2 $O/t$n.out >> $R; echo "exit $rc" >> $R; }
# --- R1 constructed (run_constructed.sh's list, its env)
t "racemc_sd0" python3 $L/racemc_sd0/test_racemc_sd0.py $TR
t "a115 q2" python3 $L/a115/tests/a115_q2_test.py $TR $O/q2
t "a115 q2 NEG" python3 $L/a115/tests/a115_q2_test.py $TR $O/q2n --neg
for c in floorlow floorleads; do t "a115 q1 $c" python3 $L/a115/tests/a115_q1_test.py $TR $O/q1_$c --case $c; t "a115 q1 $c NEG" python3 $L/a115/tests/a115_q1_test.py $TR $O/q1n_$c --case $c --neg; done
t "a115 q3 delta" python3 $L/a115/tests/a115_q3_delta_test.py $TR
t "a115 q3 delta NEG stops" python3 $L/a115/tests/a115_q3_delta_test.py $TR --neg stops
t "a115 q3 delta NEG clk" python3 $L/a115/tests/a115_q3_delta_test.py $TR --neg clk
for c in offpath onpath; do t "a114 $c" python3 $L/a114/tests/a114_offpath_test.py $TR $O/op_$c --case $c; t "a114 $c NEG" python3 $L/a114/tests/a114_offpath_test.py $TR $O/opn_$c --case $c --neg; done
t "a114 credit" python3 $L/a114/tests/a114_credit_test.py $TR $O/cr
t "a114 credit NEG" python3 $L/a114/tests/a114_credit_test.py $TR $O/crn --neg
# --- cells/verify unit tests (TREE's own files: they are code under test too)
for f in $TR/cells/verify/test_*.py; do ( cd $TR; t "verify $(basename $f)" python3 $f ); n=$((n+1)); done
# --- ixrow v2 unit test
t "ix_onedge_test" python3 $L/tests/ix_onedge_test.py $TR
# --- sosize tests (stack's test files, TREE's code)
V=$S/research/tools/verdict; ST=$L/sosize/tests
if [ -f $TR/research/tools/verdict/signoff_verdict.sh ]; then t "test_signoff_verdict.sh (with its NEG)" bash $TR/research/tools/verdict/test_signoff_verdict.sh
else echo "[test_signoff_verdict.sh (with its NEG)] $(date -u +%T)" >> $R; echo "  no research/tools/verdict/signoff_verdict.sh in $TR" >> $R; echo "exit NA(FAIL: no B)" >> $R; fi
t "test_b_env.py" python3 $V/test_b_env.py $TR
t "test_b_env.py NEG" python3 $V/test_b_env.py $TR --neg
t "test_b_gate.py" python3 $V/test_b_gate.py $TR
t "test_b_gate.py NEG" python3 $V/test_b_gate.py $TR --neg
t "test_pairmin overstates" python3 $ST/test_pairmin.py $TR overstates
t "test_pairmin ships" python3 $ST/test_pairmin.py $TR ships
t "test_pairmin overstates NEG" python3 $ST/test_pairmin.py $TR overstates --neg
t "test_pairmin ships NEG" python3 $ST/test_pairmin.py $TR ships --neg
t "test_dipgate" python3 $ST/test_dipgate.py $TR
t "test_dipgate NEG" python3 $ST/test_dipgate.py $TR --neg
( cd $TR; t "test_corner_tri.py" python3 $V/test_corner_tri.py ); n=$((n+1))
( cd $TR; t "test_suite_ctl.sh" bash $TR/research/tools/suite/test_suite_ctl.sh ); n=$((n+1))
# --- collect_rejudge (A2)
( cd $TR; t "test_collect_rejudge.sh" bash $TR/research/tools/static/test_collect_rejudge.sh ); n=$((n+1))
echo ALLDONE $(date -u +%T) >> $R
