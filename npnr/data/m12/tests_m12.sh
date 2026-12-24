#!/usr/bin/env bash
# tests_m12.sh -- m12 copy of scratch/m11/tests_m11.sh (m10's offline tests) with npnr-m12's drivers (runs/m12/npnr),
# outputs in runs/m12, CPU 5, and the two m11 test-side misses fixed here:
#  - jstate's rv_t0-2: their routed.json linked into runs/m5/cl_fk (deleted).  Pointed at an equivalent: countloop s1
#    round 4 of runs/m5c2/cl_sdf (cl_fk's settings rebuilt; final sdf acb61192 = cl_fk's), kept as
#    runs/m5c2/ref1a/cl_r4/round/routed.json (a7067caa).  Checked: its arcs.tsv has the same 53400 INTERCONNECT pin pairs
#    as rv_t0's corner SDF (backslashes ignored).  The inputs are symlinks in runs/m12/ut_in (runs/fix2 is not changed).
#  - review's ackcut case: scratch/m12/review_m12.sh (the expectation and its reason in its header: rc 0 under m12).
# Each output is compared with fix2's "after" (unit tests) and with m10's (unit tests, negctl, review; m11 deleted its own).
set -u
D=$HOME/dev2/proj/afpga-npnr; F=$D/runs/fix2; O=$D/runs/m12; S=$D/scratch; RC=$O/npnr/xilinx/rulec
export PYTHONDONTWRITEBYTECODE=1
T="nice -n 10 taskset -c ${CPU:-5}"
U=$O/ut_in; rm -rf $U; mkdir -p $U/tm_r4 $O/ut
ln -s $F/in/tm_r4/corner_0.20.sdf $U/tm_r4/corner_0.20.sdf; ln -s $(readlink -f $F/in/tm_r4/routed.json) $U/tm_r4/routed.json
for t in rv_t0 rv_t1 rv_t2; do mkdir -p $U/$t; ln -s $F/in/$t/corner_0.20.sdf $U/$t/corner_0.20.sdf; ln -s $D/runs/m5c2/ref1a/cl_r4/round/routed.json $U/$t/routed.json; done
echo "inputs: $(for t in tm_r4 rv_t0 rv_t1 rv_t2; do echo -n "$t json $( [ -s $U/$t/routed.json ] && md5sum < $U/$t/routed.json | cut -c1-8 || echo MISSING) "; done)"
A=$RC/rulec_unit_test
cd $U
for t in tm_r4 rv_t0 rv_t1 rv_t2; do for inj in "" arb_raise j_unres j_neg; do
  [ -n "$inj" ] && [ $t != tm_r4 ] && continue
  echo "== after $t ${inj:-noinject}"; RULEC_INJECT=$inj $T $A jstate --sdf $t/corner_0.20.sdf --json $t/routed.json 2>&1; echo "rc=$?"
done; done > $O/ut/jstate.txt 2>&1
rm -rf $O/ut/sc_after; { echo "== after"; $T $A stepcmd --dir $O/ut/sc_after; echo "rc=$?"; } > $O/ut/stepcmd.txt 2>&1
sed -n '/^== after/,$p' $F/ut/final2_jstate.txt > $O/ut/fix2_after_jstate.txt
sed -n '/^== after/,$p' $F/ut/final2_stepcmd.txt > $O/ut/fix2_after_stepcmd.txt
echo "jstate: $(grep -c '^PASS' $O/ut/jstate.txt) PASS, $(grep -c '^FAIL' $O/ut/jstate.txt) FAIL lines; rc: $(grep '^rc=' $O/ut/jstate.txt | sort | uniq -c | tr '\n' ' '); vs fix2's after: $(cmp -s $O/ut/fix2_after_jstate.txt $O/ut/jstate.txt && echo IDENTICAL || echo "DIFFER ($(diff $O/ut/fix2_after_jstate.txt $O/ut/jstate.txt | grep -c '^[<>]') lines)")"
echo "jstate 'no routed netlist' lines: $(grep -c 'no routed netlist' $O/ut/jstate.txt) (m11: rv_t0-2 had no input)"
echo "stepcmd: $(grep -c '^PASS' $O/ut/stepcmd.txt) PASS, $(grep -c '^FAIL' $O/ut/stepcmd.txt) FAIL; $(grep '^rc=' $O/ut/stepcmd.txt); vs fix2's after: $(cmp -s $O/ut/fix2_after_stepcmd.txt $O/ut/stepcmd.txt && echo IDENTICAL || echo "DIFFER ($(diff $O/ut/fix2_after_stepcmd.txt $O/ut/stepcmd.txt | grep -c '^[<>]') lines)")"
PIN=$D/runs/r34/res1a bash $S/m5d/mk_pinband.sh $O/pinband1a > /dev/null 2>&1
export NOREV=1 TEST_R=$D/runs/m5b/in/tm_r4 TEST_ROUND=4 RES_DIR=$O/pinband1a
NEXTPNR_SIZER_INPROC_RACE=script taskset -c ${CPU:-5} bash $S/m5d/negctl_m5d.sh $RC/rulec_round_test $O/negctl_script > $O/negctl_script.txt 2>&1; echo "negctl (script races) rc=$?"
taskset -c ${CPU:-5} bash $S/m5d/negctl_m5d.sh $RC/rulec_round_test $O/negctl_cxx > $O/negctl_cxx.txt 2>&1; echo "negctl (C++ races) rc=$?"
taskset -c ${CPU:-5} bash $S/m12/review_m12.sh $RC/rulec_round_test $O/review > $O/review.txt 2>&1; echo "review rc=$?"
for M in $D/runs/m10; do m=$(basename $M)   # m11 deleted its ut/, negctl_* and review after recording
  for f in ut/jstate.txt ut/stepcmd.txt negctl_cxx.txt negctl_script.txt review.txt; do
    d=$(diff <(sed "s#runs/$m/#runs/mXX/#g" $M/$f) <(sed "s#runs/m12/#runs/mXX/#g; s#runs/m12/ut_in/##g" $O/$f) | grep -c '^[<>]')
    echo "$f vs $m's: $([ "$d" = 0 ] && echo IDENTICAL || echo "DIFFER ($d lines)")"
  done
done
cat $O/review.txt
echo "tests done $(date -u +%T)"
touch $O/tests.done
