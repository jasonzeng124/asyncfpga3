#!/bin/bash
#CLUSTER array=5-128 cores=2 mem=16G time=150
# dynbuf_altb: tasks 5-128 of research/data/dynbuf/routes_alt.tsv (124 rows, x2 / x4 / p8 forms, mem 16G); the other parts of this wave: dynbuf_alta
# dynbuf_all WAVE alt (OPTIONAL; FILED by research 2026-12-23T14:12:11Z, parent cc85d2987f; drafted by helpers dynbuf2 / dynbuf3, 2026-12-23T14:05:33Z): seed 1 of every 'alt' MILP placement
# (placements.tsv): an equal-cost optimum of Dynamatic's MILP (same algorithm, cycles over the suite call set and buffer
# census as a 'rep' solved at a smaller CP, different buffer positions). Waves f20 / f22 route only the reps; this wave
# measures whether the position among equal-cost optima moves the figure (if it does by more than routing scatter, the
# rep-only selection of pass 1 is incomplete and pick.py is rerun with these rows). 128 rows,
# research/data/dynbuf/routes_alt.tsv. PREDICTION (written 2026-12-23T07:17:18Z): status OK on all rows but at most 2 %.
# TIME 150 (this part; parts: a 60, b 150): as waves f20 / f22 (same kind of row, no GLS).
# WRAPPER PORTS (rtl_scan.tsv, as waves f20 / f22): 21 rows collide on the default single-port wrapper and pass
# with port B (env WRAP38_PORTB=1), 0 refused. Per kernel, rows scanned: default PASS / port B / refused:
# countnegative 1: 1 / 0 / 0; edn_fir 3: 3 / 0 / 0; fill 1: 1 / 0 / 0; iir 3: 3 / 0 / 0;
# image_resize 2: 2 / 0 / 0; loop_path 2: 2 / 0 / 0; matrix 4: 4 / 0 / 0; mul_example 6: 0 / 6 / 0;
# nested_loop 1: 1 / 0 / 0; share_test_2 4: 0 / 4 / 0; single_loop 7: 7 / 0 / 0; test_memory_10 5: 0 / 5 / 0;
# test_memory_12 5: 5 / 0 / 0; test_memory_18 3: 0 / 3 / 0; vector_rescale 3: 0 / 3 / 0;
# while_loop_3 3: 3 / 0 / 0
# BODY: dynsta_v32.sh's (= dynsta_a21's) unchanged except the routes file and the manifest lines: toolchain.sh with
# TC=npnr_a21 BD_NPNR_REQUIRE=a21 (nextpnr e5015ac1c00ecc25, the shipped flow's; every wave, both arms), the 9 patches
# of research/data/static/patches/dynsta applied unless present (set md5 b52ce8af1757), XRAY_DB_ORDER=1, U 3 %, ONE arm
# (NEXTPNR_ROUTER_CRITW / NEXTPNR_ASYNC_PREDICT / DYN38_ABC9 unset), research/tools/static/dynsta_task.sh N ->
# dynsta_route.sh: build38.sh (judge38's RTL run against the C), gls38.sh to its gates (fasm_equiv), dynsta_cols.sh
# (sta_meas sta_rule sta_smax sta_so_slow sta_so_crpr sta_so_crpr_u), hold at the fast corner, area.py: the columns of
# dyn_cols_a21.tsv. Fronts: $SHARED/dyn38/<front>/K (on-merges, the static table's) and $SHARED/dyn38/front_milp/
# <front>__<arm>/K (MILP placements, front.sh's layout); research/data/dynbuf/fronts_manifest.sha256 holds the sha256 of
# every file of every front a row of any wave reads (paths relative to $SHARED/dyn38; the on-merges fronts' lines copied
# from their committed manifests); the body re-roots a row's lines at its front dir, where dynsta_route.sh checks them
# (a staged file that differs -> status=NO-CHECK).
# MEM: x8 forms 32G (dynsta_a21's, all forms 32G: "farm u8 requests ran at 24G"; a sizer-free x8 rebuild at 16G is
# unproven), others 16G (2 x the largest local GLS process seen, ivl 4.6 GB; start-test maxrss 1.8 GB). 2 cores.
# START-TEST (helper dynbuf3, start_test.sh as helper dynbuf2's: a full fresh worktree at origin/claude/research e755f19a1d (2026-12-23T13:09:29Z) + this
# file + the data files, build/frontend from cloud/fixtures/frontend, TASK / OUT / RUNS set, a short TMPDIR on /tmp,
# JOBS=2): f22 draft row 670 (dynbuf_f22d), video_filter x2 front_milp/front_v22__fpl22_6, 321 buffers, a GLS sample row,
# env WRAP38_PORTB=1, CPUs 54-55, 13:09:29-13:22:08Z: status=OK, sta_meas 10147.3, sta_so_slow 19042.0, gls_at_p
# PASS at 10150, gls_at_neg FAIL at 5070, ctl_neg=ok ctl_flip=ok, ANNOTATE_DONE with 0 SDF warnings, nextpnr
# e5015ac1c00ecc25, patches b52ce8af1757, hold FAIL (-137 ps, as the static table's rows); wall 12:39, user 347 s,
# maxrss 1.8 GB. Its first run (default single-port wrapper, 12:20Z) stopped in build38's RTL check, COLLISION on
# pixelG / pixelB: hence WRAPPER PORTS. ctl_widen's fallback flip: dynbuf_ompb task 37 (matrix x4, port B) at
# 5aa3ff670c, status=OK, ctl_flip=ok on element inA[1]. NOT start-tested: an x8 row (the slowest rows of the
# projection below).
# NEEDS AT THE FILING HEAD (committed with this file): research/data/dynbuf/{routes_<wave>.tsv,
# fronts_manifest.sha256}; research/data/static/patches/dynsta/*.patch (applied by the body unless present);
# research/tools/static/dynsta_route.sh with '"${ENV%%,*}" = VAL' (helper dynbuf3: a row with env VAL,WRAP38_PORTB=1
# skips the VAL block without it; the 9 patches still apply on top of it); research/tools/ctl/dyn_ctl.sh with
# ctl_widen (landed 9dd33e6c0f: its flip-call fallback; without it every row of 5 kernel/fronts, loop_path@front,
# matrix@front_val(_u4), share_test_2@front, test_memory_12@front_val, comes back CONTROL-FAILED); the staged
# fronts under $SHARED/dyn38 (sha256sum -c of fronts_manifest.sha256 from $SHARED/dyn38: OK at 2026-12-23T13:50:24Z (74630 files, rc 0; NEG: one hash character changed -> 1 FAILED, rc 1)). It does NOT need
# dynamatic_est_fifo.patch (the routes parse the export with de.Circuit only; the local estimator used it) nor
# research/tools/dynbuf/ (the local part).
# result.txt: dynsta_route.sh's line (status kernel seed form front=<front or front_milp/<front>__<arm>> nextpnr arm tree
# + the columns) + sample=0|1 patches=<md5> rows=<tables column>.
# COLLECT: python3 research/tools/static/collect_cols.py results/dynbuf_om? results/dynbuf_f20? results/dynbuf_f22? >
# research/data/dynbuf/cols_p1.tsv; picks: python3 research/tools/dynbuf/pick.py pick research/data/dynbuf/placements.tsv
# research/data/dynbuf/cols_p1.tsv > research/data/dynbuf/picks.txt; pass 2: README_all.md "Pass 2".
NAME=dynbuf_altb
RT=research/data/dynbuf/routes_alt.tsv; export DYNSTA_ROUTES=$PWD/$RT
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
