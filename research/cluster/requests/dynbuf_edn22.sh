#!/bin/bash
#CLUSTER array=1-20 cores=2 mem=16G time=15
# dynbuf_edn22: tasks 1-20 of research/data/dynbuf/routes_edn22.tsv (20 rows, x2 / x4 / p8 forms, mem 16G); the other parts of this wave: none
# dynbuf_all WAVE f22, SUPPLEMENT dynbuf_edn22 (FILED by research 2026-12-23T17:13:36Z, parent 5b6a08845e; drafted by helper dynbuf4 of cluster-research-34200543-1, 2026-12-23T17:07:01Z;
# PROGRAM 4.2 "Its best clock" / section 5 item 3): Dynamatic with its OWN timing-driven buffer placement, fpl22
# (Dynamatic's MILP, CBC 2.10.12, compile.sh's flags, timeout 300), at a swept target CP. These are the rows wave f22
# has NOW (mkreq.py's rule, unchanged: placer seed 1 of every distinct fpl22 placement that is the smallest-CP member of
# its model-kind group; the same GLS sample choice) that the FILED wave lacks: placements staged after research/data/dynbuf/routes_f22.tsv was filed
# (719 rows, md5 00aed88c4b8819448d83dd8618a0daaf, not rewritten; mkreq.py checked that every filed row is still a row of the wave, column for
# column). 20 rows, research/data/dynbuf/routes_edn22.tsv (task N = row N; front = front_milp/<front>__<arm>; tables
# dynbuf_f22:<algo>:<CP>[,gls], the wave's own tag, so collect_cols / pick read them as wave f22 rows). New rows by
# kernel / front: edn_fir front_val 10, edn_fir front_val_u4 10.
# WHY THEY ARE LATE: dynbuf_milp tasks 28 / 88 timed out on edn_fir's fpl22 arms (CBC 2.10.12's LP reader hangs on one 1024-character
# line of the out-of-cycle MILP, helper dynbuf3), so wave f22 (filed 14:12Z) has no edn_fir row. dynbuf_milp_edn (filed
# 14:12Z, done 14:40Z, 20 tasks, all status=OK) re-ran the 20 arms (CP 2.5-100 x front_val / front_val_u4) with CBC through
# research/tools/dynbuf/cbcwrap (same model: CBC's MPS export identical); each staged arm's line.txt = the farm task's
# result line (20 / 20). stage2.py staged 20 new placements, 936 files under $SHARED/dyn38/front_milp/
# front_val{,_u4}__fpl22_<CP>/edn_fir (no staged file rewritten: sha256sum -c of the filed fronts_manifest.sha256, 74630
# files, rc 0 after staging; stage2's refusal kept: a changed byte in a staged copy -> "exists and differs", rc 1). Every
# CP gives its own model-kind group, so all 20 are reps. CBC stopped on its 300 s limit on MILP #3 in 14 of the 20 arms
# (incumbent used, as Dynamatic does; CP 32 / 64 / 100 solved).
# WRAPPER PORTS (rtl_scan.tsv): build38's zero-delay RTL check of every row whose kernel has a store memory, default
# single-port wrapper against WRAP38_PORTB=1 (wrap38.py: one port is right only if no cycle has a load and a store on one
# memref). 0 rows collide on the default port and pass with port B (env WRAP38_PORTB=1, '# portb:' lines);
# 0 rows fail under both and are refused ('# refused:' lines). Per kernel, rows scanned: default PASS / port B /
# refused: edn_fir 20: 20 / 0 / 0
# GLS SAMPLE (fixed in advance by mkreq.py, before any route): per kernel, its fpl22 placement with the most
# FIFO_BREAK_NONE (transparent FIFO) buffers, then most buffers, smallest CP, over ALL the kernel's fpl22 reps (filed and
# new); DYNSTA_FULL_GLS=1 DYNSTA_GLS_CHECK=1: GLS at P = sta_meas rounded up to 10 ps must PASS, at P/2 must FAIL (the
# negative control). 1 rows here.
# COLLECT: the wave's COLLECT line at the end of this header plus results/dynbuf_edn22 (README_all.md step 5).
# PREDICTION (written before any farm run of this request): helper dynbuf4, 2026-12-23T15:27:14Z, before this request's start-test and any farm run: status OK on 20 / 20
# rows, at most 1 NO-CHECK (the lost-arc gate has refused 28 of 1188 routed dynbuf rows, none of edn_fir's 25); ctl_neg=ok
# (ctl_neg_div=2) and ctl_flip=ok on every row; row 4 (the GLS sample, front_val__fpl22_3, 19 FIFO_BREAK_NONE) PASS at P and
# FAIL at P/2; sta_meas of every row within 0.8-1.3x of its front's on-merges mean (dynbuf_om seeds 1-5: x2 5925 ps,
# x4 5658 ps); the start-test row's own figure is a sample of one route.
# KNOWN BEFORE FILING (helper dynbuf4): (1) edn_fir runs under env VAL (dynsta_route.sh's VAL block: the validation fixture; x4 = frontend_u4's
# handshake_transformed.mlir), as its 34 routed om / ompb / f20 / alt rows (33 OK, task
# 220 of f20b see (5); the first 25 took 68-115 s on the farm). (2) CP 2.5 / 3 are CBC
# time-limited incumbents and need not repeat (dynbuf_milp_edn's local start-test arm had 57 buffers at CP 2.5, the farm's 59):
# the farm's arms are the staged ones. (3) The fasm2net lost-arc NO-CHECK (helper dynbuf4's Task B) has hit 42 of 1935
# routed dynbuf rows (u8, x2, x4, p8; origin/claude/cluster e7f3ba68b2), none of edn_fir's 34 (33 OK).
# (4) Generated at 7f292b2b034 + helper dynbuf4's mkreq supplement patch (rebased onto that head's mkreq.py: its pb
# wave and COLLECT line kept): routes_f20 / f22 / alt / ompb.tsv cmp-identical to the filed ones, fronts_manifest.sha256
# gains 936 lines and loses none. (5) dynbuf_f20b task 220 (edn_fir x4, front_val_u4__fpga20_5) is CONTROL-FAILED,
# ctl_flip=BAD(at_P_FAIL): at P = 5990 ps (sta_meas 5984.7, its critical endpoint a RAMB18 ADDR pin) the GLS prints
# RAMB18 ADDR SETUP VIOLATIONs (542 of the 566 ps needed) and 2 of 50 output elements are X. 7 of the 59 routed rows
# of f20b / f22c / f22d / ompb whose sta_meas endpoint is a RAMB18 ADDR pin failed at P this way (1 of edn_fir's 9);
# edn22's rows can too, against the PREDICTION's 'ctl_flip=ok on every row' (written before this was known).
# TIME 15: 3 x the slower start-test of row 4 (the GLS sample and the largest placement: 2:03 at 207862d33b, 1:49 at
# d4e23c8dbf -> 6.2 min), rounded up to 15; row 15 took 1:32 / 1:08; edn_fir's 25 first farm rows took 68-115 s.
# BODY: dynsta_v32.sh's (= dynsta_a21's) unchanged except the routes file and the manifest lines: toolchain.sh with
# TC=npnr_a21 BD_NPNR_REQUIRE=a21 (nextpnr e5015ac1c00ecc25, the shipped flow's; every wave, both arms), the 9 patches
# of research/data/static/patches/dynsta applied unless present (set md5 79eab0fba0d5, since 3b2977bb53's collect_cols.patch re-cut), XRAY_DB_ORDER=1, U 3 %, ONE arm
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
# START-TEST AT FILING (main, 17:11-17:13Z): a worktree at 5b6a08845e (v34 landed; collect_cols.patch re-cut at 3b2977bb53, set
# md5 79eab0fba0d5) + dynbuf4_edn22_data.patch + dynbuf4_mkreq_supp.patch + this file, CPUs 22-23: all 9 dynsta patches applied;
# row 15 status=OK sta_meas 8268.9 ctl ok/ok fasm 60dd1947e931; row 4 status=OK sta_meas 4893.0 gls_at_p PASS gls_at_neg FAIL
# ctl ok/ok fasm 786a27dca3fb: the same routes as dynbuf4's runs below (research/data/dynbuf/dynbuf4/starttest_main/).
# time=15: edn_fir's slowest farm row so far 149 s (f20b 219); 3x rounds to 15.
# START-TEST (helper dynbuf4, start_test.sh as helper dynbuf3's: a full fresh worktree at origin/claude/research 
# 6a5246b64d (row 15, 2026-12-23T16:55:03Z) / d4e23c8dbf (row 4, 16:56:13Z; both = 7f292b2b034 in every tool and
# data file) + research/data/static/patches/dynsta/collect_cols.patch REBASED onto that head's collect_cols.py
# (helper dynbuf4: HEAD's copy no longer applies since 57e5edfc96c / 82f02dd95a; with it both rows FLOW-FAILED
# 'patch-collect_cols.patch-neither-applies-nor-is-present' at 16:52Z) + this
# file + the data files, build/frontend from cloud/fixtures/frontend, TASK / OUT / RUNS set, a short TMPDIR on /tmp,
# JOBS=2): row 15 (the row with the smallest expected time: x4, front_val_u4__fpl22_32, 12 buffers;
# edn_fir's farm x4 rows took 68-112 s), CPUs 16-17, 16:55:03-16:56:11Z: status=OK, sta_meas 8268.9 (1.46x the x4
# on-merges mean: OUTSIDE the prediction's 0.8-1.3x; one route), sta_so_slow 15146.0, ctl_neg=ok (P/2 = 4130 ps HANG at
# call 0) ctl_flip=ok (P = 8270 PASS 8 / 8; the flip of call 0's output[0] fails exactly that call; coverage re-judges
# ok), hold PASS, nextpnr e5015ac1c00ecc25, patches dd0144ed81ae; wall 1:08, maxrss 0.85 GB. The same route as its
# run at 207862d33b (16:14Z, HEAD's dynsta patches b52ce8af1757: fasm md5 60dd1947e931 both; wall 1:32, maxrss 1.8 GB).
# No ctl_neg_div field: the P/4 step is reverted (6006ff58f3; research/data/dynbuf/ctl_quarter/REVERTED.md). Also run,
# as the time basis: row 4 (the GLS sample, front_val__fpl22_3, 67 buffers, the largest), 16:56:13-16:58:02Z: status=OK,
# sta_meas 4893.0, gls_at_p PASS at 4900, gls_at_neg FAIL at 2450, ctl_neg=ok ctl_flip=ok, hold FAIL (exact -276 ps at
# mem_output_1/DIADI6), wall 1:49, maxrss 0.87 GB (fasm md5 786a27dca3fb = its 207862d33b run's, wall 2:03 there).
# The RTL scan (default wrapper) of all 20 rows: 20 PASS, collision 0 (rtl_scan.tsv).
# NEEDS AT THE FILING HEAD (committed with this file): research/data/dynbuf/{routes_<wave>.tsv,
# fronts_manifest.sha256}; research/data/static/patches/dynsta/*.patch (applied by the body unless present);
# research/tools/static/dynsta_route.sh with '"${ENV%%,*}" = VAL' (helper dynbuf3: a row with env VAL,WRAP38_PORTB=1
# skips the VAL block without it; the 9 patches still apply on top of it); research/tools/ctl/dyn_ctl.sh with
# ctl_widen (landed 9dd33e6c0f: its flip-call fallback; without it every row of 5 kernel/fronts, loop_path@front,
# matrix@front_val(_u4), share_test_2@front, test_memory_12@front_val, comes back CONTROL-FAILED); the staged
# fronts under $SHARED/dyn38 (sha256sum -c of fronts_manifest.sha256 from $SHARED/dyn38: OK at 2026-12-23T16:19:54Z (75566 files = the filed 74630 + 936 new, rc 0; NEG: one hash character changed -> 1 FAILED, rc 1)). It does NOT need
# dynamatic_est_fifo.patch (the routes parse the export with de.Circuit only; the local estimator used it) nor
# research/tools/dynbuf/ (the local part).
# result.txt: dynsta_route.sh's line (status kernel seed form front=<front or front_milp/<front>__<arm>> nextpnr arm tree
# + the columns) + sample=0|1 patches=<md5> rows=<tables column>.
# COLLECT: python3 research/tools/static/collect_cols.py results/dynbuf_om? results/dynbuf_f20? results/dynbuf_f22? --refused
# research/data/dynbuf/refused_p1.tsv > research/data/dynbuf/cols_p1.tsv; picks: python3 research/tools/dynbuf/pick.py pick
# research/data/dynbuf/placements.tsv research/data/dynbuf/cols_p1.tsv --refused research/data/dynbuf/refused_p1.tsv >
# research/data/dynbuf/picks.txt (refusals stay as rows); pass 2: README_all.md "Pass 2".
NAME=dynbuf_edn22
RT=research/data/dynbuf/routes_edn22.tsv; export DYNSTA_ROUTES=$PWD/$RT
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
