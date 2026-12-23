#!/usr/bin/env bash
# q50.sh -- core 50 queue: after all_routes.sh, the planted NEG (slow) and digitdiv head / patched.
B=/tmp/bot/t274/c3; RS=$B/rs; SP=research/data/validation/specs/x2/prime_s1.spec; SD=research/data/suite/board/v28/digitdiv_s1.spec
while ! grep -q ALLDONE $B/work/all_routes.txt; do sleep 10; done
$B/scripts/run_rule.sh $RS $B/work/ca/plant_head $SP 50 slow
$B/scripts/run_rule.sh $RS $B/work/ca/plant_pat $SP 50 slow
$B/scripts/run_rule.sh $RS $B/work/ca/digitdiv_head $SD 50
$B/scripts/run_rule.sh $RS $B/work/ca/digitdiv_pat $SD 50
echo Q50DONE
