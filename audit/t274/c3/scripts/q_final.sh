#!/usr/bin/env bash
# q_final.sh -- clean re-runs: plant2 head (core 48) and plant2 patched (core 50), slow; then digitdiv head (48) and
# patched (50), both corners. (The first plant runs were started twice into the same directory and are discarded.)
B=/tmp/bot/t274/c3; RS=$B/rs; SP=research/data/validation/specs/x2/prime_s1.spec; SD=research/data/suite/board/v28/digitdiv_s1.spec
( $B/scripts/run_rule.sh $RS $B/work/ca/plant2_head $SP 48 slow; $B/scripts/run_rule.sh $RS $B/work/ca/digitdiv_head $SD 48 ) &
( $B/scripts/run_rule.sh $RS $B/work/ca/plant2_pat $SP 50 slow; $B/scripts/run_rule.sh $RS $B/work/ca/digitdiv_pat $SD 50 ) &
wait; echo QFINALDONE
