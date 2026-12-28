#!/bin/bash
# final7.sh -- every check on the fresh tree wt_dv4n (754cda21975 + land341b n7 + divack4_main [+ divack4_d12])
set -u
G=/tmp/bot/tmp/wt_dv4n; N0=/tmp/bot/tmp/wt_dv4n0; D=/tmp/bot/tmp/dv4; F=$D/final7; rm -rf $F; mkdir -p $F
export TMPDIR=/tmp/bot/tmp/dv4 PYTHONDONTWRITEBYTECODE=1
RT=/orcd/scratch/orcd/012/zjason/afpga/shared/helpers/rulefast/routes_R1
ext() { awk '/^\[/{t=$0; sub(/\] .*/,"]",t)} /^exit /{print t" "$2}' "$1"; }
cd /tmp/bot/tmp
echo "start $(date -u +%FT%TZ) n7: $(cd $N0 && LC_ALL=C bash research/tools/static/rule_code.sh | tail -1); n7+main: $(cd $G && LC_ALL=C bash research/tools/static/rule_code.sh | tail -1)" > $F/log.txt
echo "patches: main $(md5sum < $D/divack4_main.patch | cut -c1-32) d12 $(md5sum < $D/divack4_d12.patch | cut -c1-32)" >> $F/log.txt
# 1. constructed test + its NEGs
{ taskset -c 31 python3 $G/research/data/signoff/tests/ackcut_checks_test.py $G; echo "exit $?"; } > $F/ackcut_main.txt 2>&1
{ taskset -c 31 python3 $G/research/data/signoff/tests/ackcut_checks_test.py $D/mut/rebased; echo "exit $?"; } > $F/ackcut_rebased.txt 2>&1
{ taskset -c 31 python3 $G/research/data/signoff/tests/ackcut_checks_test.py $N0; echo "exit $?"; } > $F/ackcut_n7only.txt 2>&1
cd $D/mut
./mk.sh m_r_max 'd6, d0 = al(h6 + "/" + pa, o6, d6r), al(jpin, o5, d0r)' 'd6, d0 = d6r, d0r'
SP="$(cat $D/scripts/sp.txt)"$'\n'
./mk.sh m_l_max '    lw = T.shortest_to(edges, o6, jpin)' "$SP    lw = _sp(edges, o6, jpin)"
./mk.sh m_a_side '    dc = [T.shortest_to(edges, tail, c) for _, _, tail, _ in sites]' "$SP    dc = [_sp(edges, tail, c) for _, _, tail, _ in sites]"
./mk.sh m_a_nowire '            wire = w if wire is None else max(wire, w)' '            wire = 0'
./mk.sh m_x_sinks '                                    and _CTYPES[0].get(T.pin_split(x)[0]) != "SLICE_LUTX")):' '                                    and False)):'
./mk.sh m_j_off '            if d in cone or d in dpins:
                if d != jpin:' '            if False:
                if d != jpin:'
./mk.sh m_exc_open '            ok, note = _ackcut_checks(T, edges, back, stops, c, unit, u, pa, cone, dpins, en_pins, arows)' '            try:
                ok, note = _ackcut_checks(T, edges, back, stops, c, unit, u, pa, cone, dpins, en_pins, arows)
            except Exception:
                ok, note = True, "exception ignored"'
./mk.sh m_a_peer '                        and head not in T.reaches(edges, q, stops)):' '                        or True):'
cd /tmp/bot/tmp
for m in m_r_max m_l_max m_a_side m_a_nowire m_x_sinks m_j_off m_exc_open m_a_peer; do r=$(taskset -c 31 python3 $G/research/data/signoff/tests/ackcut_checks_test.py $D/mut/$m 2>&1); echo "$m: $(echo "$r" | tail -1); failing cases: $(echo "$r" | grep ' FAIL ' | awk '{print $1}' | tr '\n' ' ')"; done > $F/mutants.txt
# 2. unit tests: n7 alone (baseline), n7 + main
TESTS_TREE=$N0 bash $D/scripts/run_unit_dv4.sh $N0 n7 > $F/run_unit_n7.log 2>&1
ext $D/l34/out/unit_n7.txt > $F/u_n7.txt
TESTS_TREE=$G bash $D/scripts/run_unit_dv4.sh $G n7_main > $F/run_unit_main.log 2>&1
ext $D/l34/out/unit_n7_main.txt > $F/u_main.txt
for t in n7 main; do diff $D/u_a.txt $F/u_$t.txt > $F/u_${t}_vs_v341a.diff && echo "unit $t vs v341a IDENTICAL $(wc -l < $F/u_$t.txt)" >> $F/log.txt || echo "unit $t vs v341a DIFFERENT" >> $F/log.txt; done
diff $F/u_n7.txt $F/u_main.txt > /dev/null && echo "unit main vs n7 IDENTICAL" >> $F/log.txt || echo "unit main vs n7 DIFFERENT" >> $F/log.txt
# 3. real-route NEGs (main)
{ for x in "il3 if_loop_3 slow 9690" "il3 if_loop_3 fast 1335" "pr prime slow 1959"; do set -- $x
    taskset -c 31 python3 $D/scripts/probe_neg.py $G $RT/$1/hw/$2_bench_gen_routed.json $D/rt/$1/r/xray.sdf $3 $D/sdf/$1_di $4; done; } 2>&1 | grep -v "^skew:\|^ACKCUT" > $F/realneg.txt
# 4. rejudges (main)
$D/scripts/rj.sh N7M $G il3 31,95; $D/scripts/rj.sh N7M $G pr 31,95
# 5. + D12
git -C $G apply $D/divack4_d12.patch && echo "d12 applied: $(cd $G && LC_ALL=C bash research/tools/static/rule_code.sh | tail -1)" >> $F/log.txt
{ taskset -c 31 python3 $G/research/data/signoff/tests/ackcut_checks_test.py $G; echo "exit $?"; } > $F/ackcut_d12.txt 2>&1
{ taskset -c 31 python3 $G/research/data/signoff/tests/ix_d12_test.py $G; echo "exit $?"; } > $F/ix_d12_d12.txt 2>&1
{ taskset -c 31 python3 $G/research/data/signoff/tests/ix_d12_test.py $N0; echo "exit $?"; } > $F/ix_d12_n7only.txt 2>&1
mkdir -p $D/mut/mainonly/research/tools; ln -sfn $G/cells $D/mut/mainonly/cells; for f in $G/research/tools/*; do [ "$(basename $f)" = corner_audit.py ] || ln -sfn $f $D/mut/mainonly/research/tools/; done; cp $D/ca_n7main.py $D/mut/mainonly/research/tools/corner_audit.py
{ taskset -c 31 python3 $G/research/data/signoff/tests/ix_d12_test.py $D/mut/mainonly; echo "exit $?"; } > $F/ix_d12_mainonly.txt 2>&1
TESTS_TREE=$G bash $D/scripts/run_unit_dv4.sh $G n7_d12 > $F/run_unit_d12.log 2>&1
ext $D/l34/out/unit_n7_d12.txt > $F/u_d12.txt
diff $F/u_n7.txt $F/u_d12.txt > /dev/null && echo "unit d12 vs n7 IDENTICAL $(wc -l < $F/u_d12.txt)" >> $F/log.txt || echo "unit d12 vs n7 DIFFERENT" >> $F/log.txt
$D/scripts/rj.sh N7D $G il3 31,95; $D/scripts/rj.sh N7D $G pr 31,95
echo "FINALDONE $(date -u +%FT%TZ)" >> $F/log.txt
