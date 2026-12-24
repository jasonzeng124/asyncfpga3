#!/bin/bash
# test_kernel_table_benchfall.sh [KERNEL_TABLE.py] -- kernel_table.py --benchfall (owner's weekly review 2026-12-24 16:20
# item 1b; helper benchfall): our SLOW_MAX window with the bench's request fall out, a sensitivity column beside ours,
# never the headline.  Inputs as in test_kernel_table_v34cols.sh: one kernel wA, form x2, seeds 1-4 CLEAN, kwin_smax
# 1001..1004 us, all four reported (as there).  benchfall.py table rows (bf_status ok), kwin_bf_ps per seed:
#   seed 1: 1001000 -> 1000000; seed 2: 1002000 -> 1001000; seed 3: 1003000 -> 1003000; seed 4: 1004000 -> 1001500
#   (and a meas row for seed 2, which the SLOW_MAX column must not read)
#   ours_smax_bf_ns = mean over seeds 1-4 of kwin_bf_ps / 1000 (computed here with awk from those rows)
# Cases that must give NO corrected figure (NA; the md row says "seeds missing"):
#   (b) seed 4's row has kwin_ps 1004001: not this route's window (a stale or different route) -> not used, a note says so
#   (c) seed 3's row has bf_status=forced-2-of-3-calls (benchfall.py refused it) -> not used
#   (d) without --benchfall: the columns are NA and there is no sensitivity section; the headline columns never change.
# At HEAD 868c9713a5f (before this change) kernel_table.py has no --benchfall: every case fails.
set -uo pipefail
KT=$(readlink -f "${1:-$(cd "$(dirname "$0")" && pwd)/kernel_table.py}")
T=$(mktemp -d "${TMPDIR:-/tmp}/test_kt_bf.XXXXXX"); trap 'rm -rf "$T"' EXIT
[ -f "$(dirname "$KT")/forms_table.py" ] || cp "$(cd "$(dirname "$0")" && pwd)/forms_table.py" "$(dirname "$KT")/"
cd "$T" || exit 1
NP=e5015ac1c00ecc25 CODE=c0ffee000005
mkdir -p cloud/fixtures/frontend/wA/comp; echo '%0 = handshake.fork' > cloud/fixtures/frontend/wA/comp/handshake_transformed.mlir
printf '# n\tset\tkernel\tseed\tform\tspec\tref\n1\th\twA\t1\tx2\tspec\tref\n' > headline.tsv
{ echo "kernel	seed	form	front	status	reason	nextpnr	cycles	est_status	calls	lut	ff	carry4	dsp	ramb18	slices	k_lut	k_ff	k_carry4	k_dsp	k_ramb18	k_slices	hold_pins"
  for s in 1 2 3 4; do echo "wA	$s	x2	front	OK	-	$NP	100	ok	1	1	1	1	0	0	1	1	1	1	0	0	1	none"; done; } > dinfo.tsv
{ echo "kernel	seed	form	front	sta_smax	sta_meas	sta_so_crpr_u	sta_so_slow	hold	hold_exact_ps	nextpnr"
  for s in 1 2 3 4; do echo "wA	$s	x2	front	8000	4000	8500	8400	PASS	10	$NP"; done; } > dcols.tsv
{ echo "task	set	kernel	seed	form	clean	why	status	rj	kwin_smax_ps	kwin_smax_status	verdict_smax	rtz_smax_ps	kwin_meas_ps	kwin_meas_status	verdict_meas	rtz_meas_ps	rule_code	code_dirty	src"
  for s in 1 2 3 4; do echo "$s	f	wA	$s	x2	CLEAN	-	PASS	CLEAN	$((1000000 + s * 1000))	ok	PASS	$((10000 + s * 1000))	$((500000 + s * 1000))	ok	PASS	$((5000 + s * 1000))	$CODE	0	v34b_a"; done; } > v34.tsv
: > calls.tsv; : > refusals.txt; : > suite.txt; echo "kernel	by	dyn_rebuild" > changed.tsv
H="kernel	seed	form	route	corner	kwin_ps	kwin_bf_ps	bf_delta_ps	bf_rel	bf_changed	bf_clrpath_ps	bf_ideal_longer	bf_clamped	bf_status	src"
bfrow() { echo "wA	$1	x2	wA_s$1_x2	smax	$2	$3	$(($3 - $2))	1	1/1	900..900	0	0	$4	x"; }
{ echo "$H"; bfrow 1 1001000 1000000 ok; bfrow 2 1002000 1001000 ok; bfrow 3 1003000 1003000 ok; bfrow 4 1004000 1001500 ok
  echo "wA	2	x2	wA_s2_x2	meas	502000	400000	-102000	1	1/1	900..900	0	0	ok	x"; } > bf_a.tsv
sed 's/^\(wA	4	x2	wA_s4_x2	smax	\)1004000/\11004001/' bf_a.tsv > bf_b.tsv
awk -F'\t' -v OFS='\t' '$2 == 3 && $5 == "smax" {$14 = "forced-2-of-3-calls"} 1' bf_a.tsv > bf_c.tsv
run() {   # run NAME [--benchfall FILE]
  local n=$1; shift
  python3 "$KT" --v34 v34.tsv --rejudge-code "$CODE" --dyn-cols dcols.tsv --dyn-info dinfo.tsv --dyn-npnr "$NP" "$@" \
    --headline headline.tsv --validation calls.tsv --refusals refusals.txt --suite suite.txt --calls calls.tsv --v32-changed changed.tsv \
    --md "$n.md" --tsv "$n.tsv" > "$n.out" 2> "$n.err" || { echo "FAIL: kernel_table.py ($n) exited $? ($(tail -n 1 "$n.err"))"; touch "$n.md" "$n.tsv"; }
}
run a --benchfall bf_a.tsv; run b --benchfall bf_b.tsv; run c --benchfall bf_c.tsv; run d
bad=0
chk() { if eval "$2"; then echo "ok   $1"; else echo "FAIL $1"; bad=1; fi; }
col() { awk -F'\t' -v k="$2" -v c="$3" 'NR == 1 {for (i = 1; i <= NF; i++) h[$i] = i} NR > 1 && $1 == k {print (c in h) ? $h[c] : "NO-COLUMN"}' "$1"; }
EB=$(awk -F'\t' 'NR > 1 && $5 == "smax" {s += $7; n++} END {printf "%.1f", s / n / 1000}' bf_a.tsv)
EO=$(awk -F'\t' 'NR > 1 {s += $10; n++} END {printf "%.1f", s / n / 1000}' v34.tsv)
chk "ours_n $(col a.tsv wA ours_n) = 4 (seeds 1-4 reported)" '[ "$(col a.tsv wA ours_n)" = 4 ]'
chk "ours_smax_ns $(col a.tsv wA ours_smax_ns) = mean kwin_smax $EO (unchanged by --benchfall)" '[ "$(col a.tsv wA ours_smax_ns)" = "$EO" ]'
chk "(a) ours_smax_bf_ns $(col a.tsv wA ours_smax_bf_ns) = mean kwin_bf of the smax rows $EB" '[ "$(col a.tsv wA ours_smax_bf_ns)" = "$EB" ]'
chk "(a) ours_bf_n $(col a.tsv wA ours_bf_n) = 4" '[ "$(col a.tsv wA ours_bf_n)" = 4 ]'
chk "(a) sensitivity section row for wA (4 of 4)" 'grep -q "^| wA | x2.*(4 of 4) |.*%" a.md'
chk "(b) a row whose kwin is not the route's is not used: NA ($(col b.tsv wA ours_smax_bf_ns)), ours_bf_n 3, a note" \
    '[ "$(col b.tsv wA ours_smax_bf_ns)" = NA ] && [ "$(col b.tsv wA ours_bf_n)" = 3 ] && grep -q "benchfall row of seed 4 not used" b.tsv'
chk "(c) a refused row is not used: NA ($(col c.tsv wA ours_smax_bf_ns)), md says seeds missing" \
    '[ "$(col c.tsv wA ours_smax_bf_ns)" = NA ] && grep -q "^| wA | x2.*(3 of 4) |.*seeds missing" c.md'
chk "(d) without --benchfall: NA, no section, the same ours_smax_ns" \
    '[ "$(col d.tsv wA ours_smax_bf_ns)" = NA ] && ! grep -q "request fall out" d.md && [ "$(col d.tsv wA ours_smax_ns)" = "$EO" ]'
exit $bad
