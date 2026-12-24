#!/bin/bash
#CLUSTER array=5-33 cores=2 mem=16G time=330
# dynbuf_next1b: tasks 5-33 of research/data/dynbuf/routes_next1.tsv (29 rows, x2 / x4 / p8 forms, mem 16G); the other parts of this wave: dynbuf_next1a
# dynbuf_all WAVE new: next1 (FILED 2026-12-24 by cluster-research-34200543-1; mkreq.py WAVE new, helper dynedge's mode, 2026-12-24T14:57:13Z; PROGRAM 4.2 "Its best
# clock" + config C, "each side takes its best per kernel by its own static time"): placer seed 1 of every MILP placement
# of PLACEMENTS (77 kernel/fronts of 54 kernels in the scope), rep or alt, that no default-wrapper routes file of its
# OUTDIR routes at seed 1 yet -- the placements a later MILP round added (the edge rule's next steps: stage2.py again,
# which keeps an already staged placement's name). 33 rows, routes_next1.tsv beside the scope's other routes files
# (task N = row N; tables dynbuf_f20 / dynbuf_f22 / dynbuf_alt:<algo>:<CP> by the placement's label). No GLS sample.
# WRAPPER PORTS (OUTDIR/rtl_scan.tsv, rtl_scan.py as for f20 / f22; mkreq.py writes nothing while a store kernel's new
# placement lacks its scan row): 7 rows collide on the default port and pass with port B (env WRAP38_PORTB=1),
# 0 refused. Per kernel, rows scanned: default PASS / port B / refused: countnegative 2: 2 / 0 / 0; iir 2: 2 / 0 / 0; loop_path 1: 1 / 0 / 0; matrix 1: 1 / 0 / 0;
# share_test_2 2: 0 / 2 / 0; test_memory_10 2: 0 / 2 / 0; test_memory_18 2: 0 / 2 / 0;
# video_filter 1: 0 / 1 / 0
# PREDICTION (the filing helper's, stamped before its start-test): status OK on every row but at most 3 % NO-CHECK /
# FLOW-FAILED (CONTROL-FAILED counted apart: <= 8 %).
# KNOWN: (1) binary_search front fpga20 CP 12 and ns_search front_val fpga20 CP 12 / 24 are NOT in this wave: dynbuf_milp_next1
# ran them on the flow-v33 fixture, not the one their fronts were made from (fixture_guard.sh: DIFFERS); their arms are left
# out of placements.tsv / arms_all.tsv and re-run by dynbuf_milp_next1fx (draft). (2) No GLS sample row (WAVE new's rule).
# TIME 330 (this part; parts: a 90, b 330) (OUTDIR/part_times.tsv when it names this wave, else REQ_TIME): ~3 x the slowest v34.1b row of the same
# kernels / forms.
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
# unproven), others 16G (2 x the largest local GLS process seen, ivl 4.6 GB; start-test maxrss 1.8 GB). 2 cores.
# START-TEST (helper dynedge (12-24), tools/st.sh = helper dyncol's st.sh (paths changed): a full fresh worktree at origin/claude/research df0226347877 (origin/claude/research; 2026-12-24T14:54:26Z) + this request file, routes_next1.tsv and the rewritten fronts_manifest.sha256 + this
# file + the data files, build/frontend from cloud/fixtures/frontend, TASK / OUT / RUNS set, a short TMPDIR on /tmp,
# JOBS=2): row 26 (dynbuf_next1b), test_memory_10 x2 front_milp/front_val__fpl22_82 seed 1 (a NEW placement of the edge rule's
# next steps: fpl22 CP 82), env VAL,WRAP38_PORTB=1 (its default wrapper collides in the RTL scan, port B passes), CPUs 20,21,
# 14:54:26-14:55:59Z: status=OK, sta_meas 7653.2, sta_so_slow 14420.0 (fpl22_32 14167, fpl22_100 14904 in dynbuf_f22d),
# ctl_neg=ok ctl_flip=ok, hold FAIL -33 ps (exact; as 3305 of 4992 Dynamatic rows, the body does not refuse on it),
# ANNOTATE_DONE 0 SDF warnings, stores on port B (bd_mem2p), patches=902edb1d502b, nextpnr e5015ac1c00ecc25, wall 1:33
# NEEDS AT THE FILING HEAD (committed with this file): research/data/dynbuf/{routes_<wave>.tsv,
# fronts_manifest.sha256}; research/data/static/patches/dynsta/*.patch (applied by the body unless present);
# research/tools/static/dynsta_route.sh with '"${ENV%%,*}" = VAL' (helper dynbuf3: a row with env VAL,WRAP38_PORTB=1
# skips the VAL block without it; the 9 patches still apply on top of it); research/tools/ctl/dyn_ctl.sh with
# ctl_widen (landed 9dd33e6c0f: its flip-call fallback; without it every row of 5 kernel/fronts, loop_path@front,
# matrix@front_val(_u4), share_test_2@front, test_memory_12@front_val, comes back CONTROL-FAILED); the staged
# fronts under $SHARED/dyn38 (sha256sum -c of fronts_manifest.sha256 from $SHARED/dyn38: OK at 2026-12-24T14:53:43Z for every wave of the scope (93813 lines of fronts_manifest.sha256, rc 0; NEG: one hash character of front_milp/front_val__fpl22_82/test_memory_10/hw.mlir changed -> 1 FAILED, rc 1)). It does NOT need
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
NAME=dynbuf_next1b
RT=research/data/dynbuf/routes_next1.tsv; export DYNSTA_ROUTES=$PWD/$RT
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
