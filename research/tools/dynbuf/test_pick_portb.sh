#!/bin/bash
# test_pick_portb.sh [TREE] -- audit T272 A4-3 (12-23): on a store kernel the port-B wrapper of a placement is a pick
# candidate of its own, chosen by the same rule as any candidate (pick.py --portb-cols), and the rows still to route
# come out of pick.py --portb-next -> mkreq.py WAVE pb with WRAP38_PORTB=1 (and WAVE pick routes a port-B pick with it).
# Synthetic data (no farm results):
#   ks  on-merges 'front': default seed-1 10000 ns, port B 9000 ns (seeds 1-4: dynbuf_ompb's); MILP fpga20 CP 4:
#       default 5000 ns, port B 4000 ns; MILP fpga20 CP 8 (scan 'portb': its wave routed it with port B) 6000 ns
#   kt  on-merges 4100 ns (no port-B rows); MILP CP 4 default 4500 ns (within 20 % of the best), CP 6 default 6000 ns
#       (beyond), CP 5 default 4400 ns with env WRAP38_PORTB=1 (image_resize-like: already port B); CP 3 port B
#       default 4000 ns, port B 4000 ns (a tie)
#   P1  ks: pick = front_milp/front__fpga20_4+portb; the pick-mode line is "ks front__fpga20_4 portb"
#   P2  ks: the factor's on-merges baseline is the better wrapper on seed 1 (om_used = front+portb), n_om 3 (seeds 2-4)
#   P3  kt: a port-B figure equal to the default's does not win (the tie goes to the wave's wrapper): pick = CP 3
#   P4  --portb-next: kt CP 4 seed 1 (within 20 %), ks on-merges seed 5; NOT kt CP 6 (beyond), kt CP 5 (env has port
#       B), ks CP 8 (scan portb), ks CP 4 / kt CP 3 (port B already routed)
#   P5  mkreq.py pb on those rows: env WRAP38_PORTB=1 (VAL -> VAL,WRAP38_PORTB=1), seeds as listed
#   P6  mkreq.py pick with "ks front__fpga20_4 portb": seeds 2-5 with env WRAP38_PORTB=1
#   N1  NEG of the checker: the same pick run WITHOUT --portb-cols must fail P1 (the default wrapper is picked)
# TREE defaults to this checkout; give a tree with HEAD's pick.py / mkreq.py (990f17e0a7) to see P1-P6 fail.
# Prints PASS / FAIL per check; exit 1 on any FAIL.
set -uo pipefail
T=$(readlink -f "${1:-$(cd "$(dirname "$0")/../../.." && pwd)}")
PK=$T/research/tools/dynbuf/pick.py; MQ=$T/research/tools/dynbuf/mkreq.py
W=$(mktemp -d "${TMPDIR:-/tmp}/tpb.XXXXXX"); trap 'rm -rf "$W"' EXIT
bad=0; ok() { echo "PASS $1"; }; no() { echo "FAIL $1"; bad=1; }
H="kernel	seed	sta_meas_old	sta_meas	sta_rule	sta_smax_old	sta_smax	untimed	sta_so_slow	so_u_ps	sta_so_crpr	u_frac	sta_so_crpr_u	form	front	nextpnr	arm"
echo "$H" > "$W/cols.tsv"; echo "$H" > "$W/cols_pb.tsv"
echo "kernel	seed	form	front	nextpnr	arm	status	reason	rows	dir" > "$W/refused.tsv"; cp "$W/refused.tsv" "$W/refused_pb.tsv"
mkdir -p "$W/d"; echo "# kernel	front	form	reason" > "$W/d/refused.tsv"
cols() { local f=$1 k=$2 fr=$3 ns=$4 seeds=$5 s; for s in $seeds; do
  printf '%s\t%s\t1\t1\t1\t1\t%s\tPS7_PS7=1\t%s\t0\t%s\t0.03\t%s\tx2\t%s\te5015ac1c00ecc25\ta\n' "$k" $s "$ns" "$ns" "$ns" "$ns" "$fr" >> "$W/$f"; done; }
P="# kernel	front	form	env	manifest_of_front	staged	name	algo	CP	arms	cycles_sum	buffers	census	kind_group	kind_rep	hw_md5
ks	front	x2	-	m	front	om	on-merges	-	om	1000	10	A:10	-	om	h0
ks	front	x2	-	m	front__fpga20_4	fpga20_4	fpga20	4	fpga20_4	1000	20	A:20	g4	rep	h4
ks	front	x2	-	m	front__fpga20_8	fpga20_8	fpga20	8	fpga20_8	1000	20	A:21	g8	rep	h8
kt	front_val	x2	VAL	m	front_val	om	on-merges	-	om	1000	10	A:10	-	om	t0
kt	front_val	x2	VAL	m	front_val__fpga20_4	fpga20_4	fpga20	4	fpga20_4	1000	20	A:20	g4	rep	t4
kt	front_val	x2	VAL	m	front_val__fpga20_6	fpga20_6	fpga20	6	fpga20_6	1000	20	A:22	g6	rep	t6
kt	front_val	x2	WRAP38_PORTB=1	m	front_val__fpga20_5	fpga20_5	fpga20	5	fpga20_5	1000	20	A:23	g5	rep	t5
kt	front_val	x2	VAL	m	front_val__fpga20_3	fpga20_3	fpga20	3	fpga20_3	1000	20	A:24	g3	rep	t3"
echo "$P" > "$W/d/placements.tsv"
cols cols.tsv ks front 10000 "1 2 3 4 5"; cols cols_pb.tsv ks front 9000 "1 2 3 4"
cols cols.tsv ks front_milp/front__fpga20_4 5000 1; cols cols_pb.tsv ks front_milp/front__fpga20_4 4000 1
cols cols.tsv ks front_milp/front__fpga20_8 6000 1
cols cols.tsv kt front_val 4100 "1 2 3 4 5"; cols cols.tsv kt front_milp/front_val__fpga20_4 4500 1
cols cols.tsv kt front_milp/front_val__fpga20_6 6000 1; cols cols.tsv kt front_milp/front_val__fpga20_5 4400 1
cols cols.tsv kt front_milp/front_val__fpga20_3 4000 1; cols cols_pb.tsv kt front_milp/front_val__fpga20_3 4000 1
printf '# kernel\tfront\tform\tarm\talgo\tCP\tstatus\n' > "$W/arms.tsv"
S="# kernel	form	front	env	default_verdict	default_detail	portb_verdict	portb_detail	decision	reason"
{ echo "$S"; for x in ks:front_milp/front__fpga20_4:default ks:front_milp/front__fpga20_8:portb kt:front_milp/front_val__fpga20_4:default \
    kt:front_milp/front_val__fpga20_6:default kt:front_milp/front_val__fpga20_5:default kt:front_milp/front_val__fpga20_3:default; do
  IFS=: read -r k f d <<< "$x"; printf '%s\tx2\t%s\t-\t-\t-\t-\t-\t%s\t-\n' "$k" "$f" "$d"; done; } > "$W/d/rtl_scan.tsv"
help=$(python3 "$PK" --help 2>&1)
EX=(); echo "$help" | grep -q -- --refused && EX+=(--refused "$W/refused.tsv"); echo "$help" | grep -q -- --arms && EX+=(--arms "$W/arms.tsv")
if echo "$help" | grep -q -- --portb-cols; then
  PB=(--portb-cols "$W/cols_pb.tsv" --portb-refused "$W/refused_pb.tsv" --scan "$W/d/rtl_scan.tsv")
  python3 "$PK" table "$W/d/placements.tsv" "$W/cols.tsv" "${EX[@]}" "${PB[@]}" --portb-next "$W/pbnext.tsv" > "$W/table.tsv" 2> "$W/dec.txt"
  python3 "$PK" pick "$W/d/placements.tsv" "$W/cols.tsv" "${EX[@]}" "${PB[@]}" > "$W/picks.txt" 2> /dev/null
else
  echo "(this tree's pick.py has no --portb-cols)"
  python3 "$PK" table "$W/d/placements.tsv" "$W/cols.tsv" "${EX[@]}" > "$W/table.tsv" 2> "$W/dec.txt"
  python3 "$PK" pick "$W/d/placements.tsv" "$W/cols.tsv" "${EX[@]}" > "$W/picks.txt" 2> /dev/null
fi
python3 "$PK" table "$W/d/placements.tsv" "$W/cols.tsv" "${EX[@]}" > "$W/table_neg.tsv" 2> /dev/null
touch "$W/pbnext.tsv"
c() { head -1 "$1" | tr '\t' '\n' | grep -nx "$2" | cut -d: -f1; }
get() { local n; n=$(c "$1" "$3"); [ -n "$n" ] || return 0; awk -F'\t' -v k="$2" -v n="$n" 'NR > 1 && $1 == k {print $n; exit}' "$1"; }
p1() { [ "$(get "$1" ks pick)" = "front_milp/front__fpga20_4+portb" ]; }
p1 "$W/table.tsv" && grep -qx "ks front__fpga20_4 portb" "$W/picks.txt" && ok "P1 the port-B candidate with the best seed-1 figure is the pick (pick line '... portb')" \
  || no "P1 ks pick '$(get "$W/table.tsv" ks pick)', pick line '$(grep '^ks' "$W/picks.txt")'"
[ "$(get "$W/table.tsv" ks om_used)" = "front+portb" ] && [ "$(get "$W/table.tsv" ks n_om)" = 3 ] && ok "P2 on-merges baseline = the better wrapper on seed 1 (front+portb, n_om 3)" \
  || no "P2 om_used '$(get "$W/table.tsv" ks om_used)' n_om '$(get "$W/table.tsv" ks n_om)'"
[ "$(get "$W/table.tsv" kt pick)" = front_milp/front_val__fpga20_3 ] && ok "P3 a port-B tie does not win (kt pick CP 3, default wrapper)" || no "P3 kt pick '$(get "$W/table.tsv" kt pick)'"
nx() { awk -F'\t' '!/^#/ {print $1 "|" $2 "|" $3}' "$W/pbnext.tsv" | sort | tr '\n' ' '; }
[ "$(nx)" = "ks|front|5 kt|front_milp/front_val__fpga20_4|1 " ] && ok "P4 --portb-next lists kt CP 4 seed 1 and ks on-merges seed 5 only" || no "P4 --portb-next: '$(nx)'"
mkdir -p "$W/rq"; : > "$W/d/fronts_manifest.sha256"
for f in front/ks front_val/kt front_milp/front__fpga20_4/ks front_milp/front_val__fpga20_4/kt; do echo "0000  ./$f/hw.mlir" >> "$W/d/fronts_manifest.sha256"; done
printf 'STHEAD\tx\nSTRESULT\tx\nSTTIME\tx\nSTRSS\tx\nMANDATE\tx\n' > "$W/d/header_vars.txt"
printf '# kf\tkernel\tform\tfront\tfixroot\tmanifest\tenv\tset\nks@front\tks\tx2\tfront\tf\tm\t-\th\nkt@front_val\tkt\tx2\tfront_val\tf\tm\tVAL\tv\n' > "$W/d/scope.tsv"
( cd "$T" && R=$T python3 "$MQ" pb "$W/d/scope.tsv" "$W/d/placements.tsv" "$W/d" "$W/rq" "$W/pbnext.tsv" ) > "$W/mq.log" 2>&1
rw() { awk -F'\t' '!/^#/ {print $2 "|" $3 "|" $5 "|" $7}' "$1" 2>/dev/null | sort | tr '\n' ' '; }
[ "$(rw "$W/d/routes_pb.tsv")" = "ks|5|front|WRAP38_PORTB=1 kt|1|front_milp/front_val__fpga20_4|VAL,WRAP38_PORTB=1 " ] && ok "P5 mkreq.py pb: WRAP38_PORTB=1 added (VAL kept)" \
  || no "P5 mkreq.py pb rows: '$(rw "$W/d/routes_pb.tsv")' ($(tail -1 "$W/mq.log"))"
echo "ks front__fpga20_4 portb" > "$W/picks_in.txt"
( cd "$T" && R=$T python3 "$MQ" pick "$W/d/scope.tsv" "$W/d/placements.tsv" "$W/d" "$W/rq" "$W/picks_in.txt" ) > "$W/mq2.log" 2>&1
[ "$(rw "$W/d/routes_pick.tsv")" = "ks|2|front_milp/front__fpga20_4|WRAP38_PORTB=1 ks|3|front_milp/front__fpga20_4|WRAP38_PORTB=1 ks|4|front_milp/front__fpga20_4|WRAP38_PORTB=1 ks|5|front_milp/front__fpga20_4|WRAP38_PORTB=1 " ] \
  && ok "P6 mkreq.py pick: a port-B pick's seeds 2-5 carry WRAP38_PORTB=1" || no "P6 mkreq.py pick rows: '$(rw "$W/d/routes_pick.tsv")' ($(tail -1 "$W/mq2.log"))"
p1 "$W/table_neg.tsv" && no "N1 P1's check passes without the port-B rows (it cannot fail)" || ok "N1 P1's check fails without --portb-cols (pick '$(get "$W/table_neg.tsv" ks pick)')"
exit $bad
