#!/bin/bash
# test_collect_table.sh [REPO] -- collect_v34.py's --routes / --area output read by THE table (research/tools/static/kernel_table.py
# --v34 --ours-area), as mk_kernel_table.sh passes them: one kernel wA, one form x2, seeds 1-4 CLEAN under CODE (kwin_smax
# 1001..1004 us), plus wB (x2 + u4, seed 1 each CLEAN, u4 faster; seeds 2-5 of u4 CLEAN): the table must say wA CLEAN with the
# set-f area row (k_lut 77) and wB CLEAN at form u4 over seeds 2-5 only.  Exit 0 = so.
set -uo pipefail
REPO=$(cd "${1:-$(dirname "$0")/../../../..}" && pwd)
CV=$REPO/research/data/v34/collect_v34.py; KT=$REPO/research/tools/static/kernel_table.py
T=$(mktemp -d "${TMPDIR:-/tmp}/test_cvt.XXXXXX"); trap 'rm -rf "$T"' EXIT
cd "$T" || exit 1
NP=e5015ac1c00ecc25 C=c0ffee000034
mkdir -p req cloud/fixtures/frontend/wA/comp cloud/fixtures/frontend/wB/comp
for k in wA wB; do echo '%0 = handshake.fork' > cloud/fixtures/frontend/$k/comp/handshake_transformed.mlir; done
{ echo "# t"; for s in 1 2 3 4; do printf '%s\twA\t%s\tx2\t1\taaaa0001\n' $s $s; done
  printf '5\twB\t1\tx2\t1\tbbbb0001\n6\twB\t1\tu4\t1\tbbbb0002\n'
  n=6; for f in x2 u4; do for s in 2 3 4 5; do n=$((n + 1)); printf '%s\twB\t%s\t%s\t2\tbbbb000x\n' $n $s $f; done; done; } > tasks.txt
ok() { echo "status=PASS kernel=$2 seed=$3 form=$4 set=f row=$1 clean=CLEAN why=- rj=CLEAN rj_rows=- so_slow=CLEAN(0) so_fast=CLEAN(0) rule=clean it=1 classes=a:0,b:0,c:0 kwin_smax_ps=$5 kwin_smax_status=ok verdict_smax=PASS_4/4 rtz_smax_ps=10000 bench_p_smax=12000 kwin_meas_ps=$(($5 / 2)) kwin_meas_status=ok verdict_meas=PASS_4/4 rtz_meas_ps=5000 bench_p_meas=12000 area=lut:300,ff:1,carry4:1,dsp:0,ramb18:0,slices:1,dline_lut:20,k_lut:77,k_ff:1,k_carry4:1,k_dsp:0,k_ramb18:0,k_slices:1,k_dline_lut:11,unattr:0 sdf=11111111 fasm=22222222 rule_code=$C code_dirty=0 rj_code=$C flow_code=f10f10f10f10 flow_dirty=0 nextpnr=$NP v34=1 wall_s=1"; }
mk() { mkdir -p "$1/$2"; echo "$1 task $2 (row $3): test" > "$1/$2/task.txt"; echo "$4" > "$1/$2/result.txt"; }
for s in 1 2 3 4; do mk q1 $s $s "$(ok $s wA $s x2 $((1000000 + s * 1000)))"; done
mk q1 5 5 "$(ok 5 wB 1 x2 3000000)"; mk q1 6 6 "$(ok 6 wB 1 u4 2000000)"
i=0; for s in 2 3 4 5; do i=$((i + 1)); mk q2 $i $((9 + s)) "$(ok $((9 + s)) wB $s u4 $((2000000 + s * 1000)))"; done
python3 "$CV" --code $C --tasks tasks.txt --requests req --routes v34.tsv --picks picks.tsv --area area.tsv q1 q2 2> cv.err || { echo "FAIL collect_v34.py: $(tail -1 cv.err)"; exit 1; }
printf '# n\tset\tkernel\tseed\tform\tspec\tref\n1\th\twA\t1\tx2\tspec\tref\n2\th\twB\t1\tx2\tspec\tref\n' > headline.tsv
{ echo "kernel	seed	form	front	status	reason	nextpnr	cycles	est_status	calls	lut	ff	carry4	dsp	ramb18	slices	k_lut	k_ff	k_carry4	k_dsp	k_ramb18	k_slices	hold_pins"
  for k in wA wB; do for s in 1 2 3 4; do echo "$k	$s	x2	front	OK	-	$NP	100	ok	1	1	1	1	0	0	1	1	1	1	0	0	1	none"; done; done; } > dinfo.tsv
{ echo "kernel	seed	form	front	sta_smax	sta_meas	sta_so_crpr_u	sta_so_slow	hold	hold_exact_ps	nextpnr"
  for k in wA wB; do for s in 1 2 3 4; do echo "$k	$s	x2	front	8000	4000	8500	8400	PASS	10	$NP"; done; done; } > dcols.tsv
: > calls.tsv; : > refusals.txt; : > suite.txt; echo "kernel	by	dyn_rebuild" > changed.tsv
[ -f "$(dirname "$KT")/forms_table.py" ] || { echo "FAIL no forms_table.py beside kernel_table.py"; exit 1; }
python3 "$KT" --v34 v34.tsv --ours-area area.tsv --rejudge-code "$C" --dyn-cols dcols.tsv --dyn-info dinfo.tsv --dyn-npnr "$NP" \
  --headline headline.tsv --validation calls.tsv --refusals refusals.txt --suite suite.txt --calls calls.tsv --v32-changed changed.tsv \
  --md a.md --tsv a.tsv > a.out 2> a.err || { echo "FAIL kernel_table.py exited $? ($(tail -n 1 a.err))"; exit 1; }
col() { awk -F'\t' -v k="$2" -v c="$3" 'NR == 1 {for (i = 1; i <= NF; i++) h[$i] = i} NR > 1 && $1 == k {print (c in h) ? $h[c] : "NO-COLUMN"}' "$1"; }
bad=0
chk() { if eval "$2"; then echo "ok   $1"; else echo "FAIL $1"; bad=1; fi; }
chk "wA CLEAN ($(col a.tsv wA status))" '[ "$(col a.tsv wA status)" = CLEAN ]'
chk "wB CLEAN ($(col a.tsv wB status)) at form u4 ($(col a.tsv wB ours_form)), n 4 ($(col a.tsv wB ours_n))" '[ "$(col a.tsv wB status)" = CLEAN ] && [ "$(col a.tsv wB ours_form)" = u4 ] && [ "$(col a.tsv wB ours_n)" = 4 ]'
chk "collect's pick for wB = u4 ($(awk -F'\t' '$1 == "wB" {print $4}' picks.tsv))" '[ "$(awk -F"\t" "\$1 == \"wB\" {print \$4}" picks.tsv)" = u4 ]'
AK=$(grep "^| wA |.*delay lines" a.md | awk -F' [|] ' '{print $4}' | cut -d' ' -f1)
chk "wA area: kernel LUTs $AK = 77" '[ "$AK" = 77 ]'
exit $bad
