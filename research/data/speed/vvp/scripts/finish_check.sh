#!/bin/bash
# finish_check.sh -- once both quadrec full runs have ended: verdict, user CPU and line identity of
#   before = /usr/bin/vvp through margin_gate.sh (q4ship, the judge path)
#   after  = ivl_sched/vvp/vvp (vvp_sched_index.patch) on q4/tick.vvp (= the same image + a 100 ns /proc tick monitor)
#   ref    = the live edge's ship_m0 (same route, same cells/gls), /tmp/bot/edge/quadrec_s4/g/ship_m0
V=/tmp/bot/speed/vvp; S=$V/scripts/verdict.sh
echo "before: $(cat $V/q4ship.verdict 2>/dev/null) | vvp user $(grep 'User time' $V/q4ship/env/vvp.time 2>/dev/null | awk '{print $4}') s"
$S $V/q4ship/env/run.log
echo "after:  vvp user $(grep 'User time' $V/q4/r_full_sched/time.txt 2>/dev/null | awk '{print $4}') s"
$S $V/q4/r_full_sched/run.log
echo "ref (live edge ship_m0): $(head -1 /tmp/bot/edge/quadrec_s4/g/ship_m0/verdict.txt)"
$S /tmp/bot/edge/quadrec_s4/g/ship_m0/benchres.txt
cmp <(grep -E '^(BENCH|RUNT|MEMPORT|RAMB18)' $V/q4ship/env/run.log) <(grep -E '^(BENCH|RUNT|MEMPORT|RAMB18)' $V/q4/r_full_sched/run.log) \
  && echo "before vs after: every BENCH*/RUNT*/MEMPORT*/RAMB18 line IDENTICAL"
python3 $V/scripts/tickprof.py $V/q4/r_full_sched/run.log 1000
