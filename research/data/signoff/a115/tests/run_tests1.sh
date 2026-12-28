#!/usr/bin/env bash
# run_tests1.sh -- a115 unit tests (constructed cases) + a114/a113 regressions on the frozen trees (head = 0647ce6577,
# patched = head + a115.patch) -> /tmp/bot/tmp/a5/tres/RESULTS1.raw.  '[tag] HH:MM:SS' = date -u at start.
set -uo pipefail
export TMPDIR=/tmp/bot/tmp/a5 PYTHONDONTWRITEBYTECODE=1
TR=/tmp/bot/tmp/a5/trees; TS=/tmp/bot/tmp/a5/tests; O=/tmp/bot/tmp/a5/tres
L=/tmp/bot/tmp/wt_a115/research/data/signoff; A4=$L/a114/tests; Q=$L/a113/tests
ENVV="BD_SKEW_MUXN=1 PYTHONHASHSEED=1 BD_RAM_GUARD_PS=400 BD_SKEW_STEER_SELF=1 CA_JOINAWARE=1 BD_SKEW_AND_JOIN=1 CA_SIZERULE=1 CA_BENCHCAP=1 CA_JOBS=1"
R=$O/RESULTS1.raw; : > $R
t() { local tag=$1; shift; echo "[$tag] $(date -u +%T)" >> $R; env $ENVV timeout 1800 taskset -c 25,32 "$@" >> $R 2>&1; echo "exit $?" >> $R; }
echo "## A115 Q2: the credit's path conditions on every path (constructed walk, interior leader through a latch)" >> $R
for tr in head patched; do t "q2 $tr" python3 $TS/a115_q2_test.py $TR/$tr $O/q2_$tr; done
t "q2 patched NEG" python3 $TS/a115_q2_test.py $TR/patched $O/q2_n --neg
echo "## A115 Q1: the tight credit (constructed walk)" >> $R
for c in floorlow floorleads; do
  for tr in head patched; do t "q1 $c $tr" python3 $TS/a115_q1_test.py $TR/$tr $O/q1_${c}_$tr --case $c; done
  t "q1 $c patched NEG" python3 $TS/a115_q1_test.py $TR/patched $O/q1_${c}_n --case $c --neg
done
echo "## A115 Q3: delta on a constructed graph" >> $R
for tr in head patched; do t "q3 delta $tr" python3 $TS/a115_q3_delta_test.py $TR/$tr; done
t "q3 delta patched NEG stops" python3 $TS/a115_q3_delta_test.py $TR/patched --neg stops
t "q3 delta patched NEG clk" python3 $TS/a115_q3_delta_test.py $TR/patched --neg clk
echo "## a114 regressions at patched (constructed)" >> $R
for c in offpath onpath; do
  t "a114 $c patched" python3 $A4/a114_offpath_test.py $TR/patched $O/op_$c --case $c
  t "a114 $c patched NEG" python3 $A4/a114_offpath_test.py $TR/patched $O/op_${c}_n --case $c --neg
done
t "a114 credit patched" python3 $A4/a114_credit_test.py $TR/patched $O/cr
t "a114 credit patched NEG" python3 $A4/a114_credit_test.py $TR/patched $O/cr_n --neg
echo "## a113 regressions at patched (constructed)" >> $R
t "qs2 patched" python3 $Q/qs2_test.py $TR/patched $O/qs2
t "qs2 --bridge patched" python3 $Q/qs2_test.py $TR/patched $O/qs2b --bridge
t "qs2 patched NEG" python3 $Q/qs2_test.py $TR/patched $O/qs2n --neg
t "qs4 patched" python3 $Q/qs4_test.py $TR/patched $O/qs4
t "qs4 patched NEG" python3 $Q/qs4_test.py $TR/patched $O/qs4n --neg
echo "done $(date -u +%T)" >> $R
