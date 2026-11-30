#!/usr/bin/env bash
# T245: board item 59 pre-run -- rebuild the 26 v14tp specs at research 835a70b5aa (t205/build.sh), then the audit's
# GLS with research's port-B patch (t235/gls.sh) on a sample: iir_s1, share_test_2_s1, test_memory_1_s1,
# test_memory_2_s1, vector_rescale_s2, test_stdint_s3.
set -u
A=/tmp/bot/repo/audit; RC=835a70b5aa; SP=/tmp/bot/wt-r245/research/data/suite/board/v14tp
ks=$(ls $SP/*.spec | xargs -n1 basename | sed 's/\.spec$//' | grep -v '^image_resize')
echo "$ks" | xargs -P 4 -I{} sh -c "bash $A/t205/build.sh tp59_{} $RC $SP/{}.spec > /dev/null 2>&1"
for k in $ks; do echo "$k: $(grep -E '^sdf|^fasm|^ff' $A/t205/tp59_$k.log | sed 's/untrimmed fasm [0-9a-f]*//' | tr '\n' ' ' | cut -c1-230)"; done > $A/t245/rebuilds.txt
for r in iir_s1 share_test_2_s1 test_memory_1_s1 test_memory_2_s1 vector_rescale_s2 test_stdint_s3; do
  k=$(echo $r | sed 's/_s[1-4]$//'); (VECDIR=/tmp/bot/wt-r245 bash $A/t235/gls.sh $k tp59_$r tp > /dev/null 2>&1 &); done
echo DONE > $A/t245/driver.done
