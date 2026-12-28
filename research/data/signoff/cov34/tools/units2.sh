#!/bin/bash
# units.sh TREE OUT: run the unit suites on a tree, one line per test
T=$1; OUT=$2; cd "$T" || exit 1; : > "$OUT"
export TMPDIR=/tmp/bot/tmp/cov34_t
run() { local name=$1; shift; local o; o=$(timeout 900 taskset -c 120 "$@" 2>&1); local rc=$?; echo "$name rc=$rc :: $(echo "$o" | grep -v '^\s*$' | tail -1 | cut -c1-160)" >> "$OUT"; }
for t in cells/verify/test_*.py; do run "$t" python3 "$t"; done
run research/tools/test_ce_return_lag.py python3 research/tools/test_ce_return_lag.py
for t in ackcut_checks_test.py ix_d12_test.py ix_onedge_test.py cov34_test.py; do run signoff/tests/$t python3 research/data/signoff/tests/$t; done
for t in q_row_test.sh race_pad_test.sh; do run signoff/tests/$t bash research/data/signoff/tests/$t; done
[ -f research/data/signoff/v341d/tests/test_v341d_rule.py ] && run v341d/tests/test_v341d_rule.py python3 research/data/signoff/v341d/tests/test_v341d_rule.py
