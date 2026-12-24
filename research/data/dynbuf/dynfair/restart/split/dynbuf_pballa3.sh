#!/bin/bash
#CLUSTER array=161-240 cores=2 mem=16G time=195
# dynbuf_pballa3: SPLIT COPY (helper v34flow, 2026-12-23) of dynwave's draft dynbuf_pballa (240 tasks): its tasks 161-240 only, same body;
# the farm's 250-task cap (queued or running) would hold the whole 240-task request behind any running wave.
# dynbuf_pballa: tasks 1-240 of research/data/dynbuf/routes_pball.tsv (240 rows, x2 / x4 / p8 forms, mem 16G); the other parts of this wave: dynbuf_pballb
# dynbuf_all WAVE pb, SCHEME (a) "pball" (DRAFT, NOT FILED; helper dynfair, 2026-12-23T20:04:11Z; audit T272 A4-3, research's decision
# 15:39Z: "on every store kernel, port B enters the pick as a candidate next to the default wrapper, chosen by the same
# rule as any candidate"; PROGRAM 4.2 "port B for Dynamatic where ours has them"): seed 1 (WRAP38_PORTB=1) of EVERY store
# MILP placement routed on the default wrapper (rtl_scan.tsv decision 'default', 313) + the on-merges port-B seed 5
# dynbuf_ompb left out (21 fronts): 334 rows, research/data/dynbuf/routes_pball.tsv; PICKS =
# research/data/dynbuf/dynfair/portb_all.tsv (written from rtl_scan.tsv and routes_ompb.tsv, no route figure read).
# WHY (a), not the landed --portb-next rule (c) (within 20 % of the kernel's best seed-1 figure): at v34.1b every pass-1
# figure is re-judged by helper dynwave's wave (clock band, DI arcs, READ_FIRST), so (c) could only be computed after that
# wave returns; (a) needs no figure, is the same rule without exception, contains every row (c) can select, and does not
# rest on the 20 % bound (measured on on-merges pairs, not on MILP placements). Placements whose RTL scan forced port B are
# routed so by f20 / f22 and need nothing.
# Collect apart: collect_cols.py results/dynbuf_pball* results/dynbuf_omrpba results/dynrj341b_4ompb --refused
# refused_pb.tsv > cols_pb.tsv; pick.py ... --portb-cols cols_pb.tsv --portb-refused refused_pb.tsv.
# PREDICTION (helper dynfair, $SHARED/helpers/dynfair/PREDICTION.txt): status OK on all but <= 3 % of rows; port B moves
# the seed-1 pick on <= 4 of the 18 store kernels.
# START-TEST OF THIS WAVE (helper dynfair, st_dynfair.sh, 2026-12-23T19:56:21Z at 2fa02a000f + land341b n6 a916bd82 + items
# 1 / 5 / 7 / 2, LC_ALL=C, CPUs 57,121): dynbuf_pballa row 131 (iir x2 front_milp/front__fpl22_5, WRAP38_PORTB=1): status=OK,
# ctl_neg=ok ctl_flip=ok, sta_meas 5522.4, sta_so_slow 9525.0 (the same placement on the default wrapper at v34.1b, helper
# dynwave's S1: 5972.5 / 10838.0), carry4_di_arcs 256, READ_FIRST in the netlist, ANNOTATE_DONE 0 SDF warnings, patches=
# 902edb1d502b, nextpnr e5015ac1c00ecc25; wall 2:18, maxrss 1.79 GB. The staged fronts of all 334 rows: 15998 lines of
# research/data/dynbuf/fronts_manifest.sha256, sha256sum -c from $SHARED/dyn38 OK at 2026-12-23T20:03:20Z. (The START-TEST
# paragraph further down is the common header's: helper dynbuf3's port-B row f22d 670, the same body.)
# TIME 195 (this part; parts: a 195, b 75): 3 x the slowest default-wrapper route of the same placements (research/data/dynbuf/part_times.tsv).
# v34.1b (FILE ONLY AT OR AFTER IT): the body refuses a checkout without the fasm2net const-LUT fix, dyn_sta --clock band,
# the CARRY4 DI arcs or port-B READ_FIRST (helper dynwave's four guard lines, in research/tools/dynbuf/req/route_body.sh:
# status=FLOW-FAILED reason=<guard>) and runs under LC_ALL=C. NEW routes only: no landed row is re-judged here.
# COLLECT AT v34.1b: with helper dynwave's re-judge wave only (results/dynrj341b_* + this wave's results), never next to a
# pre-v34.1b results/dynbuf_* dir (collect_cols.py keeps both lines of a route; dynwave's README "Collect / pick").
# BODY: dynsta_v32.sh's (= dynsta_a21's) unchanged except the routes file and the manifest lines: toolchain.sh with
# TC=npnr_a21 BD_NPNR_REQUIRE=a21 (nextpnr e5015ac1c00ecc25, the shipped flow's; every wave, both arms), the 9 patches
# of research/data/static/patches/dynsta applied unless present (set md5 902edb1d502b), XRAY_DB_ORDER=1, U 3 %, ONE arm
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
# COLLECT (from v34.1b: helper dynwave's README "Collect / pick"; pre-v34.1b results/dynbuf_* dirs never join): python3
# research/tools/static/collect_cols.py results/dynrj341b_1om? results/dynrj341b_2f2?? results/dynrj341b_3* <this scope's
# result dirs> --refused research/data/dynbuf/refused_p1.tsv > research/data/dynbuf/cols_p1.tsv; picks: python3 research/tools/dynbuf/pick.py pick
# research/data/dynbuf/placements.tsv research/data/dynbuf/cols_p1.tsv --refused research/data/dynbuf/refused_p1.tsv >
# research/data/dynbuf/picks.txt (refusals stay as rows); pass 2: README_all.md "Pass 2".
NAME=dynbuf_pballa3
RT=research/data/dynbuf/routes_pball.tsv; export DYNSTA_ROUTES=$PWD/$RT
set -uo pipefail
export LC_ALL=C   # the patch loop's glob order and PMD5 depend on collation (en_US sorts dyn_sta_check.patch before
                  # dyn_sta.patch); the farm runs C, so every start-test must too (helper dynfair's finding, 12-23)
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
