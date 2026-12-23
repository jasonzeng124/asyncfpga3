#!/bin/bash
# negctl_dg.sh OUTDIR -- negative controls for the Dynamatic body dg_task.sh, v1 (HEAD e6eaf83335) and v2 (gsx), through
# cmpstep_dg.sh (each version's own compare code, only the simulators stubbed) on copies of two landed local SAME runs
# of the gen_dyn helper: helpers/gen_dyn/local/fib_s1 (fibcall s1 x2, part v 50; 39 rows, no memories) and tm12_s2
# (test_memory_12 s2 x2, part v 71; 6 memory dumps per run).  Each control changes ONE thing.
# OUTDIR/summary.tsv: control, what, expected v1, got v1, expected v2, got v2.
set -uo pipefail
OD=$(mkdir -p "$1" && cd "$1" && pwd); H=$(cd "$(dirname "$0")" && pwd); T=$H/cmpstep_dg.sh
DD=${DG_DIR:-$SHARED/helpers/gsx/wt/research/data/speed/gen/suite/dyn}; V2=$DD/dg_task.sh; V1=$DD/.dg_task_v1_test.sh
git -C "$DD" show e6eaf83335:research/data/speed/gen/suite/dyn/dg_task.sh > "$V1"
LD=$SHARED/helpers/gen_dyn/local; W=${NEG_W:-/tmp/bot/t270/sw/tmp/dgwork}; rm -rf "$W"; mkdir -p "$W"
: > "$OD/summary.tsv"
run() {   # run NAME LANDED EXP_V1 EXP_V2 WHAT  (CTL_* in the environment)
  local g1 g2
  bash "$T" "$V1" "$LD/$2" "$W/$1_v1" > "$OD/$1.v1.out" 2>&1; bash "$T" "$V2" "$LD/$2" "$W/$1_v2" > "$OD/$1.v2.out" 2>&1
  g1=$(sed -n 's/^== FIN status=\([A-Z-]*\).*/\1/p' "$OD/$1.v1.out"); g2=$(sed -n 's/^== FIN status=\([A-Z-]*\).*/\1/p' "$OD/$1.v2.out")
  printf '%s\t%s\t%s\t%s\t%s\t%s\t%s\n' "$1" "$5" "$3" "${g1:-HARNESS-ERROR}" "$4" "${g2:-HARNESS-ERROR}" \
    "$([ "${g2:-}" = "$4" ] && [ "${g1:-}" = "$3" ] && echo as-expected || echo UNEXPECTED)" >> "$OD/summary.tsv"
}
run clean fib_s1 SAME SAME "unmodified copy"
CTL_SROW="p10500_m0 7 1" run srow fib_s1 DIFFERS DIFFERS "generator's sweep row p10500_m0 (not a vvp period): wrong_cycles 0 -> 1"
CTL_G=p6855_m0 CTL_G_SED='s/ t=8054418$/ t=8054419/' run log_per fib_s1 DIFFERS DIFFERS "generator's log at FIRST_FAIL p6855_m0: one DYNRES t= field +1 ps (judge unchanged)"
CTL_G=p6880_m0 CTL_G_SED='0,/result=0000000000000005/s//result=0000000000000006/' run judge_per fib_s1 DIFFERS DIFFERS "generator's log at EDGE p6880_m0: one result -> the judge changes"
CTL_V=p6880_m0 CTL_V_SED='0,/^DYNRES call=3 /s/ t=\([0-9]*\)$/ t=1\1/' run vvpline fib_s1 DIFFERS DIFFERS "the fresh vvp's log at p6880_m0: one DYNRES t= field changed"
CTL_MEM=p4470_m0 run mem_per tm12_s2 DIFFERS DIFFERS "generator's memory dump at p4470_m0: one character of one file"
CTL_GRC="p6855_m0 139" run gen_crash fib_s1 SAME FAILED "generator exits 139 at p6855_m0 after printing its whole log (files equal vvp's)"
CTL_GRC="p6855_m0 0 10" run gen_rc0_short fib_s1 DIFFERS FAILED "generator exits 0 at p6855_m0 with its log cut after 10 lines (no \$finish)"
CTL_GRC="p6855_m0 4u 6" run gen_rc4_unnamed fib_s1 DIFFERS FAILED "generator exits 4 at p6855_m0 without a named refusal ('bad event 7'), 6 lines"
CTL_GRC="p6855_m0 4 6" run gen_refused fib_s1 DIFFERS NO-CHECK "generator refuses p6855_m0 (rc 4, named) after 6 lines equal to vvp's"
CTL_GRC="p6855_m0 4 6" CTL_G=p6855_m0 CTL_G_SED='4s/ t=\([0-9]*\)$/ t=1\1/' run gen_refused_lines fib_s1 DIFFERS DIFFERS "generator refuses p6855_m0 (named) AND line 4, before the refusal, differs"
CTL_VDROP=p6880_m0 run vvp_fail fib_s1 DIFFERS TOOL-FAILED "the fresh vvp at p6880_m0 fails (rc 1, no log): a harness failure"
CTL_ERC=1 run edge_rc fib_s1 SAME FAILED "edge38.sh (generator) exits 1 although its edge.txt is complete and equal"
CTL_SEARCH="p6930_m1 refused 3" run search_refused fib_s1 NO-CHECK NO-CHECK "generator's search stops at p6930_m1 (named refusal, 3 lines): 28 rows before it"
CTL_SEARCH="p6930_m1 refused 3" CTL_SROW="p8050_m0 7 1" run search_refused_rowdiff fib_s1 NO-CHECK DIFFERS "as search_refused AND an earlier row (p8050_m0) differs: wrong_cycles 0 -> 1"
CTL_SEARCH="p6930_m1 failed 3" run search_failed fib_s1 NO-CHECK FAILED "generator's search stops at p6930_m1 on GENSIM-FAILED (rc 139)"
# the coverage limit (both versions): a per-call line at a period with no fresh vvp is compared only through judge38's
# columns 3-12; a t= field does not reach them, so the row and the route stay SAME
cp "$LD/fib_s1/edge/sweep/p10500_m0.log" "$W/p.log"; sed -i 's/ t=2166250$/ t=2166251/' "$W/p.log"
python3 "$DD/../../../../../tools/dyn38/judge38.py" "$LD/fib_s1/edge/sweep/p10500_m0.log" "$LD/fib_s1/b" "$LD/fib_s1/b/est.txt" > "$W/j0" 2>&1
python3 "$DD/../../../../../tools/dyn38/judge38.py" "$W/p.log" "$LD/fib_s1/b" "$LD/fib_s1/b/est.txt" > "$W/j1" 2>&1
printf 'limit_nonvvp\tgenerator log p10500_m0 (no fresh vvp there): one DYNRES t= field +1 ps; judge38 first line %s; the rows compare sees only that line\tSAME\t-\tSAME\t-\tdocumented-limit\n' \
  "$(cmp -s <(head -1 "$W/j0") <(head -1 "$W/j1") && echo UNCHANGED || echo CHANGED)" >> "$OD/summary.tsv"
rm -f "$V1"
cat "$OD/summary.tsv"
