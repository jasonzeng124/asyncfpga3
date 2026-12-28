#!/bin/bash
# R1 stack (divack_recut no-knob + racemc_sd0 + a115_raw on 94f45315d6..) constructed tests; tree = /tmp/bot/tmp/wtr1
set -uo pipefail
export TMPDIR=/tmp/bot/tmp/r1t/tmp PYTHONDONTWRITEBYTECODE=1; mkdir -p $TMPDIR
TR=/tmp/bot/tmp/wtr1; L=/tmp/bot/repo/research/data/signoff; O=/tmp/bot/tmp/r1t/o; mkdir -p $O
ENVV="BD_SKEW_MUXN=1 PYTHONHASHSEED=1 BD_RAM_GUARD_PS=400 BD_SKEW_STEER_SELF=1 CA_JOINAWARE=1 BD_SKEW_AND_JOIN=1 CA_SIZERULE=1 CA_BENCHCAP=1 CA_JOBS=1"
R=/tmp/bot/tmp/r1t/RESULTS.raw; : > $R
t() { local tag=$1; shift; echo "[$tag] $(date -u +%T)" >> $R; env $ENVV timeout 1200 taskset -c 16-18 "$@" > $O/last.out 2>&1; local rc=$?; tail -2 $O/last.out >> $R; echo "exit $rc" >> $R; }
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
cd $TR; for f in cells/verify/test_*.py; do t "verify $(basename $f)" python3 $f; done
echo ALLDONE $(date -u +%T) >> $R
