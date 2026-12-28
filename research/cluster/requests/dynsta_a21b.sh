#!/bin/bash
#CLUSTER array=125-247 cores=2 mem=32G time=90
# FILED by research 2026-12-23T02:26:55Z as dynsta_a21b (tasks 125-247; the farm rejected dynsta_a21 at 247 tasks: 1 to 240 tasks per request) from claude/research 04d5981408 (the 9 patches git apply --check clean at 04d5981408; set md5 b52ce8af1757). LOCAL CHECK by helper sta at 675f4b3f95 (task 174, share_test_2 s1): OK in 112 s, GLS PASS at 8330 / FAIL at 4160, hold +2 ps; a21 fasm cmp-identical to a18's on that task (evidence/a21_vs_a18_share_test_2_s1.txt).
# dynsta_a21 (READY TO FILE, NOT FILED; helper sta 2026-12-23; PROGRAM.md 675f4b3f95 section 4.2 "Same nextpnr binary
# for both sides: the one our shipped flow pins (npnr_a21 since v32)"; 22:47 sign-off; audit T270 ST2 / ST9 / ST12-ST25):
# EVERY route of research/data/static/dyn_routes.tsv (247: 156 x2, 40 x4, 28 p8, 23 u8; task N = row N), Dynamatic
# re-routed by npnr_a21 (nextpnr e5015ac1c00ecc25 = a18 + the DSP-cascade legaliser fix; toolchain.sh with
# BD_NPNR_REQUIRE=a21) in ONE arm fixed in advance: a21 as it is (NEXTPNR_ROUTER_CRITW / NEXTPNR_ASYNC_PREDICT /
# DYN38_ABC9 unset).  It replaces the a18 draft (dynsta_a18.sh), whose body and patches it keeps. Every route is then re-timed by the patched STA,
# so every table row of every kernel -- the 19 multiply kernels' 133 rows included (ST25) -- has its own static period,
# and the matched margin is per-route on every kernel (ST2).
# PATCHES (research/data/static/patches/dynsta/*.patch, made against 0d5d53cb3f, apply at 675f4b3f95): each is applied to this checkout unless it is
# already in it (git apply -R --check); one that does neither -> status=FLOW-FAILED. cells/gls/fid/xray_delay.py is a
# memo key of running flows, so it is patched here, never committed. Their content:
#   xray_delay  registered DSP48E1 arcs from prjxray-db DSP_L.sdf (XRAY_DSP_REG, default on) + the ORDER rule for bad
#               db 4-tuples (XRAY_DB_ORDER=1, set below; research/data/static/evidence/hold_order.txt, db_order.tsv)
#   dyn_sta     DSP fill; DSP setup at SLOW_MAX only (ST21, no knob); a DSP arc on a combinational cycle is an ERROR
#               (exit 4, ST25); --signoff slow; --crpr (exact setup common-path removal, ST17)
#   dynsta_cols sta_meas sta_rule sta_smax sta_so_slow sta_so_crpr, u_frac = DYNSTA_U_FRAC (0.03, AR 56156 / ST18) and
#               sta_so_crpr_u = sta_so_crpr / (1 - u_frac), a separate factor
#   dynsta_route route identity on the unpatched SDF (ST20: only with a REF, none here), fasm_md5 / npsdf_md5, hold at
#               the fast corner with exact CRPR (hold_fast.py), the ST9 GLS check; clock_crpr / collect_cols /
#               dyn_sta_check / build38 (DYN38_ABC9 knob, unset here): what those read
#   strip_dsp_checks (new) + xray_delay XRAY_DSP_REG=iopath: on a sample route the GLS image's SDF has the DSP
#               clock-to-out / combinational arcs but NO DSP setup / hold (the simulators' DSP model has no check, and
#               gls38.sh's gate annot_gate.py refuses a SETUPHOLD it cannot place); the STA / hold read a second SDF
#               with them, which must equal the image's plus exactly those checks (cmp after stripping, else NO-CHECK)
# Per task: toolchain.sh (TC=npnr_a21, BD_NPNR_REQUIRE=a21) -> research/tools/static/dynsta_task.sh N -> dynsta_route.sh: build38.sh,
# gls38.sh (up to its gates; the full image on the GLS sample), hold, dynsta_cols.sh, area.py.
# ST9 GLS SAMPLE (fixed in advance): the first x2 row of each x2 kernel in dyn_routes.tsv (43 rows: 1,5,14,36,40,45,52,
# 56,60,64,75,79,83,89,95,100,104,108,112,116,120,124,134,139,143,147,151,155,158,170,174,178,184,187,191,195,199,213,
# 217,223,227,232,238) runs DYNSTA_FULL_GLS=1 DYNSTA_GLS_CHECK=1: research/tools/dyn38/sweep38.sh on the a21 route at
# P = sta_meas rounded up to 10 ps (must PASS) and at P/2 (negative control, must FAIL). The GLS cannot check a
# registered DSP's own timing (ST24: nominal clock-to-out, no setup); on DSP routes the static check is the sufficient one.
# result.txt (nextpnr=e5015ac1c00ecc25): status=OK|NO-CHECK|FLOW-FAILED kernel seed form front nextpnr arm=...,order=1 tree, every dynsta_cols column,
# hold hold_exact_ps hold_same_ps hold_crpr_ps hold_nfail_exact hold_nfail_crpr fasm_md5 npsdf_md5 gls_p_ps gls_at_p
# gls_neg_ps gls_at_neg, then sample=0|1 patches=<md5 of the patch set> (appended by this body).
# PREDICTION (before filing): status OK on all 247 (a18 routed 12 of these locally, all OK; a21 = a18 on them); hold
# FAIL on some routes (mul_example-like RAMB18 DIADI, and FF -> FF as on digitdiv s1), PASS on most; gls_at_p PASS and
# gls_at_neg FAIL on every one of the 43 sample rows; sta_so_crpr within -2 % / +1 % of sta_so_slow.
# TIME 90 = 3 x 30 min, from the a18 draft's local walls (a21 = a18 + a DSP-cascade legaliser fix; its local walls below
# are in line): x2 non-sample 104-282 s, x2 GLS sample 148-350 s, digitdiv sdf-only on the older tree 15-20 min; u8 not
# run locally (job cgroup), <= 30 min from the same routes' farm phases (build + gls_build <= 678 s) + hold / STA.
# mem 32G: x8 rebuilds (farm u8 requests ran at 24G).
# LOCAL CHECK (helper sta, 2026-12-23 02:19:47-02:21:39Z): worktree = origin/claude/research 675f4b3f95 + the 9 patches
# of research/data/static/patches/dynsta (git apply --check: all 9 at 675f4b3f95; cat | md5sum = b52ce8af1757) + this
# file; the body run farm-like (TASK, OUT set, TMPDIR on /tmp): patches.txt "applied" x 9; toolchain.sh ok with
# BD_NPNR_REQUIRE=a21 (nextpnr e5015ac1c00ecc25, the a21 fingerprint line ok):
#   task 174 (share_test_2 s1 x2, 9 registered DSP48E1, GLS sample): status=OK wall 112 s; sta_meas 8324.9 sta_rule
#   10230.1 sta_so_crpr_u 15433.0; hold PASS (exact +2 ps); GLS annot gate passed, gls_at_p PASS at 8330, gls_at_neg FAIL
#   at 4160 (the negative control fails); fasm_md5 b5eb1f6247fe npsdf_md5 e4fb5c8d1ef6 (path-normalised); 952 KB.
#   a21 vs a18 on this task (both KEEP_BUILD=1, same tree and env): fasm cmp-identical; nextpnr SDF, synth and routed
#   JSON, xray SDFs, baked netlist identical with the task directory normalised, delays.bin cmp-identical: a21 acts like
#   a18 on this clocked netlist (its DSP-cascade fallback did not run). Dynamatic's netlist carries no RLOC_GROUP /
#   RLOC_SLOT / RLOC_COL / PLACE_WEIGHT attribute and no bridge_i.udut. / .chain.g[ / .lat. cell; pnr.log: no sizer,
#   async-dpath 0 units / 0 connections (research/data/static/evidence/a21_vs_a18_share_test_2_s1.txt).
#   Earlier a18 runs of the same body (patch sets 91a543e81be9 / cd3740744fd4, tree 0d5d53cb3f): mul_example s2 OK 104 s,
#   digitdiv s1 (sample) OK 350 s (evidence/local_check_dynsta.txt).
# Collect: python3 research/tools/static/collect_cols.py results/dynsta_a21 > research/data/static/dyn_cols_a21.tsv
NAME=dynsta_a21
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
IFS=$'\t' read -r _ K S F _ < <(grep -v '^#' research/data/static/dyn_routes.tsv | awk -F'\t' -v n="$TASK" '$1 == n')
[ -n "${K:-}" ] || fail "no-route-$TASK"
FIRST=$(grep -v '^#' research/data/static/dyn_routes.tsv | awk -F'\t' -v k="$K" '$2 == k && $4 == "x2" {print $1; exit}')
SMP=0; [ "$FIRST" = "$TASK" ] && SMP=1
export TC=$NT NP_WANT=e5015ac1c00ecc25 XRAY_DB_ORDER=1 DYNSTA_U_FRAC=0.03 DYNSTA_HOLD_U_PS=0
unset NEXTPNR_ROUTER_CRITW NEXTPNR_ASYNC_PREDICT DYN38_ABC9 XRAY_DSP_REG
[ "$SMP" = 1 ] && export DYNSTA_FULL_GLS=1 DYNSTA_GLS_CHECK=1 DYN38_J=2
research/tools/static/dynsta_task.sh "$TASK" "$OUT" > "$OUT/log.txt" 2>&1
rc=$?
[ -s "$OUT/result.txt" ] && sed -i "1s/\$/ sample=$SMP patches=$PMD5/" "$OUT/result.txt"
cat "$OUT/result.txt" 2>/dev/null
exit $rc
