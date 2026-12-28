#!/bin/bash
# test_pick_refused.sh [TREE] -- audit T272 A4-6a (12-23): a refused Dynamatic route (CONTROL-FAILED, NO-CHECK, ...)
# must stay a row of the dynbuf table, counted per kernel, and never be the pick (PROGRAM 4.2 "refusals stay as rows").
# Synthetic results (no farm data): kernel kx = on-merges 'front' (seeds 1-5) + MILP rep fpga20 CP 4 (seeds 1-5) + MILP
# rep fpga20 CP 2 whose seed-1 route is CONTROL-FAILED with the SMALLEST figure of all; on-merges seed 3 NO-CHECK
# (GLS-FAILED); fpga20 CP 4 seed 1 refused once and then OK on a rerun (superseded). Kernel ky: its only candidate refused.
#   R1  kx's CONTROL-FAILED CP 2 route is a table row (row=refused, status, seed 1, its reason)
#   R2  kx's 'refused' column counts CONTROL-FAILED:1,NO-CHECK:1 (the superseded refusal not counted)
#   R3  the superseded refusal is shown as row=refused-superseded
#   R4  the reported figure's refused held-out seed is named (om:s3)
#   R5  ky (every candidate refused) has a row: NO-PICK with its count
#   N1  NEG: the refused CP 2 route has the best figure; the pick stays fpga20 CP 4
#   N2  NEG: pick.py table without --refused stops (exit != 0): the refusals cannot be dropped by leaving the file out
#   N3  NEG of the checker: the same run with an EMPTY refusal file must fail R1 (the check can fail)
# TREE defaults to this checkout; give a tree with HEAD's collect_cols.py / pick.py (990f17e0a7) to see R1-R5 fail.
# Prints PASS / FAIL per check; exit 1 on any FAIL.
set -uo pipefail
T=$(readlink -f "${1:-$(cd "$(dirname "$0")/../../.." && pwd)}")
CC=$T/research/tools/static/collect_cols.py; PK=$T/research/tools/dynbuf/pick.py
W=$(mktemp -d "${TMPDIR:-/tmp}/tpr.XXXXXX"); trap 'rm -rf "$W"' EXIT
bad=0; ok() { echo "PASS $1"; }; no() { echo "FAIL $1"; bad=1; }
H="kernel	seed	sta_meas_old	sta_meas	sta_rule	sta_smax_old	sta_smax	untimed	sta_so_slow	so_u_ps	sta_so_crpr	u_frac	sta_so_crpr_u"
n=0
route() {  # route STATUS KERNEL SEED FORM FRONT SO_SLOW_PS EXTRA
  n=$((n+1)); d=$W/res/w/$n; mkdir -p "$d"
  echo "status=$1 kernel=$2 seed=$3 form=$4 front=$5 nextpnr=e5015ac1c00ecc25 arm=critw=default sta_meas=$(( $6 / 2 )) sta_so_slow=$6 $7" > "$d/result.txt"
  printf '%s\n%s\t%s\t1\t%s\t1\t1\t%s\tPS7_PS7=1\t%s\t0\t%s\t0.03\t%s\n' "$H" "$2" "$3" $(( $6 / 2 )) "$6" "$6" "$6" "$6" > "$d/cols.tsv"
}
for s in 1 2 4 5; do route OK kx $s x2 front 10000 "ctl_neg=-"; done
route NO-CHECK kx 3 x2 front 10000 "reason=GLS-FAILED"; rm "$W/res/w/$n/cols.tsv"
route CONTROL-FAILED kx 1 x2 front_milp/front__fpga20_4 6000 "ctl_neg=BAD(passed_at_P/2_3000ps) ctl_flip=ok"
for s in 1 2 3 4 5; do route OK kx $s x2 front_milp/front__fpga20_4 6000 "ctl_neg=ok ctl_flip=ok"; done
route CONTROL-FAILED kx 1 x2 front_milp/front__fpga20_2 1000 "ctl_neg=BAD(tool:ERROR_JUDGE_0_calls_run) ctl_flip=ok"
route NO-CHECK ky 1 x2 front 9000 "reason=REBUILD-FAILED"; rm "$W/res/w/$n/cols.tsv"
P="# kernel	front	form	env	manifest_of_front	staged	name	algo	CP	arms	cycles_sum	buffers	census	kind_group	kind_rep	hw_md5
kx	front	x2	-	m	front	om	on-merges	-	om	1000	10	A:10	-	om	h0
kx	front	x2	-	m	front__fpga20_4	fpga20_4	fpga20	4	fpga20_4	500	20	A:20	g4	rep	h4
kx	front	x2	-	m	front__fpga20_2	fpga20_2	fpga20	2	fpga20_2	700	30	A:30	g2	rep	h2
ky	front	x2	-	m	front	om	on-merges	-	om	900	9	A:9	-	om	h9"
echo "$P" > "$W/plc.tsv"
printf '# kernel\tfront\tform\tarm\talgo\tCP\tstatus\nkx\tfront\tx2\tfpga20_2\tfpga20\t2\tok\nkx\tfront\tx2\tfpga20_4\tfpga20\t4\tok\n' > "$W/arms.tsv"
AR=(); python3 "$PK" --help 2>&1 | grep -q -- --arms && AR=(--arms "$W/arms.tsv")   # the edge rule's grid (A4-6c), if this tree has it
if python3 "$CC" --help 2>&1 | grep -q -- --refused; then
  python3 "$CC" "$W/res/w" --refused "$W/refused.tsv" > "$W/cols.tsv" 2> "$W/cols.err"
  python3 "$PK" table "$W/plc.tsv" "$W/cols.tsv" --refused "$W/refused.tsv" "${AR[@]}" > "$W/table.tsv" 2> "$W/dec.txt"
  head -1 "$W/refused.tsv" > "$W/empty.tsv"
  python3 "$PK" table "$W/plc.tsv" "$W/cols.tsv" --refused "$W/empty.tsv" "${AR[@]}" > "$W/table_neg.tsv" 2> /dev/null
  python3 "$PK" table "$W/plc.tsv" "$W/cols.tsv" "${AR[@]}" > /dev/null 2>&1; norf=$?
else   # HEAD's interface: no refusal file exists
  echo "(this tree's collect_cols.py has no --refused: HEAD's interface)"
  python3 "$CC" "$W/res/w" > "$W/cols.tsv" 2> "$W/cols.err"
  python3 "$PK" table "$W/plc.tsv" "$W/cols.tsv" > "$W/table.tsv" 2> "$W/dec.txt"
  cp "$W/table.tsv" "$W/table_neg.tsv"; norf=0
fi
col() { head -1 "$1" | tr '\t' '\n' | grep -nx "$2" | cut -d: -f1; }
get() {  # get TABLE KERNEL ROW PICKCOL FIELD -> the field of the first matching row ('' if none)
  local c; c=$(col "$1" "$5"); [ -n "$c" ] || return 0
  awk -F'\t' -v k="$2" -v r="$3" -v p="$4" -v c="$c" -v rc="$(col "$1" row)" -v pc="$(col "$1" pick)" \
    'NR > 1 && $1 == k && (rc == "" ? r == "pick" : $rc == r) && (p == "*" || $pc == p) {print $c; exit}' "$1"
}
r1() { [ "$(get "$1" kx refused front_milp/front__fpga20_2 status)" = CONTROL-FAILED ] &&
       [ "$(get "$1" kx refused front_milp/front__fpga20_2 seeds)" = 1 ] &&
       get "$1" kx refused front_milp/front__fpga20_2 reason | grep -q 'ERROR_JUDGE_0_calls_run'; }
r1 "$W/table.tsv" && ok "R1 the CONTROL-FAILED route is a row with its status, seed and reason" || no "R1 the CONTROL-FAILED route is not a row (dropped)"
[ "$(get "$W/table.tsv" kx pick '*' refused)" = "CONTROL-FAILED:1,NO-CHECK:1" ] && ok "R2 per-kernel count CONTROL-FAILED:1,NO-CHECK:1" \
  || no "R2 per-kernel count: '$(get "$W/table.tsv" kx pick '*' refused)' (want CONTROL-FAILED:1,NO-CHECK:1)"
[ "$(get "$W/table.tsv" kx refused-superseded front_milp/front__fpga20_4 seeds)" = 1 ] && ok "R3 the superseded refusal is shown as refused-superseded" \
  || no "R3 no refused-superseded row"
[ "$(get "$W/table.tsv" kx pick '*' seeds)" = "om:s3" ] && ok "R4 the figure's refused held-out seed is named (om:s3)" \
  || no "R4 refused held-out seed: '$(get "$W/table.tsv" kx pick '*' seeds)' (want om:s3)"
[ "$(get "$W/table.tsv" ky pick '*' status)" = NO-PICK ] && [ "$(get "$W/table.tsv" ky pick '*' refused)" = "NO-CHECK:1" ] \
  && ok "R5 a kernel with every candidate refused has a NO-PICK row with its count" || no "R5 ky: no NO-PICK row with its count"
pk=$(awk -F'\t' 'NR > 1 && $1 == "kx" {print $2; exit}' "$W/table.tsv")
[ "$pk" = front_milp/front__fpga20_4 ] && ok "N1 the refused best-figure route is not the pick (pick $pk)" || no "N1 pick is '$pk' (want front_milp/front__fpga20_4)"
[ "$norf" != 0 ] && ok "N2 pick.py table without --refused stops (exit $norf)" || no "N2 pick.py table runs without the refusal file"
r1 "$W/table_neg.tsv" && no "N3 the R1 check passes on a table built with no refusals (it cannot fail)" || ok "N3 R1's check fails on a table built with an empty refusal file"
exit $bad
