#!/bin/bash
# test_kernel_table_v34cols.sh [KERNEL_TABLE.py] -- flow v34's refresh now writes the measured band, rtz at both corners
# and our area (collect_v34.py --routes / --area, helper v34flow 12-23); kernel_table.py --v34 must carry them into the
# typical column, the throughput column and the area column (helper table3 v3).
# One kernel wA, one form x2, seeds 1-4 CLEAN at CODE: kwin_smax 1001..1004 us, kwin_meas 501..504 us, rtz_smax 11..14 ns,
# rtz_meas 6..9 ns; collect_v34.py --area rows (set f, k_lut 100) and one negative-control row (set neg, k_lut 900).
#   ours_meas_ns     = mean(kwin_meas) / 1000        ours_rtz_meas_ns = mean(rtz_meas) / 1000   (computed here)
#   area             kernel LUTs 100 (set f rows; the set-neg row is not the route's)
#   gaps line        "routes with a measured-band window: 4 of 4 timed; with rtz (throughput): 4; with an area row: 4"
# At acbee23d87 (table3 v2): rtz_meas is never read (NA), set-f area rows are dropped ("not measured") and the gaps line
# says the refresh writes no area.
set -uo pipefail
KT=$(readlink -f "${1:-$(cd "$(dirname "$0")" && pwd)/kernel_table.py}")
T=$(mktemp -d "${TMPDIR:-/tmp}/test_kt_v34c.XXXXXX"); trap 'rm -rf "$T"' EXIT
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
{ echo "req	task	route	status	set	kernel	seed	form	lut	ff	carry4	dsp	ramb18	slices	dline_lut	k_lut	k_ff	k_carry4	k_dsp	k_ramb18	k_slices	k_dline_lut	unattr"
  for s in 1 2 3 4; do echo "v34b_a	$s	$s	OK	f	wA	$s	x2	300	1	1	0	0	1	0	100	1	1	0	0	1	0	0"; done
  echo "v34b_a	9	9	OK	neg	wA	1	x2	900	1	1	0	0	1	0	900	1	1	0	0	1	0	0"; } > area.tsv
: > calls.tsv; : > refusals.txt; : > suite.txt; echo "kernel	by	dyn_rebuild" > changed.tsv
python3 "$KT" --v34 v34.tsv --ours-area area.tsv --rejudge-code "$CODE" --dyn-cols dcols.tsv --dyn-info dinfo.tsv --dyn-npnr "$NP" \
  --headline headline.tsv --validation calls.tsv --refusals refusals.txt --suite suite.txt --calls calls.tsv --v32-changed changed.tsv \
  --md a.md --tsv a.tsv > a.out 2> a.err || { echo "FAIL: kernel_table.py exited $? ($(tail -n 1 a.err))"; touch a.md a.tsv; }
bad=0
chk() { if eval "$2"; then echo "ok   $1"; else echo "FAIL $1"; bad=1; fi; }
col() { awk -F'\t' -v k="$2" -v c="$3" 'NR == 1 {for (i = 1; i <= NF; i++) h[$i] = i} NR > 1 && $1 == k {print (c in h) ? $h[c] : "NO-COLUMN"}' "$1"; }
EM=$(awk -F'\t' 'NR > 1 {s += $14; n++} END {printf "%.1f", s / n / 1000}' v34.tsv)
ER=$(awk -F'\t' 'NR > 1 {s += $17; n++} END {printf "%.4f", s / n / 1000}' v34.tsv)
chk "wA CLEAN from the v34 rows ($(col a.tsv wA status))" '[ "$(col a.tsv wA status)" = CLEAN ]'
chk "typical column: ours_meas_ns $(col a.tsv wA ours_meas_ns) = mean kwin_meas $EM" '[ "$(col a.tsv wA ours_meas_ns)" = "$EM" ]'
chk "throughput: ours_rtz_meas_ns $(col a.tsv wA ours_rtz_meas_ns) = mean rtz_meas $ER" '[ "$(col a.tsv wA ours_rtz_meas_ns)" = "$ER" ]'
AK=$(grep "^| wA |.*delay lines" a.md | awk -F' [|] ' '{print $4}' | cut -d' ' -f1)
chk "area: kernel LUTs $AK = the set-f rows' 100 (the set-neg row ignored)" '[ "$AK" = 100 ]'
chk "gaps line counts meas / rtz / area on the timed routes" 'grep -q "routes with a measured-band window: 4 of 4 timed; with rtz (throughput): 4; with an area row: 4" a.md'
exit $bad
