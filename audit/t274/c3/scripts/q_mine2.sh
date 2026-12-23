#!/usr/bin/env bash
# q_mine2.sh -- clean re-run of prime with MY inserter's SDF (prime_mine was overwritten by a stray queue of mine), core 50,
# after fold64 (q_more) is done on that core.
B=/tmp/bot/t274/c3
while [ $(grep -c "fold64_pat fast rc" $B/work/ca/queue_more.log) -lt 1 ]; do sleep 15; done
$B/scripts/run_rule.sh $B/rs $B/work/ca/prime_mine2 research/data/validation/specs/x2/prime_s1.spec 50
echo QMINE2DONE
