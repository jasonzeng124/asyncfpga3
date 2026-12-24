#!/bin/bash
# test_kernel_table_dup.sh [KERNEL_TABLE.py] -- audit T274 C1-11 for the static table: a rerun row replaces its original
# only by a stated rule (a declared rerun); any other duplicate row, identical or conflicting, stops kernel_table.py
# (rc != 0). Before (table3 v1 / HEAD 89df47d649) the last row silently won, rc 0.
# One kernel dA, 4 seeds x2, ours SLOW_MAX 1001..1004 ns, Dynamatic 100 cycles x sign-off 8500 ps, CLEAN at CODE.
#   POS  base inputs                                            -> rc 0, dA CLEAN, ours mean 1002.5
#   --ours (kwin rows; key kernel/seed/form):
#     NEG one file, a row given twice: identical / conflicting  -> rc 1, "identical" / "conflicting" on stderr
#     NEG a route measured (OK) in two files, no declaration: conflicting / identical -> rc 1
#     POS the same with --ours-rerun B                          -> rc 0, B's seed-1 value used: mean (1201+1002+1003+1004)/4
#     POS B has the route NOT-TASKED (no measurement)           -> rc 0, A's value stays (mean 1002.5)
#     POS A has it NOT-TASKED, B measures it                    -> rc 0, B fills (mean (1201+1002+1003+1004)/4)
#     NEG --ours-rerun naming no --ours LABEL                   -> rc 1
#   --rejudge (key kernel/seed/form per request):
#     NEG one request judges a route twice (identical)          -> rc 1
#     NEG rj_ship_a NO-CHECK and rj_ship_ar CLEAN, undeclared   -> rc 1
#     POS the same with --rejudge-rerun rj_ship_ar              -> rc 0, dA CLEAN (the rerun's verdict)
#   NEG --dyn-cols: one route in two files (identical)          -> rc 1
#   NEG --dyn-info: one route twice (conflicting cycles)        -> rc 1
#   NEG --ours-area: one route's set-h row twice (conflicting)  -> rc 1;  POS a set-neg row of the route (k_lut 130) -> rc 0,
#        kernel LUTs 100 (the set-h rows'; HEAD averaged the negative control's 130 in)
#   NEG --v34: one route twice (identical)                      -> rc 1
# Expected means are computed here from the inputs (awk), never pasted from a run.
set -uo pipefail
KT=$(readlink -f "${1:-$(cd "$(dirname "$0")" && pwd)/kernel_table.py}")
T=$(mktemp -d "${TMPDIR:-/tmp}/test_kt_dup.XXXXXX"); trap 'rm -rf "$T"' EXIT
[ -f "$(dirname "$KT")/forms_table.py" ] || cp "$(cd "$(dirname "$0")" && pwd)/forms_table.py" "$(dirname "$KT")/"
cd "$T" || exit 1
NP=e5015ac1c00ecc25 CODE=c0ffee000003
mkdir -p cloud/fixtures/frontend/dA/comp; echo '%0 = handshake.fork' > cloud/fixtures/frontend/dA/comp/handshake_transformed.mlir
printf '# n\tset\tkernel\tseed\tform\tspec\tref\n1\th\tdA\t1\tx2\tspec\tref\n' > headline.tsv
OH="set	kernel	seed	form	status	kwin_smax_ns	kwin_meas_ns	nextpnr	sim	rtz_smax_ns	rtz_meas_ns"
orow() { echo "h	dA	$1	x2	${3:-OK}	$2	$((500 + $1))	8eb763d9512916cd	gensim	10	5"; }
{ echo "$OH"; for s in 1 2 3 4; do orow $s $((1000 + s)); done; } > ours.tsv
DI="kernel	seed	form	front	status	reason	nextpnr	cycles	est_status	calls	lut	ff	carry4	dsp	ramb18	slices	k_lut	k_ff	k_carry4	k_dsp	k_ramb18	k_slices	hold_pins"
DC="kernel	seed	form	front	sta_smax	sta_meas	sta_so_crpr_u	sta_so_slow	hold	hold_exact_ps	nextpnr"
irow() { echo "dA	$1	x2	front	OK	-	$NP	${2:-100}	ok	1	1	1	1	0	0	1	1	1	1	0	0	1	none"; }
crow() { echo "dA	$1	x2	front	8000	4000	8500	8400	PASS	10	$NP"; }
{ echo "$DI"; for s in 1 2 3 4; do irow $s; done; } > dinfo.tsv
{ echo "$DC"; for s in 1 2 3 4; do crow $s; done; } > dcols.tsv
RH="req	task	set	kernel	seed	form	status	rows	worst	v020	v031	rule_code	code_dirty	nextpnr	sdf	bits	reason"
rj() { echo "${4:-rj_ship_a}	0	h	dA	$1	x2	$2	-	-	-	-	$3	0	8eb763d9512916cd	00000000	spec	-"; }
{ echo "$RH"; for s in 1 2 3 4; do rj $s CLEAN $CODE; done; } > rejudge.tsv
AH="req	task	route	status	set	kernel	seed	form	lut	ff	carry4	dsp	ramb18	slices	dline_lut	k_lut	k_ff	k_carry4	k_dsp	k_ramb18	k_slices	k_dline_lut	unattr"
arow() { echo "kwin_ship	$1	$1	OK	${3:-h}	dA	$1	x2	$2	1	1	0	0	1	0	$2	1	1	0	0	1	0	0"; }
{ echo "$AH"; for s in 1 2 3 4; do arow $s 100; done; } > area.tsv
: > calls.tsv; : > refusals.txt; : > suite.txt; echo "kernel	by	dyn_rebuild" > changed.tsv
COMMON=(--dyn-npnr "$NP" --headline headline.tsv --validation calls.tsv --refusals refusals.txt --suite suite.txt
        --calls calls.tsv --v32-changed changed.tsv --rejudge-code "$CODE")
bad=0
col() { awk -F'\t' -v k="$2" -v c="$3" 'NR == 1 {for (i = 1; i <= NF; i++) h[$i] = i} NR > 1 && $1 == k {print (c in h) ? $h[c] : "NO-COLUMN"}' "$1"; }
chk() { if eval "$2"; then echo "ok   $1"; else echo "FAIL $1"; bad=1; fi; }
n=0
run() {  # run ARGS... (defaults for any input not given) -> $rc, out.tsv, err.txt
  local o=(--ours t=ours.tsv) r=(--rejudge rejudge.tsv) di=(--dyn-info dinfo.tsv) dc=(--dyn-cols dcols.tsv) ar=() x
  for x in "$@"; do case $x in --ours|--v34) o=();; --rejudge) r=();; --dyn-info) di=();; --dyn-cols) dc=();; esac; done
  n=$((n + 1)); rm -f out.tsv
  python3 "$KT" "${o[@]}" "${r[@]}" "${di[@]}" "${dc[@]}" "${COMMON[@]}" "$@" --md "o$n.md" --tsv out.tsv > out.txt 2> err.txt; rc=$?
  [ -f out.tsv ] || touch out.tsv; }
neg() {  # neg NAME PATTERN ARGS...
  local nm=$1 pat=$2; shift 2; run "$@"
  chk "NEG $nm (rc $rc: $(tail -1 err.txt | cut -c1-110))" '[ $rc = 1 ] && grep -q -- "$pat" err.txt'; }
MEAN0=$(awk 'BEGIN {printf "%.1f", (1001 + 1002 + 1003 + 1004) / 4}')
MEANB=$(awk 'BEGIN {printf "%.1f", (1201 + 1002 + 1003 + 1004) / 4}')
run
chk "POS base: rc $rc, dA $(col out.tsv dA status), ours $(col out.tsv dA ours_smax_ns) (= $MEAN0)" '[ $rc = 0 ] && [ "$(col out.tsv dA status)" = CLEAN ] && [ "$(col out.tsv dA ours_smax_ns)" = "$MEAN0" ]'
# --ours
{ cat ours.tsv; orow 1 1001; } > o_dupi.tsv; { cat ours.tsv; orow 1 1301; } > o_dupc.tsv
neg "--ours one file, row twice, identical" "identical" --ours t=o_dupi.tsv
neg "--ours one file, row twice, conflicting" "conflicting" --ours t=o_dupc.tsv
{ echo "$OH"; orow 1 1201; } > oB.tsv; { echo "$OH"; orow 1 1001; } > oBi.tsv; { echo "$OH"; orow 1 - NOT-TASKED; } > oBnt.tsv
{ echo "$OH"; orow 1 - NOT-TASKED; for s in 2 3 4; do orow $s $((1000 + s)); done; } > oAnt.tsv
neg "--ours route OK in two files, conflicting, undeclared" "conflicting" --ours A=ours.tsv --ours B=oB.tsv
neg "--ours route OK in two files, identical, undeclared" "identical" --ours A=ours.tsv --ours B=oBi.tsv
run --ours A=ours.tsv --ours B=oB.tsv --ours-rerun B
chk "POS --ours-rerun B replaces: rc $rc, ours $(col out.tsv dA ours_smax_ns) (= $MEANB)" '[ $rc = 0 ] && [ "$(col out.tsv dA ours_smax_ns)" = "$MEANB" ]'
run --ours A=ours.tsv --ours B=oBnt.tsv
chk "POS B NOT-TASKED leaves A's row: rc $rc, ours $(col out.tsv dA ours_smax_ns) (= $MEAN0)" '[ $rc = 0 ] && [ "$(col out.tsv dA ours_smax_ns)" = "$MEAN0" ]'
run --ours A=oAnt.tsv --ours B=oB.tsv
chk "POS A NOT-TASKED, B measures: rc $rc, ours $(col out.tsv dA ours_smax_ns) (= $MEANB)" '[ $rc = 0 ] && [ "$(col out.tsv dA ours_smax_ns)" = "$MEANB" ]'
neg "--ours-rerun naming no --ours LABEL" "names no --ours LABEL" --ours A=ours.tsv --ours-rerun Z
# --rejudge
{ cat rejudge.tsv; rj 1 CLEAN $CODE; } > rj_dupi.tsv
{ echo "$RH"; for s in 1 2 3 4; do rj $s NO-CHECK $CODE; done; for s in 1 2 3 4; do rj $s CLEAN $CODE rj_ship_ar; done; } > rj_ar.tsv
neg "--rejudge one request judges a route twice (identical)" "identical" --rejudge rj_dupi.tsv
neg "--rejudge rj_ship_a + rj_ship_ar, rerun not declared" "conflicting" --rejudge rj_ar.tsv
run --rejudge rj_ar.tsv --rejudge-rerun rj_ship_ar
chk "POS --rejudge-rerun rj_ship_ar: rc $rc, dA $(col out.tsv dA status) (the rerun's CLEAN)" '[ $rc = 0 ] && [ "$(col out.tsv dA status)" = CLEAN ]'
# Dynamatic inputs
{ echo "$DC"; crow 1; } > dcols2.tsv
neg "--dyn-cols one route in two files (identical)" "identical" --dyn-cols dcols.tsv --dyn-cols dcols2.tsv
{ cat dinfo.tsv; irow 1 120; } > dinfo_dup.tsv
neg "--dyn-info one route twice (conflicting cycles)" "conflicting" --dyn-info dinfo_dup.tsv
# area
{ cat area.tsv; arow 1 130; } > area_dup.tsv; { cat area.tsv; arow 1 130 neg; } > area_neg.tsv
neg "--ours-area one route's set-h row twice (conflicting)" "conflicting" --ours-area area_dup.tsv
run --ours-area area_neg.tsv
AK=$(grep "^| dA |.*delay lines" "o$n.md" | awk -F' [|] ' '{print $4}' | cut -d' ' -f1)
chk "POS --ours-area: a negative control's row of the route is ignored (rc $rc, kernel LUTs $AK = the set-h rows' 100)" '[ $rc = 0 ] && [ "$AK" = 100 ]'
# v34
VH="task	set	kernel	seed	form	clean	why	status	rule	rj	rj_rows	rj_class	rj_b_keys	so_slow	so_fast	kwin_smax_ps	kwin_smax_status	verdict_smax	bench_p_smax	luts	sdf	it	rule_code	code_dirty	src"
v() { echo "0	h	dA	$1	x2	CLEAN	-	PASS	clean	CLEAN	-	a:0	-	CLEAN()	CLEAN()	$((1000000 + $1 * 1000))	ok	PASS	9000	1	sdf	1	$CODE	0	v34b_a"; }
{ echo "$VH"; for s in 1 2 3 4; do v $s; done; v 2; } > v34_dup.tsv
neg "--v34 one route twice (identical)" "identical" --v34 v34_dup.tsv
exit $bad
