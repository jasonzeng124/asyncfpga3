#!/bin/bash
# negctl.sh OUTDIR -- T268 audit: my negative controls on gs_task.sh's compare step (via cmpstep.sh), on copies of three
# landed SAME tasks: gensuite_b/1 (quadrec s2 u8, level=full), gensuite_v/1 (ns_search s4 x2, level=full, an X run
# compared), gensuite_c/15 (branchloop s1 p8, rows-only reference, level=verdicts+ship).  Each control perturbs ONE thing
# in a copy (the generator's kept outputs, the packed reference, or the reference's source before mkref.py), then runs
# the compare step.  Writes OUTDIR/<control>.out and OUTDIR/summary.tsv (control, what was changed, expected, got).
set -uo pipefail
OD=$(mkdir -p "$1" && cd "$1" && pwd); H=$(cd "$(dirname "$0")" && pwd)
RS=/tmp/bot/w/research; CR=/tmp/bot/w/cluster/results
GS=$RS/research/data/speed/gen/suite/gs_task.sh; RF=$RS/research/data/speed/gen/suite/ref
W=/tmp/bot/t268/gen/negwork; rm -rf "$W"; mkdir -p "$W"
: > "$OD/summary.tsv"
cpt() { rm -rf "$W/$2"; mkdir -p "$W/$2"; cp -r "$CR/$1/g" "$W/$2/"; }   # copy a farm task's g/ (the generator's outputs)
run() {   # run NAME REF TASKDIR EXPECT WHAT [RCFILE]
  bash "$H/cmpstep.sh" "$GS" "$2" "$3" "$W/o_$1" "${6:-/dev/null}" > "$OD/$1.out" 2>&1
  local got; got=$(sed -n 's/^== STATUS \([A-Z-]*\) .*/\1/p' "$OD/$1.out")
  printf '%s\t%s\t%s\t%s\t%s\n' "$1" "$5" "$4" "$got" "$([ "$got" = "$4" ] && echo as-expected || echo UNEXPECTED)" >> "$OD/summary.tsv"
}
# ---- full level: gensuite_b/1, quadrec s2 u8 ----
R=$RF/quadrec_s2_u8.ref
cpt gensuite_b/1 b1; run b1_clean "$R" "$W/b1" SAME "unmodified copy"
cpt gensuite_b/1 b1_line; sed -i '4s/latmax=\([0-9]*\)/latmax=9\1/' "$W/b1_line/g/d1_m0/benchres.txt"
run b1_perline "$R" "$W/b1_line" DIFFERS "gen d1_m0: one BENCHRES field (batch 3 latmax) changed, verdict untouched"
cpt gensuite_b/1 b1_tail; sed -i '$s/RAMB18 lines: 0/RAMB18 lines: 1/' "$W/b1_tail/g/d5_m0/benchres.txt"
run b1_ramcount "$R" "$W/b1_tail" DIFFERS "gen d5_m0: RAMB18 line count 0 -> 1"
cpt gensuite_b/1 b1_v; sed -i 's/^PASS 10\/10 cycles 532/FAIL 9\/10 cycles 532/' "$W/b1_v/g/d1_m0/verdict.txt"
run b1_verdict "$R" "$W/b1_v" DIFFERS "gen d1_m0 verdict PASS 10/10 -> FAIL 9/10 (benchres untouched)"
cpt gensuite_b/1 b1_e; sed -i 's/^PASS 10\/10 cycles 520 VERDICT: EQUIVALENT $/FAIL 9\/10 cycles 520 VERDICT: EQUIVALENT /' "$W/b1_e/g/d3_m0/verdict.txt"
run b1_edgemove "$R" "$W/b1_e" DIFFERS "gen d3_m0 PASS -> FAIL (moves the first META-0 failure from d5 to d3; edge stays d2)"
cpt gensuite_b/1 b1_e2; sed -i 's/^FAIL 9\/10 cycles 520 .*/PASS 10\/10 cycles 520 VERDICT: EQUIVALENT /' "$W/b1_e2/g/d3_m2/verdict.txt"
run b1_edgemove2 "$R" "$W/b1_e2" DIFFERS "gen d3_m2 FAIL -> PASS (the edge would move d2 -> d3 if d3 passed META 2)"
sed 's/ edge=d2 / edge=d1 /' "$R" > "$W/ref_edge.ref"; cpt gensuite_b/1 b1_re
run b1_refedge "$W/ref_edge.ref" "$W/b1_re" DIFFERS "reference result line edge=d2 -> d1 only (every run untouched)"
# the reference side, made again by mkref.py from a perturbed copy of its source (research/data/unroll8/farm/edge_quadrec_s2)
rm -rf "$W/src_q2"; cp -r "$RS/research/data/unroll8/farm/edge_quadrec_s2" "$W/src_q2"
sed -i '2s/latmin=\([0-9]*\)/latmin=1\1/' "$W/src_q2/g/d2_m1/benchres.txt"
python3 -I "$RS/research/data/speed/gen/suite/mkref.py" "$W/src_q2" "$W/ref_src.ref" > "$W/mkref_src.log" 2>&1
cpt gensuite_b/1 b1_rs; run b1_refsrc "$W/ref_src.ref" "$W/b1_rs" DIFFERS "reference source d2_m1 benchres: one BENCHRES field changed, .ref rebuilt by mkref.py"
rm -rf "$W/src_q2c"; cp -r "$RS/research/data/unroll8/farm/edge_quadrec_s2" "$W/src_q2c"
python3 -I "$RS/research/data/speed/gen/suite/mkref.py" "$W/src_q2c" "$W/ref_srcc.ref" > "$W/mkref_srcc.log" 2>&1
cpt gensuite_b/1 b1_rsc; run b1_refsrc_clean "$W/ref_srcc.ref" "$W/b1_rsc" SAME "reference rebuilt by mkref.py from an unmodified source copy"
# a refusal (rc 4) on a run whose reference is a clean PASS: does the difference surface?
printf 'd1_m0 4\n' > "$W/rc_d1"; cpt gensuite_b/1 b1_rf
run b1_refused_pass "$R" "$W/b1_rf" DIFFERS "gen refuses d1_m0 (rc 4) where vvp says PASS 10/10 (a run the edge needs)" "$W/rc_d1"
printf 'd6_m0 4\n' > "$W/rc_d6"; cpt gensuite_b/1 b1_rf6
run b1_refused_unneeded "$R" "$W/b1_rf6" DIFFERS "gen refuses d6_m0 (rc 4; vvp FAIL 6/10; below the first failure, the edge does not read it)" "$W/rc_d6"
# a refusal after which the generator's partial BENCHRES lines differ from vvp's: compared?
cpt gensuite_b/1 b1_rfl; sed -i '1s/latmax=\([0-9]*\)/latmax=9\1/' "$W/b1_rfl/g/d6_m0/benchres.txt"
run b1_refused_lines "$R" "$W/b1_rfl" DIFFERS "gen refuses d6_m0 AND its BENCHRES line 1 differs" "$W/rc_d6"
# a generator crash (rc 139) with a verdict equal to vvp's
printf 'd1_m0 139\n' > "$W/rc_c"; cpt gensuite_b/1 b1_crash
run b1_crash_rc "$R" "$W/b1_crash" DIFFERS "gen d1_m0 exits 139 (crash) but its verdict / benchres files equal vvp's" "$W/rc_c"
# ---- full level with an X verdict: gensuite_v/1, ns_search s4 x2 (ke1_m0 = ValueError on X) ----
R=$RF/val_ns_search_s4_x2.ref
cpt gensuite_v/1 v1; run v1_clean "$R" "$W/v1" SAME "unmodified copy"
cpt gensuite_v/1 v1_x; sed -i '0,/odata=xxxx/s/odata=xxxx/odata=XXXX/' "$W/v1_x/g/ke1_m0/benchres.txt"
run v1_xcase "$R" "$W/v1_x" DIFFERS "gen ke1_m0 (an X run): odata xxxx printed as XXXX in one line (the CVC-style difference)"
cpt gensuite_v/1 v1_st; sed -i '0,/ DONE$/s/ DONE$/ @ANE/' "$W/v1_st/g/ke1_m0/benchres.txt"
run v1_status "$R" "$W/v1_st" DIFFERS "gen ke1_m0 (an X run): the first DONE status printed as vvp's x-merged @ANE (rc 0, not refused)"
cpt gensuite_v/1 v1_hd; sed -i '0,/ DONE$/s/ DONE$/ HANG/' "$W/v1_hd/g/ke1_m0/benchres.txt"
run v1_donehang "$R" "$W/v1_hd" DIFFERS "gen ke1_m0: one DONE printed HANG, verdict untouched"
# ---- rows-only reference (part c, GS_LADDER=1): gensuite_c/15, branchloop s1 p8 ----
R=$RF/branchloop_s1_p8.ref
cpt gensuite_c/15 c15; run c15_clean "$R" "$W/c15" SAME "unmodified copy"
cpt gensuite_c/15 c15_line; sed -i '4s/latmax=\([0-9]*\)/latmax=9\1/' "$W/c15_line/g/d1_m0/benchres.txt"
run c15_perline "$R" "$W/c15_line" DIFFERS "gen d1_m0: one BENCHRES field changed (rows-only reference)"
cpt gensuite_c/15 c15_all; for f in "$W"/c15_all/g/d*_m*/benchres.txt; do sed -i 's/odata=[0-9a-f]*/odata=deadbeef/' "$f"; done
run c15_alllines "$R" "$W/c15_all" DIFFERS "gen: every BENCHRES odata of every rung below ship set to deadbeef, verdicts untouched"
cpt gensuite_c/15 c15_v; sed -i 's/^FAIL 3\/14 cycles 43164/FAIL 4\/14 cycles 43164/' "$W/c15_v/g/d4_m0/verdict.txt"
run c15_verdict "$R" "$W/c15_v" DIFFERS "gen d4_m0 verdict FAIL 3/14 -> FAIL 4/14"
cat "$OD/summary.tsv"
