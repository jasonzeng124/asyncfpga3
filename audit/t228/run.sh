#!/usr/bin/env bash
# T228: formal A96 (store-token A/B v14st2: test_memory_1 s1-s4, test_memory_2 s1-s4, test_stdint s2): own rebuilds from
# the part's saves (mk_board_specs --all --stagefix --part-env at the part's commit 718a521f76), then the extraction
# checks of formal's Formal/Band/Inst/StoreTokenV14/*.lean against the own fasm.
set -u
A=/tmp/bot/repo/audit; C=718a521f76; SP=/tmp/bot/specs_v14st2
for k in test_memory_1_s1 test_memory_1_s2 test_memory_1_s3 test_memory_1_s4 test_memory_2_s1 test_memory_2_s2 test_memory_2_s3 test_memory_2_s4 test_stdint_s2; do echo $k; done | \
  xargs -P 5 -I{} sh -c "nice -n 5 bash $A/t205/build.sh st2_{} $C $SP/{}.spec > /dev/null 2>&1"
for k in test_memory_1_s1 test_memory_1_s2 test_memory_1_s3 test_memory_1_s4 test_memory_2_s1 test_memory_2_s2 test_memory_2_s3 test_memory_2_s4 test_stdint_s2; do
  echo "$k: $(grep -E '^sdf|^fasm|^ff' $A/t205/st2_$k.log | sed 's/untrimmed fasm [0-9a-f]*//' | tr '\n' ' ' | cut -c1-220)"; done > $A/t228/rebuilds.txt
echo DONE >> $A/t228/rebuilds.txt
