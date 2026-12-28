#!/usr/bin/env bash
# run_tests2.sh -- a115 tests that read the sign-off runs (runs/<tree>/<route>) + route-level regressions
# -> /tmp/bot/tmp/a5/tres/RESULTS2.raw.  '[tag] HH:MM:SS' = date -u at start.
set -uo pipefail
export TMPDIR=/tmp/bot/tmp/a5 PYTHONDONTWRITEBYTECODE=1
TR=/tmp/bot/tmp/a5/trees; TS=/tmp/bot/tmp/a5/tests; O=/tmp/bot/tmp/a5/tres; RN=/tmp/bot/tmp/a5/runs; RT=/tmp/bot/tmp/a5/routes
L=/tmp/bot/tmp/wt_a115/research/data/signoff; A4=$L/a114/tests; Q=$L/a113/tests; IC=$L/icap/tests
ENVV="BD_SKEW_MUXN=1 PYTHONHASHSEED=1 BD_RAM_GUARD_PS=400 BD_SKEW_STEER_SELF=1 CA_JOINAWARE=1 BD_SKEW_AND_JOIN=1 CA_SIZERULE=1 CA_BENCHCAP=1 CA_JOBS=1"
R=$O/RESULTS2.raw; : > $R
t() { local tag=$1; shift; echo "[$tag] $(date -u +%T)" >> $R; env $ENVV timeout 1800 taskset -c 25,32 "$@" >> $R 2>&1; echo "exit $?" >> $R; }
echo "## A115 Q3: gather_s4's 4 uco lines against formal's table (band SDFs of the patched run; head run = HEAD_SO)" >> $R
t "q3 gather head" python3 $TS/a115_q3_gather_test.py $TR/head $RN/patched/gather_s4 $RN/head/gather_s4
t "q3 gather patched" python3 $TS/a115_q3_gather_test.py $TR/patched $RN/patched/gather_s4 $RN/head/gather_s4
t "q3 gather patched NEG" python3 $TS/a115_q3_gather_test.py $TR/patched $RN/patched/gather_s4 $RN/head/gather_s4 --neg
echo "## icap rule S: every S row takes its line's rule C credit (s_credit_check.py), head and patched" >> $R
for r in gather_s4 mul_s1 brl_s4 lfsr_s1 lfsr_s2; do
  for tr in head patched; do
    [ -f $RN/$tr/$r/fast.tsv ] && grep -qP "^\S+ \S+\tS\t" $RN/$tr/$r/fast.tsv && t "s_credit $r $tr" python3 $IC/s_credit_check.py $RN/$tr/$r
  done
done
t "s_credit gather_s4 patched NEG" python3 $IC/s_credit_check.py $RN/patched/gather_s4 --neg
echo "## a114 fail-closed on the patched records" >> $R
for r in gather_s4 lfsr_s1; do
  t "a114 failclosed $r patched" python3 $A4/a114_failclosed_test.py $TR/patched $RN/patched/$r $O/fc_$r
  t "a114 failclosed $r patched NEG" python3 $A4/a114_failclosed_test.py $TR/patched $RN/patched/$r $O/fc_${r}_n --neg
done
echo "## stage-B Ch gate (inject_ca ch_short) at patched; and head's inject_ca on the patched tree (must not apply)" >> $R
t "stage-B ch_test.sh patched" bash $TR/patched/research/data/signoff/tests/ch_test.sh $TR/patched $RT/gather_s4 $O/chB
t "stage-B ch_test.sh, head's inject_ca, patched tree (the regex must be updated: FAIL)" bash $L/tests/ch_test.sh $TR/patched $RT/gather_s4 $O/chBh
echo "## a114 Ch test (A114's 1x / 2x choice): superseded by A115 Q3, expected FAIL at patched" >> $R
t "a114 ch patched (superseded)" python3 $A4/a114_ch_test.py $TR/patched $RN/patched/gather_s4/fast/max/soak.sdf
echo "## a113 Q-S1 at patched (gather_s4)" >> $R
t "qs1 gather patched" python3 $Q/qs1_test.py $TR/patched $RT/gather_s4 $O/qs1
t "qs1 gather patched NEG" python3 $Q/qs1_test.py $TR/patched $RT/gather_s4 $O/qs1n --neg
echo "## icap rule S on a real route at patched (s_route_test.sh, gather_s4)" >> $R
t "s_route gather_s4 patched" bash $IC/s_route_test.sh $TR/patched $RT/gather_s4 $O/sroute
echo "done $(date -u +%T)" >> $R
