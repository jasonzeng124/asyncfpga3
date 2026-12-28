#!/bin/bash
# after c3 (PID 1690188): horner 0.20 sequential repeat (c5); after keq (PID 1620289): knife-edge on usqrt r3, fibcall r3
export TMPDIR=/tmp/bot/rule_c/tmp; T=/tmp/bot/rule_c/trees; cd /tmp/bot/rule_c
( while kill -0 1690188 2>/dev/null; do sleep 10; done; echo "c5 start $(date -u +%T)"; CMP=cmp3s.sh /orcd/scratch/orcd/012/zjason/afpga/shared/helpers/rule_c/keep/queue2.sh $T/v3 $T/rc /tmp/bot/rule_c/runs c5 horner/r4:0.20; echo "c5 end $(date -u +%T)" ) &
( while kill -0 1620289 2>/dev/null; do sleep 10; done; echo "keq2 start $(date -u +%T)"; /orcd/scratch/orcd/012/zjason/afpga/shared/helpers/rule_c/keep/keq.sh $T/v3 $T/rc /tmp/bot/rule_c/runs usqrt/r3 fibcall/r3; echo "keq2 end $(date -u +%T)" ) &
wait
