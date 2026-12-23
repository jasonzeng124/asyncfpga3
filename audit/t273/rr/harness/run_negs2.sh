#!/usr/bin/env bash
# run_negs2.sh -- the auditor's A3 NEGs (run_negs.sh) re-run against research HEAD 3b2977bb53 (TREE=new: judge38.py eb1436be9be7,
# dyn_ctl.sh c09247430905) and 26ab27ce75^ (TREE=old: judge38.py 9562541a7750, dyn_ctl.sh 5dc099e1d3cb), on vector dirs made by
# HEAD's exp38.py (canary past each array). The stub has no stop rule: every line is the DYN38_STOP=0 / vvp-fallback case.
cd /tmp/bot/t273/rr/neg && source lib.sh
echo "new: dyn_ctl $(md5sum < $RSNEW/research/tools/ctl/dyn_ctl.sh | cut -c1-12) judge $(md5sum < $RSNEW/research/tools/dyn38/judge38.py | cut -c1-12); old: dyn_ctl $(md5sum < $RSOLD/research/tools/ctl/dyn_ctl.sh | cut -c1-12) judge $(md5sum < $RSOLD/research/tools/dyn38/judge38.py | cut -c1-12); $(date -u +%FT%TZ)"
MU=front_val_u4@matrix; H='"edge_ps": 4000'
WO="{$H, \"wrong_array\": {\"name\": \"outC\", \"from\": 0, \"delta\": 1}}"
for TREE in old new; do export TREE
echo "## [$TREE] baseline and research-style NEGs (must be caught)"
one $MU p0 real "{$H}"
one $MU s_noarrays noarrays "{$H}"
one $MU s_alwayspass alwayspass "{$H}"
one $MU s_deadall real "{$H, \"dead_all\": true}"
one $MU s_neverfail real "{}"
echo "## [$TREE] wrong circuit + working judge (the wrong circuit IS detectable)"
one $MU w_outC real "$WO"
one $MU w_outC2 real "{$H, \"wrong_array\": {\"name\": \"outC\", \"from\": 2, \"delta\": 1}}"
one $MU w_cyc real "{$H, \"cycles_off\": 1}"
one $MU w_hb real "{$H, \"high_bits\": {\"name\": \"outC\"}}"
one test_memory_12@front_val w_c12 real "{$H, \"wrong_array\": {\"name\": \"a\", \"from\": 0, \"delta\": 1, \"calls_from\": 1}}"
one share_test_2@front w_c12s real "{$H, \"wrong_array\": {\"name\": \"a\", \"from\": 0, \"delta\": 1, \"calls_from\": 1}}"
one loop_path@front w_c real "{$H, \"wrong_array\": {\"name\": \"c\", \"from\": 0, \"delta\": 1}}"
echo "## [$TREE] A3-1 MISSES: same wrong circuits + a judge/vecdir defect (old: ok/ok = missed)"
one $MU m_firstarray firstarray "$WO"
one matrix@front_val m_firstarray_v firstarray "$WO"
one loop_path@front m_firstarray_lp firstarray "{$H, \"wrong_array\": {\"name\": \"c\", \"from\": 0, \"delta\": 1}}"
one $MU m_noexp_outC real "$WO" "" 'rm -f w/b_$n/mem/exp_0_outC.hex'
one $MU m_prefix2 prefix2 "{$H, \"wrong_array\": {\"name\": \"outC\", \"from\": 2, \"delta\": 1}}"
one $MU m_nocycles nocycles "{$H, \"cycles_off\": 1}"
one $MU m_deadhigh real "{$H, \"dead_high\": true, \"high_bits\": {\"name\": \"outC\"}}"
one test_memory_12@front_val m_call0 call0arrays "{$H, \"wrong_array\": {\"name\": \"a\", \"from\": 0, \"delta\": 1, \"calls_from\": 1}}"
one share_test_2@front m_call0s call0arrays "{$H, \"wrong_array\": {\"name\": \"a\", \"from\": 0, \"delta\": 1, \"calls_from\": 1}}"
echo "## [$TREE] the same judge defects on the CORRECT circuit (the controls alone)"
one $MU A_firstarray firstarray "{$H}"
one $MU C_prefix2 prefix2 "{$H}"
one $MU D_nocycles nocycles "{$H}"
one test_memory_12@front_val F_call0 call0arrays "{$H}"
one share_test_2@front F_call0s call0arrays "{$H}"
echo "## [$TREE] auditor's variant dyn_ctl_changed_first.sh (flip only a changed element), judge of this tree"
one $MU a_base real "{$H}" $N/dyn_ctl_changed_first.sh
one $MU a_firstarray firstarray "$WO" $N/dyn_ctl_changed_first.sh
one $MU a_noexp real "$WO" $N/dyn_ctl_changed_first.sh 'rm -f w/b_$n/mem/exp_0_outC.hex'
one loop_path@front a_lp real "{$H}" $N/dyn_ctl_changed_first.sh
one loop_path@front a_lp_fa firstarray "{$H, \"wrong_array\": {\"name\": \"c\", \"from\": 0, \"delta\": 1}}" $N/dyn_ctl_changed_first.sh
one share_test_2@front a_st2 real "{$H}" $N/dyn_ctl_changed_first.sh
one test_memory_12@front_val a_tm12 real "{$H}" $N/dyn_ctl_changed_first.sh
echo "## [$TREE] must-FAIL point: GLS failing edge below P/2 (A3-4; P/4 step reverted in c29edb7bd8a)"
for e in 3400 3200 2000 1000; do one $MU q_$e real "{\"edge_ps\": $e}"; done
done
echo "## [new] stale OUT (A3-1 aside): run 1 fresh, run 2 into the SAME OUT with a sweep38.sh that exits 1 before any run"
TREE=new; n=stale; mktree $n real; mkbuild $n $V/collatz@front "$SHARED/dyn38/front/collatz/est.txt" "{$H}" 2>/dev/null || mkbuild $n $V/bit_count@front_val "$SHARED/dyn38/front_val/bit_count/est.txt" "{$H}"; rm -rf w/o_$n
echo "run 1 fresh OUT: $(w/t_$n/research/tools/ctl/dyn_ctl.sh w/b_$n w/o_$n 6580 2>/dev/null | tail -1)"
touch w/b_$n/sweep_exit1
echo "run 2 same OUT, sweep crashed: $(w/t_$n/research/tools/ctl/dyn_ctl.sh w/b_$n w/o_$n 6580 2>/dev/null | tail -1) (ctl.txt: $(grep -c 'sweep38.sh rc 1' w/o_$n/ctl.txt) 'sweep38.sh rc 1' note)"
rm -rf w/o_${n}_fresh; echo "run 3 fresh OUT, sweep crashed: $(w/t_$n/research/tools/ctl/dyn_ctl.sh w/b_$n w/o_${n}_fresh 6580 2>/dev/null | tail -1)"
