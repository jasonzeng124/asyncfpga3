#!/bin/bash
# test_compare_sel.sh -- compare_sel.py on synthetic result lines: one LAND case and one mutant per decision clause; every
# mutant must give NO-LAND (or INCOMPLETE) with the clause named.  rc 0 = every case as expected.
set -u
H=$(cd "$(dirname "$0")" && pwd); T=${TMPDIR:-/tmp}/tcs.$$; rm -rf $T; mkdir -p $T
line() {  # dir kernel form seed kwin clean(1/0) equiv(1/0) sel(1/0) klut [verdict, default $VS or PASS]
  local d=$T/$1/$2_$3_$4; mkdir -p $d
  local st=PASS cl=CLEAN so="CLEAN(a0/1)" bits=EQUIVALENT vs=${10:-${VS:-PASS}}
  [ "$6" = 1 ] || { st=FAIL; cl=NOT-CLEAN; so="NOT-CLEAN(a3)"; }
  [ "$7" = 1 ] || { bits=MISMATCH; vs=FAIL; }
  echo "status=$st kernel=$2 seed=$4 form=$3 set=f row=1 clean=$cl why=- rj=CLEAN rj_rows=- so_slow=$so so_fast=$so rule=clean it=0 kwin_smax_ps=$5 kwin_smax_status=ok verdict_smax=$vs kwin_meas_ps=$5 kwin_meas_status=ok verdict_meas=$vs area=lut:9,k_lut:$9 rule_code=abc code_dirty=0 rj_code=abc flow_code=f flow_dirty=0 nextpnr=e5015ac1c00ecc25 v34=1 $( [ "$8" = 1 ] && echo selab=1 ) wall_s=1 || suite: x 1 status=PASS bits=$bits" > $d/result.txt
}
base() {  # case dir: 3 kernel-forms x 4 seeds; if_loop_3 arm 0.25x; others 1.00-1.02
  for s in 1 2 3 4; do
    line $1/c if_loop_3 x2 $s $((100000 + s)) 1 1 0 1000; line $1/a if_loop_3 x2 $s $((25000 + s)) 1 1 1 1030
    line $1/c collatz x2 $s $((20000 + s * 10)) 1 1 0 500; line $1/a collatz x2 $s $((20200 + s * 10)) 1 1 1 515
    line $1/c gcd x2 $s $((30000 + s)) 1 1 0 600; line $1/a gcd x2 $s $((30300 + s)) 1 1 1 612
  done
}
rc=0
expect() {  # name want(LAND|NO-LAND|INCOMPLETE) pattern
  local out; out=$(python3 $H/compare_sel.py --arm "$T/$1/a/*/result.txt" --control "$T/$1/c/*/result.txt" 2>&1 | tail -1)
  case "$out" in "DECISION: $2"*"$3"*) echo "ok   $1: $out";; *) echo "FAIL $1: $out (want $2 .. $3)"; rc=1;; esac
}
base land; expect land LAND ""
base neq; line neq/a gcd x2 3 30303 1 0 1 612; expect neq NO-LAND "not EQUIVALENT"
base slow; for s in 1 2 3 4; do line slow/a collatz x2 $s $((21000 + s * 10)) 1 1 1 515; line slow/a gcd x2 $s $((31500 + s)) 1 1 1 612; done; expect slow NO-LAND "geomean kwin ratio without if_loop_3"
base big; for s in 1 2 3 4; do line big/a gcd x2 $s $((40000 + s)) 1 1 1 612; done; expect big NO-LAND "> 1.10"
base if3; for s in 1 2 3 4; do line if3/a if_loop_3 x2 $s $((60000 + s)) 1 1 1 1030; done; expect if3 NO-LAND "if_loop_3"
base cln; for s in 1 2 3 4; do line cln/a gcd x2 $s $((30300 + s)) 0 1 1 612; done; expect cln NO-LAND "CLEAN fraction"
base miss; rm -rf $T/miss/a/gcd_x2_4; expect miss INCOMPLETE ""
base nosel; line nosel/a gcd x2 2 30302 1 1 0 612; expect nosel INCOMPLETE ""
# the farm writes verdict_smax=PASS_<n>/<n> (v34_build.sh): such lines must decide as plain PASS lines do (main 2026-12-24:
# the == "PASS" test read every farm route as neither CLEAN nor EQUIVALENT), and a partial PASS_6/7 must not pass
VS=PASS_7/7 base landn; VS=PASS_7/7 expect landn LAND ""
VS=PASS_7/7 base part; line part/a gcd x2 3 30303 1 1 1 612 PASS_6/7; expect part NO-LAND "not EQUIVALENT"
rm -rf $T; exit $rc
