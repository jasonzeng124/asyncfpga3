#!/bin/bash
# negctl_v2.sh OUTDIR -- audit T268's negative controls (audit/t268/gen/scripts/negctl.sh), re-run against gs_task.sh v2
# through cmpstep_v2.sh (v2's own compare code, only the simulators stubbed), plus controls for v2's new statuses.
# Copies of three landed SAME farm tasks (origin/claude/cluster c17d703e09): gensuite_b/1 (quadrec s2 u8, file reference),
# gensuite_v/1 (ns_search s4 x2, file reference with an X run), gensuite_c/15 (branchloop s1 p8, rows-only reference ->
# GS_LADDER=1, the fresh vvp is the reference: here a stub printing the farm generator's own unmodified lines).
# Each control changes ONE thing.  OUTDIR/summary.tsv: control, what was changed, expected, got, as-expected?
set -uo pipefail
OD=$(mkdir -p "$1" && cd "$1" && pwd); H=$(cd "$(dirname "$0")" && pwd)
SU=${GS_SU:-$SHARED/helpers/gsx/wt/research/data/speed/gen/suite}; GS=$SU/gs_task.sh; RF=$SU/ref
CL=${GS_CL:-/tmp/bot/tmp/gsx/cl/results}; W=${NEG_W:-/tmp/bot/t270/sw/tmp/gsnegwork}; rm -rf "$W"; mkdir -p "$W/refs"
RS=$(cd "$SU/../../../../.." && pwd)
: > "$OD/summary.tsv"
cpt() { rm -rf "$W/$2" "$W/$2.pristine"; cp -r "$CL/$1" "$W/$2"; cp -r "$CL/$1" "$W/$2.pristine"; }   # a farm task's outputs
run() {   # run NAME REF TASKDIR EXPECT WHAT [RCFILE] [MODE]
  bash "$H/cmpstep_v2.sh" "$GS" "$2" "$3" "$W/o_$1" "${6:-/dev/null}" "${7:-file}" > "$OD/$1.out" 2>&1
  local got; got=$(sed -n 's/^== STATUS \([A-Z-]*\) .*/\1/p' "$OD/$1.out"); got=${got:-HARNESS-ERROR}
  printf '%s\t%s\t%s\t%s\t%s\n' "$1" "$5" "$4" "$got" "$([ "$got" = "$4" ] && echo as-expected || echo UNEXPECTED)" >> "$OD/summary.tsv"
}
( cd "$RS" && python3 -I "$SU/mkref.py" research/data/unroll8/farm/edge_quadrec_s2 "$W/refs/b1.ref" \
  && python3 -I "$SU/mkref.py" origin/claude/cluster:results/val_edge_c1/59 "$W/refs/v1.ref" ) > "$W/mkref.log" 2>&1
# ---- file reference, full level: gensuite_b/1, quadrec s2 u8 (v2 reference = mkref.py v2 of the same source) ----
R=$W/refs/b1.ref
cpt gensuite_b/1 b1; run b1_clean "$R" "$W/b1" SAME "unmodified copy"
cpt gensuite_b/1 b1_line; sed -i '4s/latmax=\([0-9]*\)/latmax=9\1/' "$W/b1_line/g/d1_m0/benchres.txt"
run b1_perline "$R" "$W/b1_line" DIFFERS "gen d1_m0: one BENCHRES field (batch 3 latmax) changed"
cpt gensuite_b/1 b1_tail; sed -i '$s/RAMB18 lines: 0/RAMB18 lines: 1/' "$W/b1_tail/g/d5_m0/benchres.txt"
run b1_ramcount "$R" "$W/b1_tail" DIFFERS "gen d5_m0: one RAMB18 line more"
cpt gensuite_b/1 b1_v
VERDICT_OVERRIDE_d1_m0='FAIL 9/10 cycles 532 VERDICT: EQUIVALENT ' run b1_verdict "$R" "$W/b1_v" DIFFERS "gen d1_m0 verdict PASS 10/10 -> FAIL 9/10 after v2 computed it, lines untouched"
cpt gensuite_b/1 b1_e; sed -i '2s/odata=\([0-9a-f]*\)/odata=deadbeef/' "$W/b1_e/g/d3_m0/benchres.txt"
run b1_edgemove "$R" "$W/b1_e" DIFFERS "gen d3_m0: one odata wrong (PASS -> FAIL: the first META-0 failure moves d5 -> d3)"
cpt gensuite_b/1 b1_e2
VERDICT_OVERRIDE_d3_m2='PASS 10/10 cycles 520 VERDICT: EQUIVALENT ' run b1_edgemove2 "$R" "$W/b1_e2" DIFFERS "gen d3_m2 verdict FAIL -> PASS (the edge would move d2 -> d3)"
sed 's/ edge=d2 / edge=d1 /' "$R" > "$W/refs/b1_edge.ref"; cpt gensuite_b/1 b1_re
run b1_refedge "$W/refs/b1_edge.ref" "$W/b1_re" DIFFERS "reference result line edge=d2 -> d1 only"
rm -rf "$W/src_q2"; cp -r "$RS/research/data/unroll8/farm/edge_quadrec_s2" "$W/src_q2"
sed -i '2s/latmin=\([0-9]*\)/latmin=1\1/' "$W/src_q2/g/d2_m1/benchres.txt"
python3 -I "$SU/mkref.py" "$W/src_q2" "$W/refs/b1_src.ref" >> "$W/mkref.log" 2>&1; cpt gensuite_b/1 b1_rs
run b1_refsrc "$W/refs/b1_src.ref" "$W/b1_rs" DIFFERS "reference source d2_m1: one BENCHRES field changed, .ref remade by mkref.py v2"
rm -rf "$W/src_q2c"; cp -r "$RS/research/data/unroll8/farm/edge_quadrec_s2" "$W/src_q2c"
python3 -I "$SU/mkref.py" "$W/src_q2c" "$W/refs/b1_srcc.ref" >> "$W/mkref.log" 2>&1; cpt gensuite_b/1 b1_rsc
run b1_refsrc_clean "$W/refs/b1_srcc.ref" "$W/b1_rsc" SAME "reference remade by mkref.py v2 from an unmodified source copy"
# refusals (rc 4 + the named line): never SAME; the lines before the refusal compared
printf 'd1_m0 4 3\n' > "$W/rc_d1"; cpt gensuite_b/1 b1_rf
run b1_refused_pass "$R" "$W/b1_rf" NO-CHECK "gen refuses d1_m0 (named, rc 4) after 3 lines equal to vvp's; vvp PASS 10/10" "$W/rc_d1"
printf 'd6_m0 4 2\n' > "$W/rc_d6"; cpt gensuite_b/1 b1_rf6
run b1_refused_unneeded "$R" "$W/b1_rf6" NO-CHECK "gen refuses d6_m0 (named) after 2 equal lines; the edge does not read d6" "$W/rc_d6"
cpt gensuite_b/1 b1_rfl; sed -i '1s/latmax=\([0-9]*\)/latmax=9\1/' "$W/b1_rfl/g/d6_m0/benchres.txt"
run b1_refused_lines "$R" "$W/b1_rfl" DIFFERS "gen refuses d6_m0 (named) AND its BENCHRES line 1 (before the refusal) differs" "$W/rc_d6"
printf 'd1_m0 139\n' > "$W/rc_c"; cpt gensuite_b/1 b1_crash
run b1_crash_rc "$R" "$W/b1_crash" FAILED "gen d1_m0 exits 139 (crash) after 1 line" "$W/rc_c"
printf 'd1_m0 4u 1\n' > "$W/rc_u"; cpt gensuite_b/1 b1_rcu
run b1_rc4_unnamed "$R" "$W/b1_rcu" FAILED "gen d1_m0 exits 4 WITHOUT a named refusal line ('bad event 7')" "$W/rc_u"
cpt gensuite_b/1 b1_nf
STUB_G_ONLY=d4_m0 STUB_G_EDIT='/\$finish called/d' run b1_rc0_nofinish "$R" "$W/b1_nf" FAILED "gen d4_m0 exits 0 but its log has no '\$finish called' line"
cpt gensuite_b/1 b1_tr
STUB_G_ONLY=d4_m0 STUB_G_EDIT='/^BENCHRES batch=9 /d' run b1_rc0_short "$R" "$W/b1_tr" FAILED "gen d4_m0 exits 0, '\$finish' present, one BENCHRES line fewer than its BENCHSUMMARY"
# cut-short references (iv): refused by name, never compared
rm -rf "$W/src_cut"; cp -r "$RS/research/data/unroll8/farm/edge_quadrec_s2" "$W/src_cut"
sed -i '/^BENCHRES batch=9 /d' "$W/src_cut/g/d5_m0/benchres.txt"
python3 -I "$SU/mkref.py" "$W/src_cut" "$W/refs/b1_cut.ref" >> "$W/mkref.log" 2>&1; cpt gensuite_b/1 b1_rcut
run b1_refcut "$W/refs/b1_cut.ref" "$W/b1_rcut" REF-CUT-SHORT "reference source d5_m0: last BENCHRES line removed (a killed run: 9 lines for 10 calls), .ref remade"
rm -rf "$W/src_emp"; cp -r "$RS/research/data/unroll8/farm/edge_quadrec_s2" "$W/src_emp"
: > "$W/src_emp/g/d6_m0/verdict.txt"
python3 -I "$SU/mkref.py" "$W/src_emp" "$W/refs/b1_emp.ref" >> "$W/mkref.log" 2>&1; cpt gensuite_b/1 b1_remp
run b1_refempty "$W/refs/b1_emp.ref" "$W/b1_remp" REF-CUT-SHORT "reference source d6_m0: empty verdict (a killed judge), .ref remade"
# ---- file reference with an X run: gensuite_v/1, ns_search s4 x2 ----
R=$W/refs/v1.ref
cpt gensuite_v/1 v1; run v1_clean "$R" "$W/v1" SAME "unmodified copy"
cpt gensuite_v/1 v1_x; sed -i '0,/odata=xxxx/s/odata=xxxx/odata=XXXX/' "$W/v1_x/g/ke1_m0/benchres.txt"
run v1_xcase "$R" "$W/v1_x" DIFFERS "gen ke1_m0 (an X run): odata xxxx printed XXXX in one line"
cpt gensuite_v/1 v1_st; sed -i '0,/ DONE$/s/ DONE$/ @ANE/' "$W/v1_st/g/ke1_m0/benchres.txt"
run v1_status "$R" "$W/v1_st" DIFFERS "gen ke1_m0: the first DONE printed as the x-merged @ANE"
cpt gensuite_v/1 v1_hd; sed -i '0,/ DONE$/s/ DONE$/ HANG/' "$W/v1_hd/g/ke1_m0/benchres.txt"
run v1_donehang "$R" "$W/v1_hd" DIFFERS "gen ke1_m0: one DONE printed HANG"
# ---- part c at FULL level (GS_LADDER=1, the fresh vvp is the reference): gensuite_c/15, branchloop s1 p8 ----
R=$RF/branchloop_s1_p8.ref
cpt gensuite_c/15 c15; run c15_clean "$R" "$W/c15" SAME "unmodified copy (fresh-vvp stub = the farm generator's lines)" /dev/null fresh
cpt gensuite_c/15 c15_line; sed -i '4s/latmax=\([0-9]*\)/latmax=9\1/' "$W/c15_line/g/d1_m0/benchres.txt"
run c15_perline "$R" "$W/c15_line" DIFFERS "gen d1_m0: one BENCHRES field changed (v1: SAME)" /dev/null fresh
cpt gensuite_c/15 c15_all; for f in "$W"/c15_all/g/d*_m*/benchres.txt; do sed -i 's/odata=[0-9a-f]*/odata=deadbeef/' "$f"; done
run c15_alllines "$R" "$W/c15_all" DIFFERS "gen: every odata of every rung below ship = deadbeef (v1: SAME)" /dev/null fresh
cpt gensuite_c/15 c15_v
VERDICT_OVERRIDE_d4_m0='FAIL 4/14 cycles 43164 VERDICT: EQUIVALENT ' run c15_verdict "$R" "$W/c15_v" DIFFERS "gen d4_m0 verdict FAIL 3/14 -> 4/14, lines untouched" /dev/null fresh
cpt gensuite_c/15 c15_tl
STUB_G_ONLY=d2_m0 STUB_G_EDIT='s/\$finish called at 0 /$finish called at 1 /' run c15_logline "$R" "$W/c15_tl" DIFFERS "gen d2_m0: a non-BENCHRES line ('\$finish called at') differs (whole-log compare)" /dev/null fresh
cpt gensuite_c/15 c15_vl
STUB_V_ONLY=d1_m0 STUB_V_EDIT='3s/latmin=\([0-9]*\)/latmin=1\1/' run c15_vvpline "$R" "$W/c15_vl" DIFFERS "fresh vvp (the reference) d1_m0: one BENCHRES field changed" /dev/null fresh
cpt gensuite_c/15 c15_vc
STUB_V_ONLY=d3_m0 STUB_V_EDIT='/\$finish called/d' run c15_vvpcut "$R" "$W/c15_vc" REF-CUT-SHORT "fresh vvp d3_m0: no '\$finish called' line (a killed vvp)" /dev/null fresh
cpt gensuite_c/15 c15_vc2
STUB_V_ONLY=d4_m0 STUB_V_EDIT='/^BENCHRES batch=13 /d' run c15_vvpcut2 "$R" "$W/c15_vc2" REF-CUT-SHORT "fresh vvp d4_m0: 13 BENCHRES lines where its BENCHSUMMARY says 14" /dev/null fresh
cpt gensuite_c/15 c15_sc
STUB_V_ONLY=d4_m0 STUB_V_EDIT='5s/odata=\([0-9a-f]*\)/odata=0badbad0/' STUB_G_ONLY=d4_m0 STUB_G_EDIT='5s/odata=\([0-9a-f]*\)/odata=0badbad0/' \
  run c15_storedcut "$R" "$W/c15_sc" SAME "fresh vvp AND gen d4_m0 both differ from the STORED row (a cut-short stored row): gen = vvp -> SAME, stored=differs:1 recorded" /dev/null fresh
printf 'd4_m0 4 2\n' > "$W/rc_c4"; cpt gensuite_c/15 c15_rf
run c15_refused "$R" "$W/c15_rf" NO-CHECK "gen refuses d4_m0 (named) after 2 lines equal to vvp's" "$W/rc_c4" fresh
cpt gensuite_c/15 c15_rfl; sed -i '1s/latmax=\([0-9]*\)/latmax=9\1/' "$W/c15_rfl/g/d4_m0/benchres.txt"
run c15_refused_lines "$R" "$W/c15_rfl" DIFFERS "gen refuses d4_m0 (named) AND its line 1 differs from vvp's" "$W/rc_c4" fresh
printf 'd2_m0 139\n' > "$W/rc_c2"; cpt gensuite_c/15 c15_cr
run c15_crash "$R" "$W/c15_cr" FAILED "gen d2_m0 exits 139" "$W/rc_c2" fresh
# ---- gen_x7's cut_short.tsv (mkref.py writes 'STOPPED (cut-short ...') and v2's TOOL-FAILED (coordinator 13:5x) ----
mkdir -p "$W/mkcs"; cp "$SU/mkref.py" "$W/mkcs/mkref.py"; rm -rf "$W/src_cs"; cp -r "$RS/research/data/unroll8/farm/edge_quadrec_s2" "$W/src_cs"
printf 'src_cs\td6_m0\tFAIL 6/10 (kept row)\tnegative control: a hand-stopped vvp\t-\n' > "$W/mkcs/cut_short.tsv"
python3 -I "$W/mkcs/mkref.py" "$W/src_cs" "$W/refs/b1_cs.ref" >> "$W/mkref.log" 2>&1; grep -h '^verdict d6_m0\|^complete d6_m0' "$W/refs/b1_cs.ref" >> "$W/mkref.log"
cpt gensuite_b/1 b1_cs
run b1_cutstop "$W/refs/b1_cs.ref" "$W/b1_cs" REF-CUT-SHORT "file reference: d6_m0 named in a cut_short.tsv (mkref.py of HEAD writes it STOPPED (cut-short ...)): refused by name, not skipped"
sed 's/^verdict d4_m0 .*/verdict d4_m0 STOPPED (cut-short vvp run, suite\/cut_short.tsv; its kept row: FAIL 1\/14 cycles 1 VERDICT: EQUIVALENT )/' \
  "$RF/branchloop_s1_p8.ref" > "$W/refs/c15_cs.ref"; cpt gensuite_c/15 c15_cs
run c15_cutstop "$W/refs/c15_cs.ref" "$W/c15_cs" SAME "fresh mode: stored d4_m0 = STOPPED (cut-short): run against the fresh vvp anyway (gen = vvp -> SAME), the stored row recorded as known-cut-short" /dev/null fresh
cpt gensuite_c/15 c15_vf
STUB_V_DROP=d2_m0 run c15_vvpfail "$R" "$W/c15_vf" TOOL-FAILED "fresh vvp d2_m0 fails without a log (not cut): a harness failure, never SAME / DIFFERS" /dev/null fresh
cpt gensuite_c/15 c15_vfd; sed -i '4s/latmax=\([0-9]*\)/latmax=9\1/' "$W/c15_vfd/g/d1_m0/benchres.txt"
STUB_V_DROP=d2_m0 run c15_vvpfail_diff "$R" "$W/c15_vfd" DIFFERS "fresh vvp d2_m0 fails AND gen d1_m0 has one BENCHRES field changed: the difference still wins" /dev/null fresh
cat "$OD/summary.tsv"
