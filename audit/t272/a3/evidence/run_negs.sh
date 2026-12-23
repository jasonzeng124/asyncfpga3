#!/usr/bin/env bash
# run_negs.sh -- the auditor's NEGs against research/tools/ctl/dyn_ctl.sh (copied verbatim from claude/research 8cce4be25e,
# md5 below), real judge38.py or a one-edit broken copy (mutate.py), the auditor's stub sweep38.sh (stub_sweep38.sh + dut.py),
# on exp38.py's real vector dirs of the 5 fallback kernel/fronts (+ collatz). P = 6580 (ompb 37's). Prints one line per case.
cd /tmp/bot/t272/a3/neg && source lib.sh
echo "dyn_ctl.sh md5 $(md5sum < $RS/research/tools/ctl/dyn_ctl.sh | cut -c1-12); judge38.py md5 $(md5sum < $RS/research/tools/dyn38/judge38.py | cut -c1-12); $(date -u +%FT%TZ)"
one() { local kf=$1 n=$2 j=$3 d=$4 ctl=${5:-} pre=${6:-} e
  e="$SHARED/dyn38/${kf%@*}/${kf#*@}/est.txt"; mktree $n $j $ctl && mkbuild $n $V/$kf "$e" "$d"; [ -n "$pre" ] && eval "$pre"
  printf '%-26s %-14s %-12s %-80s -> %s | flip: %s | P run %s | neg_div %s\n' "$kf" "$n" "$j" "$d" "$(run $n $n 6580)" \
    "$(head -1 w/o_$n/ctl.txt | grep -oP 'flip: \K.*')" "$(grep '^run P=6580' w/o_$n/ctl.txt | grep -oP 'VERDICT \S+')" "$(cat w/o_$n/neg_div 2>/dev/null)"; }
MU=front_val_u4@matrix; H='"edge_ps": 4000'
WO="{$H, \"wrong_array\": {\"name\": \"outC\", \"from\": 0, \"delta\": 1}}"
echo "## baseline and research-style NEGs (must be caught)"
one $MU p0 real "{$H}"
one $MU s_noarrays noarrays "{$H}"
one $MU s_alwayspass alwayspass "{$H}"
one $MU s_deadall real "{$H, \"dead_all\": true}"
one $MU s_neverfail real "{}"
echo "## wrong circuit + working judge (control: the wrong circuit IS detectable)"
one $MU w_outC real "$WO"
one $MU w_outC2 real "{$H, \"wrong_array\": {\"name\": \"outC\", \"from\": 2, \"delta\": 1}}"
one $MU w_cyc real "{$H, \"cycles_off\": 1}"
one $MU w_hb real "{$H, \"high_bits\": {\"name\": \"outC\"}}"
one front_val@test_memory_12 w_c12 real "{$H, \"wrong_array\": {\"name\": \"a\", \"from\": 0, \"delta\": 1, \"calls_from\": 1}}"
one front@share_test_2 w_c12s real "{$H, \"wrong_array\": {\"name\": \"a\", \"from\": 0, \"delta\": 1, \"calls_from\": 1}}"
one front@loop_path w_c real "{$H, \"wrong_array\": {\"name\": \"c\", \"from\": 0, \"delta\": 1}}"
echo "## MISSES: same wrong circuits + a judge/vecdir defect -> dyn_ctl.sh reports ok/ok"
one $MU m_firstarray firstarray "$WO"
one front_val@matrix m_firstarray_v firstarray "$WO"
one front@loop_path m_firstarray_lp firstarray "{$H, \"wrong_array\": {\"name\": \"c\", \"from\": 0, \"delta\": 1}}"
one $MU m_noexp_outC real "$WO" "" 'rm -f w/b_$n/mem/exp_0_outC.hex'
one $MU m_prefix2 prefix2 "{$H, \"wrong_array\": {\"name\": \"outC\", \"from\": 2, \"delta\": 1}}"
one $MU m_nocycles nocycles "{$H, \"cycles_off\": 1}"
one $MU m_deadhigh real "{$H, \"dead_high\": true, \"high_bits\": {\"name\": \"outC\"}}"
one front_val@test_memory_12 m_call0 call0arrays "{$H, \"wrong_array\": {\"name\": \"a\", \"from\": 0, \"delta\": 1, \"calls_from\": 1}}"
one front@share_test_2 m_call0s call0arrays "{$H, \"wrong_array\": {\"name\": \"a\", \"from\": 0, \"delta\": 1, \"calls_from\": 1}}"
echo "## auditor's variant: flip only an element the call CHANGES (no kernel keys; dyn_ctl_changed_first.sh)"
one $MU a_base real "{$H}" $N/dyn_ctl_changed_first.sh
one $MU a_firstarray firstarray "$WO" $N/dyn_ctl_changed_first.sh
one $MU a_noexp real "$WO" $N/dyn_ctl_changed_first.sh 'rm -f w/b_$n/mem/exp_0_outC.hex'
one front@loop_path a_lp real "{$H}" $N/dyn_ctl_changed_first.sh
one front@loop_path a_lp_fa firstarray "{$H, \"wrong_array\": {\"name\": \"c\", \"from\": 0, \"delta\": 1}}" $N/dyn_ctl_changed_first.sh
one front@share_test_2 a_st2 real "{$H}" $N/dyn_ctl_changed_first.sh
one front_val@test_memory_12 a_tm12 real "{$H}" $N/dyn_ctl_changed_first.sh
echo "## P/4 step: GLS failing edge as a fraction of P; old = dyn_ctl.sh at 9dd33e6c0f (before P/4), new = 8cce4be25e"
for e in 3400 3200 2000 1700 1600 1000; do
  one $MU q_old_$e real "{\"edge_ps\": $e}" $N/dyn_ctl_9dd33e6c0f.sh
  one $MU q_new_$e real "{\"edge_ps\": $e}"
done
one $MU q_new_wrong real '{"edge_ps": 2000, "below": "wrong"}'
echo "## stale OUT: run 1 fresh, run 2 into the SAME OUT with a sweep38.sh that exits 1 before any run (collatz, scalar)"
n=stale; mktree $n real; mkbuild $n $V/front@collatz "$SHARED/dyn38/front/collatz/est.txt" "{$H}"; rm -rf w/o_$n
echo "run 1 fresh OUT: $(w/t_$n/research/tools/ctl/dyn_ctl.sh w/b_$n w/o_$n 6580 2>/dev/null | tail -1)"
touch w/b_$n/sweep_exit1
echo "run 2 same OUT, sweep crashed: $(w/t_$n/research/tools/ctl/dyn_ctl.sh w/b_$n w/o_$n 6580 2>/dev/null | tail -1) (ctl.txt: $(grep -c 'sweep38.sh rc 1' w/o_$n/ctl.txt) 'sweep38.sh rc 1' note)"
rm -rf w/o_${n}_fresh; echo "run 3 fresh OUT, sweep crashed: $(w/t_$n/research/tools/ctl/dyn_ctl.sh w/b_$n w/o_${n}_fresh 6580 2>/dev/null | tail -1)"
