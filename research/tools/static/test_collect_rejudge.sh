#!/bin/bash
# test_collect_rejudge.sh [COLLECT] -- audit T272 A2-4 (12-23): collect_rejudge.py must not move a verdict between routes.
# Uses rj_ship_a tasks 2 (binary_search s2) and 50 (mul_example s2) from origin/claude/cluster (fetch first) in --local mode:
#   M1  their result.txt files swapped           -> neither row may keep a status other than NO-CHECK
#   M2  routes_rj_a.tsv renumbered by one row    -> no row may carry a status other than NO-CHECK
#   ID  the unswapped copy                       -> the two rows equal the remote run's rows
# COLLECT defaults to this checkout's collect_rejudge.py; give HEAD's old copy to see it fail (audit: mul_example CLEAN).
# Prints PASS / FAIL per check; exit 1 on any FAIL.
set -uo pipefail
R=$(cd "$(dirname "$0")/../../.." && pwd); cd "$R" || exit 1
C=$(readlink -f "${1:-$R/research/tools/static/collect_rejudge.py}")
RT=research/data/reaudit/routes_rj_a.tsv
W=$(mktemp -d "${TMPDIR:-/tmp}/tcr.XXXXXX"); trap 'rm -rf "$W"' EXIT
bad=0
ok() { echo "PASS $1"; }; no() { echo "FAIL $1"; bad=1; }
for t in 2 50; do mkdir -p "$W/id/$t" "$W/m1/$t"
  git show "origin/claude/cluster:results/rj_ship_a/$t/result.txt" > "$W/id/$t/result.txt" || { echo "FAIL no result for task $t (fetch origin claude/cluster)"; exit 1; }; done
cp "$W/id/2/result.txt" "$W/m1/50/result.txt"; cp "$W/id/50/result.txt" "$W/m1/2/result.txt"
st() { awk -F'\t' -v t="$2" 'NR>1 && $2==t {print $4"/"$7}' "$1"; }
python3 "$C" --local "$W/id=$RT" > "$W/id.tsv" 2>/dev/null
python3 "$C" --local "$W/m1=$RT" > "$W/m1.tsv" 2>/dev/null
# M2: one more route sorted in before task 2 (the routes file renumbered as mkroutes_rj.py would)
awk -F'\t' -v OFS='\t' '/^#/ {print; next} $1 == 1 {print; $1 = 2; $3 = "zz_inserted"; print; next} $1+0 >= 2 {$1 = $1 + 1} {print}' "$RT" > "$W/rt_m2.tsv"
mkdir -p "$W/m2"; cp -r "$W/id/2" "$W/id/50" "$W/m2/"
python3 "$C" --local "$W/m2=$W/rt_m2.tsv" > "$W/m2.tsv" 2>/dev/null
echo "ID: task 2 $(st "$W/id.tsv" 2)  task 50 $(st "$W/id.tsv" 50)"
echo "M1: task 2 $(st "$W/m1.tsv" 2)  task 50 $(st "$W/m1.tsv" 50)"
echo "M2: task 2 $(st "$W/m2.tsv" 2)  task 50 $(st "$W/m2.tsv" 50)"
[ "$(st "$W/id.tsv" 2)" = binary_search/CLEAN ] && [ "$(st "$W/id.tsv" 50)" = mul_example/NOT-CLEAN ] && ok "ID unswapped rows as on the farm" || no "ID unswapped rows (want binary_search/CLEAN, mul_example/NOT-CLEAN)"
m1=$(awk -F'\t' 'NR>1 && $7 != "NO-CHECK"' "$W/m1.tsv" | wc -l)
[ "$m1" = 0 ] && ok "M1 swapped result.txt: both rows NO-CHECK" || no "M1 swapped result.txt: $m1 row(s) keep a verdict"
m2=$(awk -F'\t' 'NR>1 && $7 != "NO-CHECK"' "$W/m2.tsv" | wc -l)
[ "$m2" = 0 ] && ok "M2 renumbered routes: every row NO-CHECK" || no "M2 renumbered routes: $m2 row(s) keep a verdict"
exit $bad
