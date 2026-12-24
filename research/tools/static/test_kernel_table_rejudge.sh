#!/bin/bash
# test_kernel_table_rejudge.sh [KERNEL_TABLE.py] -- constructed cases for kernel_table.py's CLEAN rule (helper reaudit
# 2026-12-23): CLEAN needs every seed of the pick re-judged CLEAN by the static rule of the LANDED code (rj_task.sh's
# verdicts with the rule code of the table's checkout, --rejudge / --rejudge-code); a kernel is never CLEAN by default.
# Seven kernels, each with ours (x2, seeds 1-4, status OK) and Dynamatic (x2 front, seeds 1-4, OK on the required
# nextpnr), so every one reaches the status decision; only the re-judge rows and memory differ:
#   memA   memory, 4/4 re-judged CLEAN at the landed code               -> CLEAN       (the old rule: NOT-CLEAN, "memory kernel")
#   plainB not memory, no re-judge row                                  -> NOT-CLEAN "not signed off" (PROVISIONAL until
#                                                                          table3's v34 patch; CLEAN by default before that)
#   plainC not memory, 4/4 CLEAN at the landed code                     -> CLEAN
#   memD   memory, seed 4 re-judged NOT-CLEAN (rows S:1)                -> NOT-CLEAN, the reason names s4 and its rows
#   plainE not memory, 4/4 CLEAN but under ANOTHER rule code (stale)    -> NOT-CLEAN, the reason names the stale code
#                                                                          (PROVISIONAL until table3's v34 patch)
#   plainF not memory, seed 2 REBUILD-FAILED (the judge never ran)      -> NOT-CLEAN (PROGRAM 4.3)
#   memG   memory, no re-judge row                                      -> NOT-CLEAN, "not signed off"
# Exit 0 = every case as required; 1 = a case wrong (printed).  On the pre-patch tool (no --rejudge option) the cases are
# run without the re-judge arguments and 6 of the 7 fail (all but plainC; measured 12-23 on 0647ce6577's tool):
#   git show 0647ce6577:research/tools/static/kernel_table.py > /tmp/kt_old.py
#   cp research/tools/static/forms_table.py /tmp/; research/tools/static/test_kernel_table_rejudge.sh /tmp/kt_old.py
set -uo pipefail
KT=$(readlink -f "${1:-$(cd "$(dirname "$0")" && pwd)/kernel_table.py}")
T=$(mktemp -d "${TMPDIR:-/tmp}/test_kt_rj.XXXXXX"); trap 'rm -rf "$T"' EXIT
cp "$(cd "$(dirname "$0")" && pwd)/forms_table.py" "$T/" 2>/dev/null; [ -f "$(dirname "$KT")/forms_table.py" ] || cp "$T/forms_table.py" "$(dirname "$KT")/"
cd "$T" || exit 1
KS="memA plainB plainC memD plainE plainF memG"
NP=e5015ac1c00ecc25 CODE=c0ffee000001 OLD=0ld0ld0ld0ld
for k in $KS; do mkdir -p "cloud/fixtures/frontend/$k/comp"
  case $k in mem*) echo '%0 = handshake.mem_controller[ld = 1 : i32]' ;; *) echo '%0 = handshake.fork' ;; esac \
    > "cloud/fixtures/frontend/$k/comp/handshake_transformed.mlir"; done
{ echo "# n	set	kernel	seed	form	spec	ref"; n=0
  for k in $KS; do for s in 1 2 3 4; do n=$((n + 1)); echo "$n	h	$k	$s	x2	spec	ref"; done; done; } > headline.tsv
{ echo "set	kernel	seed	form	status	kwin_smax_ns	kwin_meas_ns	nextpnr	sim	rtz_smax_ns	rtz_meas_ns"
  for k in $KS; do for s in 1 2 3 4; do echo "h	$k	$s	x2	OK	$((1000 + s))	$((500 + s))	8eb763d9512916cd	gensim	10	5"; done; done; } > ours.tsv
{ echo "kernel	seed	form	front	status	reason	nextpnr	cycles	est_status	calls	lut	ff	carry4	dsp	ramb18	slices	k_lut	k_ff	k_carry4	k_dsp	k_ramb18	k_slices"
  for k in $KS; do for s in 1 2 3 4; do echo "$k	$s	x2	front	OK	-	$NP	100	ok	1	1	1	1	0	0	1	1	1	1	0	0	1"; done; done; } > dinfo.tsv
{ echo "kernel	seed	form	front	sta_smax	sta_meas	sta_so_crpr_u	sta_so_slow	hold	hold_exact_ps	nextpnr"
  for k in $KS; do for s in 1 2 3 4; do echo "$k	$s	x2	front	8000	4000	8500	8400	ok	100	$NP"; done; done; } > dcols.tsv
COLS="req	task	set	kernel	seed	form	status	rows	worst	v020	v031	rule_code	code_dirty	nextpnr	sdf	bits	reason"
{ echo "$COLS"
  rj() { echo "rj_ship_a	0	h	$1	$2	x2	$3	$4	-	-	-	$5	0	8eb763d9512916cd	00000000	spec	$6"; }
  for s in 1 2 3 4; do rj memA $s CLEAN - $CODE -; rj plainC $s CLEAN - $CODE -; rj plainE $s CLEAN - $OLD -; done
  for s in 1 2 3; do rj memD $s CLEAN - $CODE -; done; rj memD 4 NOT-CLEAN S:1 $CODE S:1
  for s in 1 3 4; do rj plainF $s CLEAN - $CODE -; done; rj plainF 2 REBUILD-FAILED - $CODE "board_rebuild:_sdf_12345678_not_87654321"
} > rejudge.tsv
: > calls.tsv; : > refusals.txt; : > suite.txt; echo "kernel	by	dyn_rebuild" > changed.tsv
RJ=(--rejudge rejudge.tsv --rejudge-code "$CODE")
grep -q -- '--rejudge-code' "$KT" || { echo "NOTE: $KT has no --rejudge option (the pre-patch rule): run without the re-judge rows"; RJ=(); }
python3 "$KT" --ours "t=ours.tsv" --dyn-cols dcols.tsv --dyn-info dinfo.tsv --dyn-npnr "$NP" "${RJ[@]}" --headline headline.tsv \
  --validation calls.tsv --refusals refusals.txt --suite suite.txt --calls calls.tsv --v32-changed changed.tsv \
  --md out.md --tsv out.tsv > out.txt 2> err.txt || { echo "FAIL: kernel_table.py exited $? ($(tail -1 err.txt))"; exit 1; }
bad=0
want() {   # want KERNEL STATUS [WHY_SUBSTRING]
  local st why; st=$(awk -F'\t' -v k="$1" 'NR == 1 {for (i = 1; i <= NF; i++) c[$i] = i} NR > 1 && $1 == k {print $c["status"]}' out.tsv)
  why=$(awk -F'\t' -v k="$1" 'NR == 1 {for (i = 1; i <= NF; i++) c[$i] = i} NR > 1 && $1 == k {print $c["why"]}' out.tsv)
  if [ "$st" = "$2" ] && { [ -z "${3:-}" ] || [[ "$why" == *"$3"* ]]; }; then echo "ok   $1: $st${3:+ ($3)}"
  else echo "FAIL $1: wanted $2${3:+ with '$3'}, got '${st:-no row}' why '${why:0:200}'"; bad=1; fi
}
want memA CLEAN
want plainB NOT-CLEAN "not signed off"
want plainC CLEAN
want memD NOT-CLEAN "s4 x2 NOT-CLEAN(S:1)"
want plainE NOT-CLEAN "under rule code $OLD"
want plainF NOT-CLEAN "s2 x2 REBUILD-FAILED"
want memG NOT-CLEAN "not signed off"
exit $bad
