#!/usr/bin/env bash
# gates_test.sh TREE ROUTE_DIR OUT -- the verdict's fault-injection tests on one real route (one band, 0.20, the
# shipped flow's environment, --no-size). Each FAULT must make negative_sized.tsv carry the named row (NOT CLEAN);
# "none" is the control (the route's own verdict, printed). PASS / FAIL per fault; exit 1 if any FAIL.
# On HEAD (f9123e6980) every fault FAILS (the route reads CLEAN under each); with gates.patch every fault PASSES.
set -uo pipefail
TREE=$1 RD=$2 OUT=$3; H=$(cd "$(dirname "$0")" && pwd); mkdir -p "$OUT"; bad=0
export TMPDIR=${TMPDIR:-/tmp/bot/tmp/signoff} PYTHONDONTWRITEBYTECODE=1
run() {  # run FAULT
  BD_SKEW_MUXN=1 PYTHONHASHSEED=1 BD_RAM_GUARD_PS=400 BD_SKEW_STEER_SELF=1 CA_JOINAWARE=1 BD_SKEW_AND_JOIN=1 \
  CA_SIZERULE=1 CA_BENCHCAP=1 CA_CELL_BAND=m36 CA_PAD_STALL_PS=10 CA_JOBS=1 \
    python3 "$H/inject_ca.py" "$TREE" "$1" "$RD/seed1" --prefix bridge_i.udut. --band 0.20 \
      --inst-rx '\.chain\.g\[\d+\]\.u$:0.20' --guard-lo 0.90 --guard-hi 1.10 --no-size --out "$OUT/$1" > "$OUT/$1.txt" 2>&1
}
check() {  # check FAULT REGEX: a row of negative_sized.tsv must match REGEX
  run "$1"
  if tail -n +2 "$OUT/$1/negative_sized.tsv" 2>/dev/null | grep -qE "$2"; then echo "PASS $1: $(tail -n +2 "$OUT/$1/negative_sized.tsv" | grep -E "$2" | head -1 | cut -c1-140)"
  else echo "FAIL $1: no row /$2/ (rows: $(tail -n +2 "$OUT/$1/negative_sized.tsv" 2>/dev/null | wc -l); $(grep -m1 'audits exit' "$OUT/$1.txt"))"; bad=1; fi
}
run none; echo "control: $(tail -n +2 "$OUT/none/negative_sized.tsv" | wc -l) row(s); $(grep -m1 'audits exit' "$OUT/none.txt"); $(grep -m1 'verdict:' "$OUT/none.txt")"
check skew_rc2 '^X	-1	X skew exit 2	unfixable'
check arb_raise '^X	-1	X arb_fork exit 2	unfixable'
check j_neg '^J	-5	J bridge_i.udut.injected_merge.uarb1 c1	unfixable'
check j_unres '^G	-1	G J-unresolved bridge_i.udut.injected_merge.uarb1	unfixable'
check f_gap '^G	-1	G F-unmeasured bridge_i.udut.injected_fastfall.udly	unfixable'
check unknown_rule '^U	-7	U Z Z bridge_i.udut.injected_cell	unfixable'
[ "${CH:-0}" = 1 ] && check ch_short '^Ch	-[0-9]+	Ch bridge_i.udut.*	unfixable'
exit $bad
