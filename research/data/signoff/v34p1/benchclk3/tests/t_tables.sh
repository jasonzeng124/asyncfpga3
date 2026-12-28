#!/bin/bash
# t_tables.sh TREE -- benchclk3 test (audit T273 B3-4, the table readers of bench periods):
#   corner_table.py   the `worst` host-clock test takes the worst run's own fclk_ps (pc/K_S_worst.out beside the rows file;
#                     12000 without one): P 45000 with a 15000 bench is refused, P 36000 with a 15000 bench is kept,
#                     P 48000 with no .out is refused (control: 12000, as before)
#   suite_table.py    P (lane2's dump, at 12 ns) is tested against 12000, not the draws' own fclk_ps (15000 here)
#   board_lat_cmp.py  per-call ns = latmin x that line's fclk_ps: the same latmins at 15000 vs 12000 give B / A = 1.250
#   board_vs_gls_suite.py  calls() keeps each line's fclk_ps and ns() = latmin x fclk_ps / 1000 (function level: its
#                     --items mode reads the farm branches; the smax / meas sums and the slower-call test use ns())
T=$(cd "$1" && pwd); F=$(cd "$(dirname "$0")" && pwd)/fx; X=$(mktemp -d); rc=0
res() { if [ "$2" = ok ]; then echo "PASS $1: $3"; else echo "FAIL $1: $3"; rc=1; fi; }
# corner_table.py
mkdir -p "$X/ct/pc"
printf 'xorshift\t1\t45000\tworst=45000\tslowmax=50000\tmeas=20000\ncollatz\t1\t36000\tworst=36000\tslowmax=40000\tmeas=15000\ngcd\t1\t48000\tworst=48000\tslowmax=50000\tmeas=20000\n' > "$X/ct/rows.tsv"
for k in xorshift collatz; do sed 's/fclk_ps=16000/fclk_ps=15000/' "$F/benchres_audit_nA_16000.txt" > "$X/ct/pc/${k}_1_worst.out"; done
out=$(python3 "$T/research/tools/corner/corner_table.py" --ours "$X/ct/rows.tsv" 2>&1)
d=$(echo "$out" | sed -n 's/^  \([a-z0-9_]*\) seed 1: P at the flow column .* a multiple of the host clock$/\1/p' | sort | tr '\n' ' ')
[ "$d" = "gcd xorshift " ] && ok=ok || ok=no
res "corner_table.py worst host-clock test" $ok "refused as host-clocked: '${d}' (want 'gcd xorshift ')"
# suite_table.py
for kp in "xorshift 45000" "collatz 36000"; do set -- $kp; mkdir -p "$X/st/$1_1"
  echo "$1 1 status=PASS P=$2 lat_max_cyc=30 luts=100 draws=4/4 rule=clean" > "$X/st/$1_1/result.txt"
  sed 's/fclk_ps=16000/fclk_ps=15000/' "$F/benchres_audit_nA_16000.txt" > "$X/st/$1_1/benchres_d0.txt"; done
r=$(python3 "$T/research/tools/suite/suite_table.py" "$X/st" 2>&1 | sed -n 's/^P refused .*: \(.*\)\.$/\1/p')
[ "$r" = "collatz seed 1 P=36000 = 3 x 12000 ps" ] && ok=ok || ok=no
res "suite_table.py host-clock test on lane2's P" $ok "refused: '$r' (want 'collatz seed 1 P=36000 = 3 x 12000 ps')"
# board_lat_cmp.py
A=$F/benchres_benchclk_ident_s2base_12000.txt; sed 's/fclk_ps=12000/fclk_ps=15000/' "$A" > "$X/b15.txt"
r=$(python3 "$T/research/tools/suite/board_lat_cmp.py" "$A" "$X/b15.txt" 2.0 2>&1 | grep -o 'B / A = [0-9.]*')
[ "$r" = "B / A = 1.250" ] && ok=ok || ok=no
res "board_lat_cmp.py latmin x fclk_ps" $ok "'$r' (want 'B / A = 1.250': the same cycles at 15 vs 12 ns)"
# board_vs_gls_suite.py
want=$(awk '/^BENCHRES/ { for (i = 1; i <= NF; i++) { split($i, kv, "="); if (kv[1] == "latmin") l = kv[2]; if (kv[1] == "fclk_ps") f = kv[2] } s += int(l * f / 1000) } END { print s }' "$F/benchres_audit_nA_16000.txt")
got=$(cd "$X" && python3 -c "
import sys; sys.path.insert(0, '$T/research/tools/suite'); import board_vs_gls_suite as m
c = m.calls(open('$F/benchres_audit_nA_16000.txt').read())
print(sum(m.ns(v) for v in c.values()))" 2>&1 | tail -1)
[ "$got" = "$want" ] && ok=ok || ok=no
res "board_vs_gls_suite.py calls()/ns() latmin x fclk_ps" $ok "sum $got (want $want = sum latmin x 16)"
rm -rf "$X"; exit $rc
