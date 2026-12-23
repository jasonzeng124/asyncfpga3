#!/bin/bash
# neg_stop.sh -- audit T274 C2 Q3: does judge38.py (current pin) keep a stopped run's verdict and refuse a wrong stop?
# Logs are the OLD pin's vvp logs of prime s2 (full runs, no stop), cut by hand to what an early-stopped run prints.
#   A: p6510_m0 (FAIL: call 6 wrong cycles) cut after call 6 + "stopped=1"       -> expect FAIL, stopped at call 6
#   B: p6510_m0 cut after call 4 (a right call) + "stopped=1"                    -> expect GENSIM-FAILED, exit 2
#   C: p6745_m0 (PASS) cut after call 6 + "stopped=1"                            -> expect GENSIM-FAILED, exit 2
#   D: p6745_m0 cut after call 6, aborted=1 but NO stopped=1 (a plain abort)     -> expect FAIL (an aborted run)
#   E: p6510_m0 full, unchanged                                                  -> expect FAIL, ran=12
set -uo pipefail
J=$1/research/tools/dyn38/judge38.py; B=$2; ST=$3; O=$4; mkdir -p $O
cut_at() {  # cut_at LOG LASTCALL STOPPED -> stdout
  awk -v c="$2" '/^DYNRES call=/ {split($2, a, "="); if (a[2] + 0 > c) exit} /^DYNSUMMARY/ {exit} {print}' "$1"
  sm=$(grep '^DYNSUMMARY' "$1" | head -1 | sed -E "s/aborted=[0-9] ran=[0-9]+/aborted=1 ran=$(( $2 + 1 ))/")
  [ "$3" = 1 ] && sm="$sm stopped=1"; echo "$sm"
}
cut_at $ST/p6510_m0.log 6 1 > $O/A.log; cut_at $ST/p6510_m0.log 4 1 > $O/B.log; cut_at $ST/p6745_m0.log 6 1 > $O/C.log
cut_at $ST/p6745_m0.log 6 0 > $O/D.log; cp $ST/p6510_m0.log $O/E.log
for x in A B C D E; do mkdir -p $O/mem_$x; python3 $J $O/$x.log $B $B/est.txt --memout $O/mem_$x > $O/$x.judge 2>&1; echo "$x rc=$? $(head -1 $O/$x.judge)"; done
