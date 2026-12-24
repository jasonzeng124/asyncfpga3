#!/usr/bin/env bash
# m11 copy of scratch/m10/tests_m10.sh: npnr-m11's drivers (runs/m11/npnr), outputs in runs/m11; waits between steps while
# lanes_m11.sh runs its horner lane (the round times); compares each output with m10's at the end.
# m10 copy of scratch/m9/tests_m9.sh: runs/m9/ -> runs/m10/ (m10's binaries, outputs in runs/m10); otherwise unchanged.
# m9 copy of scratch/m8/tests_m8.sh: m9's drivers (runs/m10/npnr), outputs in runs/m9 (ut/, pinband1a, negctl_*, review).
# tests_m8.sh -- m8 check 3, one after another, single-threaded, nice 10, on CPU ${CPU:-6}:
#  - fix2's unit tests with m8's rulec_unit_test (runs/fix2/tests_all.sh's cases on runs/fix2/in, read-only):
#    jstate on tm_r4 (no injection, arb_raise, j_unres, j_neg) and rv_t0..t2; stepcmd in a new dir; each compared
#    with fix2's "after" results (runs/fix2/ut/final2_*.txt)
#  - the band test tree runs/m8/pinband1a = scratch/m5d/mk_pinband.sh with PIN = runs/r34/res1a (research c100d8aad5,
#    read-only: a symlink farm into it, PYTHONDONTWRITEBYTECODE=1 so no __pycache__ is written there)
#  - M5b's negctl (scratch/m5d/negctl_m5d.sh, NOREV=1, tm_r4 round 4, RES_DIR = pinband1a) with m8's rulec_round_test:
#    (a) NEXTPNR_SIZER_INPROC_RACE=script (M5b's / M5d's race path), (b) the default C++ races
#  - M5b's review (scratch/m5d/review_m5d.sh, the same tree, NOREV=1)
set -u
D=$HOME/dev2/proj/afpga-npnr; F=$D/runs/fix2; O=$D/runs/m11; S=$D/scratch; RC=$O/npnr/xilinx/rulec
export PYTHONDONTWRITEBYTECODE=1
T="nice -n 10 taskset -c ${CPU:-6}"
waithn() { while grep -q "#### hn start" $O/lanes.log 2>/dev/null && ! grep -q "#### hn done" $O/lanes.log; do sleep 10; done; }
mkdir -p $O/ut; cd $F
A=$RC/rulec_unit_test
for t in tm_r4 rv_t0 rv_t1 rv_t2; do for inj in "" arb_raise j_unres j_neg; do
  [ -n "$inj" ] && [ $t != tm_r4 ] && continue
  echo "== after $t ${inj:-noinject}"; RULEC_INJECT=$inj $T $A jstate --sdf in/$t/corner_0.20.sdf --json in/$t/routed.json 2>&1; echo "rc=$?"
done; done > $O/ut/jstate.txt 2>&1
rm -rf $O/ut/sc_after; { echo "== after"; $T $A stepcmd --dir $O/ut/sc_after; echo "rc=$?"; } > $O/ut/stepcmd.txt 2>&1
# fix2's "after" section of each, against m8's (the stepcmd dir's own path masked)
sed -n '/^== after/,$p' $F/ut/final2_jstate.txt > $O/ut/fix2_after_jstate.txt
sed -n '/^== after/,$p' $F/ut/final2_stepcmd.txt > $O/ut/fix2_after_stepcmd.txt
echo "jstate: $(grep -c '^PASS' $O/ut/jstate.txt) PASS, $(grep -c '^FAIL' $O/ut/jstate.txt) FAIL lines; rc: $(grep '^rc=' $O/ut/jstate.txt | sort | uniq -c | tr '\n' ' '); vs fix2's after: $(cmp -s $O/ut/fix2_after_jstate.txt $O/ut/jstate.txt && echo IDENTICAL || echo "DIFFER ($(diff $O/ut/fix2_after_jstate.txt $O/ut/jstate.txt | grep -c '^[<>]') lines)")"
echo "stepcmd: $(grep -c '^PASS' $O/ut/stepcmd.txt) PASS, $(grep -c '^FAIL' $O/ut/stepcmd.txt) FAIL; $(grep '^rc=' $O/ut/stepcmd.txt); vs fix2's after: $(cmp -s $O/ut/fix2_after_stepcmd.txt $O/ut/stepcmd.txt && echo IDENTICAL || echo "DIFFER ($(diff $O/ut/fix2_after_stepcmd.txt $O/ut/stepcmd.txt | grep -c '^[<>]') lines)")"
waithn; PIN=$D/runs/r34/res1a bash $S/m5d/mk_pinband.sh $O/pinband1a
export NOREV=1 TEST_R=$D/runs/m5b/in/tm_r4 TEST_ROUND=4 RES_DIR=$O/pinband1a
waithn; NEXTPNR_SIZER_INPROC_RACE=script taskset -c ${CPU:-6} bash $S/m5d/negctl_m5d.sh $RC/rulec_round_test $O/negctl_script > $O/negctl_script.txt 2>&1; echo "negctl (script races) rc=$?"
waithn; taskset -c ${CPU:-6} bash $S/m5d/negctl_m5d.sh $RC/rulec_round_test $O/negctl_cxx > $O/negctl_cxx.txt 2>&1; echo "negctl (C++ races) rc=$?"
waithn; taskset -c ${CPU:-6} bash $S/m5d/review_m5d.sh $RC/rulec_round_test $O/review > $O/review.txt 2>&1; echo "review rc=$?"
M=$D/runs/m10
for f in ut/jstate.txt ut/stepcmd.txt negctl_cxx.txt negctl_script.txt review.txt; do
  d=$(diff <(sed "s#runs/m10/#runs/mXX/#g" $M/$f) <(sed "s#runs/m11/#runs/mXX/#g" $O/$f) | grep -c '^[<>]')
  echo "$f vs m10's: $([ "$d" = 0 ] && echo IDENTICAL || echo "DIFFER ($d lines)")"
done
echo "tests done $(date -u +%T)"
touch $O/tests.done
