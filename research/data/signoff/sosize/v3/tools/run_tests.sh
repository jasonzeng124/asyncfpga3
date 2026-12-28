#!/usr/bin/env bash
# run_tests.sh -- the cheap B_v34 tests on the three trees, as the inline command that wrote results/tests_final.txt
# (2026-12-23T14:14:54Z) ran them. Trees: W = b959b62212 + sosize_combined + B_v34 (wt_sov3); arm_judge = wt_s3e
# (b959b62212 + sosize_combined) with judge's original signoff_verdict.sh / corner_tri.py and the new
# test_signoff_verdict.sh (mkarm.sh); arm_base = wt_s3e with the new test only (no signoff_verdict.sh).
S=/tmp/bot/tmp/s3; W=/tmp/bot/tmp/wt_sov3; V=$W/research/tools/verdict; export TMPDIR=$S/t
for t in "B_v34:$V" "judge:$S/arm_judge/research/tools/verdict" "base:$S/arm_base/research/tools/verdict"; do
  echo "== test_signoff_verdict.sh, ${t%%:*}:"; nice taskset -c 25 bash ${t#*:}/test_signoff_verdict.sh; echo "rc $?"; done
for a in $W $S/arm_judge $S/arm_base; do echo "== test_b_env.py $a:"; python3 $V/test_b_env.py $a; echo "rc $?"; done
echo "== test_b_env.py NEG:"; python3 $V/test_b_env.py $W --neg; echo "rc $?"
for a in $W /tmp/bot/tmp/wt_s3e; do echo "== test_b_gate.py $a:"; python3 $V/test_b_gate.py $a; echo "rc $?"; done
echo "== test_b_gate.py NEG:"; python3 $V/test_b_gate.py $W --neg; echo "rc $?"
echo "== judge's test_corner_tri.py, B_v34:"; python3 $V/test_corner_tri.py; echo "rc $?"
echo "== judge's test_suite_ctl.sh, B_v34:"; bash $W/research/tools/suite/test_suite_ctl.sh; echo "rc $?"
