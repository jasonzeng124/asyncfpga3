#!/usr/bin/env bash
# q_more.sh -- three more routes, head vs patched, both corners: quadrec_s1 (core 48), twoloops_s1 (49), fold64_s1 (50).
B=/tmp/bot/t274/c3; RS=$B/rs
run() { $B/scripts/run_rule.sh $RS $B/work/ca/${1}_head $2 $3; $B/scripts/run_rule.sh $RS $B/work/ca/${1}_pat $2 $3; }
run quadrec research/data/suite/board/u8s1/quadrec_s1.spec 48 &
run twoloops research/data/suite/board/u8s1/twoloops_s1.spec 49 &
run fold64 research/data/suite/board/v29/fold64_s1.spec 50 &
wait; echo QMOREDONE
