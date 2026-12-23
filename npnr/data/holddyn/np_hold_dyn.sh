#!/bin/bash
#CLUSTER array=1-124 cores=2 mem=32G time=90
# np_hold_dyn (npnr; DRAFT, NOT FILED): the hold repair's A/B on Dynamatic's routes, research's ask (FOR-NPNR 12-23 06:45:
# "mark it READY ... with the A/B you would run (Dynamatic's ... hold FAILs at FAST_MIN on a21 are the population:
# research/data/static/dyn_cols_a21.tsv)"). The farm takes 1 to 240 tasks per request: np_hold_dyn_a = tasks 1-124 (this
# file), np_hold_dyn_b = tasks 125-247 (the same file with "#CLUSTER array=125-247"), as dynsta_a21a / dynsta_a21b.
#
# ONE ARM, fixed in advance: every route of research/data/static/dyn_routes.tsv (247; task N = row N) run by research's
# dynsta_a21 body (research/cluster/requests/dynsta_a21a.sh) unchanged but for two things: TC = $SHARED/npnr/tc/hold3
# (NP_WANT its sha) instead of $SHARED/research_tc/npnr_a21, and NEXTPNR_HOLD_FIX=1 (plus NEXTPNR_HOLD_REPORT, which only
# writes a file). THE CONTROL is dyn_cols_a21.tsv itself (dynsta_a21a / b: npnr_a21 e5015ac1c00ecc25): the same research
# tree ec1908c88c (the commit dynsta_a21a ran at; dynsta_a21b ran at 8c6f564d15, which differs from it only in
# cells/gls/gen.py -- the full GLS image of the sample rows, not the route, the STA or the hold check -- and in
# dynsta_task.sh's DYNSTA_ROUTES knob, whose default is the same file), the same 9 patches of
# research/data/static/patches/dynsta (set md5 b52ce8af1757, applied as the body applies them), the same staged exports
# ($SHARED/dyn38, manifests checked by dynsta_route.sh), the same env (BD_NPNR_REQUIRE=a21 XRAY_DB_ORDER=1
# DYNSTA_U_FRAC=0.03 DYNSTA_HOLD_U_PS=0, the same unsets, the GLS sample's DYNSTA_FULL_GLS=1 DYNSTA_GLS_CHECK=1 DYN38_J=2).
# With the fix unset, hold3 builds a21's route (desktop: mul_example s2 fasm e71f3953af2f and npsdf cae4c5558502 = a21's
# farm row, hold2 and hold3 alike), so every difference in the result is the repair's.
#
# hold3 = a21 + M1 + M1b + the hold repair (npnr/data/hold) + compat (npnr/data/hold2) + hold3 (npnr/data/holddyn):
# research's registered-DSP48E1 arcs (XRAY_DSP_REG) in the check, and a second, wider detour search for needs the first
# cannot reach (RAMB18E1 DIADI against prjxray's 667 ps hold). NEXTPNR_HOLD_FIX=1: after routing, every same-clock flop ->
# flop / RAM / registered DSP pair failing hold at the fast corner (hold_fast.py's numbers: FAST_MIN data, exact CRPR,
# U = 0) gets an INT-tile detour on its last routed arc; nothing else is re-routed.
#
# FILE ORDER: np_build_hold3 first (hold3's farm build does not exist yet), then this request with NPW filled in.
# GATES (status=FLOW-FAILED if one fails): $SHARED/npnr/tc/hold3's nextpnr sha256 = NPW (np_build_hold3's summary.txt);
# cells/verify/toolchain.sh with BD_NPNR_REQUIRE=a21 (a21's fingerprint is in hold3); the hold fingerprint and hold3's in
# the binary. Per task: nextpnr's log must carry the hold fingerprint line (the variable reached nextpnr through
# build38.sh), else status=NO-CHECK hfix=absent (collect_cols.py drops it).
# PER TASK, besides dynsta's files: hold_fix.txt (every hold_fix line of nextpnr's log), hold_np_fail.tsv (nextpnr's own
# endpoints < 0, before and after), and on result.txt's line, after dynsta's fields: hfix_before hfix_after
# hfix_detours hfix_nets hfix_mhz hfix_s (nextpnr's summary line; hfix_before=0: "nothing to repair"), hfix_failed_tries
# (detour attempts that found nothing), hfix_given_up (endpoints left with every arc of their path tried), hfix_pass2
# (detours the second search found).
#
# PREDICTION (before filing; desktop runs of this body on tc/hold3, npnr/data/holddyn/README.md). The population (a21's
# hold.txt per task): 175 FAIL routes, 143 failing only at flop D pins (the -33 ps family), 32 with RAMB18E1 DIADI pins
# (573 DIADI checks < 0, worst -294 ps); 69 PASS. Desktop, four routes: mul_example s2 FAIL -186 (13: DIADI 12, D 1) ->
# PASS 0.0 (13 detours, 12 found by the second search), digitdiv s1 FAIL -33 (7 D) -> PASS 0.0 (7 detours, 2 by the
# second search), countloop s1 x4 FAIL -33 (3 D) -> PASS +2.0 (3 detours), share_test_2 s1 PASS +2.0 -> the same route
# (nothing to repair; fasm = a21's); sta_so_slow unchanged on all four; status OK (gls38's gates: EQUIVALENT); GLS
# sample PASS at P, FAIL at P/2; nextpnr's check = hold_fast.py's on every endpoint, before and after (DSPs included).
# For the farm: status OK on the 244 routes a21 had OK; FAIL -> PASS on at least 165 of the 175 (the D-only routes all;
# the DIADI routes but a few whose need is above ~250 ps or whose INT column is crowded); PASS -> FAIL 0; the PASS
# routes' fasm_md5 = a21's (hfix_before=0); sta_so_slow unchanged on >= 95 % of the routes and within +2 % on all;
# the GLS sample rows PASS at P, FAIL at P/2, as on a21; the repair <= 30 s a route.
# SCORING, per route against dyn_cols_a21.tsv's row of the same (kernel, seed, form) (npnr/data/holddyn/score_hold_dyn.py):
#   1. hold FAIL -> PASS count (and PASS -> FAIL, which must be 0), over the 175 a21 FAILs and the 69 a21 PASSes;
#   2. hold_exact_ps before / after, hold_nfail_exact before / after;
#   3. setup: sta_so_slow after / before (and sta_so_crpr, sta_meas), the worst and the median ratio;
#   4. equivalence: status=OK = gls38's gates passed (fasm2net decoded netlist EQUIVALENT to the routed JSON); GLS
#      sample: gls_at_p PASS and gls_at_neg FAIL;
#   5. routes left failing, by the kind of capture pin (hold.txt's "exact checks < 0 by capture pin" line: D, DIADI, DSP
#      inputs, ...) and nextpnr's reason (hold_fix.txt's warnings: "no detour reaches", "no detourable arc", ...);
#   6. cost: hfix_detours / hfix_nets, the repair's seconds, nextpnr's own Fmax before / after (hfix_mhz).
#   READY means: 1 with 0 PASS -> FAIL and every a21 FAIL repaired or explained by 5, 3 within +2 % on every route,
#   4 everywhere.
# COLLECT: python3 research/tools/static/collect_cols.py results/np_hold_dyn_a results/np_hold_dyn_b > dyn_cols_hold3.tsv
# (dynsta_cols.sh's columns, as dyn_cols_a21.tsv; the nextpnr column tells the arms apart); then
# python3 npnr/data/holddyn/score_hold_dyn.py research/data/static/dyn_cols_a21.tsv results/np_hold_dyn_a results/np_hold_dyn_b
# TIME 90 / mem 32G: dynsta_a21's (the repair adds 1-30 s a route locally).
main() {
NAME=np_hold_dyn
set -uo pipefail
fail() { echo "status=FLOW-FAILED reason=$1" > "$OUT/result.txt"; cat "$OUT/result.txt"; exit 0; }
NT=$SHARED/npnr/tc/hold3
# hold3's farm build does not exist yet: np_build_hold3 (draft scratch/holddyn/np_build_hold3.sh) is filed first, and its
# summary.txt's "built:" sha goes here (a farm build differs from the desktop's tc/hold3 binary, as hold2's farm build
# ba5ba6f7a1e92277 differs from the desktop's 98f599d9970042e9). To run this A/B on hold2 instead (no DSP arcs in
# nextpnr's check, no second search): NT=$SHARED/npnr/tc/hold2, NPW=ba5ba6f7a1e92277, and drop the H3FP gate.
NPW=FILL_FROM_np_build_hold3   # the first 16 hex of $SHARED/npnr/tc/hold3's nextpnr sha256 (np_build_hold3 summary.txt)
HFP="hold_fix: same-clock flop hold repaired by an INT-tile detour"
H3FP="hold_fix: hold3: registered DSP48E1 arcs in the check, a wider second detour search"
[ -x "$NT/openxc7/bin/nextpnr-xilinx" ] || fail "no-nextpnr-at-\$SHARED/npnr/tc/hold3"
NP=$(sha256sum "$NT/openxc7/bin/nextpnr-xilinx" | cut -c1-16)
[ "$NP" = "$NPW" ] || fail "tc/hold3-is-$NP-not-$NPW"
grep -qaF -- "$HFP" "$NT/openxc7/bin/nextpnr-xilinx" || fail "hold-fingerprint-missing"
grep -qaF -- "$H3FP" "$NT/openxc7/bin/nextpnr-xilinx" || fail "hold3-fingerprint-missing"
# research's tree at a fixed commit: dynsta_a21a's
C=ec1908c88c1c2df03558b1b6bd88b9da8e225b5a
git cat-file -e "$C^{commit}" 2>/dev/null || timeout 600 git fetch -q --depth=1 origin "$C" > /dev/null 2>&1 || timeout 600 git fetch -q origin "$C" > /dev/null 2>&1
git cat-file -e "$C^{commit}" 2>/dev/null || fail "cannot-fetch-research-$C"
git -c advice.detachedHead=false checkout -q --detach "$C" || fail "checkout-of-$C"
R=$(pwd)
scrub() { for f in "$OUT"/*; do [ -f "$f" ] && sed -i "s|$OUT|\$OUT|g; s|$SHARED|\$SHARED|g; s|$RUNS|\$RUNS|g; s|$R/||g; s|$HOME|~|g" "$f"; done; }
trap scrub EXIT
# ---- from here on dynsta_a21a.sh's body, with TC / NP_WANT / the fix as above
export BD_NPNR_REQUIRE=a21   # toolchain.sh checks a21's fingerprint, here and in build38.sh's own call
TC=$NT BD_TOOLCHAIN_LOG=/dev/null cells/verify/toolchain.sh > "$OUT/toolchain.txt" 2>&1 || fail "toolchain.sh-FAILED(TC=tc/hold3,BD_NPNR_REQUIRE=a21)"
PS=research/data/static/patches/dynsta; : > "$OUT/patches.txt"
ls $PS/*.patch > /dev/null 2>&1 || fail "no-patches-in-$PS"
for p in $PS/*.patch; do
  if git apply -R --check "$p" 2> /dev/null; then echo "present $p" >> "$OUT/patches.txt"
  elif git apply --check "$p" 2> /dev/null && git apply "$p"; then echo "applied $p" >> "$OUT/patches.txt"
  else fail "patch-$(basename "$p")-neither-applies-nor-is-present"; fi
done
PMD5=$(export LC_ALL=C; cat $PS/*.patch | md5sum | cut -c1-12)   # C-locale glob order, as the farm's (b52ce8af1757)
grep -q '^DB_ORDER = ' cells/gls/fid/xray_delay.py && grep -q 'def dsp_loop_arcs' research/tools/suite/dyn_sta.py \
  && grep -q 'DYNSTA_GLS_CHECK' research/tools/static/dynsta_route.sh && [ -f research/tools/static/strip_dsp_checks.py ] \
  || fail "patched-tools-missing-after-apply"
IFS=$'\t' read -r _ K S F _ < <(grep -v '^#' research/data/static/dyn_routes.tsv | awk -F'\t' -v n="$TASK" '$1 == n')
[ -n "${K:-}" ] || fail "no-route-$TASK"
FIRST=$(grep -v '^#' research/data/static/dyn_routes.tsv | awk -F'\t' -v k="$K" '$2 == k && $4 == "x2" {print $1; exit}')
SMP=0; [ "$FIRST" = "$TASK" ] && SMP=1
export TC=$NT NP_WANT=$NPW XRAY_DB_ORDER=1 DYNSTA_U_FRAC=0.03 DYNSTA_HOLD_U_PS=0
unset NEXTPNR_ROUTER_CRITW NEXTPNR_ASYNC_PREDICT DYN38_ABC9 XRAY_DSP_REG NEXTPNR_HOLD_CHECK NEXTPNR_HOLD_SDF
export NEXTPNR_HOLD_FIX=1 NEXTPNR_HOLD_REPORT=$OUT/hold_np.tsv
[ "$SMP" = 1 ] && export DYNSTA_FULL_GLS=1 DYNSTA_GLS_CHECK=1 DYN38_J=2
research/tools/static/dynsta_task.sh "$TASK" "$OUT" > "$OUT/log.txt" 2>&1
rc=$?
# ---- the repair's own record, from nextpnr's log (dynsta_route.sh's cleanup keeps *.log)
grep -h 'hold_fix' "$OUT"/dyn38/*/route/pnr.log > "$OUT/hold_fix.txt" 2>/dev/null
for wf in before:hold_np.tsv after:hold_np.tsv.after.tsv; do
  w=${wf%%:*}; f=${wf#*:}
  [ -f "$OUT/$f" ] && awk -F'\t' -v w="$w" 'NR == 1 {if (w == "before") print "when\t" $0; next} $3 < 0 {print w "\t" $0}' "$OUT/$f" >> "$OUT/hold_np_fail.tsv"
  rm -f "$OUT/$f"
done
HF=""
if grep -qF -- "$HFP" "$OUT/hold_fix.txt" 2>/dev/null; then
  SUM=$(grep -oE 'hold_fix: [0-9]+ failing endpoints before, [0-9]+ after; [0-9]+ detours on [0-9]+ nets.*' "$OUT/hold_fix.txt" | tail -1)
  TRY=$(grep -c 'Warning: hold_fix: round' "$OUT/hold_fix.txt")    # detour attempts that found nothing
  NOA=$(grep -c 'no detourable arc left' "$OUT/hold_fix.txt")      # endpoints given up: every arc of the path tried
  if [ -n "$SUM" ]; then
    HF=$(echo "$SUM" | sed -E 's/hold_fix: ([0-9]+) failing endpoints before, ([0-9]+) after; ([0-9]+) detours on ([0-9]+) nets \[.*\]; nextpnr bench clock ([0-9.]+) -> ([0-9.]+) MHz; ([0-9.]+) s.*/hfix_before=\1 hfix_after=\2 hfix_detours=\3 hfix_nets=\4 hfix_mhz=\5->\6 hfix_s=\7/')
    HF="$HF hfix_failed_tries=$TRY hfix_given_up=$NOA hfix_pass2=$(grep -c 'pass 2 (box' "$OUT/hold_fix.txt")"
  elif grep -q 'hold_fix: nothing to repair' "$OUT/hold_fix.txt"; then
    HF="hfix_before=0 hfix_after=0 hfix_detours=0 hfix_nets=0 hfix_failed_tries=0 hfix_given_up=0 hfix_pass2=0"
  else HF="hfix=no-summary"; fi
elif [ -s "$OUT/result.txt" ] && grep -q '^status=OK' "$OUT/result.txt"; then
  sed -i '1s/^status=OK/status=NO-CHECK hfix=absent/' "$OUT/result.txt"   # the fix did not run: not this arm's route
fi
[ -s "$OUT/result.txt" ] && sed -i "1s/\$/ sample=$SMP patches=$PMD5 $HF/" "$OUT/result.txt"
cat "$OUT/result.txt" 2>/dev/null
exit $rc
}
main "$@"
