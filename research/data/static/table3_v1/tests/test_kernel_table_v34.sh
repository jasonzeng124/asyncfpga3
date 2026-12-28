#!/bin/bash
# test_kernel_table_v34.sh [KERNEL_TABLE.py] -- constructed cases for kernel_table.py after the v34 landing (helper table3,
# 2026-12-23): what the table must do for the re-based table to be published from flow v34's refresh.
# Run A (today's inputs: --ours kwin rows + --rejudge rows), landed code CODE, older code OLD:
#   cleanA   4 seeds CLEAN at CODE                                   -> CLEAN, in the geomean (positive control)
#   staleB   4 seeds NOT-CLEAN(Ix:2) at OLD, none at CODE (not memory)-> NOT-CLEAN, out of the geomean
#            (HEAD: PROVISIONAL, in the geomean: a rule-code move turned a NOT-CLEAN verdict into a headline kernel)
#   norowC   no re-judge row (not memory)                            -> NOT-CLEAN ("not signed off"); HEAD: PROVISIONAL
#   soD      Dynamatic x2/front: P_smax 8000, sign-off 9000; x4/front_u4: P_smax 7900, sign-off 9500 (ideal clock faster,
#            sign-off slower) -> Dynamatic picked on its sign-off: x2/front (HEAD: x4, picked on the ideal clock)
#   fewE     3 seeds each side, CLEAN at CODE                        -> shown, in_geomean False (HEAD: in the geomean)
#   holdF    Dynamatic hold FAIL on 2 / 4 seeds, pins D:3 / DIADI:12 -> "needs repair (capture pins D:3,DIADI:12)",
#            repaired column "not measured"; holdG the same with a hold-repaired re-route (--dyn-repaired, sign-off
#            9000 vs 8500) -> repaired figure cyc x 9000 / 1000 = 900 ns
#   headline the bold ratio of cleanA's row = ours mean / Dynamatic cycles x sign-off (from the inputs: 1002.5 / 850)
# Run B (--v34: collect_v34.py --routes rows; no --ours):
#   vM   x2 and x8, seeds 1-5, all CLEAN at CODE; seed-1 x8 1500 < x2 2000 -> x8, reported seeds 2-5 only:
#        mean (1600 + 1700 + 1800 + 1900) / 4 = 1750, n 4 (seed 1's 1500 never in it); no kwin_meas -> still timed
#   vNC  seed-1 x8 NOT-CLEAN (faster), x2 CLEAN                      -> x2 (the fastest CLEAN seed-1 form)
#   vW   one form, seed 3 WAITING                                    -> WAITING
#   vOld one form, CLEAN but under OLD                               -> NOT-CLEAN
#   vP   x8 seeds 1-5 CLEAN, x2 seed 1 still WAITING                 -> WAITING (the pick can still change)
#   NEG  --v34 with --ours                                           -> refused (exit 2, "mix" on stderr)
# Exit 0 = every case as required; 1 = a case wrong (printed).  At HEAD (692c11746d / cb000df19a) run A fails staleB,
# norowC, soD, fewE, holdF, holdG, headline and run B fails every case.
set -uo pipefail
KT=$(readlink -f "${1:-$(cd "$(dirname "$0")" && pwd)/kernel_table.py}")
T=$(mktemp -d "${TMPDIR:-/tmp}/test_kt_v34.XXXXXX"); trap 'rm -rf "$T"' EXIT
[ -f "$(dirname "$KT")/forms_table.py" ] || cp "$(cd "$(dirname "$0")" && pwd)/forms_table.py" "$(dirname "$KT")/"
cd "$T" || exit 1
NP=e5015ac1c00ecc25 CODE=c0ffee000002 OLD=0ld0ld0ld0ld
KA="cleanA staleB norowC soD fewE holdF holdG" KB="vM vNC vW vOld vP"
for k in $KA $KB; do mkdir -p "cloud/fixtures/frontend/$k/comp"; echo '%0 = handshake.fork' > "cloud/fixtures/frontend/$k/comp/handshake_transformed.mlir"; done
seeds() { [ "$1" = fewE ] && echo "1 2 3" || echo "1 2 3 4"; }
{ echo "# n	set	kernel	seed	form	spec	ref"; n=0; for k in $KA $KB; do n=$((n + 1)); echo "$n	h	$k	1	x2	spec	ref"; done; } > headline.tsv
{ echo "set	kernel	seed	form	status	kwin_smax_ns	kwin_meas_ns	nextpnr	sim	rtz_smax_ns	rtz_meas_ns"
  for k in $KA; do for s in $(seeds $k); do echo "h	$k	$s	x2	OK	$((1000 + s))	$((500 + s))	8eb763d9512916cd	gensim	10	5"; done; done; } > ours.tsv
DI="kernel	seed	form	front	status	reason	nextpnr	cycles	est_status	calls	lut	ff	carry4	dsp	ramb18	slices	k_lut	k_ff	k_carry4	k_dsp	k_ramb18	k_slices	hold_pins"
DC="kernel	seed	form	front	sta_smax	sta_meas	sta_so_crpr_u	sta_so_slow	hold	hold_exact_ps	nextpnr"
{ echo "$DI"; for k in $KA $KB; do for s in $(seeds $k); do
    hp=none; case $k$s in holdF1|holdG1) hp=D:3;; holdF2|holdG2) hp=DIADI:12;; esac
    echo "$k	$s	x2	front	OK	-	$NP	100	ok	1	1	1	1	0	0	1	1	1	1	0	0	1	$hp"
    [ $k = soD ] && echo "$k	$s	x4	front_u4	OK	-	$NP	100	ok	1	1	1	1	0	0	1	1	1	1	0	0	1	none"; done; done; } > dinfo.tsv
{ echo "$DC"; for k in $KA $KB; do for s in $(seeds $k); do
    h=PASS; case $k$s in holdF1|holdF2|holdG1|holdG2) h=FAIL;; esac
    so=8500; [ $k = soD ] && so=9000
    echo "$k	$s	x2	front	8000	4000	$so	8400	$h	-20	$NP"
    [ $k = soD ] && echo "$k	$s	x4	front_u4	7900	3950	9500	9400	PASS	10	$NP"; done; done; } > dcols.tsv
{ echo "$DC"; for s in 1 2 3 4; do echo "holdG	$s	x2	front	8100	4050	9000	8900	PASS	15	$NP"; done; } > drep.tsv
COLS="req	task	set	kernel	seed	form	status	rows	worst	v020	v031	rule_code	code_dirty	nextpnr	sdf	bits	reason"
{ echo "$COLS"
  rj() { echo "rj_ship_a	0	h	$1	$2	x2	$3	$4	-	-	-	$5	0	8eb763d9512916cd	00000000	spec	-"; }
  for k in cleanA soD fewE holdF holdG; do for s in $(seeds $k); do rj $k $s CLEAN - $CODE; done; done
  for s in 1 2 3 4; do rj staleB $s NOT-CLEAN Ix:2 $OLD; done; } > rejudge.tsv
: > calls.tsv; : > refusals.txt; : > suite.txt; echo "kernel	by	dyn_rebuild" > changed.tsv
COMMON=(--dyn-cols dcols.tsv --dyn-info dinfo.tsv --dyn-npnr "$NP" --headline headline.tsv --validation calls.tsv
        --refusals refusals.txt --suite suite.txt --calls calls.tsv --v32-changed changed.tsv)
REP=(); grep -q -- '--dyn-repaired' "$KT" && REP=(--dyn-repaired drep.tsv)
bad=0
col() { awk -F'\t' -v k="$2" -v c="$3" 'NR == 1 {for (i = 1; i <= NF; i++) h[$i] = i} NR > 1 && $1 == k {print (c in h) ? $h[c] : "NO-COLUMN"}' "$1"; }
chk() { if eval "$2"; then echo "ok   $1"; else echo "FAIL $1"; bad=1; fi; }
# ---------------- run A ----------------
python3 "$KT" --ours "t=ours.tsv" --rejudge rejudge.tsv --rejudge-code "$CODE" "${REP[@]}" "${COMMON[@]}" --md a.md --tsv a.tsv > a.out 2> a.err \
  || { echo "FAIL run A: kernel_table.py exited $? ($(tail -1 a.err))"; bad=1; }
ing() { local v; v=$(col a.tsv "$1" in_geomean); [ "$v" = NO-COLUMN ] && { grep '^- Kernels in the headline geomean:' a.md | grep -qw "$1" && echo True || echo False; } || echo "$v"; }
chk "cleanA CLEAN, in the geomean ($(col a.tsv cleanA status), $(ing cleanA))" '[ "$(col a.tsv cleanA status)" = CLEAN ] && [ "$(ing cleanA)" = True ]'
chk "staleB NOT-CLEAN, out of the geomean ($(col a.tsv staleB status), $(ing staleB))" '[ "$(col a.tsv staleB status)" = NOT-CLEAN ] && [ "$(ing staleB)" = False ] && [[ "$(col a.tsv staleB why)" == *"$OLD (NOT-CLEAN(Ix:2))"* ]]'
chk "norowC NOT-CLEAN, not signed off ($(col a.tsv norowC status))" '[ "$(col a.tsv norowC status)" = NOT-CLEAN ] && [[ "$(col a.tsv norowC why)" == *"not signed off"* ]] && [ "$(ing norowC)" = False ]'
chk "soD: Dynamatic picked on its sign-off ($(col a.tsv soD dyn_form))" '[[ "$(col a.tsv soD dyn_form)" == "x2/front" ]]'
chk "fewE shown, left out of the geomean ($(col a.tsv fewE status), $(ing fewE))" '[ "$(col a.tsv fewE status)" = CLEAN ] && [ "$(ing fewE)" = False ]'
chk "holdF flagged with its pin classes, repaired 'not measured'" '[[ "$(col a.tsv holdF dyn_hold)" == "2/4 FAIL: needs repair (capture pins D:3,DIADI:12)" ]] && [[ "$(col a.tsv holdF dyn_repaired_note)" == "not measured"* ]] && [ "$(col a.tsv holdF status)" = CLEAN ]'
chk "holdG repaired figure 900 ns ($(col a.tsv holdG dyn_repaired_signoff_ns))" '[ "$(col a.tsv holdG dyn_repaired_signoff_ns)" = 900.0 ]'
EXP=$(awk 'BEGIN {printf "%.3f", (1001 + 1002 + 1003 + 1004) / 4 / (100 * 8500 / 1000)}')
chk "headline: cleanA's bold ratio is ours / Dynamatic sign-off ($EXP)" 'grep "^| cleanA |" a.md | grep -q "\*\*$EXP\*\*"'
# ---------------- run B (--v34) ----------------
{ echo "task	set	kernel	seed	form	clean	why	status	rule	rj	rj_rows	rj_class	rj_b_keys	so_slow	so_fast	kwin_smax_ps	kwin_smax_status	verdict_smax	bench_p_smax	luts	sdf	it	rule_code	code_dirty	src"
  v() { echo "0	f	$1	$2	$3	$4	-	PASS	clean	CLEAN	-	a:0,b:0,c:0	-	CLEAN()	CLEAN()	$5	ok	PASS	9000	1	sdf	1	${6:-$CODE}	0	v34b_a"; }
  v vM 1 x2 CLEAN 2000000; v vM 1 x8 CLEAN 1500000
  for s in 2 3 4 5; do v vM $s x2 CLEAN $((2000000 + s * 1000)); v vM $s x8 CLEAN $((1400000 + s * 100000)); done
  v vNC 1 x2 CLEAN 2000000; v vNC 1 x8 NOT-CLEAN 1000000
  for s in 2 3 4 5; do v vNC $s x2 CLEAN 2100000; v vNC $s x8 CLEAN 1100000; done
  for s in 1 2 4; do v vW $s x2 CLEAN 3000000; done; echo "0	f	vW	3	x2	WAITING	no result"
  for s in 1 2 3 4; do v vOld $s x2 CLEAN 3000000 $OLD; done
  for s in 1 2 3 4 5; do v vP $s x8 CLEAN 1500000; done; echo "0	f	vP	1	x2	WAITING	no result"; } > v34.tsv
python3 "$KT" --v34 v34.tsv --rejudge-code "$CODE" "${COMMON[@]}" --md b.md --tsv b.tsv > b.out 2> b.err \
  || { echo "FAIL run B: kernel_table.py exited $? ($(tail -1 b.err))"; bad=1; touch b.tsv; }
chk "vM: x8 on seed 1, mean of seeds 2-5 = 1750 ns, n 4 ($(col b.tsv vM ours_form) $(col b.tsv vM ours_smax_ns) n=$(col b.tsv vM ours_n) $(col b.tsv vM status))" \
  '[ "$(col b.tsv vM ours_form)" = x8 ] && [ "$(col b.tsv vM ours_smax_ns)" = 1750.0 ] && [ "$(col b.tsv vM ours_n)" = 4 ] && [ "$(col b.tsv vM status)" = CLEAN ]'
chk "vNC: the fastest CLEAN seed-1 form x2 ($(col b.tsv vNC ours_form))" '[ "$(col b.tsv vNC ours_form)" = x2 ]'
chk "vW: WAITING ($(col b.tsv vW status))" '[ "$(col b.tsv vW status)" = WAITING ]'
chk "vOld: NOT-CLEAN, signed off under another code ($(col b.tsv vOld status))" '[ "$(col b.tsv vOld status)" = NOT-CLEAN ] && [[ "$(col b.tsv vOld why)" == *"$OLD"* ]]'
chk "vP: WAITING while x2's seed 1 has no verdict ($(col b.tsv vP status))" '[ "$(col b.tsv vP status)" = WAITING ]'
python3 "$KT" --v34 v34.tsv --ours "t=ours.tsv" --rejudge-code "$CODE" "${COMMON[@]}" --md c.md --tsv c.tsv > c.out 2> c.err; rc=$?
chk "NEG: --v34 with --ours refused (rc $rc)" '[ $rc = 2 ] && grep -q "mix kwin rows" c.err'
exit $bad
