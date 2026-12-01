#!/usr/bin/env bash
# T250: own rebuilds of a sample of item 62's specs (research 573594de76, research/data/suite/board/v14s234) with
# t205/build.sh (installed toolchain), 4 at a time, after T248's builds; sample = the 15 spec names first by md5(name).
set -u
A=/tmp/bot/repo/audit; RC=573594de76; SP=/tmp/bot/wt-t205-$RC/research/data/suite/board/v14s234
[ -d /tmp/bot/wt-t205-$RC ] || git -C /tmp/bot/repo worktree add -q --detach /tmp/bot/wt-t205-$RC $RC
while [ ! -f /tmp/bot/t248/all.done ]; do sleep 60; done
ks=$(for f in $SP/*.spec; do n=$(basename $f .spec); echo "$(echo -n $n | md5sum | cut -c1-8) $n"; done | sort | head -15 | awk '{print $2}')
echo "$ks" | xargs -P 4 -I{} sh -c "bash $A/t205/build.sh t250_{} $RC $SP/{}.spec > /dev/null 2>&1"
for k in $ks; do echo "$k: $(grep -E '^sdf|^fasm|^ff' $A/t205/t250_$k.log | sed 's/untrimmed fasm [0-9a-f]*//' | tr '\n' ' ' | cut -c1-230)"; done > $A/t250/rebuilds.txt
echo DONE > /tmp/bot/t250.done
