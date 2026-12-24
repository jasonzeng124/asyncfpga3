#!/bin/bash
# test_benchfall.sh [BENCHFALL.PY] -- tests of benchfall.py (helper benchfall), with negative controls that must fail.
# Expected values come from the rule (corrected = min(base, max(ideal, base - clrpath)), run 1 of each batch), worked by
# hand below, never from a run of the tool.  The real-route case (test_memory_12 s2, SLOW_MAX: benchfall_fixtures/) checks the
# tool's base sum against an awk sum of the farm's kwin_smax.tsv column 4 (run 1), and that nothing changes there (the
# ideal bench measured 0 on every call: helper benchfall README.md).
# Then the same cases are run against the tool with each BENCHFALL_BREAK negative control (noclamp: the ideal window
# taken as it is; allclr: the clear path subtracted from every call; noforcecheck: the one-force-per-call check off):
# EACH must make at least one case fail, or this test fails.  rc 0 = all good.
set -uo pipefail
D=$(cd "$(dirname "$0")" && pwd)
T=${1:-$D/benchfall.py}
FX=${BENCHFALL_FIXTURES:-$D/benchfall_fixtures}
W=$(mktemp -d "${TMPDIR:-/tmp}/tbf.XXXXXX"); trap 'rm -rf "$W"' EXIT

# --- synthetic logs: 4 batches x 2 runs; run-1 windows base 100000 200000 300000 50000; ideal 100000 199000 290000 50500;
# clear path 2000 on every call.  By the rule: batch 0 unchanged 100000; batch 1 199000 (1000 < 2000: the ideal window);
# batch 2 max(290000, 298000) = 298000 (CLAMPED: more than the clear path moved); batch 3 min(50000, 50500) = 50000 (ideal
# longer: kept).  Sum 647000 against 650000: delta -3000, changed 2/4, clamped 1, ideal_longer 1.
mk() {   # mk FILE MODE(base|ideal|ideal_noerr...) -- writes a log
  python3 - "$1" "$2" <<'PY'
import sys
f, mode = sys.argv[1], sys.argv[2]
base = [100000, 200000, 300000, 50000]
ideal = [100000, 199000, 290000, 50500]
w = base if mode == "base" else ideal
L, t, call, nf = [], 1000000, 0, 0
nb = 3 if mode == "ideal_short" else 4
for j in range(nb):
    for r in range(2):
        win = w[j] if r == 0 else w[j] + 7          # run 2 differs: the rule must take run 1
        if mode != "base":
            nf += 1
            if not (mode == "ideal_noforce" and j == 2 and r == 0):
                pass
            fr = nf if mode != "ideal_noforce" else nf - (1 if (j, r) >= (2, 0) else 0)
            L.append("BFALL call=%d reqr=%d iack=%d reqf=%d clr=0 forced=%d srr=%d clrpath=2000 ack:start=%d"
                     % (call, t, t + 40000, t + 40000, fr, t + 41700, t + 39000))
        L.append("KWIN call=%d req=%d done=%d win=%d" % (call, t, t + win, win))
        call += 1; t += 1000000
    L.append("BENCHRES batch=%d n=2 completed=2 latmin=10 latmax=10 fclk_ps=12000" % j)
if mode == "ideal_err":
    L.insert(3, "BFALL-ERROR ideal: req reads 1 after the release at 123")
open(f, "w").write("\n".join(L) + "\n")
PY
}
mk "$W/base.log" base; mk "$W/ideal.log" ideal; mk "$W/short.log" ideal_short; mk "$W/err.log" ideal_err; mk "$W/nof.log" ideal_noforce
printf '# batch n_runs windows_ps kwin_run1_ps tail_run1_ps rtz_run1_ps latmin_ns latmax_ns\n0\t2\t100000,100007\t100000\t1\t1\t1\t1\n1\t2\t200000,200007\t200000\t1\t1\t1\t1\n2\t2\t300000,300007\t300000\t1\t1\t1\t1\n3\t2\t50000,50007\t50000\t1\t1\t1\t1\n' > "$W/base.tsv"

run_cases() {   # run_cases -> number of failed cases (stdout: one line per case)
  local fail=0 out
  chk() { if [ "$2" = 0 ]; then echo "ok   $1"; else echo "FAIL $1"; fail=$((fail + 1)); fi; }
  out=$(python3 "$T" pair "$W/base.log" "$W/ideal.log" 2>&1)
  echo "$out" | grep -q "kwin_ps=650000 kwin_bf_ps=647000 bf_delta_ps=-3000 bf_changed=2/4 bf_clrpath_ps=2000..2000 bf_ideal_longer=1 bf_clamped=1 bf_status=ok"; chk "synthetic log pair: 647000 (clamp + ideal-longer)" $?
  out=$(python3 "$T" pair "$W/base.tsv" "$W/ideal.log" 2>&1)
  echo "$out" | grep -q "kwin_ps=650000 kwin_bf_ps=647000 bf_delta_ps=-3000 .* bf_status=ok"; chk "synthetic tsv base: the same 647000" $?
  python3 "$T" pair "$W/base.log" "$W/short.log" > "$W/o" 2>&1; r=$?
  [ $r = 1 ] && grep -q "bf_status=batches-4-vs-3" "$W/o"; chk "refuses a missing batch (rc 1, batches-4-vs-3)" $?
  python3 "$T" pair "$W/base.log" "$W/err.log" > "$W/o" 2>&1; r=$?
  [ $r = 1 ] && grep -q "bf_status=.*BFALL-ERROR" "$W/o"; chk "refuses a BFALL-ERROR line" $?
  python3 "$T" pair "$W/base.log" "$W/nof.log" > "$W/o" 2>&1; r=$?
  [ $r = 1 ] && grep -q "bf_status=.*forced-7-of-8-calls" "$W/o"; chk "refuses a call that was not forced" $?
  # real route: test_memory_12 s2 SLOW_MAX (fixtures: KWIN / BFALL / BENCHRES lines of the rebuilt route's runs)
  if [ -s "$FX/tm12s2_smax_base.log" ]; then
    local S; S=$(awk -F'\t' '!/^#/ {s += $4} END {print s}' "$FX/tm12s2_kwin_smax.tsv")
    out=$(python3 "$T" pair "$FX/tm12s2_kwin_smax.tsv" "$FX/tm12s2_smax_ideal.log" 2>&1)
    echo "$out" | grep -q "kwin_ps=$S kwin_bf_ps=$S bf_delta_ps=0 bf_changed=0/3 .* bf_status=ok"; chk "test_memory_12 s2 smax: farm tsv sum $S, ideal bench changes nothing" $?
    out=$(python3 "$T" pair "$FX/tm12s2_smax_base.log" "$FX/tm12s2_smax_hold50.log" 2>&1)
    # the NEG run (req held 50 ns after the ack) used as an "ideal" log must not be credited: every window is longer -> kept
    echo "$out" | grep -q "kwin_ps=$S kwin_bf_ps=$S bf_delta_ps=0 .* bf_ideal_longer=3 .*"; chk "test_memory_12 s2: a slower bench is never credited" $?
    # the NEG run as the BASE (a bench 50 ns slower): every run-1 window is longer than the ideal one by far more than the
    # clear path, so each call is corrected by exactly its clear path (the ideal log's clrpath): sum = hold50 run-1 sum -
    # the clear paths of the 3 run-1 calls (awk: the first KWIN of each batch; clrpath of the BFALL line of that call)
    local H CP; H=$(awk '/^KWIN / {if (!t) {sub(/.*win=/, ""); s += $1; t = 1}} /^BENCHRES / {t = 0} END {print s}' "$FX/tm12s2_smax_hold50.log")
    CP=$(awk '/^KWIN / {if (!t) {c = $2; sub(/call=/, "", c); want[c] = 1; t = 1}} /^BENCHRES / {t = 0}
              /^BFALL call=/ {c = $2; sub(/call=/, "", c); for (i = 1; i <= NF; i++) if ($i ~ /^clrpath=/) {v = $i; sub(/clrpath=/, "", v); cp[c] = v}}
              END {for (c in want) s += cp[c]; print s}' "$FX/tm12s2_smax_ideal.log")
    out=$(python3 "$T" pair "$FX/tm12s2_smax_hold50.log" "$FX/tm12s2_smax_ideal.log" 2>&1)
    echo "$out" | grep -q "kwin_ps=$H kwin_bf_ps=$((H - CP)) bf_delta_ps=-$CP bf_changed=3/3 .* bf_clamped=3 bf_status=ok"; chk "test_memory_12 s2, a 50 ns slower bench as base: corrected by the clear path only ($H - $CP)" $?
  else
    chk "fixtures present ($FX)" 1
  fi
  return $fail
}

echo "== benchfall.py as it is ($T)"
run_cases; F0=$?
NEGBAD=0
for neg in noclamp allclr noforcecheck; do
  echo "== negative control BENCHFALL_BREAK=$neg (must fail at least one case)"
  BENCHFALL_BREAK=$neg run_cases > "$W/neg_$neg.txt"; n=$?
  grep FAIL "$W/neg_$neg.txt" | sed 's/^/   /'
  if [ "$n" -gt 0 ]; then echo "ok   NEG $neg failed $n case(s)"; else echo "FAIL NEG $neg failed nothing: the test cannot see this defect"; NEGBAD=$((NEGBAD + 1)); fi
done
if [ "$F0" = 0 ] && [ "$NEGBAD" = 0 ]; then echo "test_benchfall: PASS"; exit 0; fi
echo "test_benchfall: FAIL (cases failed $F0, blind negative controls $NEGBAD)"; exit 1
