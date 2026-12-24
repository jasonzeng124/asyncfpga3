#!/bin/bash
# test_collect_rejudge.sh [COLLECT] -- collect_rejudge.py must not move a verdict between routes (audit T272 A2-4 and
# T273 B4-3, 12-23).  Uses rj_ship_a tasks 1 (binary_search s1; its spec records FASM), 2 (binary_search s2) and 50
# (mul_example s2) from origin/claude/cluster (fetch first) in --local mode:
#   ID  the results as the farm wrote them      -> the three rows equal the remote run's rows
#   CWD ID run from / (spec paths resolve against the checkout, not the cwd) -> the same rows as ID
#   M1  results of tasks 2 and 50 swapped       -> neither row may keep a status other than NO-CHECK
#   M2  routes_rj_a.tsv renumbered by one row   -> no row may carry a status other than NO-CHECK
#   M3  routes row 2 points at ANOTHER route of the same kernel / seed / form (suite/board/v28, SDF cfcab57d)
#                                               -> task 2 NO-CHECK, tasks 1 and 50 as in ID
#   M4  routes row unchanged in kind, its spec re-pointed in place (SDF=deadbeef, as a re-route overwriting it would)
#                                               -> task 2 NO-CHECK
#   M5  task 2's result names another route's sdf / fasm (task / set / kernel / form / seed unchanged) -> NO-CHECK
#   M6  task 1's result names another fasm only (its spec records FASM=6f7a4c07) -> NO-CHECK
# M3-M6 are audit T273 B4-3's cases (audit/t273/b4/neg_b4.sh on claude/audit); M1-M2 are T272 A2-4's.
# COLLECT defaults to this checkout's collect_rejudge.py; give an older copy to see it fail (before 44d9dd0b08: M1, M2;
# before the B4-3 fix: M3-M6 stay CLEAN).  Prints PASS / FAIL per check; exit 1 on any FAIL.
set -uo pipefail
R=$(cd "$(dirname "$0")/../../.." && pwd); cd "$R" || exit 1
C=$(readlink -f "${1:-$R/research/tools/static/collect_rejudge.py}")
RT=research/data/reaudit/routes_rj_a.tsv
W=$(mktemp -d "${TMPDIR:-/tmp}/tcr.XXXXXX"); trap 'rm -rf "$W"' EXIT
bad=0
ok() { echo "PASS $1"; }; no() { echo "FAIL $1"; bad=1; }
for t in 1 2 50; do mkdir -p "$W/id/$t"
  git show "origin/claude/cluster:results/rj_ship_a/$t/result.txt" > "$W/id/$t/result.txt" || { echo "FAIL no result for task $t (fetch origin claude/cluster)"; exit 1; }; done
cpid() { mkdir -p "$W/$1"; cp -r "$W/id/1" "$W/id/2" "$W/id/50" "$W/$1/"; }
st() { awk -F'\t' -v t="$2" 'NR>1 && $2==t {print $4"/"$7}' "$1"; }
row() { awk -F'\t' -v OFS='\t' -v t="$2" 'NR>1 && $2==t {$1 = "x"; print}' "$1"; }   # the row but its req column
run() { python3 "$C" --local "$W/$1=$2" > "$W/$1.tsv" 2>/dev/null; }
run id "$RT"
cpid cwd; (cd / && python3 "$C" --local "$W/cwd=$R/$RT" > "$W/cwd.tsv" 2>/dev/null)
cpid m1; cp "$W/id/2/result.txt" "$W/m1/50/result.txt"; cp "$W/id/50/result.txt" "$W/m1/2/result.txt"; run m1 "$RT"
# M2: one more route sorted in before task 2 (the routes file renumbered as mkroutes_rj.py would)
awk -F'\t' -v OFS='\t' '/^#/ {print; next} $1 == 1 {print; $1 = 2; $3 = "zz_inserted"; print; next} $1+0 >= 2 {$1 = $1 + 1} {print}' "$RT" > "$W/rt_m2.tsv"
cpid m2; run m2 "$W/rt_m2.tsv"
ALT=research/data/suite/board/v28/binary_search_s2.spec
awk -F'\t' -v OFS='\t' -v alt="$ALT" '!/^#/ && $1 == 2 {$6 = alt} {print}' "$RT" > "$W/rt_m3.tsv"; cpid m3; run m3 "$W/rt_m3.tsv"
SP2=$(awk -F'\t' '!/^#/ && $1 == 2 {print $6}' "$RT"); mkdir -p "$W/m4spec"; sed 's/^SDF=.*/SDF=deadbeef/' "$SP2" > "$W/m4spec/$(basename "$SP2")"
awk -F'\t' -v OFS='\t' -v alt="$W/m4spec/$(basename "$SP2")" '!/^#/ && $1 == 2 {$6 = alt} {print}' "$RT" > "$W/rt_m4.tsv"; cpid m4; run m4 "$W/rt_m4.tsv"
cpid m5; sed -i 's/ sdf=[^ ]*/ sdf=00000000/; s/ fasm=[^ ]*/ fasm=11111111/' "$W/m5/2/result.txt"; run m5 "$RT"
cpid m6; sed -i 's/ fasm=[^ ]*/ fasm=11111111/' "$W/m6/1/result.txt"; run m6 "$RT"
for m in id cwd m1 m2 m3 m4 m5 m6; do echo "$m: task 1 $(st "$W/$m.tsv" 1)  task 2 $(st "$W/$m.tsv" 2)  task 50 $(st "$W/$m.tsv" 50)"; done
[ "$(st "$W/id.tsv" 1)" = binary_search/CLEAN ] && [ "$(st "$W/id.tsv" 2)" = binary_search/CLEAN ] && [ "$(st "$W/id.tsv" 50)" = mul_example/NOT-CLEAN ] \
  && ok "ID rows as on the farm" || no "ID rows (want binary_search/CLEAN, binary_search/CLEAN, mul_example/NOT-CLEAN)"
[ -s "$W/cwd.tsv" ] && diff <(tail -n +2 "$W/id.tsv" | cut -f2-) <(tail -n +2 "$W/cwd.tsv" | cut -f2-) > /dev/null && ok "CWD run from /: rows equal ID's" || no "CWD run from /: rows differ from ID's"
n=$(awk -F'\t' 'NR>1 && ($2 == 2 || $2 == 50) && $7 != "NO-CHECK"' "$W/m1.tsv" | wc -l)
[ "$n" = 0 ] && ok "M1 swapped result.txt: both rows NO-CHECK" || no "M1 swapped result.txt: $n row(s) keep a verdict"
n=$(awk -F'\t' 'NR>1 && $2 != 1 && $7 != "NO-CHECK"' "$W/m2.tsv" | wc -l)
[ "$n" = 0 ] && ok "M2 renumbered routes: every shifted row NO-CHECK" || no "M2 renumbered routes: $n row(s) keep a verdict"
same() { [ "$(row "$W/$1.tsv" 1)" = "$(row "$W/id.tsv" 1)" ] && [ "$(row "$W/$1.tsv" 50)" = "$(row "$W/id.tsv" 50)" ]; }
[ "$(st "$W/m3.tsv" 2)" = binary_search/NO-CHECK ] && same m3 && ok "M3 routes row -> another route: task 2 NO-CHECK, others as ID" || no "M3 routes row -> another route (task 2 $(st "$W/m3.tsv" 2))"
[ "$(st "$W/m4.tsv" 2)" = binary_search/NO-CHECK ] && same m4 && ok "M4 spec re-pointed in place: task 2 NO-CHECK" || no "M4 spec re-pointed in place (task 2 $(st "$W/m4.tsv" 2))"
[ "$(st "$W/m5.tsv" 2)" = binary_search/NO-CHECK ] && same m5 && ok "M5 result names another sdf/fasm: NO-CHECK" || no "M5 result names another sdf/fasm (task 2 $(st "$W/m5.tsv" 2))"
[ "$(st "$W/m6.tsv" 1)" = binary_search/NO-CHECK ] && [ "$(row "$W/m6.tsv" 2)" = "$(row "$W/id.tsv" 2)" ] && ok "M6 result names another fasm (spec records FASM): NO-CHECK" || no "M6 another fasm only (task 1 $(st "$W/m6.tsv" 1))"
exit $bad
