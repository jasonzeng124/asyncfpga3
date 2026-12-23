#!/usr/bin/env bash
# q48.sh -- core 48 queue: after the GLS draws, prime with MY OWN DI inserter's SDF (both corners).
B=/tmp/bot/t274/c3; RS=$B/rs; SP=research/data/validation/specs/x2/prime_s1.spec
while [ $(grep -c "draw:6" $B/work/gls/run_draws.txt 2>/dev/null) -lt 2 ]; do sleep 10; done
$B/scripts/run_rule.sh $RS $B/work/ca/prime_mine $SP 48
echo Q48DONE
