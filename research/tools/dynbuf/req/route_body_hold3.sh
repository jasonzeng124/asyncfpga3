NAME=@NAME@
RT=@ROUTES@; export DYNSTA_ROUTES=$PWD/$RT
set -uo pipefail
export LC_ALL=C   # the patch loop's glob order and PMD5 depend on collation (en_US sorts dyn_sta_check.patch before
                  # dyn_sta.patch); the farm runs C, so every start-test must too (helper dynfair's finding, 12-23)
# HOLD3 BODY (helper dynpack, 2026-12-24): research/tools/dynbuf/req/route_body.sh with ONLY these changes, as npnr's
# np_hold_dyn_a.sh made them to dynsta_a21's body: TC = $SHARED/npnr/tc/hold3 (= a21 + the post-route hold repair; its
# sha and both hold fingerprints checked, else status=FLOW-FAILED), NP_WANT its sha, NEXTPNR_HOLD_FIX=1 (+ the
# report-only NEXTPNR_HOLD_REPORT), and np_hold_dyn_a's record of the repair: hold_fix.txt, hold_np_fail.tsv and the
# hfix_* fields on result.txt's line (a route whose nextpnr log lacks the fingerprint line reads status=NO-CHECK
# hfix=absent: the fix did not run, not this wave's route).
NT=$SHARED/npnr/tc/hold3
NPW=079adeacdd19dff4   # tc/hold3's farm build (npnr np_build_hold3, 12-23 10:28Z; np_hold_dyn_a's NPW)
HFP="hold_fix: same-clock flop hold repaired by an INT-tile detour"
H3FP="hold_fix: hold3: registered DSP48E1 arcs in the check, a wider second detour search"
fail() { echo "status=FLOW-FAILED reason=$1" > "$OUT/result.txt"; cat "$OUT/result.txt"; exit 0; }
[ -x "$NT/openxc7/bin/nextpnr-xilinx" ] || fail "no-nextpnr-at-\$SHARED/npnr/tc/hold3"
NP=$(sha256sum "$NT/openxc7/bin/nextpnr-xilinx" | cut -c1-16)
[ "$NP" = "$NPW" ] || fail "tc/hold3-is-$NP-not-$NPW"
grep -qaF -- "$HFP" "$NT/openxc7/bin/nextpnr-xilinx" || fail "hold-fingerprint-missing"
grep -qaF -- "$H3FP" "$NT/openxc7/bin/nextpnr-xilinx" || fail "hold3-fingerprint-missing"
export BD_NPNR_REQUIRE=a21   # toolchain.sh checks a21's fingerprint (in hold3), here and in build38.sh's own call
TC=$NT BD_TOOLCHAIN_LOG=/dev/null cells/verify/toolchain.sh > "$OUT/toolchain.txt" 2>&1 || fail "toolchain.sh-FAILED(TC=tc/hold3,BD_NPNR_REQUIRE=a21)"
PS=research/data/static/patches/dynsta; : > "$OUT/patches.txt"
ls $PS/*.patch > /dev/null 2>&1 || fail "no-patches-in-$PS"
for p in $PS/*.patch; do
  if git apply -R --check "$p" 2> /dev/null; then echo "present $p" >> "$OUT/patches.txt"
  elif git apply --check "$p" 2> /dev/null && git apply "$p"; then echo "applied $p" >> "$OUT/patches.txt"
  else fail "patch-$(basename "$p")-neither-applies-nor-is-present"; fi
done
# v34.1b guards (helper dynwave's four lines, byte-identical to its drafts research/data/dynbuf/dynwave/drafts/dynrj341b_*):
# a Dynamatic route judged without the fasm2net const-LUT fix, dyn_sta --clock band, the CARRY4 DI arcs or port-B
# READ_FIRST is refused (status=FLOW-FAILED reason=<guard>); test_body_guards.sh
grep -q "driven on the board by a LUT whose function is that" cells/gls/fid/fasm2net.py || fail "fasm2net-constlut-fix-not-in-checkout"
grep -q -- "--clock band" research/tools/static/dynsta_cols.sh || fail "dynsta-clock-band-not-in-patch-set"
grep -q "def carry_di_lines" cells/gls/fid/xray_delay.py || fail "carry4-di-arcs-not-in-checkout"
grep -qF '.WRITE_MODE_B(\"READ_FIRST\")' research/tools/dyn38/wrap38.py || fail "portb-read-first-not-in-checkout"
PMD5=$(cat $PS/*.patch | md5sum | cut -c1-12)
grep -q '^DB_ORDER = ' cells/gls/fid/xray_delay.py && grep -q 'def dsp_loop_arcs' research/tools/suite/dyn_sta.py \
  && grep -q 'DYNSTA_GLS_CHECK' research/tools/static/dynsta_route.sh && [ -f research/tools/static/strip_dsp_checks.py ] \
  || fail "patched-tools-missing-after-apply"
IFS=$'\t' read -r _ K S F FR MF _ _ _ TB < <(grep -v '^#' "$RT" | awk -F'\t' -v n="$TASK" '$1 == n')
[ -n "${K:-}" ] || fail "no-route-$TASK"
# the row's front ($SHARED/dyn38/FRONT/K: a staged MILP placement front_milp/<front>__<arm>, or the on-merges front the
# static table routes): its lines of the one committed manifest (@FMS@, paths
# relative to $SHARED/dyn38), re-rooted at the front dir and written where the routes row names it; dynsta_route.sh
# checks every staged file against them (status=NO-CHECK if one differs)
mkdir -p "$(dirname "$MF")"
grep -F "  ./$FR/$K/" @FMS@ | sed "s|  \./$FR/|  ./|" > "$MF"
[ -s "$MF" ] || fail "no-manifest-lines-for-$FR/$K"
SMP=0; case ",$TB," in *,gls,*) SMP=1;; esac
export TC=$NT NP_WANT=$NPW XRAY_DB_ORDER=1 DYNSTA_U_FRAC=0.03 DYNSTA_HOLD_U_PS=0
unset NEXTPNR_ROUTER_CRITW NEXTPNR_ASYNC_PREDICT DYN38_ABC9 XRAY_DSP_REG NEXTPNR_HOLD_CHECK NEXTPNR_HOLD_SDF
export NEXTPNR_HOLD_FIX=1 NEXTPNR_HOLD_REPORT=$OUT/hold_np.tsv
[ "$SMP" = 1 ] && export DYNSTA_FULL_GLS=1 DYNSTA_GLS_CHECK=1 DYN38_J=2
research/tools/static/dynsta_task.sh "$TASK" "$OUT" > "$OUT/log.txt" 2>&1
rc=$?
# the repair's own record, from nextpnr's log (dynsta_route.sh's clean-up keeps *.log): np_hold_dyn_a.sh's lines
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
  sed -i '1s/^status=OK/status=NO-CHECK hfix=absent/' "$OUT/result.txt"   # the fix did not run: not this wave's route
fi
[ -s "$OUT/result.txt" ] && sed -i "1s/\$/ sample=$SMP patches=$PMD5 rows=$TB${HF:+ $HF}/" "$OUT/result.txt"
cat "$OUT/result.txt" 2>/dev/null
exit $rc
