#!/usr/bin/env bash
# run_tests.sh -- every a114 test on the frozen trees (base, a113, v2) -> /tmp/bot/tmp/a114_tres/RESULTS.raw
set -uo pipefail
export TMPDIR=/tmp/bot/tmp/a114_tmp PYTHONDONTWRITEBYTECODE=1
TR=/tmp/bot/tmp/a114_trees; TS=/tmp/bot/tmp/a114_tests; O=/tmp/bot/tmp/a114_tres; RT=/tmp/bot/tmp/a114_routes
Q=/tmp/bot/tmp/wt_a114/research/data/signoff/a113/tests; QB=/tmp/bot/tmp/wt_a114/research/data/signoff/tests
ENVV="BD_SKEW_MUXN=1 PYTHONHASHSEED=1 BD_RAM_GUARD_PS=400 BD_SKEW_STEER_SELF=1 CA_JOINAWARE=1 BD_SKEW_AND_JOIN=1 CA_SIZERULE=1 CA_BENCHCAP=1 CA_JOBS=1"
R=$O/RESULTS.raw; : > $R
t() { local tag=$1; shift; echo "[$tag] $(date -u +%T)" >> $R; env $ENVV timeout 1800 taskset -c 16,17,18 "$@" >> $R 2>&1; echo "exit $?" >> $R; }
SDF=/tmp/bot/tmp/a114_runs/v2/gather_s4/fast/max/soak.sdf
echo "## A114 F2: offpath / onpath (constructed walks)" >> $R
for c in offpath onpath; do
  for tr in base a113 v2; do t "$c $tr" python3 $TS/a114_offpath_test.py $TR/$tr $O/op_${c}_$tr --case $c; done
  t "$c v2 NEG" python3 $TS/a114_offpath_test.py $TR/v2 $O/op_${c}_v2n --case $c --neg
done
echo "## A114 F2 credit term (constructed walk)" >> $R
for tr in base a113 v2; do t "credit $tr" python3 $TS/a114_credit_test.py $TR/$tr $O/cr_$tr; done
t "credit v2 NEG" python3 $TS/a114_credit_test.py $TR/v2 $O/cr_v2n --neg
echo "## A114 F2: fail closed (v2 records of gather_s4 and lfsr_s1)" >> $R
for r in gather_s4 lfsr_s1; do
  t "failclosed $r v2" python3 $TS/a114_failclosed_test.py $TR/v2 /tmp/bot/tmp/a114_runs/v2/$r $O/fc_$r
  t "failclosed $r v2 NEG" python3 $TS/a114_failclosed_test.py $TR/v2 /tmp/bot/tmp/a114_runs/v2/$r $O/fc_${r}_n --neg
done
echo "## A114 Ch: fast-fall uco lines (gather_s4 fast/max band SDF)" >> $R
for tr in base a113 v2; do t "ch $tr" python3 $TS/a114_ch_test.py $TR/$tr $SDF; done
t "ch v2 NEG" python3 $TS/a114_ch_test.py $TR/v2 $SDF --neg
echo "## A114 F1: rule C X-relative (gather_s4 sign-off)" >> $R
for tr in base a113 v2; do t "C $tr" python3 $TS/a114_c_test.py $TR/$tr $RT/gather_s4 $O/c_$tr; done
rm -rf $O/c_v2n_pos $O/c_v2n; ln -s $O/c_v2/so $O/c_v2n_pos
t "C v2 NEG" python3 $TS/a114_c_test.py $TR/v2 $RT/gather_s4 $O/c_v2n --neg
echo "## a113's and stage B's tests at v2" >> $R
t "qs1 gather v2" python3 $Q/qs1_test.py $TR/v2 $RT/gather_s4 $O/qs1
t "qs1 gather v2 NEG" python3 $Q/qs1_test.py $TR/v2 $RT/gather_s4 $O/qs1n --neg
t "qs2 v2" python3 $Q/qs2_test.py $TR/v2 $O/qs2
t "qs2 --bridge v2" python3 $Q/qs2_test.py $TR/v2 $O/qs2b --bridge
t "qs2 v2 NEG" python3 $Q/qs2_test.py $TR/v2 $O/qs2n --neg
t "qs4 v2" python3 $Q/qs4_test.py $TR/v2 $O/qs4
t "qs4 v2 NEG" python3 $Q/qs4_test.py $TR/v2 $O/qs4n --neg
t "qs5 v2 (A113 format: superseded by offpath --case onpath)" python3 $Q/qs5_test.py $TR/v2 $O/qs5
t "stage-B ch_test.sh v2 (inject_ca ch_short)" bash $QB/ch_test.sh $TR/v2 $RT/gather_s4 $O/chB
echo "## dipdiag (v2 records)" >> $R
for r in gather_s4 brl_s4 lfsr_s1 lfsr_s2 horner_s2 mul_s1; do t "dipdiag $r" python3 $TS/dipdiag.py /tmp/bot/tmp/a114_runs/v2/$r $TR/v2/research/tools; done
echo "done $(date -u +%T)" >> $R
