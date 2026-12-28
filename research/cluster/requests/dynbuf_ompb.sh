#!/bin/bash
#CLUSTER array=1-84 cores=2 mem=16G time=45
# dynbuf_ompb (FILED by research 2026-12-23T14:12:11Z, parent cc85d2987f; drafted by helper dynbuf3 of cluster-research-34200543-1, 2026-12-23T14:05:44Z; PROGRAM 4.2 "Memory banking and
# port B for Dynamatic where ours has them"): the on-merges port-B A/B. The f20 / f22 waves give WRAP38_PORTB=1 only to
# the MILP rows whose default single-port wrapper collides (rtl_scan.tsv); every on-merges row (dynbuf_om*, the static
# table's Dynamatic column) runs the default wrapper, whose address mux / EN OR puts one LUT on a store kernel's memory
# paths that Dynamatic's own two-port BRAM does not have (ours uses bd_mem2p, 2 ports). This wave routes the SAME
# on-merges rows with port B: seeds 1-4 of every on-merges kernel/front with a store memory whose env lacks
# WRAP38_PORTB=1 (21 kernel/fronts of 17 kernels; image_resize is already port B), env WRAP38_PORTB=1
# (VAL rows: VAL,WRAP38_PORTB=1, which dynsta_route.sh reads as both). 84 rows, research/data/dynbuf/routes_ompb.tsv
# (task N = row N). The default arm = the same kernel / front / seed rows of dynbuf_om* (research/data/dynbuf/cols_om.tsv;
# same body, nextpnr, fronts and seeds; only the wrapper differs).
# PREDICTION (research/data/dynbuf/PREDICTION_ompb.txt, written 2026-12-23T12:33:25Z, before any route of this wave): status OK on
# all but at most 2 rows; port B's mean sta_so_slow lower on 10-17 of the 21 kernel/fronts; median change -1.5 %
# (-8 % .. +3 %). DECISION RULE (main session 12-23): median change below -1 % and lower on >= 2/3 of the kernel/fronts,
# each beyond the default arm's seed range -> the Dynamatic table moves to WRAP38_PORTB=1 for store kernels; otherwise
# it stays on the default wrapper and the residual bias (in ours' favour) is reported.
# TIME 45 = ~3 x the slowest task projected WITH the controls (dynsta_task.sh runs dyn_ctl.sh on every row since
# 22c1cfb598, after dynbuf_om* ran): dynbuf_om's route time + the full GLS image + the controls' P / P/2 pair (video_filter
# x2: ~780 s, its GLS run from dynedge38's history; the start-test, matrix x4, 2:28-4:10); mem 16G as dynbuf_omb / omc (no
# x8 row here). No GLS sample row. The default arm's rows ran before the controls existed: the A/B compares route
# columns only (the controls do not change a route: task 37 gave fasm_md5 ee15a2da964d with and without ctl_widen).
# BODY: dynbuf_om*'s (research/tools/dynbuf/req/route_body.sh) unchanged but the routes file.
# START-TEST: task 37 (matrix x4 front_val_u4 seed 1, env VAL,WRAP38_PORTB=1), CPUs 54-55. Run 1 at ce7d6e6481 (2026-12-23T13:25:16Z-13:29:27Z, wall 4:10, maxrss 1.8 GB): the route fine (sta_so_slow 12130.0; the default arm's s1 12102), VAL and port B active (the u4 fixture in build/frontend; wrapper 'loads on port A, stores on port B'; WEBWE driven by the store enable), ctl_neg=ok, but ctl_flip=BAD(NONE_no-flippable-call1) -> status=CONTROL-FAILED: matrix's one call is void and element 0 of its first array is 0. Run 2 at 5aa3ff670c with ctl_widen (landed since at 9dd33e6c0f; 13:43:05Z-13:45:33Z, wall 2:28, maxrss 0.85 GB): status=OK, the same route (fasm_md5 ee15a2da964d, sta_so_slow 12130.0), ctl_neg=ok ctl_flip=ok (fallback flip E 0 mem:inA:1: judge38.py FAILS exactly call 0, inA 1 of 900 elements). Prediction (13:25:11Z): status OK MISSED on run 1 (the flip control), wall and VAL / port B as predicted.
# NEEDS AT THE FILING HEAD: research/data/dynbuf/{routes_ompb.tsv, fronts_manifest.sha256 (the om fronts' lines)}; the
# dynsta_route.sh change "${ENV%%,*}" = VAL (helper dynbuf3's patch: without it a VAL,WRAP38_PORTB=1 row skips the
# VAL block and fails); research/data/static/patches/dynsta/*.patch (applied by the body; they still apply on top of it);
# research/tools/ctl/dyn_ctl.sh with ctl_widen (landed 9dd33e6c0f; without it the 20 rows of loop_path@front,
# matrix@front_val(_u4), share_test_2@front, test_memory_12@front_val come back CONTROL-FAILED, ctl_flip=BAD(NONE..)).
NAME=dynbuf_ompb
RT=research/data/dynbuf/routes_ompb.tsv; export DYNSTA_ROUTES=$PWD/$RT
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
IFS=$'\t' read -r _ K S F FR MF _ _ _ TB < <(grep -v '^#' "$RT" | awk -F'\t' -v n="$TASK" '$1 == n')
[ -n "${K:-}" ] || fail "no-route-$TASK"
# the row's front ($SHARED/dyn38/FRONT/K: a staged MILP placement front_milp/<front>__<arm>, or the on-merges front the
# static table routes): its lines of the one committed manifest (research/data/dynbuf/fronts_manifest.sha256, paths
# relative to $SHARED/dyn38), re-rooted at the front dir and written where the routes row names it; dynsta_route.sh
# checks every staged file against them (status=NO-CHECK if one differs)
mkdir -p "$(dirname "$MF")"
grep -F "  ./$FR/$K/" research/data/dynbuf/fronts_manifest.sha256 | sed "s|  \./$FR/|  ./|" > "$MF"
[ -s "$MF" ] || fail "no-manifest-lines-for-$FR/$K"
SMP=0; case ",$TB," in *,gls,*) SMP=1;; esac
export TC=$NT NP_WANT=e5015ac1c00ecc25 XRAY_DB_ORDER=1 DYNSTA_U_FRAC=0.03 DYNSTA_HOLD_U_PS=0
unset NEXTPNR_ROUTER_CRITW NEXTPNR_ASYNC_PREDICT DYN38_ABC9 XRAY_DSP_REG
[ "$SMP" = 1 ] && export DYNSTA_FULL_GLS=1 DYNSTA_GLS_CHECK=1 DYN38_J=2
research/tools/static/dynsta_task.sh "$TASK" "$OUT" > "$OUT/log.txt" 2>&1
rc=$?
[ -s "$OUT/result.txt" ] && sed -i "1s/\$/ sample=$SMP patches=$PMD5 rows=$TB/" "$OUT/result.txt"
cat "$OUT/result.txt" 2>/dev/null
exit $rc
