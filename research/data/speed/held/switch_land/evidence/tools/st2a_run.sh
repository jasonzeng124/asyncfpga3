#!/bin/bash
# st2a -- (a) on our side, the owner's control: share_test_2 x2 s2 (DPORT=1: the generator refuses at generate) must run
# vvp and PASS, stamped vvp. The route = gendport's ship rung of share_test_2 s2 (gs_task.sh v2 at the chain, nextpnr
# 8eb763d9512916cd; its result: "rung: generator refused (gensim.sh exit 3): GENSIM-REFUSED generate: DSP48E1 c_000010:
# DPORT=1 ..."), copied; judged as edge_task.sh judges ship (margin_gate.sh meas, TBATCH 1.2 ms, GATE_STOP_FIRST=1,
# GATE_MEMEXP) with the switch_land tree. Reference verdict (ref2/share_test_2_s2_x2.ref, a farm vvp): PASS 3/3 cycles 702.
R=/tmp/bot/tmp/genbar/wts; X=/tmp/bot/tmp/genbar/sw/st2a; G=/tmp/bot/tmp/gendport/runs/s2_head
export SHARED=/orcd/scratch/orcd/012/zjason/afpga/shared TMPDIR=/tmp/bot/tmp/genbar TC=$SHARED/research_tc/npnr_a18
rm -rf $X/hw $X/meas; cp -r $G/h/ship $X/hw; cp $G/exp.txt $G/memexp.txt $X/
T0=$(date +%s)
GATE_MEMEXP=$X/memexp.txt GATE_TBATCH=1200000 GATE_STOP_FIRST=1 $R/research/tools/margin/margin_gate.sh $X/hw share_test_2 \
  $R/research/data/suite/vec/share_test_2.hex $X/exp.txt $X/meas meas < /dev/null > $X/out.txt 2>&1
echo "rc $? wall $(( $(date +%s) - T0 )) s" >> $X/out.txt
cat $X/meas/env.simstamp.txt >> $X/out.txt
grep -m1 '^ship' /tmp/bot/tmp/genbar/wts/research/data/speed/gen/suite/ref2/share_test_2_s2_x2.ref >> $X/out.txt 2>/dev/null
grep -m2 'verdict ship_m0\|^row	ship	0' /tmp/bot/tmp/genbar/wts/research/data/speed/gen/suite/ref2/share_test_2_s2_x2.ref >> $X/out.txt 2>/dev/null
