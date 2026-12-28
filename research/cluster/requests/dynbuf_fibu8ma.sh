#!/bin/bash
#CLUSTER array=1-22 cores=2 mem=32G time=30
# dynbuf_fibu8ma: tasks 1-22 of research/data/dynbuf/fibu8/routes_fibu8m.tsv (22 rows, x8 forms, mem 32G); the other parts of this wave: none
# dynbuf_all WAVE new: fibu8m (FILED 2026-12-24 by cluster-research-34200543-1; mkreq.py WAVE new, helper dynedge's mode, 2026-12-24T19:58:27Z; PROGRAM 4.2 "Its best
# clock" + config C, "each side takes its best per kernel by its own static time"): placer seed 1 of every MILP placement
# of PLACEMENTS (1 kernel/front of 1 kernel in the scope), rep or alt, that no default-wrapper routes file of its
# OUTDIR routes at seed 1 yet -- here the scope fibu8's whole MILP sweep (research/data/dynbuf/fibu8/README.md: Dynamatic's
# fibcall from the SAME u8 fixture as ours, weekly review 2026-12-24 1f; the sweep ran as a local part on the bot node,
# research/data/dynbuf/fibu8/milp_local/: 22 / 22 arms ok, 22 distinct placements). 22 rows, research/data/dynbuf/fibu8/
# routes_fibu8m.tsv (a second-scope wave, as rolled/: its own OUTDIR, routes file and fronts_manifest.sha256)
# (task N = row N; tables dynbuf_f20 / dynbuf_f22 / dynbuf_alt:<algo>:<CP> by the placement's label). No GLS sample.
# WRAPPER PORTS (OUTDIR/rtl_scan.tsv, rtl_scan.py as for f20 / f22; mkreq.py writes nothing while a store kernel's new
# placement lacks its scan row): 0 rows collide on the default port and pass with port B (env WRAP38_PORTB=1),
# 0 refused. Per kernel, rows scanned: default PASS / port B / refused: no row of this wave has a store memory
# PREDICTION (main, written 2026-12-24T19:58:27Z before its start-test): status OK on every row (fibcall has no memory, so no port-B
# question); at most 1 row NO-CHECK / FLOW-FAILED / CONTROL-FAILED; each placement's sta_so_slow within 0.8-1.4 x the
# front_val_u4 placement of the same algorithm and CP (same reasoning as the om wave's).
# KNOWN: the on-merges front of this scope is routed by dynbuf_fibu8oma (seeds 1-5); the pick joins this scope with scope_all and rolled/
# TIME 30 (this part; parts: a 30) (OUTDIR/part_times.tsv): ~3 x the start-test's wall (no u8 fibcall Dynamatic route before this scope), rounded up.
# v34.1b (FILE ONLY AT OR AFTER IT): the body refuses a checkout without the fasm2net const-LUT fix, dyn_sta --clock band,
# the CARRY4 DI arcs or port-B READ_FIRST (helper dynwave's four guard lines, in research/tools/dynbuf/req/route_body.sh:
# status=FLOW-FAILED reason=<guard>) and runs under LC_ALL=C. NEW routes only: no landed row is re-judged here.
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
# unproven), others 16G (2 x the largest local GLS process seen, ivl 4.6 GB; start-test maxrss 2.7 GB). 2 cores.
# START-TEST (main (cluster-research-34200543-1), st.sh = helper dynedge's ($SHARED/helpers/dynedge/keep/scripts/st.sh: a full fresh worktree, the request unmodified): a full fresh worktree at origin/claude/research c00a12b89ab (origin/claude/research; 2026-12-24T19:49:24Z) + this request file, routes_fibu8om.tsv, routes_fibu8m.tsv and the
# fibu8 fronts_manifest.sha256 + this
# file + the data files, build/frontend from cloud/fixtures/frontend, TASK / OUT / RUNS set, a short TMPDIR on /tmp,
# JOBS=2): row 14 (fibcall u8 front_milp/front_val_u8__fpl22_2 seed 1, the largest placement: 138 buffers, env VAL), CPUs
# 30,31, 19:49:24-19:57:51Z: status=OK, RTL judge 13 / 13 right, sta_meas 5846.1, sta_so_slow 10145.0 (0.96 x front_val_u4's
# fpl22_2 seed 1, 10530), sta_so_crpr_u 10277.3, hold FAIL -32 ps (the body does not refuse on it; dynbuf_hold3 is the
# repair), ctl_neg=ok ctl_flip=ok, ANNOTATE_DONE 0 SDF warnings, patches=902edb1d502b, nextpnr e5015ac1c00ecc25
# NEEDS AT THE FILING HEAD (committed with this file): research/data/dynbuf/{routes_<wave>.tsv,
# fronts_manifest.sha256}; research/data/static/patches/dynsta/*.patch (applied by the body unless present);
# research/tools/static/dynsta_route.sh with '"${ENV%%,*}" = VAL' (helper dynbuf3: a row with env VAL,WRAP38_PORTB=1
# skips the VAL block without it; the 9 patches still apply on top of it); research/tools/ctl/dyn_ctl.sh with
# ctl_widen (landed 9dd33e6c0f: its flip-call fallback; without it every row of 5 kernel/fronts, loop_path@front,
# matrix@front_val(_u4), share_test_2@front, test_memory_12@front_val, comes back CONTROL-FAILED); the staged
# fronts under $SHARED/dyn38 (sha256sum -c of fronts_manifest.sha256 from $SHARED/dyn38: OK at 2026-12-24T19:49:22Z (1094 lines of research/data/dynbuf/fibu8/fronts_manifest.sha256, rc 0; NEG: one hash character of
# front_milp/front_val_u8__fpl22_2/fibcall/hw.mlir changed -> 1 FAILED, rc 1)). It does NOT need
# dynamatic_est_fifo.patch (the routes parse the export with de.Circuit only; the local estimator used it) nor
# research/tools/dynbuf/ (the local part).
# result.txt: dynsta_route.sh's line (status kernel seed form front=<front or front_milp/<front>__<arm>> nextpnr arm tree
# + the columns) + sample=0|1 patches=<md5> rows=<tables column>.
# COLLECT (from 2026-12-24, config C: README_all.md "Pass 2"): python3 research/tools/dynbuf/pass2.py research/data/dynbuf
# (every results dir on a research/data/dynbuf routes file whose results carry this tree's dynsta set, the alt wave
# included: PROGRAM 4.2 "each side takes its best per kernel by its own static time"; declared reruns through
# supersede.py; this wave's rows land in the stage of its routes name) -> research/data/dynbuf/cols_p1.tsv / cols_pb.tsv
# / cols_p2.tsv + refused_*.tsv; picks: python3 research/tools/dynbuf/pick.py pick PLACEMENTS research/data/dynbuf/cols_p1.tsv
# --refused research/data/dynbuf/refused_p1.tsv --portb-cols research/data/dynbuf/cols_pb.tsv --portb-refused
# research/data/dynbuf/refused_pb.tsv --arms ARMS > research/data/dynbuf/picks.txt (PLACEMENTS / ARMS = placements.tsv /
# arms_all.tsv joined with the rolled scope's: research/data/dynbuf/dyncol/README.md round 2; refusals stay as rows); the
# held-out table: README_all.md "Pass 2".
NAME=dynbuf_fibu8ma
RT=research/data/dynbuf/fibu8/routes_fibu8m.tsv; export DYNSTA_ROUTES=$PWD/$RT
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
# static table routes): its lines of the one committed manifest (research/data/dynbuf/fibu8/fronts_manifest.sha256, paths
# relative to $SHARED/dyn38), re-rooted at the front dir and written where the routes row names it; dynsta_route.sh
# checks every staged file against them (status=NO-CHECK if one differs)
mkdir -p "$(dirname "$MF")"
grep -F "  ./$FR/$K/" research/data/dynbuf/fibu8/fronts_manifest.sha256 | sed "s|  \./$FR/|  ./|" > "$MF"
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
