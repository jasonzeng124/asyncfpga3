#!/bin/bash
# test_kernel_table_label.sh [KERNEL_TABLE.py] -- audit T274 C1-14 for the static table: the header and every summary line
# carrying a ratio must name the corner, the CLEAN fraction and the model error, and say which model error is used.
# Two kernels, 4 seeds each side: lA CLEAN at CODE, Dynamatic hold PASS on 4/4; lB re-judged NOT-CLEAN at CODE, hold
# FAIL on 1/4. A constructed model-error table (boardcmp's format) with values no run prints: ours K:r_konly_smax 0.5111
# [0.4811..0.5311], K:r_konly_meas 0.9711; Dynamatic D:dyn_edge_vs_sta_smax 0.3911, D:dyn_edge_vs_sta_meas 0.7111; a
# kernel row for lA (0.5222).
#   header   names SLOW_MAX, the slow sign-off and the FAST corner; CLEAN 1/2 kernels; ours' routes 4/8 signed off
#            CLEAN; Dynamatic hold passing 7/8 (all counted here from the inputs); ours' model error 0.511 and
#            "Dynamatic slow sign-off NOT MEASURED"
#   lines    every summary line with a ratio ("over N kernels" or "none (0 kernels)") carries a CLEAN fraction and
#            the model error; the headline line's fraction is over ALL its kernels with both sides (1/2, not 1/1 of
#            the geomean's own set)
#   section  "USED beside the headline" with K:r_konly_smax and its range
#   TSV      me_ours_smax of lA = its kernel row
#   NEG      no model-error table -> every label says "model error NOT AVAILABLE" (never dropped silently), rc 0
set -uo pipefail
KT=$(readlink -f "${1:-$(cd "$(dirname "$0")" && pwd)/kernel_table.py}")
T=$(mktemp -d "${TMPDIR:-/tmp}/test_kt_lab.XXXXXX"); trap 'rm -rf "$T"' EXIT
[ -f "$(dirname "$KT")/forms_table.py" ] || cp "$(cd "$(dirname "$0")" && pwd)/forms_table.py" "$(dirname "$KT")/"
cd "$T" || exit 1
NP=e5015ac1c00ecc25 CODE=c0ffee000004
for k in lA lB; do mkdir -p "cloud/fixtures/frontend/$k/comp"; echo '%0 = handshake.fork' > "cloud/fixtures/frontend/$k/comp/handshake_transformed.mlir"; done
printf '# n\tset\tkernel\tseed\tform\tspec\tref\n1\th\tlA\t1\tx2\tspec\tref\n2\th\tlB\t1\tx2\tspec\tref\n' > headline.tsv
{ echo "set	kernel	seed	form	status	kwin_smax_ns	kwin_meas_ns	nextpnr	sim	rtz_smax_ns	rtz_meas_ns"
  for k in lA lB; do for s in 1 2 3 4; do echo "h	$k	$s	x2	OK	$((1000 + s))	$((500 + s))	8eb763d9512916cd	gensim	10	5"; done; done; } > ours.tsv
{ echo "kernel	seed	form	front	status	reason	nextpnr	cycles	est_status	calls	lut	ff	carry4	dsp	ramb18	slices	k_lut	k_ff	k_carry4	k_dsp	k_ramb18	k_slices	hold_pins"
  for k in lA lB; do for s in 1 2 3 4; do hp=none; [ $k$s = lB1 ] && hp=D:2
    echo "$k	$s	x2	front	OK	-	$NP	100	ok	1	1	1	1	0	0	1	1	1	1	0	0	1	$hp"; done; done; } > dinfo.tsv
{ echo "kernel	seed	form	front	sta_smax	sta_meas	sta_so_crpr_u	sta_so_slow	hold	hold_exact_ps	nextpnr"
  for k in lA lB; do for s in 1 2 3 4; do h=PASS; [ $k$s = lB1 ] && h=FAIL; echo "$k	$s	x2	front	8000	4000	8500	8400	$h	-20	$NP"; done; done; } > dcols.tsv
{ echo "req	task	set	kernel	seed	form	status	rows	worst	v020	v031	rule_code	code_dirty	nextpnr	sdf	bits	reason"
  for s in 1 2 3 4; do echo "rj_ship_a	0	h	lA	$s	x2	CLEAN	-	-	-	-	$CODE	0	8eb763d9512916cd	00000000	spec	-"
                       echo "rj_ship_a	0	h	lB	$s	x2	NOT-CLEAN	Ix:1	-	-	-	$CODE	0	8eb763d9512916cd	00000000	spec	-"; done; } > rejudge.tsv
{ echo "row_type	side	basis	kernel	seed	form	item	route	table_state	n_calls	silicon	model	unit	ratio	ratio_lo	ratio_hi	samples	src	form_note"
  m() { echo "summary	$1	$2	ALL	-	-	-	-	-	-	-	-	-	$3	$4	$5	n=$6 routes; median $3	the route rows above	-"; }
  m ours K:r_konly_smax 0.5111 0.4811 0.5311 84; m ours K:r_konly_meas 0.9711 0.9311 1.0011 84
  m dynamatic D:dyn_edge_vs_sta_smax 0.3911 0.3611 0.4111 4; m dynamatic D:dyn_edge_vs_sta_meas 0.7111 0.6611 0.7511 4
  echo "kernel	ours	K:r_konly_smax	lA	s1,s2	-	-	-	-	-	-	-	-	0.5222	0.5022	0.5322	n=2 routes (geomean, min, max)	the route rows above	-"; } > me.tsv
: > calls.tsv; : > refusals.txt; : > suite.txt; echo "kernel	by	dyn_rebuild" > changed.tsv
COMMON=(--ours t=ours.tsv --rejudge rejudge.tsv --rejudge-code "$CODE" --dyn-cols dcols.tsv --dyn-info dinfo.tsv --dyn-npnr "$NP"
        --headline headline.tsv --validation calls.tsv --refusals refusals.txt --suite suite.txt --calls calls.tsv --v32-changed changed.tsv)
bad=0
chk() { if eval "$2"; then echo "ok   $1"; else echo "FAIL $1"; bad=1; fi; }
col() { awk -F'\t' -v k="$2" -v c="$3" 'NR == 1 {for (i = 1; i <= NF; i++) h[$i] = i} NR > 1 && $1 == k {print (c in h) ? $h[c] : "NO-COLUMN"}' "$1"; }
# expected labels, counted from the inputs above
NK=$(awk -F'\t' 'NR > 1 {print $4}' rejudge.tsv | sort -u | wc -l)
NC=$(awk -F'\t' 'NR > 1 {n[$4]++; if ($7 == "CLEAN") c[$4]++} END {k = 0; for (x in n) if (c[x] == n[x]) k++; print k}' rejudge.tsv)
RC=$(awk -F'\t' 'NR > 1 && $7 == "CLEAN"' rejudge.tsv | wc -l); RN=$(awk 'NR > 1' rejudge.tsv | wc -l)
HP=$(awk -F'\t' 'NR > 1 && $9 == "PASS"' dcols.tsv | wc -l); HN=$(awk 'NR > 1' dcols.tsv | wc -l)
MO=$(awk -F'\t' '$1 == "summary" && $3 == "K:r_konly_smax" {printf "%.3f", $14}' me.tsv)
MOR=$(awk -F'\t' '$1 == "summary" && $3 == "K:r_konly_smax" {printf "%.3f [%.3f..%.3f]", $14, $15, $16}' me.tsv)
MK=$(awk -F'\t' '$1 == "kernel" && $4 == "lA" {printf "%.4f", $14}' me.tsv)
CF="CLEAN $NC/$NK kernels"
python3 "$KT" "${COMMON[@]}" --model-error me.tsv --md a.md --tsv a.tsv > a.out 2> a.err || { echo "FAIL: kernel_table.py exited $? ($(tail -n 1 a.err))"; bad=1; touch a.md a.tsv; }
HDR=$(sed -n '2,12p' a.md)
chk "header names the corners (SLOW_MAX, slow sign-off, FAST hold)" '[[ "$HDR" == *"Corners: ours = the kernel window with every arc at SLOW_MAX"* ]] && [[ "$HDR" == *"setup sign-off at the slow corner"* ]] && [[ "$HDR" == *"FAST corner"* ]]'
chk "header CLEAN fraction: $CF; routes $RC/$RN; hold passing $HP/$HN" '[[ "$HDR" == *"$CF; ours'"'"' reported routes signed off CLEAN under $CODE: $RC/$RN; Dynamatic'"'"'s picked routes passing fast-corner hold: $HP/$HN"* ]]'
chk "header model error: ours SLOW_MAX $MO, Dynamatic sign-off NOT MEASURED" '[[ "$HDR" == *"ours SLOW_MAX $MO"* ]] && [[ "$HDR" == *"Dynamatic slow sign-off NOT MEASURED"* ]]'
NL=$(grep -cE '^- .*(over [0-9]+ kernels|none \(0 kernels\))' a.md); NLL=$(grep -E '^- .*(over [0-9]+ kernels|none \(0 kernels\))' a.md | grep 'CLEAN [0-9]*/[0-9]* kernels' | grep -c 'model error (silicon / model')
chk "every summary line with a ratio carries the CLEAN fraction and the model error ($NLL of $NL)" '[ "$NL" -ge 5 ] && [ "$NLL" = "$NL" ]'
chk "the headline line names lA's set: $CF" 'grep "^- \*\*the 37 + the validation" a.md | grep -q "$CF"'
chk "section: the model error USED beside the headline is K:r_konly_smax $MOR" 'grep "^- USED beside the headline" a.md | grep -qF "$MOR (K:r_konly_smax"'
chk "TSV me_ours_smax of lA = its kernel row ($(col a.tsv lA me_ours_smax | cut -d" " -f1) = $MK)" '[ "$(col a.tsv lA me_ours_smax | cut -d" " -f1)" = "$MK" ]'
python3 "$KT" "${COMMON[@]}" --model-error no_such_file.tsv --md b.md --tsv b.tsv > b.out 2> b.err; rc=$?
[ -f b.md ] || touch b.md
NB=$(grep -cE '^- .*(over [0-9]+ kernels|none \(0 kernels\))' b.md); NBL=$(grep -E '^- .*(over [0-9]+ kernels|none \(0 kernels\))' b.md | grep -c "model error NOT AVAILABLE")
chk "NEG no model-error table: rc $rc, header and $NBL of $NB lines say NOT AVAILABLE" '[ $rc = 0 ] && sed -n "2,12p" b.md | grep -q "model error NOT AVAILABLE" && [ "$NB" -ge 5 ] && [ "$NBL" = "$NB" ]'
exit $bad
