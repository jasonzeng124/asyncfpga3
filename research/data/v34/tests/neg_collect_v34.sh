#!/bin/bash
# neg_collect_v34.sh -- each guard of collect_v34.py removed in a mutant copy; tests/test_collect_v34.sh must exit 1 on every
# mutant (and 0 on the real file).  Exit 0 = so; 1 = a mutant passed (that guard is not tested) or the real file failed.
set -uo pipefail
D=$(cd "$(dirname "$0")/.." && pwd); T=$(mktemp -d "${TMPDIR:-/tmp}/neg_cv34.XXXXXX"); trap 'rm -rf "$T"' EXIT
bad=0
bash "$D/tests/test_collect_v34.sh" "$D/collect_v34.py" > "$T/real.out" 2>&1; rc=$?
echo "real collect_v34.py: rc $rc ($(grep -c '^ok' "$T/real.out") ok, $(grep -c '^FAIL' "$T/real.out") FAIL)"; [ $rc = 0 ] || bad=1
mut() {   # mut NAME PYTHON-REPLACE-OLD PYTHON-REPLACE-NEW
  python3 - "$D/collect_v34.py" "$T/$1.py" "$2" "$3" <<'PY' || { echo "mutant $1: pattern not found"; exit 1; }
import sys
s = open(sys.argv[1]).read()
assert sys.argv[3] in s, sys.argv[3]
open(sys.argv[2], "w").write(s.replace(sys.argv[3], sys.argv[4], 1))
PY
  bash "$D/tests/test_collect_v34.sh" "$T/$1.py" > "$T/$1.out" 2>&1; local r=$?
  echo "mutant $1: rc $r (FAIL lines: $(grep '^FAIL' "$T/$1.out" | cut -c6-60 | tr '\n' ';'))"; [ $r = 1 ] || bad=1
}
mut no_pick_guard 'elif c != "NOT-CLEAN":
            wait.append(f)' 'elif False:
            wait.append(f)' || bad=1
mut no_dup_guard 'if not old["has_result"] or q in a.rerun:' 'if True:' || bad=1
mut no_fail_closed 'bad = [c for c, ok in chk if not ok]' 'bad = []' || bad=1
mut flowfail_decided 'return "FLOW-FAILED", "flow-failed:"' 'return "NOT-CLEAN", "flow-failed:"' || bad=1
mut no_stale_guard 'if a.code and c in ("CLEAN", "NOT-CLEAN") and r.get("rule_code") != a.code:' 'if False:' || bad=1
exit $bad
