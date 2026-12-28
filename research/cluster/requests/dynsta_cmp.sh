#!/bin/bash
#CLUSTER array=1-19 cores=2 mem=32G time=90
# dynsta_cmp (helper table 2026-12-23, NOT FILED): Dynamatic's COMPLEMENT routes for the re-based static table (PROGRAM 5
# item 3, 4.2 "each side its best form PER KERNEL": a form competes only with OK rows on the kernel's full seed set,
# research/tools/static/forms_table.py pick_full). 19 routes of 4 kernels (horner, iterative_sqrt, lfsrfind, varshift): every Dynamatic form on such a kernel's
# a21 menu whose seed set is partial, at the seeds it lacks; each is an existing dyn_routes.tsv recipe (same front,
# manifest, env) with only the seed changed. Rows: research/data/static/dyn_routes_cmp.tsv (mkreq_dyncmp.py).
# Body: dynsta_v32.sh's = dynsta_a21's (npnr_a21 e5015ac1c00ecc25, the 9 dynsta patches, the ONE arm), unchanged.
# ST9 GLS SAMPLE (dynsta_a21's rule, fixed in advance): the first x2 row of each kernel (DYNSTA_FULL_GLS=1
# DYNSTA_GLS_CHECK=1: GLS at P = sta_meas rounded up must PASS, at P/2 must FAIL).
# NEGATIVE CONTROL: the ST9 sample rows' P/2 GLS (must FAIL), as in dynsta_a21 / dynsta_v32.
# PREDICTION (research 07:57 12-23, before filing): status OK on 19 of 19; GLS at P PASS and at P/2 FAIL on the ST9
#   sample rows. Per kernel, completing the partial forms does NOT change Dynamatic's pick on 3 of the 4 (its static
#   period varies 5-15 % across seeds, smaller than the form-to-form gaps); at most one of horner / iterative_sqrt /
#   lfsrfind / varshift changes form. Hold at the fast corner FAILs on most rows, as on dynsta_a21 (89 / 123).
# TIME 90 / mem 32G: dynsta_a21's (its 247 walls max 623 s, 3x = 31 min < 90; u8 / x4 forms, so 32G as a21).
# LOCAL CHECK: start-test 2026-12-23T07:49:15Z-07:53:04Z by helper table: this request file, task 12 (lfsrfind s2 x2/front_v20, the
#   kernel's first x2 row = the ST9 GLS sample), in a full worktree at origin/claude/research 1f250c0fe0 + this patch
#   (the 9 dynsta patches applied by the body, md5 b52ce8af1757), npnr_a21 (toolchain.sh ok, e5015ac1c00ecc25), 2 shared
#   CPUs. Prediction first (07:28:33Z, helper table keep/PREDICTION_start_test.txt). Result: status=OK sample=1, est.txt
#   "ok (10 of 10 calls right)" cycles 699, sta_meas 6279.2, sta_smax 11455.0, sta_so_crpr_u 11899.0, GLS at P=6280 PASS
#   and at P/2=3140 FAIL (the negative control fails), hold FAIL (-21 ps exact), area k_lut 532; wall 229 s. Predicted:
#   OK, 699, sta_meas 5960-7280, sta_smax 10280-12560, P PASS / P/2 FAIL: held (hold not predicted).
# Collect: python3 research/tools/static/collect_cols.py results/dynsta_cmp > research/data/static/dyn_cols_cmp.tsv;
#   research/tools/static/mk_kernel_table.sh reads dyn_cols_cmp.tsv and dynsta_cmp's routes once both exist.
NAME=dynsta_cmp
RT=research/data/static/dyn_routes_cmp.tsv; export DYNSTA_ROUTES=$PWD/$RT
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
