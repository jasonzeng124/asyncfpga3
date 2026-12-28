#!/bin/bash
# t_latsum.sh TREE -- benchclk3 test (audit T273 B3-4): the SLOW_MAX latency sums of edge_task.sh (latsum) and of the
# three gls.sh (single_loop, unroll_collatz, twophase) must be latmin x the BENCHRES line's own fclk_ps, not x 12.
# The code under test is cut out of TREE's scripts (edge_task.sh's latsum() function; gls.sh's `lat=$(python3 ...)` block)
# and run on real bench output: fx/benchres_audit_nA_16000.txt (audit T273 B3 neg/nA_sta: tl1 at SLOW_MAX, the bench at
# 16000 ps), fx/benchres_benchclk_ident_s2base_12000.txt (research/data/benchclk/ident/s2_base/run.log: twoloops s2 at 12000, PASS; the identity control), and one line with no
# fclk_ps (a period not known: must give NA at a non-meas corner). Expected values: an awk sum of latmin x fclk_ps / 1000
# per batch (last line of a batch), written here, not taken from the code under test.
T=$1; F=$(cd "$(dirname "$0")" && pwd)/fx; X=$(mktemp -d); rc=0
exp() { awk '/^BENCHRES/ { b = ""; l = ""; f = ""; for (i = 1; i <= NF; i++) { split($i, kv, "="); if (kv[1] == "batch") b = kv[2]; if (kv[1] == "latmin") l = kv[2]; if (kv[1] == "fclk_ps") f = kv[2] }
       if (b != "" && l != "") { if (f == "") { na = 1 } else per[b] = int(l * f / 1000) } }
       END { if (na) { print "NA"; exit } s = 0; n = 0; for (b in per) { s += per[b]; n++ } print (n ? s : "NA") }' "$1"; }
grep -m1 '^BENCHRES' "$F/benchres_audit_nA_16000.txt" | sed 's/ fclk_ps=[0-9]*//' > "$X/nofclk.txt"
chk() { local name=$1 got=$2 want=$3; if [ "$got" = "$want" ]; then echo "PASS $name: $got"; else echo "FAIL $name: got $got, want $want"; rc=1; fi; }
# edge_task.sh latsum (OE_CORNER smax / meas)
sed -n '/^latsum() {/,/^}/p' "$T/research/tools/ouredge/edge_task.sh" > "$X/latsum.sh"
for c in "smax benchres_audit_nA_16000.txt" "meas benchres_benchclk_ident_s2base_12000.txt" "smax nofclk.txt"; do
  set -- $c; f=$F/$2; [ -f "$f" ] || f=$X/$2
  got=$(OCOR=$1 bash -c ". $X/latsum.sh; latsum $f" 2>&1 | tail -1)
  want=$(exp "$f"); chk "edge_task.sh latsum OE_CORNER=$1 $2" "$got" "$want"
done
# the three gls.sh lat blocks (GLS_CORNER max / meas)
for g in single_loop unroll_collatz twophase; do
  sed -n '/^lat=\$(python3/,/^)$/p' "$T/research/tools/$g/gls.sh" > "$X/lat_$g.sh"
  for c in "max benchres_audit_nA_16000.txt" "meas benchres_benchclk_ident_s2base_12000.txt" "max nofclk.txt"; do
    set -- $c; f=$F/$2; [ -f "$f" ] || f=$X/$2
    got=$(L=$f GLS_CORNER=$1 C=$1 bash -c ". $X/lat_$g.sh; echo \"\$lat\"" 2>&1 | tail -1 | sed -n "s/^lat_call_sum_ns=\(NA\|[0-9][0-9]*\).*/\1/p")
    want=$(exp "$f"); chk "$g/gls.sh lat GLS_CORNER=$1 $2" "${got:-EMPTY}" "$want"
  done
done
rm -rf "$X"; exit $rc
