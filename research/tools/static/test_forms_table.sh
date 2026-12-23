#!/bin/bash
# test_forms_table.sh [FORMS_TABLE.py] -- constructed cases for forms_table.py's selection rule (PROGRAM 4.2: "pick the
# form per kernel, not per (kernel, seed)"). A form is a candidate for a kernel only with an OK row on the kernel's FULL
# seed set (every seed on which any form of that kernel has an OK row), so all candidates are compared on the same seeds.
# The cases, each on BOTH sides (ours and Dynamatic):
#   lucky   form x4 on seeds 1-4 at 100 each; form x8 only on seeds 2 and 4 (the seeds where it "won" at build time) at 90.
#           The old rule (each form's mean over its own OK seeds, >= 2 seeds) picks x8 (90 < 100) -- the per-seed selection
#           PROGRAM 4.2 forbids. Required: x4.
#   mixed   x2 on seed 1, x4 on seeds 2-4 (a kernel whose shipped form differs across seeds). The old rule picks x4 on a
#           3-seed mean. Required: no pick ("no complete form").
#   allout  x2 on seeds 1-4 and x4 on seeds 1-4, but seed 3 failed in BOTH forms (status not OK). x4 is faster on 1, 2, 4.
#           Required: x4 on 3 seeds (a seed no form passed is out for every form alike, not a reason to refuse the kernel).
# Exit 0 = every case as required; 1 = a case wrong (printed). Run against the pre-fix tool to see it fail:
#   git show 93dea84821:research/tools/static/forms_table.py > /tmp/ft_old.py; research/tools/static/test_forms_table.sh /tmp/ft_old.py
set -uo pipefail
FT=${1:-$(cd "$(dirname "$0")" && pwd)/forms_table.py}
T=$(mktemp -d "${TMPDIR:-/tmp}/test_forms_table.XXXXXX"); trap 'rm -rf "$T"' EXIT
H="kernel	seed	status	sta_ps	cycles"
O="part	task	status	kernel	seed	lat_ship	lat_edge	form"
# ours rows (lat_ship = the time); Dynamatic rows: time = cycles x sta_ps / 1000, one file per form
{ echo "$O"
  for s in 1 2 3 4; do echo "p	$s	EDGE	lucky	$s	100	90	x4"; done
  for s in 2 4; do echo "p	$s	EDGE	lucky	$s	90	80	x8"; done
  echo "p	1	EDGE	mixed	1	120	100	x2"
  for s in 2 3 4; do echo "p	$s	EDGE	mixed	$s	100	90	x4"; done
  for s in 1 2 3 4; do st=EDGE; [ $s = 3 ] && st=SHIP-FAILED; echo "p	$s	$st	allout	$s	120	100	x2"; done
  for s in 1 2 3 4; do st=EDGE; [ $s = 3 ] && st=SHIP-FAILED; echo "p	$s	$st	allout	$s	100	90	x4"; done
} > "$T/ours.tsv"
{ echo "$H"; for s in 1 2 3 4; do echo "lucky	$s	OK	1000	100"; done
  for s in 2 3 4; do echo "mixed	$s	OK	1000	100"; done
  for s in 1 2 3 4; do st=OK; [ $s = 3 ] && st=GLS-FAILED; echo "allout	$s	$st	1000	100"; done; } > "$T/d_x4.tsv"
{ echo "$H"; for s in 2 4; do echo "lucky	$s	OK	900	100"; done; } > "$T/d_x8.tsv"
{ echo "$H"; echo "mixed	1	OK	1200	100"
  for s in 1 2 3 4; do st=OK; [ $s = 3 ] && st=GLS-FAILED; echo "allout	$s	$st	1200	100"; done; } > "$T/d_x2.tsv"
python3 "$FT" --dyn x2="$T/d_x2.tsv" --dyn x4="$T/d_x4.tsv" --dyn x8="$T/d_x8.tsv" --ours "$T/ours.tsv" --same "" \
  --tsv "$T/out.tsv" > "$T/out.txt" 2> "$T/err.txt" || { echo "FAIL: forms_table.py exited $? ($(tail -1 "$T/err.txt"))"; exit 1; }
bad=0
want() {   # want KERNEL OURS_FORM OURS_SEEDS DYN_FORM DYN_SEEDS ('-' = the kernel must have no row in out.tsv)
  local got; got=$(awk -F'\t' -v k="$1" '$1 == k {print $2 " " $3 " " $5 " " $6}' "$T/out.tsv")
  if [ "$2" = - ]; then
    [ -z "$got" ] && grep -q "^| $1 | no complete form" "$T/out.txt" && { echo "ok   $1: no pick (no complete form) on ours"; return; }
    echo "FAIL $1: wanted no pick ('no complete form'), got '${got:-no tsv row}' / $(grep "^| $1 |" "$T/out.txt" | cut -c1-120)"; bad=1; return
  fi
  [ "$got" = "$2 $3 $4 $5" ] && { echo "ok   $1: ours $2 ($3 seeds), Dynamatic $4 ($5 seeds)"; return; }
  echo "FAIL $1: wanted ours $2 ($3), Dynamatic $4 ($5); got '${got:-no row}'"; bad=1
}
want lucky x4 4 x4 4
want mixed - - - -
want allout x4 3 x4 3
exit $bad
