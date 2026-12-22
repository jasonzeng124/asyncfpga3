#!/bin/bash
# c64trace.sh -- collatz64 s1 at its SHIP rung (deviation: the edge is d3, whose ladder line was never saved; see
# farm/local/collatz64_s1_ship/result.txt): mkedge (fasm must = the ship row's 890273f5) + meas GLS + calltrace
# (trace_one.sh), then analyze38.sh on the longest call (vector 8, n = 0x3cc69ff: calltrace call 16), region uori6.
WD=$SHARED/helpers/trace38; cd $WD/wt
$WD/keep/trace_one.sh research/data/pred8v29/specs/collatz64_s1.spec collatz64 1 $WD/farm/local/collatz64_s1_ship research/data/eventgraph/gate/c6419.hex
grep -q "trace_one collatz64 s1 ship done" $WD/trace.log && $WD/keep/analyze38.sh collatz64 ship 16 uori6 $WD/dyn/collatz64_p8.est.txt 25.175
