#!/bin/bash
#CLUSTER array=1-8 cores=2 mem=16G time=90
# FILED by research 2026-12-23T02:52:11Z as dynsta_v32 from claude/research 63b6bca298.
# dynsta_v32 (research 2026-12-23, NOT FILED): Dynamatic on v32's CHANGED input -- countnegative and xbingcd, whose LLVM IR
# ifconv rewrites (research/data/v32/README.md section 4: "a frontend change that Dynamatic could take as well is compared
# with Dynamatic built from the SAME rewritten input"; research/data/v32/dyn_tasks.txt) -- seeds 1-4, form x2, staged at
# $SHARED/dyn38/front_v32 (manifest research/data/v32/dyn/front_v32_manifest.sha256, sha256 -c OK 2026-12-23).
# Rows: research/data/static/dyn_routes_v32.tsv (task N = row N; DYNSTA_ROUTES). It REPLACES the v32dr draft
# (research/data/v32/requests_NOT_FILED/v32dr.sh): v32dr routed with the image nextpnr 6e5d224472232d5d and timed with
# 8acc13adfc's / HEAD's unpatched dyn_sta.py, against PROGRAM.md 675f4b3f95 section 4.2 ("Same nextpnr binary for both
# sides: npnr_a21") and the fixed STA. This is dynsta_a21's body unchanged (same toolchain check, the same 9 patches of
# research/data/static/patches/dynsta, the same env, the same ONE arm), on the 8 rows of the v32 routes file.
# ST9 GLS SAMPLE (fixed in advance, dynsta_a21's rule): the first x2 row of each kernel: rows 1 (countnegative s1) and
# 5 (xbingcd s1): DYNSTA_FULL_GLS=1 DYNSTA_GLS_CHECK=1, GLS at P = sta_meas rounded up to 10 ps (must PASS) and at P/2
# (negative control, must FAIL).
# PREDICTION (before filing): status OK on all 8; gls_at_p PASS and gls_at_neg FAIL on rows 1 and 5; hold the same
# verdict per kernel as its front_val rows in dynsta_a21 (36-39, 238-241: ifconv changes no memory and no multiplier);
# sta_meas within +-10 % of those rows (ifconv turns a diamond into a select: a control path shortens or stays).
# TIME 90 / mem 16G: dynsta_a21's 90 min (x2 local walls 104-350 s); x2 only, so 16G.
# LOCAL CHECK (research, start_test.sh at 8c6f564d15, TASK=5 = xbingcd s1, the GLS sample row; own worktree, TMPDIR on /tmp, 2026-12-23 02:42-02:51Z): rc 0 in 573 s; patches.txt applied x 9 (set b52ce8af1757); VAL wide_args.patch applied; result: status=OK sta_meas 16095.0 sta_rule 17637.1 sta_smax 29074.0 sta_so_crpr_u 30107.2; hold FAIL (exact -21 ps, 2 checks; same-tree +3); gls_at_p PASS at 16100, gls_at_neg FAIL at 8050 (the negative control fails); fasm a0bc9e74a907. NOTE, after the prediction: sta_meas 16095 is +79 % on dyn_routes.tsv row 238's ref_sta_ps 8994.1 (front_val, image nextpnr, old STA) -- the +-10 % prediction is likely WRONG; the a21 front_val row (238) is being run locally to separate input from toolchain.
# Collect: python3 research/tools/static/collect_cols.py results/dynsta_v32 > research/data/static/dyn_cols_v32.tsv
NAME=dynsta_v32
RT=research/data/static/dyn_routes_v32.tsv; export DYNSTA_ROUTES=$PWD/$RT
set -uo pipefail
NT=$SHARED/research_tc/npnr_a21
fail() { echo "status=FLOW-FAILED reason=$1" > "$OUT/result.txt"; cat "$OUT/result.txt"; exit 0; }
[ -x "$NT/openxc7/bin/nextpnr-xilinx" ] || fail "no-nextpnr-at-\$SHARED/research_tc/npnr_a21"
[ "$(sha256sum "$NT/openxc7/bin/nextpnr-xilinx" | cut -c1-16)" = e5015ac1c00ecc25 ] || fail "npnr_a21-is-not-e5015ac1c00ecc25"
export BD_NPNR_REQUIRE=a21   # toolchain.sh checks a21's fingerprint, here and in build38.sh's own call
TC=$NT BD_TOOLCHAIN_LOG=/dev/null cells/verify/toolchain.sh > "$OUT/toolchain.txt" 2>&1 || fail "toolchain.sh-FAILED(TC=npnr_a21,BD_NPNR_REQUIRE=a21)"
PS=research/data/static/patches/dynsta; : > "$OUT/patches.txt"
ls $PS/*.patch > /dev/null 2>&1 || fail "no-patches-in-$PS"
for p in $PS/*.patch; do
  if git apply -R --check "$p" 2> /dev/null; then echo "present $p" >> "$OUT/patches.txt"
  elif git apply --check "$p" 2> /dev/null && git apply "$p"; then echo "applied $p" >> "$OUT/patches.txt"
  else fail "patch-$(basename "$p")-neither-applies-nor-is-present"; fi
done
PMD5=$(cat $PS/*.patch | md5sum | cut -c1-12)
grep -q '^DB_ORDER = ' cells/gls/fid/xray_delay.py && grep -q 'def dsp_loop_arcs' research/tools/suite/dyn_sta.py \
  && grep -q 'DYNSTA_GLS_CHECK' research/tools/static/dynsta_route.sh && [ -f research/tools/static/strip_dsp_checks.py ] \
  || fail "patched-tools-missing-after-apply"
IFS=$'\t' read -r _ K S F _ < <(grep -v '^#' "$RT" | awk -F'\t' -v n="$TASK" '$1 == n')
[ -n "${K:-}" ] || fail "no-route-$TASK"
FIRST=$(grep -v '^#' "$RT" | awk -F'\t' -v k="$K" '$2 == k && $4 == "x2" {print $1; exit}')
SMP=0; [ "$FIRST" = "$TASK" ] && SMP=1
export TC=$NT NP_WANT=e5015ac1c00ecc25 XRAY_DB_ORDER=1 DYNSTA_U_FRAC=0.03 DYNSTA_HOLD_U_PS=0
unset NEXTPNR_ROUTER_CRITW NEXTPNR_ASYNC_PREDICT DYN38_ABC9 XRAY_DSP_REG
[ "$SMP" = 1 ] && export DYNSTA_FULL_GLS=1 DYNSTA_GLS_CHECK=1 DYN38_J=2
research/tools/static/dynsta_task.sh "$TASK" "$OUT" > "$OUT/log.txt" 2>&1
rc=$?
[ -s "$OUT/result.txt" ] && sed -i "1s/\$/ sample=$SMP patches=$PMD5/" "$OUT/result.txt"
cat "$OUT/result.txt" 2>/dev/null
exit $rc
