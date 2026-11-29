#!/usr/bin/env bash
# T187 batch: each kernel's recorded seeds (1-4; 5 where research's route.txt has it), P workers; a killed kernel does
# not stop the batch (each job wrapped so xargs never sees a signal).
P=${P:-5}; LIST=$1
cat $LIST | xargs -P $P -I{} bash -c 'k={}; s="1 2 3 4"; grep -q "seed 5 " /tmp/bot/wt-r/research/data/suite/dynamatic/routed/$k/route.txt 2>/dev/null && s="$s 5"; OUT=/tmp/bot/t187 timeout 7200 bash /tmp/bot/repo/audit/t187/dyn_one.sh $k $s || true'
echo BATCHDONE $(date -u) >> /tmp/bot/t187_all.out
