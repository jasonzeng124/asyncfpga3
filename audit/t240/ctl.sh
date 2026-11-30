#!/usr/bin/env bash
# T240 control: item 53b's image_resize s1 v14 route (research/data/suite/board/v14_1b_r1/image_resize.spec at
# f2131af1a2): own rebuild, then own GLS at the measured band on the suite vectors (t205/one.sh).
set -u
A=/tmp/bot/repo/audit; RC=f2131af1a2; SP=/tmp/bot/wt-r240/research/data/suite/board/v14_1b_r1/image_resize.spec
bash $A/t205/build.sh v14br1_image_resize $RC $SP > /dev/null 2>&1
grep -E '^sdf|^fasm|^ff' $A/t205/v14br1_image_resize.log | sed 's/untrimmed fasm [0-9a-f]*//' > $A/t240/ctl_rebuild.txt
VECO=/tmp/bot/wt-r240/research/data/suite/vec/image_resize.hex bash $A/t205/one.sh v14br1_image_resize image_resize meas band > /dev/null 2>&1
echo DONE > $A/t240/ctl.done
