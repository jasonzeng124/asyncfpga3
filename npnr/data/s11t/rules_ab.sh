#!/usr/bin/env bash
# rules_ab.sh ARM -- the rule tools with the old unescape (runs/s11t/res = ea5c9fd7c4c) and the fixed one (runs/s11t/arm =
# ea5c9fd7c4c + sdf_unescape_all.patch) on one arm's route, as research's slow_peaks2.sh: xray SDF (py_new, the fixed
# xray_delay.py) -> corner_sdf.py --band 1 (SLOW_MAX everywhere) -> tighten.py (every rule it runs by default).
# Prints whether corner_sdf's SDF and tighten's log are byte-equal between the two trees.
set -u
D=$HOME/dev2/proj/afpga-npnr; A=$D/runs/s11t/arms/$1_s1
. ~/.venvs/afpga/bin/activate; export PYTHONDONTWRITEBYTECODE=1 COLUMNS=1000
for t in res arm; do
  T=$D/runs/s11t/$t; S=$A/rules_$t; rm -rf $S; mkdir -p $S
  nice -n 10 taskset -c 4,5 python3 $T/research/tools/corner_sdf.py $A/py_new/xray.sdf $A/varshift_bench_gen_routed.json \
    $S/slowmax.sdf --band 1 > $S/corner.log 2>&1; echo "corner_sdf $t rc=$?"
  ln -sf $A/varshift_bench_gen_routed.json $S/slowmax_routed.json
  ( cd $T/cells && nice -n 10 taskset -c 4,5 python3 verify/tighten.py $S/slowmax.sdf > $S/tighten.log 2>&1; echo "tighten $t rc=$?" )
done
echo "corner_sdf SDF: $(cmp -s $A/rules_res/slowmax.sdf $A/rules_arm/slowmax.sdf && echo EQUAL || echo DIFFER) ($(md5sum < $A/rules_arm/slowmax.sdf | cut -c1-8))"
echo "tighten log (paths masked): $(diff <(sed "s#$A/rules_res#X#g" $A/rules_res/tighten.log) <(sed "s#$A/rules_arm#X#g" $A/rules_arm/tighten.log) > $A/rules_diff.txt && echo EQUAL || echo "DIFFER ($(grep -c '^[<>]' $A/rules_diff.txt) lines)") ($(wc -l < $A/rules_arm/tighten.log) lines)"
grep -E '^rule [A-Z]|VIOLAT|PASS|FAIL' $A/rules_arm/tighten.log | head -12
