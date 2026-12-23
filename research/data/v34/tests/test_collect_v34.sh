#!/bin/bash
# test_collect_v34.sh [COLLECT_V34.py] -- constructed farm results for research/data/v34/collect_v34.py's guards (helper v34flow,
# 2026-12-23).  Exit 0 = every case as required; 1 = a case wrong (printed).  Each case can fail: tests/neg_collect_v34.sh runs
# this test on mutants of collect_v34.py with one guard removed and requires exit 1 from each.
#   G1 pick guard: kA x2 seed 1 CLEAN (kwin 2000), u4 seed 1 no result yet  -> pick WAITING, no wave-2 rows for kA
#   G2             u4 seed 1 arrives NOT-CLEAN (faster, 1500)                 -> pick x2 (fastest CLEAN), wave 2 = x2 seeds 2-5
#   G3             u4 seed 1 FLOW-FAILED                                      -> pick WAITING (a tool failure is no verdict);
#                  its row's clean column says FLOW-FAILED
#   G4             u4 seed 1 CLEAN 1500                                       -> pick u4
#   G5             u4 seed 1 CLEAN 1500 but under another rule code         -> pick WAITING (STALE is no verdict)
#   D1 C1-11: kB line in request r1 (result) and again in r2 (result), r2 not declared -> exit 1, no output written
#   D2         the same with --rerun r2                                       -> rc 0, r2's row
#   D3         r1's task has task.txt only (ran out of time), r2 has the result -> rc 0, r2's row, no declaration needed
#   F1 fail-closed: kC result says clean=CLEAN but so_fast=NO-CHECK(...)    -> NOT-CLEAN, why collect:so_fast
#   F2              kC result says clean=CLEAN but verdict_meas=FAIL         -> NOT-CLEAN, why collect:verdict_meas,...
#   F3              rj_code differs from rule_code                           -> NOT-CLEAN
#   A1 --area: kC's area token -> one OK row with k_lut 77, k_dline_lut 11
#   W1 a wave-1 line with no request yet -> WAITING row
set -uo pipefail
CV=$(readlink -f "${1:-$(cd "$(dirname "$0")/.." && pwd)/collect_v34.py}")
T=$(mktemp -d "${TMPDIR:-/tmp}/test_cv34.XXXXXX"); trap 'rm -rf "$T"' EXIT
cd "$T" || exit 1
mkdir -p req
printf '# t\n1\tkA\t1\tx2\t1\taaaa0001\n2\tkA\t1\tu4\t1\taaaa0002\n3\tkB\t1\tx2\t1\tbbbb0001\n4\tkC\t1\tx2\t1\tcccc0001\n5\tkD\t1\tx2\t1\tdddd0001\n' > tasks.txt
for s in 2 3 4 5; do n=$((4 + s)); printf '%s\tkA\t%s\tx2\t2\taaaa0001\n' $n $s >> tasks.txt; done
for s in 2 3 4 5; do n=$((8 + s)); printf '%s\tkA\t%s\tu4\t2\taaaa0002\n' $n $s >> tasks.txt; done
C=c0ffee000034
ok() {   # ok ROW KERNEL SEED FORM KWIN [extra tokens...]: a clean result line
  local r=$1 k=$2 s=$3 f=$4 kw=$5; shift 5
  echo "status=PASS kernel=$k seed=$s form=$f set=f row=$r clean=CLEAN why=- rj=CLEAN rj_rows=- so_slow=CLEAN(0) so_fast=CLEAN(0) rule=clean it=1 classes=a:0,b:0,c:0 kwin_smax_ps=$kw kwin_smax_status=ok verdict_smax=PASS_4/4 rtz_smax_ps=10 bench_p_smax=12000 kwin_meas_ps=$((kw / 2)) kwin_meas_status=ok verdict_meas=PASS_4/4 rtz_meas_ps=5 bench_p_meas=12000 area=lut:300,ff:1,carry4:1,dsp:0,ramb18:0,slices:1,dline_lut:20,k_lut:77,k_ff:1,k_carry4:1,k_dsp:0,k_ramb18:0,k_slices:1,k_dline_lut:11,unattr:0 sdf=11111111 fasm=22222222 rule_code=$C code_dirty=0 rj_code=$C flow_code=f10f10f10f10 flow_dirty=0 nextpnr=e5015ac1c00ecc25 v34=1 wall_s=1 $*"
}
mk() {   # mk REQ TASK ROW LINE|-  (LINE '-': task.txt only)
  mkdir -p "$1/$2"; echo "$1 task $2 (row $3): test" > "$1/$2/task.txt"; [ "$4" = - ] || echo "$4" > "$1/$2/result.txt"; }
bad=0
chk() { if eval "$2"; then echo "ok   $1"; else echo "FAIL $1"; bad=1; fi; }
pk() { awk -F'\t' -v k="$2" '$1 == k {print $4}' "$1"; }
cl() { awk -F'\t' -v r="$2" 'NR == 1 {for (i = 1; i <= NF; i++) h[$i] = i} NR > 1 && $h["row"] == r {print $h["clean"] "|" $h["why"]}' "$1"; }
run() { python3 "$CV" --code $C --tasks tasks.txt --requests req "$@"; }
# G1
rm -rf w1; mk w1 1 1 "$(ok 1 kA 1 x2 2000)"; mk w1 2 2 -
run --routes g1.tsv --picks g1p.tsv --wave2 w1 > g1.w2 2> g1.err; rc=$?
chk "G1 rc 0 ($rc)" '[ $rc = 0 ]'
chk "G1 pick WAITING ($(pk g1p.tsv kA))" '[ "$(pk g1p.tsv kA)" = WAITING ]'
chk "G1 no wave-2 rows for kA" '! grep -q "^kA" g1.w2'
# G2
echo "$(ok 2 kA 1 u4 1500 | sed 's/status=PASS/status=NOT-CLEAN/; s/clean=CLEAN why=-/clean=NOT-CLEAN why=suite:NOT-CLEAN/; s/rj=CLEAN/rj=NOT-CLEAN/')" > w1/2/result.txt
run --routes g2.tsv --picks g2p.tsv --wave2 w1 > g2.w2 2> g2.err
chk "G2 pick x2 ($(pk g2p.tsv kA))" '[ "$(pk g2p.tsv kA)" = x2 ]'
chk "G2 wave 2 = kA x2 rows 6,7,8,9 ($(cat g2.w2 | tr '\t' ' '))" 'grep -q "^kA	x2	6,7,8,9$" g2.w2'
chk "G2 rows 6-9 WAITING in routes" '[ "$(cl g2.tsv 6 | cut -d"|" -f1)" = WAITING ] && [ "$(cl g2.tsv 9 | cut -d"|" -f1)" = WAITING ]'
# G3
echo "status=FLOW-FAILED (not flow v34's rule) row=2 rule_code=NA flow_code=NA v34=1" > w1/2/result.txt
run --picks g3p.tsv --routes g3.tsv w1 2> g3.err
chk "G3 FLOW-FAILED seed 1 -> pick WAITING ($(pk g3p.tsv kA))" '[ "$(pk g3p.tsv kA)" = WAITING ]'
chk "G3 the row says FLOW-FAILED (a tool failure, not NOT-CLEAN) ($(cl g3.tsv 2 | cut -c1-40))" '[ "$(cl g3.tsv 2 | cut -d"|" -f1)" = FLOW-FAILED ]'
# G4
ok 2 kA 1 u4 1500 > w1/2/result.txt
run --picks g4p.tsv w1 2> g4.err
chk "G4 pick u4 ($(pk g4p.tsv kA))" '[ "$(pk g4p.tsv kA)" = u4 ]'
# G5
ok 2 kA 1 u4 1500 | sed "s/rule_code=$C/rule_code=0ld0ld0ld0ld/; s/rj_code=$C/rj_code=0ld0ld0ld0ld/" > w1/2/result.txt
run --picks g5p.tsv w1 2> g5.err
chk "G5 seed 1 under another rule code -> pick WAITING ($(pk g5p.tsv kA))" '[ "$(pk g5p.tsv kA)" = WAITING ]'
# D1 / D2 / D3
rm -rf r1 r2; mk r1 1 3 "$(ok 3 kB 1 x2 3000)"; mk r2 1 3 "$(ok 3 kB 1 x2 3100)"
run --routes d1.tsv r1 r2 > d1.out 2> d1.err; rc=$?
chk "D1 undeclared duplicate -> exit 1 ($rc), refused on stderr" '[ $rc = 1 ] && grep -q "C1-11" d1.err && [ ! -s d1.tsv ]'
run --rerun r2 --routes d2.tsv r1 r2 2> d2.err; rc=$?
K2=$(awk -F'\t' 'NR == 1 {for (i = 1; i <= NF; i++) h[$i] = i} NR > 1 && $h["row"] == 3 {print $h["kwin_smax_ps"] "/" $h["src"]}' d2.tsv)
chk "D2 declared rerun -> rc 0 ($rc), r2's row ($K2)" '[ $rc = 0 ] && [ "$K2" = 3100/r2 ]'
rm -f r1/1/result.txt
run --routes d3.tsv r1 r2 2> d3.err; rc=$?
K3=$(awk -F'\t' 'NR == 1 {for (i = 1; i <= NF; i++) h[$i] = i} NR > 1 && $h["row"] == 3 {print $h["kwin_smax_ps"] "/" $h["src"]}' d3.tsv)
chk "D3 earlier task without result.txt -> rc 0 ($rc), r2's row ($K3)" '[ $rc = 0 ] && [ "$K3" = 3100/r2 ]'
# F1-F3, A1, W1
rm -rf f1; mk f1 1 4 "$(ok 4 kC 1 x2 4000 | sed 's/so_fast=CLEAN(0)/so_fast=NO-CHECK(x)/')"
run --routes f1.tsv --area f1a.tsv f1 2> f1.err
chk "F1 so_fast NO-CHECK -> NOT-CLEAN collect:so_fast ($(cl f1.tsv 4))" '[ "$(cl f1.tsv 4)" = "NOT-CLEAN|collect:so_fast" ]'
AK=$(awk -F'\t' 'NR == 1 {for (i = 1; i <= NF; i++) h[$i] = i} NR > 1 {print $h["status"] "/" $h["k_lut"] "/" $h["k_dline_lut"]}' f1a.tsv)
chk "A1 area row OK/77/11 ($AK)" '[ "$AK" = OK/77/11 ]'
chk "W1 kD wave-1 line with no request -> WAITING ($(cl f1.tsv 5))" '[ "$(cl f1.tsv 5 | cut -d"|" -f1)" = WAITING ]'
ok 4 kC 1 x2 4000 | sed 's/verdict_meas=PASS_4\/4/verdict_meas=FAIL_3\/4/' > f1/1/result.txt
run --routes f2.tsv f1 2> f2.err
chk "F2 verdict_meas FAIL -> NOT-CLEAN ($(cl f2.tsv 4))" '[ "$(cl f2.tsv 4 | cut -d"|" -f1)" = NOT-CLEAN ] && cl f2.tsv 4 | grep -q verdict_meas'
ok 4 kC 1 x2 4000 | sed "s/rj_code=$C/rj_code=0ld0ld0ld0ld/" > f1/1/result.txt
run --routes f3.tsv f1 2> f3.err
chk "F3 rj_code != rule_code -> NOT-CLEAN ($(cl f3.tsv 4))" '[ "$(cl f3.tsv 4 | cut -d"|" -f1)" = NOT-CLEAN ]'
exit $bad
