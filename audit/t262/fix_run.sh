#!/usr/bin/env bash
# T262: the weighted-cap scratch patch (rsfix: _sibling_merge / _ring_merge cap by weight, as the union-find does) on
# every fixture the arm refused with "would wait on its own result": emit, and if it emits, RTL TF plain + TF j1 + NEG.
# fix_run.sh LIST (lines "K FXTAG").  Results in $W/results.txt (W=/tmp/bot/t262c/fixrun).
export W=${W:-/tmp/bot/t262c/fixrun} RS=${RS:-/tmp/bot/rsfix}; T=$(dirname $(readlink -f $0))
mkdir -p $W; for d in fx vec exp; do [ -e $W/$d ] || ln -s /tmp/bot/t262/$d $W/$d; done
awk '{print $1, $2, "TF plain"; print $1, $2, "TF j1"; print $1, $2, "NEG plain"}' $1 | xargs -P ${P:-8} -L1 bash $T/run1.sh > /dev/null 2>&1
echo FIXDONE >> $W/results.txt
