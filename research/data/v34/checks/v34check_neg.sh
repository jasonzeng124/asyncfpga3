#!/bin/bash
# v34check_neg.sh [REPO] [OLDCOMMIT...] -- v34_code.sh's v34_check must pass on the checkout the refresh is filed at and fail
# (rc 1) on each defect that matters, every one COMMITTED in a scratch clone (so the check is not just "the tree is dirty"):
#   pos            REPO's HEAD as it is                                         -> rc 0
#   rule_edit      a comment appended to research/tools/signoff_audit.py (RULE_PATHS) -> rc 1 (rule code)
#   size_step      a comment appended to research/tools/inplace/size_step.sh (in the rule code since v34.1b) -> rc 1
#   corners_slow   RULE_CORNERS="slow" in auto_size.sh (land34 F4)               -> rc 1 (rule code; fingerprint)
#   suite_one      a comment appended to research/tools/suite/suite_one.sh     -> rc 1 (flow code)
#   area           a comment appended to research/tools/static/area.py         -> rc 1 (flow code)
#   kwin_sum       a comment appended to cells/gls/ps/kwin_sum.py              -> rc 1 (flow code)
#   benchclk_gone  bench_gate.sh's bench_sta.py call replaced by a fixed 12 ns BENCHSTA line -> rc 1 (fingerprint; flow code)
#   v33fp_edit     a comment appended to research/data/v33/fingerprints.txt   -> rc 1 (flow code: v34_check reads it in place)
#   fixture_v33    a line appended to v33's binary_search fixture             -> rc 1 (fingerprint)
#   dirty          suite_one.sh edited and NOT committed                       -> rc 1 (flow_dirty=1)
#   old:<commit>   research/data/v34 copied onto an older commit (another rule code: v34 8775aff33888 at dce89878b4,
#                  v34.1a 38b998c0e8d1 at the head before v34.1b) and committed -> rc 1
# Prints one line per case; exit 0 = every case as required, 1 = not.
set -uo pipefail
REPO=$(cd "${1:-$(dirname "$0")/../../../..}" && pwd); shift || true
OLD=("$@"); [ ${#OLD[@]} -gt 0 ] || OLD=(dce89878b4)
T=$(mktemp -d "${TMPDIR:-/tmp}/v34neg.XXXXXX"); trap 'rm -rf "$T"' EXIT
G="git -c user.name=v34neg -c user.email=v34neg@local"
bad=0
run() {   # run NAME WANT [MUTATION...]: a scratch clone of REPO's HEAD, the mutation applied and committed, v34_check
  local name=$1 want=$2 W=$T/$1 why rc; shift 2
  git clone -q --shared "$REPO" "$W" 2>/dev/null || { echo "FAIL $name: clone"; bad=1; return; }
  ( cd "$W" && eval "$@" ) > "$T/$name.mut" 2>&1
  [ "$name" = dirty ] || [ "$name" = pos ] || ( cd "$W" && $G commit -q -am "neg $name" ) > /dev/null 2>&1
  why=$(cd "$W" && TMPDIR=$T bash -c '. research/data/v34/v34_code.sh && v34_check'); rc=$?
  if [ "$rc" = "$want" ]; then echo "ok   $name: rc $rc ($(echo "$why" | head -1 | cut -c1-150))"; else echo "FAIL $name: rc $rc, want $want ($(echo "$why" | head -1 | cut -c1-150))"; bad=1; fi
  rm -rf "$W"
}
run pos 0 true
run rule_edit 1 'echo "# neg" >> research/tools/signoff_audit.py'
run size_step 1 'echo "# neg" >> research/tools/inplace/size_step.sh'
run corners_slow 1 'sed -i "s/^RULE_CORNERS=\"slow fast\"/RULE_CORNERS=\"slow\"/" research/tools/auto/auto_size.sh && grep -q "^RULE_CORNERS=\"slow\"" research/tools/auto/auto_size.sh'
run suite_one 1 'echo "# neg" >> research/tools/suite/suite_one.sh'
run area 1 'echo "# neg" >> research/tools/static/area.py'
run kwin_sum 1 'echo "# neg" >> cells/gls/ps/kwin_sum.py'
run benchclk_gone 1 'sed -i "s|^tph bench_sta python3 \"\$G/ps/bench_sta.py\".*|echo \"BENCHSTA period_ps=12000 req_ps=12000 worst_setup_ps=0 setup_fail=0 hold_fail=0 worst_hold_ps=0\" > bench_sta.txt \\\\|" research/tools/eventgraph/bench_gate.sh && ! grep -q "ps/bench_sta.py\" \"\$W" research/tools/eventgraph/bench_gate.sh'
run v33fp_edit 1 'echo "# neg" >> research/data/v33/fingerprints.txt'
run fixture_v33 1 'echo "// neg" >> cloud/fixtures/frontend/binary_search/comp/handshake_transformed.mlir'
run dirty 1 'echo "# neg" >> research/tools/suite/suite_one.sh'
for c in "${OLD[@]}"; do
  run "old_$c" 1 "cp -r research/data/v34 \"$T/v34copy_$c\" && git checkout -q $c && rm -rf research/data/v34 && cp -r \"$T/v34copy_$c\" research/data/v34 && git add -A research/data/v34 && echo \"(at \$(git rev-parse --short=10 HEAD): \$(research/tools/static/rule_code.sh . | cut -d' ' -f1))\""
  cat "$T/old_$c.mut" 2>/dev/null | tail -1
done
exit $bad
