#!/bin/bash
# test_pick_edge.sh [TREE] -- audit T272 A4-6c (12-23): pick.py must flag a pick at the TRIED grid's edge (read from
# arms_all.tsv, not a list in the code) and write the next CP steps as milp_tasks rows (mk_milp_tasks.py --cps).
# Synthetic placements / cols / arms (no farm data); the grid 2 2.5 3 4 5 6 8 16 32 64 100 is tried on every kernel:
#   E1  ka picked at CP 2 (low edge)              -> edge flagged, next CP 1.5
#   E2  kb picked at CP 100 (high edge, span 100) -> edge flagged, next CP 150, and refine 82 (64 -> 100 is > 1.5x)
#   E3  kd picked at CP 16 (8 and 32 tried)       -> refine CP 12 24, no edge
#   E4  kf picked at CP 16 whose arms span 16-100 -> edge CP 150 (the span reaches the grid's top) + refine 12
#   E5  the --next rows -> mk_milp_tasks.py --cps rows: ka 1.5, kb 82,150, kd 12,24, kf 12,150; none for kc / ke
#   N1  NEG: kc picked at CP 4 (3 and 5 tried)    -> '-' (an interior pick on the dense grid is not flagged)
#   N2  NEG: ke picked at CP 2 with CP 1.5 TRIED (infeasible) -> '-' (an edge closes once its next step was tried)
#   N3  NEG: pick.py table without --arms stops (the grid cannot silently fall back to a list)
# TREE defaults to this checkout; give a tree with HEAD's pick.py (990f17e0a7) to see E1-E5 fail (HEAD prints '-').
# Prints PASS / FAIL per check; exit 1 on any FAIL.
set -uo pipefail
T=$(readlink -f "${1:-$(cd "$(dirname "$0")/../../.." && pwd)}")
PK=$T/research/tools/dynbuf/pick.py; MK=$T/research/tools/dynbuf/mk_milp_tasks.py
W=$(mktemp -d "${TMPDIR:-/tmp}/tpe.XXXXXX"); trap 'rm -rf "$W"' EXIT
bad=0; ok() { echo "PASS $1"; }; no() { echo "FAIL $1"; bad=1; }
GRID="2 2.5 3 4 5 6 8 16 32 64 100"
H="kernel	seed	sta_meas_old	sta_meas	sta_rule	sta_smax_old	sta_smax	untimed	sta_so_slow	so_u_ps	sta_so_crpr	u_frac	sta_so_crpr_u	form	front	nextpnr	arm"
echo "# kernel	front	form	env	manifest_of_front	staged	name	algo	CP	arms	cycles_sum	buffers	census	kind_group	kind_rep	hw_md5" > "$W/plc.tsv"
echo "$H" > "$W/cols.tsv"
echo "# kernel	front	form	arm	algo	CP	status	buffers	census	cycles_sum	milp_wall_s	cbc	vsim	wall_s	hw_md5	placement	reason" > "$W/arms.tsv"
echo "# kf	kernel	form	front	fixroot	manifest	env	set" > "$W/scope.tsv"
echo "kernel	seed	form	front	nextpnr	arm	status	reason	rows	dir" > "$W/refused.tsv"
cols() { for s in 1 2 3 4 5; do printf '%s\t%s\t1\t1\t1\t1\t%s\tPS7_PS7=1\t%s\t0\t%s\t0.03\t%s\tx2\t%s\te5015ac1c00ecc25\ta\n' "$1" $s "$3" "$3" "$3" "$3" "$2" >> "$W/cols.tsv"; done; }
kern() {  # kern K PICK_CP PICK_ARMS [EXTRA_TRIED_CP:STATUS ...]: om 10000 ns; the pick 2000 ns; every other grid CP a worse placement
  local k=$1 cp=$2 parms=$3; shift 3
  echo "$k@front	$k	x2	front	cloud/fixtures/frontend	m	-	headline" >> "$W/scope.tsv"
  printf '%s\tfront\tx2\t-\tm\tfront\tom\ton-merges\t-\tom\t1000\t10\tA:10\t-\tom\th0\n' "$k" >> "$W/plc.tsv"; cols "$k" front 10000
  printf '%s\tfront\tx2\tom\ton-merges\t-\tok\t10\tA:10\t1000\t-\t-\tplain\t1\th0\t-\t-\n' "$k" >> "$W/arms.tsv"
  for c in $GRID; do
    printf '%s\tfront\tx2\tfpga20_%s\tfpga20\t%s\tok\t20\tA:20\t500\t1\tO1\tplain\t1\th%s\tfpga20_%s\t-\n' "$k" $c $c $c $c >> "$W/arms.tsv"
    case ",$parms," in *",fpga20_$c,"*) continue;; esac
    printf '%s\tfront\tx2\t-\tm\tfront__fpga20_%s\tfpga20_%s\tfpga20\t%s\tfpga20_%s\t900\t20\tA:20\tg%s\trep\th%s\n' "$k" $c $c $c $c $c $c >> "$W/plc.tsv"
    cols "$k" "front_milp/front__fpga20_$c" 9000
  done
  printf '%s\tfront\tx2\t-\tm\tfront__fpga20_%s\tfpga20_%s\tfpga20\t%s\t%s\t500\t20\tA:20\tgp\trep\thp\n' "$k" $cp $cp $cp "$parms" >> "$W/plc.tsv"
  cols "$k" "front_milp/front__fpga20_$cp" 4000
  for x in "$@"; do printf '%s\tfront\tx2\tfpga20_%s\tfpga20\t%s\t%s\t-\t-\t-\t1\t-\t-\t1\t-\t-\tMILP INFEASIBLE\n' "$k" "${x%%:*}" "${x%%:*}" "${x##*:}" >> "$W/arms.tsv"; done
}
kern ka 2 fpga20_2
kern kb 100 fpga20_100
kern kc 4 fpga20_4
kern kd 16 fpga20_16
kern ke 2 fpga20_2 1.5:infeasible
kern kf 16 fpga20_16,fpga20_32,fpga20_64,fpga20_100
help=$(python3 "$PK" --help 2>&1)
if echo "$help" | grep -q -- --arms; then
  python3 "$PK" table "$W/plc.tsv" "$W/cols.tsv" --refused "$W/refused.tsv" --arms "$W/arms.tsv" --next "$W/next.tsv" > "$W/table.tsv" 2> "$W/dec.txt"
  python3 "$PK" table "$W/plc.tsv" "$W/cols.tsv" --refused "$W/refused.tsv" > /dev/null 2>&1; noarms=$?
  mkdir -p "$W/mo"; python3 "$MK" "$W/scope.tsv" "$W/mo" "$W/tasks.tsv" --cps "$W/next.tsv" > /dev/null 2> "$W/mk.err" || cat "$W/mk.err"
elif echo "$help" | grep -q -- --refused; then
  echo "(this tree's pick.py has no --arms)"
  python3 "$PK" table "$W/plc.tsv" "$W/cols.tsv" --refused "$W/refused.tsv" > "$W/table.tsv" 2> "$W/dec.txt"; noarms=0
else
  echo "(this tree's pick.py has HEAD's interface)"
  python3 "$PK" table "$W/plc.tsv" "$W/cols.tsv" > "$W/table.tsv" 2> "$W/dec.txt"; noarms=0
fi
touch "$W/next.tsv" "$W/tasks.tsv"
ec=$(head -1 "$W/table.tsv" | tr '\t' '\n' | grep -nx edge | cut -d: -f1)
edge() { awk -F'\t' -v k="$1" -v c="$ec" 'NR > 1 && $1 == k {print $c; exit}' "$W/table.tsv"; }
pick() { awk -F'\t' -v k="$1" 'NR > 1 && $1 == k {print $2; exit}' "$W/table.tsv"; }
for k in ka kb kc kd ke kf; do echo "  $k: pick $(pick $k)  edge '$(edge $k)'"; done
[ "$(pick ka)" = front_milp/front__fpga20_2 ] && [ "$(edge ka)" = "edge: may improve: CP 1.5" ] && ok "E1 CP 2 pick flagged, next 1.5" || no "E1 CP 2 pick: '$(edge ka)'"
[ "$(edge kb)" = "edge: may improve: CP 150; refine: CP 82" ] && ok "E2 CP 100 pick flagged, next 150, refine 82" || no "E2 CP 100 pick: '$(edge kb)'"
[ "$(edge kd)" = "refine: CP 12 24" ] && ok "E3 CP 16 pick: refine 12 24" || no "E3 CP 16 pick: '$(edge kd)'"
[ "$(edge kf)" = "edge: may improve: CP 150; refine: CP 12" ] && ok "E4 span 16-100: edge 150 + refine 12" || no "E4 span 16-100: '$(edge kf)'"
tk() { awk -F'\t' -v k="$1" '!/^#/ && $3 == k {print $7 ":" $8}' "$W/tasks.tsv"; }
[ "$(tk ka)" = fpga20:1.5 ] && [ "$(tk kb)" = fpga20:82,150 ] && [ "$(tk kd)" = fpga20:12,24 ] && [ "$(tk kf)" = fpga20:12,150 ] \
  && [ -z "$(tk kc)$(tk ke)" ] && [ "$(awk -F'\t' '!/^#/ && $2 == "ka@front" {print $5 "|" $6}' "$W/tasks.tsv")" = "front|cloud/fixtures/frontend" ] \
  && ok "E5 milp_tasks rows: ka 1.5, kb 82,150, kd 12,24, kf 12,150; none for kc / ke" \
  || no "E5 milp_tasks rows: ka '$(tk ka)' kb '$(tk kb)' kd '$(tk kd)' kf '$(tk kf)' kc '$(tk kc)' ke '$(tk ke)'"
[ "$(pick kc)" = front_milp/front__fpga20_4 ] && [ "$(edge kc)" = "-" ] && ok "N1 CP 4 interior pick not flagged" || no "N1 CP 4 pick: '$(edge kc)'"
[ "$(edge ke)" = "-" ] && ok "N2 CP 2 pick with CP 1.5 tried (infeasible): edge closed" || no "N2 closed edge flagged: '$(edge ke)'"
[ "$noarms" != 0 ] && ok "N3 pick.py table without --arms stops (exit $noarms)" || no "N3 pick.py table runs without --arms"
exit $bad
