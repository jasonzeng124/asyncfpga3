#!/bin/bash
# t_plants.sh TREE NEGDIR BQHW -- benchclk3 test (audit T273 B3-10): four planted envs; bench_sta.py must raise the
# period past the plant or refuse.  Each plant changes one or two ICBUFs of a rebuilt route's SLOW_MAX netlist_baked.v
# (NEGDIR/<plant>/plant.diff); the routed json is the route's own.
#   nB  twoloops s1 x8: the audit's plant, ic_000059 into PS7 RDATA9, D 983 -> 20983 ps (cone also holds a latch).
#       want period >= 27977 (the audit's aud_sta.py req_final for this pin, aud_ps7req.tsv) or REFUSED
#   nF  twoloops s1 x8: ic_008890 into result_hold[29] D (an async-tainted flop D), 109 -> 20109 ps.
#       want period > 20000 (the plant alone adds 20 ns to a path from a bench flop) or REFUSED
#   nR  twoloops s1 x8: ic_010380 into lat_final[11] SR (an asynchronous reset's release), 2618 -> 22618 ps.
#       want period > 20000 or REFUSED
#   nM  test_memory_12 s3 x2: RAMB18 c_000008's CLKARDCLK ICBUF re-fed from the bench clock (n4) and its ADDR0 ICBUF
#       from a bench flop's Q: a RAMB18 on the bench clock with a bench-clock path in.  want REFUSED (HEAD skips RAMB18
#       pins silently)
T=$(cd "$1" && pwd); N=$2; HW=$3; rc=0
for p in nB:twoloops_1:27977 nF:twoloops_1:20001 nR:twoloops_1:20001 nM:test_memory_12_3:R; do
  IFS=: read -r pl r want <<< "$p"; RJ=$(ls "$HW"/bq_$r/*_routed.json)
  o=$(python3 "$T/cells/gls/ps/bench_sta.py" "$N/$pl" "$RJ" --period 12000 2>&1); e=$?
  pp=$(echo "$o" | sed -n 's/^BENCHSTA period_ps=\([0-9]*\) .*/\1/p')
  ref=0; [ $e != 0 ] && echo "$o" | grep -q REFUSED && ref=1
  if [ "$want" = R ]; then [ $ref = 1 ] && ok=1 || ok=0; w="REFUSED"
  else { [ $ref = 1 ] || { [ -n "$pp" ] && [ "$pp" -ge "$want" ]; }; } && ok=1 || ok=0; w=">= $want or REFUSED"; fi
  r="exit $e, period ${pp:-none}$( [ $ref = 1 ] && echo ', REFUSED') (want $w)"
  if [ $ok = 1 ]; then echo "PASS plant $pl: $r"; else echo "FAIL plant $pl: $r"; rc=1; fi
  echo "$o" | grep -E '^BENCHSTA|REFUSED' | sed 's/^/   /'
done
exit $rc
