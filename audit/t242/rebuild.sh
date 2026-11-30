#!/usr/bin/env bash
# T242: with the audit's own build of the READY patch (/tmp/bot/tc_ready): (a) v14 binary_search s1 from its board spec
# with no knob (must be the spec's bytes); (b) four arm-TFC routes from the arm's farm saves (specs by research's
# mk_board_specs at the arm's commit 166d2ab690) with TFC's five knobs (must be the farm's sdf), then own GLS + oracle.
set -u
A=/tmp/bot/repo/audit; export TC=/tmp/bot/tc_ready
( bash $A/t205/build.sh rdy_binary_search 166d2ab690 /tmp/bot/wt-t205-166d2ab690/research/data/suite/board/v14_1b/binary_search.spec > /dev/null 2>&1 ) &
for k in dot2_s1 fill_s1 test_memory_1_s1 while_loop_3_s1; do ( bash $A/t205/build.sh tfc_$k 166d2ab690 /tmp/bot/specs_tfc/$k.spec > /dev/null 2>&1 ) & done
wait
for n in rdy_binary_search tfc_dot2_s1 tfc_fill_s1 tfc_test_memory_1_s1 tfc_while_loop_3_s1; do echo "$n: $(grep -E '^sdf|^fasm|^ff' $A/t205/$n.log | sed 's/untrimmed fasm [0-9a-f]*//' | tr '\n' ' ' | cut -c1-220)"; done > $A/t242/rebuilds.txt
echo DONE >> $A/t242/rebuilds.txt
