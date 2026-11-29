#!/usr/bin/env bash
# T216: board item 53 pre-run -- rebuild every v14_1b spec at research RC (audit/t205/build.sh, the board's specs), then
# GLS at the measured band (audit/t205/one.sh, VECO = the suite's own vector file) for each; 6 builds / 8 GLS at a time.
set -u
RC=$1; A=/tmp/bot/repo/audit; SP=/tmp/bot/wt-r216/research/data/suite/board/v14_1b
W=/tmp/bot/wt-t205-$RC; [ -d $W ] || git -C /tmp/bot/repo worktree add -q --detach $W $RC
ks=$(ls $SP/*.spec | xargs -n1 basename | sed 's/\.spec$//')
echo "$ks" | xargs -P 6 -I{} sh -c "bash $A/t205/build.sh v14b_{} $RC $SP/{}.spec > /dev/null 2>&1"
for k in $ks; do grep -E '^sdf|^fasm|^ff' $A/t205/v14b_$k.log | tr '\n' ' ' | sed "s/^/$k: /"; echo; done > $A/t216/rebuilds.txt
vec() { if [ -f /tmp/bot/wt-r216/kernels/$1/vec.hex ]; then echo /tmp/bot/wt-r216/kernels/$1/vec.hex; else echo /tmp/bot/wt-r216/research/data/suite/vec/$1.hex; fi; }
for k in $ks; do echo "$k $(vec $k)"; done | xargs -P 8 -L 1 sh -c "VECO=\$1 bash $A/t205/one.sh v14b_\$0 \$0 meas band > /dev/null 2>&1"
echo DONE > $A/t216/driver.done
