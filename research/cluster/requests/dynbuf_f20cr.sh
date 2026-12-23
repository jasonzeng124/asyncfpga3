#!/bin/bash
#CLUSTER array=457-458 cores=2 mem=16G time=90
# dynbuf_f20cr (FILED by research 2026-12-23T17:02:17Z, parent 3b2977bb53; drafted 2026-12-23T16:58:24Z): RERUN of dynbuf_f20c tasks 457 and 458 (prime s1 x2, front_milp/front_val__fpga20_16 and
# _2), which FAILED at launch at 926dc7528f (2 s, no output, no result.txt; status.txt 'FAILED 00:00:02'). Same body as dynbuf_f20c
# (below, NAME changed), same routes_f20.tsv rows. Runs at the head of filing, which differs from 926dc7528f in: ctlfix (26ab27ce75:
# judge38 / dyn_ctl fail closed, the flip on changed elements, the canary; P/2 stays the must-FAIL point), and
# research/data/static/patches/dynsta/collect_cols.patch re-cut against 57e5edfc96c's collect_cols.py (its +/- lines identical;
# without the re-cut every dynsta / dynbuf body refuses at the patch step). time=90: f20c's slowest task 1003 s.
# START-TEST RESULT (main, local, task 457 from a checkout at d4e23c8dbf + this file + the re-cut collect_cols.patch, CPUs 22-23,
# about 3 min): status=OK, all 9 dynsta patches applied, npnr_a21 e5015ac1c00ecc25, ctl_neg=ok ctl_flip=ok, sta_meas 13182 ps,
# fasm_md5 155c282af12e (research/data/dynbuf/f20cr_starttest_457.txt).
# dynbuf_f20c: tasks 312-551 of research/data/dynbuf/routes_f20.tsv (240 rows, x2 / x4 / p8 forms, mem 16G); the other parts of this wave: dynbuf_f20a dynbuf_f20b dynbuf_f20d
# dynbuf_all WAVE f20 (FILED by research 2026-12-23T14:12:11Z, parent cc85d2987f; drafted by helpers dynbuf2 / dynbuf3 of cluster-research-34200543-1, 2026-12-23T14:05:32Z; PROGRAM 4.2
# "Its best clock" / section 5 item 3): Dynamatic with its OWN timing-driven buffer placement, fpga20 (Dynamatic's MILP,
# CBC 2.10.12, compile.sh's flags, timeout 300), at a swept target CP: placer seed 1 of every distinct fpga20 placement
# (hw.mlir md5) that is the smallest-CP member of its model-kind group (algorithm, cycles over the suite call set, buffer
# census by type; the other members are equal-cost MILP optima found at larger CPs: placements.tsv 'alt', wave alt), of
# every kernel/front of dynbuf_all's scope (77 kernel/fronts of 54 kernels). 625 rows,
# research/data/dynbuf/routes_f20.tsv (task N = row N; front = front_milp/<front>__<arm>, tables
# dynbuf_f20:<algo>:<CP>[,gls]).
# THE SWEEP (research/data/dynbuf/README_all.md; arms_all.tsv, kernel_summary.tsv): on-merges and fpga20 CP 3 locally
# (2026-12-23 07:24-08:25Z; on-merges = the staged front's hw.mlir byte for byte on all 77 kernel/fronts), every other
# arm on the farm by dynbuf_milp (154 tasks, done 12:09Z): fpga20 + fpl22 at CP 2 2.5 3 4 5 6 8 16 32 64 100, NO
# extension (a pick at CP 2 or 100 gets the next step in a follow-up). Each placement here: the estimator's answers =
# the C on every call, dyn_vsim of its exported Verilog 0 differ. Of 1751 arms (1674 MILP): ok 1619, infeasible 48,
# failed 7 (never staged: expint fpl22 CP 8-100 = a combinational cycle in the buffered circuit, ipow fpl22 CP 32 = the
# estimator deadlocks on 8 / 17 calls, countnegative front_v32 fpl22 CP 2 = CBC "infeasible or unbounded"), missing 20
# (edn_fir front_val / front_val_u4 fpl22 CP 2.5-100: TIMEOUT at 150 min; re-run drafted separately, so edn_fir has
# no fpl22 row until then). CBC stopped on its time limit in 752 arms (incumbent used, as Dynamatic does).
# WRAPPER PORTS (rtl_scan.tsv, helper dynbuf3): build38's zero-delay RTL check of every row whose kernel has a store
# memory, default single-port wrapper against WRAP38_PORTB=1 (Dynamatic's own BRAM has a read and a write port; wrap38.py:
# one port is right only if no cycle has a load and a store on one memref). 33 rows collide on the default port
# and pass with port B: their env is WRAP38_PORTB=1 ('# portb:' lines of the routes file); 0 rows fail under
# both and are refused ('# refused:' lines). Per kernel, rows scanned: default PASS / port B (default COLLISION, port B PASS) /
# refused: countnegative 18: 18 / 0 / 0; edn_fir 13: 13 / 0 / 0; fill 9: 9 / 0 / 0; if_convert 5: 5 / 0 / 0;
# iir 7: 7 / 0 / 0; image_resize 8: 8 / 0 / 0; loop_path 6: 6 / 0 / 0; matrix 19: 19 / 0 / 0;
# mul_example 4: 0 / 4 / 0; nested_loop 8: 8 / 0 / 0; share_test_2 8: 2 / 6 / 0; single_loop 3: 3 / 0 / 0;
# test_memory_10 6: 0 / 6 / 0; test_memory_12 4: 4 / 0 / 0; test_memory_18 3: 1 / 2 / 0;
# vector_rescale 4: 0 / 4 / 0; video_filter 11: 0 / 11 / 0; while_loop_3 19: 19 / 0 / 0
# GLS SAMPLE (fixed in advance by mkreq.py, before any route): per kernel, its fpga20 placement with the most
# FIFO_BREAK_NONE (transparent FIFO) buffers -- the construct on-merges never emits -- then most buffers, smallest CP;
# DYNSTA_FULL_GLS=1 DYNSTA_GLS_CHECK=1: GLS at P = sta_meas rounded up to 10 ps must PASS, at P/2 must FAIL (the
# negative control). 54 rows.
# PREDICTION (research/data/dynbuf/PREDICTION_all.txt, written 2026-12-23T07:17:18Z before any route): status OK on every row but
# at most 2 % NO-CHECK / FLOW-FAILED; gls_at_p PASS and gls_at_neg FAIL on every GLS row; the factor distribution after
# pass 2 (median 0.70, geomean 0.62, ...) and the decision rule are in that file and in wave pick's header.
# KNOWN BEFORE FILING (helper dynbuf3): (1) expint (f20 8 rows, f22 3): its rebuilds failed on P&R capacity before (56 % LUT, 66 / 80 DSP): expect
# NO-CHECK, not a Dynamatic loss. (2) edn_fir has no fpl22 row: its 20 arms are re-run by dynbuf_milp_edn (draft).
# (3) The flip control: dyn_ctl.sh before 9dd33e6c0f found no flippable call on 5 kernel/fronts (every call void
# and element 0 of the first array degenerate, or one call); ctl_widen (landed 9dd33e6c0f) falls back to the first
# non-degenerate array element (f20 37 rows, f22 50, alt 15; research/data/dynbuf/ctl_widen/). (4) Not staged, so
# no row: countnegative front_v32 fpl22 CP 2 (CBC infeasible), ipow fpl22 CP 32 (the estimator deadlocks on 8 / 17
# calls), expint fpl22 CP 8-100 (an unbuffered combinational cycle). (5) The controls run on EVERY row
# (dynsta_task.sh, since 22c1cfb598): every row builds the full GLS image and runs GLS at P and P/2, so the x8
# rows cost far more than dynbuf_om's (quadrec u8: ~2.5 h of GLS per pair of runs, from dynedge38's per-run
# history). (6) Generated at 9dd33e6c0f + helper dynbuf3's dynsta_route_val, cbcwrap and dynbuf_tools patches.
# TIME 90 (this part; parts: a 720, b 240, c 90, d 90): per part, research/data/dynbuf/part_times.tsv: no task of this flow has finished with the controls on an x8 or a
# heavy kernel, so each part's limit is 3 x its slowest row projected from the same kernel/front's dynbuf_om route
# time + the GLS image (200 s, x8 400 s) + one GLS run per P / P/2 pair (the controls; a GLS sample row runs two
# pairs), one run = dynedge38's slowest PASS run of the kernel (u8 history for x8 rows; else 100 s, x8 600 s),
# rounded up to 30 min, at most 720. By form, slowest rows: p8 collatz64 GLS 839 s; x2 fold64 GLS 4722 s (f22) /
# digitsum GLS 3073 s (f20); x4 fold64 GLS 4729 s (f20) / 2545 s (f22); u8 quadrec GLS 17871 s (f20) / 9198 s
# (f22). Projected (same model): f20 289, f22 313 farm core-hours (2 cores per task); the start-test row took
# 12:39 locally.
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
NAME=dynbuf_f20cr
RT=research/data/dynbuf/routes_f20.tsv; export DYNSTA_ROUTES=$PWD/$RT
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
