#!/usr/bin/env bash
# run_negs3.sh -- T273 rr: NEW miss candidates against research HEAD 3b2977bb53 (TREE=new) and, for reference, 26ab27ce75^ (old).
# Stub GLS (no stop rule: the DYN38_STOP=0 / vvp-fallback case). "n_*" = wrong circuit + defect; "w_*" = the same wrong circuit
# with the real judge (shows it is detectable); "S_*" = the defect on the correct circuit (controls alone).
cd /tmp/bot/t273/rr/neg && source lib.sh
echo "new: dyn_ctl $(md5sum < $RSNEW/research/tools/ctl/dyn_ctl.sh | cut -c1-12) judge $(md5sum < $RSNEW/research/tools/dyn38/judge38.py | cut -c1-12); $(date -u +%FT%TZ)"
MU=front_val_u4@matrix; H='"edge_ps": 4000'; BC=bit_count@front_val
for TREE in new old; do export TREE
echo "## [$TREE] N1 judge ignores call 0 (skipcall0); circuit wrong on call 0 only"
one $BC w_res0_bc real "{$H, \"result_xor\": {\"calls\": [0], \"xor\": 1}}"
one $BC n_skipcall0_bc skipcall0 "{$H, \"result_xor\": {\"calls\": [0], \"xor\": 1}}"
one $BC S_skipcall0_bc skipcall0 "{$H}"
one test_memory_18@front_val w_x0_tm18 real "{$H, \"wrong_array\": {\"name\": \"x\", \"from\": 0, \"delta\": 1, \"calls_to\": 0}}"
one test_memory_18@front_val n_skipcall0_tm18 skipcall0 "{$H, \"wrong_array\": {\"name\": \"x\", \"from\": 0, \"delta\": 1, \"calls_to\": 0}}"
one fill@front_v22 n_skipcall0_fill skipcall0 "{$H, \"wrong_array\": {\"name\": \"a\", \"from\": 0, \"delta\": 1, \"calls_to\": 0}}"
one test_memory_12@front_val n_skipcall0_tm12 skipcall0 "{$H, \"wrong_array\": {\"name\": \"a\", \"from\": 0, \"delta\": 1, \"calls_to\": 0}}"
echo "## [$TREE] N2 judge compares the last call only (lastcall); circuit wrong on call 0; flip call = md5(route.txt): route lc41 -> j0 5, lc11 -> j0 13 (last)"
one $BC n_lastcall_j5 lastcall "{$H, \"result_xor\": {\"calls\": [0], \"xor\": 1}}" "" 'echo "route lc41" > w/b_$n/route/route.txt'
one $BC n_lastcall_j13 lastcall "{$H, \"result_xor\": {\"calls\": [0], \"xor\": 1}}" "" 'echo "route lc11" > w/b_$n/route/route.txt'
echo "## [$TREE] N3 judge compares results on bits 15:0 only (res16); circuit's result wrong in bit 16 on call 5"
one $BC w_res16_bc real "{$H, \"result_xor\": {\"calls\": [5], \"xor\": 65536}}"
one $BC n_res16_bc res16 "{$H, \"result_xor\": {\"calls\": [5], \"xor\": 65536}}"
echo "## [$TREE] N4 judge compares array words on bits 15:0 only (lo16); outC wrong in bit 16 (positive control for the slice coverage)"
one $MU n_lo16_mx lo16 "{$H, \"high_bits\": {\"name\": \"outC\"}}"
echo "## [$TREE] N5 read-back slice 1 of every array returns what fill loaded (canary intact); outC wrong in bit 16"
one $MU n_fillhigh real "{$H, \"fill_high\": true, \"high_bits\": {\"name\": \"outC\"}}"
one $MU S_fillhigh real "{$H, \"fill_high\": true}"
echo "## [$TREE] N7 a (call, array) with exp38's none-expected marker instead of its expected file; that array wrong"
one fill@front_v22 w_a_fill real "{$H, \"wrong_array\": {\"name\": \"a\", \"from\": 0, \"delta\": 1}}"
one fill@front_v22 n_none_fill real "{$H, \"wrong_array\": {\"name\": \"a\", \"from\": 0, \"delta\": 1}}" "" 'for f in w/b_$n/mem/exp_*_a.hex; do jj=$(basename $f | cut -d_ -f2); rm $f; echo "none expected: synthetic (oracle gave no a)" > w/b_$n/mem/none_${jj}_a.txt; done'
one video_filter@front_v22 n_none_vf real "{$H, \"wrong_array\": {\"name\": \"pixelB\", \"from\": 0, \"delta\": 1}}" "" 'rm w/b_$n/mem/exp_0_pixelB.hex; echo "none expected: synthetic" > w/b_$n/mem/none_0_pixelB.txt'
one $MU n_none_mx real "{$H, \"wrong_array\": {\"name\": \"outC\", \"from\": 0, \"delta\": 1}}" "" 'rm w/b_$n/mem/exp_0_outC.hex; echo "none expected: synthetic" > w/b_$n/mem/none_0_outC.txt'
echo "## [$TREE] N8 expected file shorter than the array (2 of 900 words); outC wrong from element 2"
one $MU n_shortexp_mx real "{$H, \"wrong_array\": {\"name\": \"outC\", \"from\": 2, \"delta\": 1}}" "" 'head -2 w/b_$n/truth/exp_0_outC.hex > w/b_$n/mem/exp_0_outC.hex'
one $MU S_shortexp_mx real "{$H}" "" 'head -2 w/b_$n/truth/exp_0_outC.hex > w/b_$n/mem/exp_0_outC.hex'
echo "## [$TREE] X / Z read-back (the GLS's unknown) at P on an otherwise right circuit: must not PASS"
one $BC x_res_lo real "{$H, \"xfield\": {\"call\": 3, \"field\": \"result\", \"val\": \"xxxxxxxx\"}}"
one $BC x_res_up real "{$H, \"xfield\": {\"call\": 3, \"field\": \"result\", \"val\": \"XXXXXXXX\"}}"
one $BC x_res_z real "{$H, \"xfield\": {\"call\": 3, \"field\": \"result\", \"val\": \"zzzzzzzz\"}}"
one $BC x_res_1x real "{$H, \"xfield\": {\"call\": 3, \"field\": \"result\", \"val\": \"0000001X\"}}"
one $BC x_cyc real "{$H, \"xfield\": {\"call\": 3, \"field\": \"cycles\", \"val\": \"X\"}}"
one $BC x_cyc_part real "{$H, \"xfield\": {\"call\": 3, \"field\": \"cycles\", \"val\": \"12X\"}}"
one test_memory_12@front_val x_status real "{$H, \"xfield\": {\"call\": 1, \"field\": \"status\", \"val\": \"0000000X\"}}"
one $MU x_mem_in real "{$H, \"xmem\": {\"name\": \"outC\", \"call\": 0, \"index\": 5, \"slice\": 1}}"
one $MU x_mem_past real "{$H, \"xmem\": {\"name\": \"outC\", \"call\": 0, \"index\": 950, \"slice\": 0}}"
one $MU x_mem_past_unexp real "{$H, \"xmem\": {\"name\": \"outC\", \"call\": 0, \"index\": 950, \"slice\": 0}}" "" 'rm w/b_$n/mem/exp_0_outC.hex; echo "none expected: synthetic" > w/b_$n/mem/none_0_outC.txt'
echo "## [$TREE] memory backdoor messages in the log"
one $MU bd_notenough real "{$H, \"log_append\": \"WARNING: /x/research/tools/dyn38/dyn38_mem.v:41: \$readmemh(/x/mem/in_0_outC_1.hex): Not enough words in the file for the requested range [0:1023].\"}"
one $MU bd_unable real "{$H, \"log_append\": \"ERROR: /x/dyn38_mem.v:41: \$readmemh: Unable to open /x/mem/in_0_outC_1.hex for reading.\"}"
done
echo "## [new] N6 judge without the canary check (nocanary) + dead read-back of slice 1; outC wrong in bit 16"
TREE=new one $MU w_deadhigh real "{$H, \"dead_high\": true, \"high_bits\": {\"name\": \"outC\"}}"
TREE=new one $MU n_nocanary_deadhigh nocanary "{$H, \"dead_high\": true, \"high_bits\": {\"name\": \"outC\"}}"
TREE=new one $MU S_nocanary nocanary "{$H}"
echo "## [new] N9 stale dump: call j's dump returns call j-L's (synthetic 4-call test_memory_12, call 3 = call 0's vectors; exp 0,1,2,3 on every call); circuit wrong on call 3"
for L in 1 2 3; do TREE=new one tm12x4@front_val n_stale$L real "{$H, \"stale_call\": {\"lag\": $L, \"calls_from\": 3}, \"wrong_array\": {\"name\": \"a\", \"from\": 0, \"delta\": 1, \"calls_from\": 3}}" "" "cp /tmp/bot/t273/rr/est/tm12x4/est.txt w/b_\$n/est.txt"; done
TREE=new one tm12x4@front_val w_tm12x4 real "{$H, \"wrong_array\": {\"name\": \"a\", \"from\": 0, \"delta\": 1, \"calls_from\": 3}}" "" "cp /tmp/bot/t273/rr/est/tm12x4/est.txt w/b_\$n/est.txt"
echo "## [new] stale OUT (A3-1 aside, collatz@front_p8): run 1 fresh, run 2 same OUT with a sweep38.sh that exits 1 before any run"
TREE=new; n=stale; mktree $n real; mkbuild $n $V/collatz@front_p8 "$SHARED/dyn38/front_p8/collatz/est.txt" "{$H}"; rm -rf w/o_$n
echo "run 1 fresh OUT: $(w/t_$n/research/tools/ctl/dyn_ctl.sh w/b_$n w/o_$n 6580 2>/dev/null | tail -1)"
touch w/b_$n/sweep_exit1
echo "run 2 same OUT, sweep crashed: $(w/t_$n/research/tools/ctl/dyn_ctl.sh w/b_$n w/o_$n 6580 2>/dev/null | tail -1) (ctl.txt: $(grep -c 'sweep38.sh rc 1' w/o_$n/ctl.txt) 'sweep38.sh rc 1' note)"
rm -rf w/o_${n}_fresh; echo "run 3 fresh OUT, sweep crashed: $(w/t_$n/research/tools/ctl/dyn_ctl.sh w/b_$n w/o_${n}_fresh 6580 2>/dev/null | tail -1)"
