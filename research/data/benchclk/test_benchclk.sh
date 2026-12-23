#!/bin/bash
# test_benchclk.sh PATCHED_WT BASE_WT HW OUT -- test + negative controls for benchclk.patch (helper benchclk, 2026-12-23)
#   PATCHED_WT  a checkout with benchclk.patch applied;  BASE_WT  the same commit without it
#   HW          the route's hw dir: research/tools/suite/board_rebuild.sh research/data/suite/board/u8s1/twoloops_s1.spec
#               (twoloops s1 x8, sdf 74c3cb5c, trimmed fasm 1cde5295, npnr_a18 8eb763d9512916cd)
#   OUT         scratch (wiped)
# Each arm is margin_gate.sh smax (the SLOW_MAX column, as research/data/kwin/kw_task.sh runs it), judged by
# check_lat.py (beside this file; expected odata = kernels/twoloops/vec.exp, derived from the C):
#   1. BEFORE (BASE_WT): must FAIL check_lat (kwin_hr/1's drop: batch 2 latmin 54 / latmax 118, batch 5 31 / 96)
#   2. AFTER (PATCHED_WT): must PASS check_lat, verdict PASS 11/11, bench_sta.txt period_ps > 12000, bench_sta.py re-run
#      at that period: setup_fail=0 hold_fail=0, and gsplit's interior timing check: 0 flop pins fail
#   3. NEG (PATCHED_WT at the old period: a python3 shim first on PATH adds bench_sta.py --neg-period 12000, so the
#      patched code runs end to end with FCLK0 = 12 ns): must FAIL check_lat, and bench_sta.txt must say so
#   4. NEG hold (bench_sta.py --neg-hold 2000 on arm 2's env): must report hold_fail > 0
# Prints one line per arm and LAST: TEST PASS | TEST FAIL <why>.
set -uo pipefail
P=$(cd "$1" && pwd); B=$(cd "$2" && pwd); HW=$(cd "$3" && pwd); O=$4; T=$(dirname "$(readlink -f "$0")")
rm -rf "$O"; mkdir -p "$O"; O=$(cd "$O" && pwd)
K=twoloops; EXP=$P/kernels/$K/vec.exp; VEC=$P/kernels/$K/vec.hex
fail() { echo "TEST FAIL $*"; exit 1; }
arm() {   # arm WT NAME [ENV=VAL]: margin_gate.sh smax -> O/NAME/verdict.txt, O/NAME/env/run.log
  local wt=$1 n=$2; shift 2
  mkdir -p "$O/$n"
  ( cd "$wt" && env "$@" GENSIM_CACHE="$O/bin" GATE_STOP_FIRST=1 GATE_TBATCH=1200000 \
      research/tools/margin/margin_gate.sh "$HW" "$K" "$VEC" "$EXP" "$O/$n" smax < /dev/null > "$O/$n/verdict.txt" 2>&1 )
  [ -s "$O/$n/env/run.log" ] || fail "$n: no run.log ($(tail -1 "$O/$n/verdict.txt"))"
  python3 "$T/check_lat.py" "$O/$n/env/run.log" "$EXP" > "$O/$n/check.txt"
  echo "$n: $(head -1 "$O/$n/verdict.txt" | cut -c1-200) | $(cat "$O/$n/check.txt") | $(grep -h '^BENCHSTA' "$O/$n/env/bench_sta.txt" 2>/dev/null) | $(cat "$O/$n/env/kwin.txt" | grep -o 'kwin=[^ ]*\|lat_call_sum_ns=[^ ]*\|lat_runs_differ=[^ ]*' | tr '\n' ' ')"
}
arm "$B" before
grep -q '^CHECK FAIL' "$O/before/check.txt" || fail "BEFORE passes check_lat: this route cannot show the drop"
arm "$P" after
grep -q '^CHECK PASS 11/11' "$O/after/check.txt" || fail "AFTER: $(cat "$O/after/check.txt")"
case $(head -1 "$O/after/verdict.txt") in "PASS 11/11 "*) ;; *) fail "AFTER verdict: $(head -1 "$O/after/verdict.txt")";; esac
BP=$(sed -n 's/^BENCHSTA period_ps=\([0-9]*\).*/\1/p' "$O/after/env/bench_sta.txt")
[ -n "$BP" ] && [ "$BP" -gt 12000 ] || fail "AFTER: bench period ${BP:-none}, expected > 12000 on this route"
grep -q "fclk_ps=$BP " "$O/after/env/run.log" || fail "AFTER: the run did not use fclk_ps=$BP"
python3 "$P/cells/gls/ps/bench_sta.py" "$O/after/env" "$HW/${K}_bench_gen_routed.json" --period "$BP" > "$O/after/sta_at_P.txt" 2>&1
grep -q "^BENCHSTA .* setup_fail=0 hold_fail=0 " "$O/after/sta_at_P.txt" || fail "AFTER: bench_sta at $BP: $(grep BENCHSTA "$O/after/sta_at_P.txt")"
grep -q "^interior timing (GSPLIT_PERIOD $BP): 0 flop pin" "$O/after/env/netlist_split.v.split.txt" \
  || fail "AFTER: gsplit $(grep '^interior timing' "$O/after/env/netlist_split.v.split.txt")"
echo "after: bench_sta at $BP ps: $(grep BENCHSTA "$O/after/sta_at_P.txt"); gsplit: $(grep '^interior timing' "$O/after/env/netlist_split.v.split.txt" | cut -c1-80)"
PY=$(command -v python3); mkdir -p "$O/shim"
printf '#!/bin/bash\ncase "$1" in */bench_sta.py) exec %s "$@" --neg-period 12000;; *) exec %s "$@";; esac\n' "$PY" "$PY" > "$O/shim/python3"
chmod +x "$O/shim/python3"
arm "$P" neg PATH="$O/shim:$PATH"
grep -q "NEGATIVE CONTROL: neg-period 12000" "$O/neg/env/bench_sta.txt" || fail "NEG: the shim did not reach bench_sta.py"
grep -q '^CHECK FAIL' "$O/neg/check.txt" || fail "NEG (period 12000) passes check_lat"
python3 "$P/cells/gls/ps/bench_sta.py" "$O/after/env" "$HW/${K}_bench_gen_routed.json" --period "$BP" --neg-hold 2000 > "$O/neg_hold.txt" 2>&1
H=$(sed -n 's/^BENCHSTA .*hold_fail=\([0-9]*\).*/\1/p' "$O/neg_hold.txt")
[ "${H:-0}" -gt 0 ] || fail "NEG hold: bench_sta reports hold_fail=${H:-none}"
echo "neg_hold: $(grep BENCHSTA "$O/neg_hold.txt")"
echo "TEST PASS"
