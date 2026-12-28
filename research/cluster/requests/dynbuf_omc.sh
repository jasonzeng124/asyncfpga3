#!/bin/bash
#CLUSTER array=276-385 cores=2 mem=16G time=45
# dynbuf_omc: tasks 276-385 of research/data/dynbuf/routes_om.tsv (110 rows, x2 / x4 / p8 forms, mem 16G); the other parts of this wave: dynbuf_oma dynbuf_omb
# dynbuf_all WAVE om (READY TO FILE, NOT FILED; helper dynbuf2 of cluster-research-34200543-1, 2026-12-23T08:48:57Z; PROGRAM 4.2
# "Its best clock" / section 5 item 3): the on-merges baseline of the best-clock comparison, ON THE SAME BODY as the MILP
# waves: seeds 1-5 of every kernel/front of dynbuf_all's scope (77 kernel/fronts of 54 kernels: every form the
# static table routes, research/data/static/dyn_routes.tsv; front_v32 for countnegative / xbingcd; prime / expint /
# matrix in their staged forms), front = the staged on-merges front the static table routes. 385 rows,
# research/data/dynbuf/routes_om.tsv (task N = row N). Seeds 1-4 of most rows were routed by dynsta_a21 with this body:
# they are rerun on purpose (a reproduction check: same body, nextpnr and input must give the same route), seed 5 is new
# (pick.py's held-out mean is over seeds 2-5).
# PREDICTION (research/data/dynbuf/PREDICTION_all.txt, written 2026-12-23T07:17:18Z before any route): status OK on every row but
# at most 2 % NO-CHECK / FLOW-FAILED; seeds 1-4 equal dyn_cols_a21.tsv's rows of the same kernel / form / seed where
# they exist (sta_meas and sta_so_slow to 0.1 ps). DECISION: a row that differs from dyn_cols_a21 is a reproducibility
# finding (stop and diagnose before pass 2), not a new number.
# TIME 45 = ~3 x the slowest dynsta_a21 task (same body and rows: 623 s, video_filter's GLS sample; no GLS row here).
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
# unproven), others 16G (2 x the largest local GLS process seen, ivl 4.6 GB; start-test maxrss 1.79 GB). 2 cores.
# START-TEST (helper dynbuf2, scripts/start_test.sh: a full fresh worktree at origin/claude/research 8a34e44552 + this
# file + the data files, build/frontend from cloud/fixtures/frontend, TASK / OUT / RUNS set, a short TMPDIR on /tmp,
# JOBS=2): 2026-12-23T08:42:44Z-08:45:40Z, dynbuf_omb task 251 (memsum s1 x2/front), head 8a34e44552 + these files
# (the 9 dynsta patches applied by the body, md5 b52ce8af1757), npnr_a21 (toolchain.sh ok, e5015ac1c00ecc25), CPUs
# 22-24 shared with a dynbuf_milp start-test, TMPDIR short. status=OK sample=0: sta_meas 8163.8 sta_rule 9012.2
# sta_smax 14594.0 sta_so_slow 14824.0 sta_so_crpr 14648.0 sta_so_crpr_u 15101.0, hold PASS (8.0 / 32.0 / -27.0 ps,
# nfail 0 / 17): every column = dyn_cols_a21.tsv's memsum seed-1 row (predicted 07:25:29Z: equal); wall 176 s, maxrss
# 1.79 GB. Earlier local attempts hung in yosys's ABC call: TMPDIR of >= ~37 characters (readline wraps at 80 columns;
# reproduced, COLUMNS=1000 or a short TMPDIR avoids it), not this body; the farm's TMPDIR never hit it (0 of 124).
# NEEDS AT THE FILING HEAD (committed with this file): research/data/dynbuf/{routes_<wave>.tsv,
# fronts_manifest.sha256}; research/data/static/patches/dynsta/*.patch (applied by the body unless present); the staged
# fronts under $SHARED/dyn38 (sha256sum -c of fronts_manifest.sha256 from $SHARED/dyn38: OK 2026-12-23T08:47:57Z, 3778 files). It does NOT need
# dynamatic_est_fifo.patch (the routes parse the export with de.Circuit only; the local estimator used it) nor
# research/tools/dynbuf/ (the local part).
# result.txt: dynsta_route.sh's line (status kernel seed form front=<front or front_milp/<front>__<arm>> nextpnr arm tree
# + the columns) + sample=0|1 patches=<md5> rows=<tables column>.
# COLLECT: python3 research/tools/static/collect_cols.py results/dynbuf_om? results/dynbuf_f20? results/dynbuf_f22? >
# research/data/dynbuf/cols_p1.tsv; picks: python3 research/tools/dynbuf/pick.py pick research/data/dynbuf/placements.tsv
# research/data/dynbuf/cols_p1.tsv > research/data/dynbuf/picks.txt; pass 2: README_all.md "Pass 2".
NAME=dynbuf_omc
RT=research/data/dynbuf/routes_om.tsv; export DYNSTA_ROUTES=$PWD/$RT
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
