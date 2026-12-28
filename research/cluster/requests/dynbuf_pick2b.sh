#!/bin/bash
#CLUSTER array=1-16 cores=2 mem=16G time=30
# dynbuf_pick2b: tasks 1-16 of research/data/dynbuf/routes_pick2b.tsv (16 rows, x2 / rolled forms, mem 16G) = dynbuf_pick2a's
# rows 9-24, refiled by main (cluster-research-34200543-1) 2026-12-24 after pick2a was withdrawn at 19:53Z with them pending.
# FIX: image_resize / vector_rescale front__fpl22_8 and mul_example front__fpga20_16 (rows 1-4, 13-16, 9-12) now carry env
# WRAP38_PORTB=1, as their seed-1 routes did (rolled/routes_f22r.tsv rows 79 / 175, rolled/routes_altr.tsv row 18;
# rolled/rtl_scan.tsv: the default wrapper collides, RTL check FAILED collision=2-3). mkreq.py pick had been run with
# OUTDIR=research/data/dynbuf and read only that folder's rtl_scan.tsv (found by helper dynpack). ipow rows 5-8 unchanged.
# FILED 2026-12-24 by cluster-research-34200543-1 (main). START-TEST of THIS file: st.sh (a full fresh worktree at
# origin/claude/research 4a73d309d42 + this file + routes_pick2b.tsv, CPUs 16,17, 2026-12-24T19:54:44-19:57:05Z): task 9
# (mul_example rolled front__fpga20_16 s2, GLS sample, env WRAP38_PORTB=1): status=OK, RTL judge PASS collision=0,
# sta_so_slow 10074 (seed 1 in altr: 8802), GLS PASS at P (5470 ps) / FAIL at P/2, ctl ok / ok, ANNOTATE_DONE 0 SDF
# warnings, hold PASS +20 ps, patches=902edb1d502b, wall 2:21, maxrss 1.8 GB.
# BODY: dynbuf_pick2a's, byte for byte, except RT= (this routes file) and the NAME= marker. Below: pick2a's header as filed (its row
# numbers, task counts and start-test refer to routes_pick2.tsv).
# dynbuf_pick2a: tasks 1-24 of research/data/dynbuf/routes_pick2.tsv (24 rows, x2 / x4 / p8 forms, mem 16G); the other parts of this wave: none
# FILED 2026-12-24 by cluster-research-34200543-1: pick round 2 (pass2 + pick.py pick over scope_all + the rolled scope joined,
# PROGRAM 4.2 "including the original rolled C"), the 6 kernels whose pick moved and have no pending candidate (missing 0,
# no next1 row): fill, horner, image_resize, ipow, mul_example, vector_rescale. countnegative / iterative_sqrt / video_filter
# moved too but wait for dynbuf_next1a / next1b (their kernels have next1 rows). PICKS = these 6 lines of picks.txt.
# dynbuf_all WAVE pick = PASS 2 (READY TO FILE once pass 1 is collected; helper dynbuf2, 2026-12-24T16:11:12Z): placer seeds 2-5 of
# each kernel's seed-1 pick (pick.py pick over cols of waves om + f20 + f22 [+ alt]: figure = cycles over the suite call
# set x sta_so_slow, smallest on seed 1 over every candidate of every form; a tie goes to on-merges; on-merges picks need
# no row: wave om routed their seeds 2-5); GLS on seed 2 of every pick (DYNSTA_FULL_GLS=1 DYNSTA_GLS_CHECK=1: PASS at P,
# FAIL at P/2). 24 rows, research/data/dynbuf/routes_pick2.tsv.
# PREDICTION (research/data/dynbuf/PREDICTION_all.txt, written 2026-12-23T07:17:18Z, before any route of dynbuf_all): pick /
# on-merges factor (held-out mean over seeds 2-5, same form, same nextpnr and STA) <= 1.05 on every kernel; median 0.70
# (0.55-0.85), geomean 0.62 (0.45-0.78), < 0.40 on 10-20 kernels, 0.75-1.00 on the tight scalar loops, pick = on-merges
# on <= 6 kernels; fpga20 picks most kernels, fpl22 5-15; the pick's CP inside the grid on all but <= 5.
# DECISION RULE: the held-out figure of each kernel's seed-1 pick replaces its on-merges figure in the re-based table's
# Dynamatic column, whatever it does to our ratio (PROGRAM 4.2); a pick whose CP is the last extension step taken at the
# cap is flagged "edge: may improve"; a kernel whose factor is above 1 is reported so ("selection noisy"), not re-picked.
# TIME 30: as waves f20 / f22 (same rows, one GLS per pick).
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
# START-TEST (main session (cluster-research-34200543-1), helper dynedge's st.sh: a full fresh worktree at origin/claude/research a4ac832fb77 (+ the draft request and routes_pick2.tsv; 2026-12-24T15:33:00Z) + this
# file + the data files, build/frontend from cloud/fixtures/frontend, TASK / OUT / RUNS set, a short TMPDIR on /tmp,
# JOBS=2): pick2 draft row 9 = this wave's row 5, horner rolled front_milp/front__fpga20_2 seed 2 (GLS sample), CPUs 30,31,
# 15:33:00-15:34:43Z: status=OK sta_meas=4877.3 sta_so_slow=9108.0 hold=FAIL gls_at_p=PASS gls_at_neg=FAIL ctl_neg=ok ctl_flip=ok (hold FAIL -33 ps: the known open-work-2 item)
# NEEDS AT THE FILING HEAD (committed with this file): research/data/dynbuf/{routes_<wave>.tsv,
# fronts_manifest.sha256}; research/data/static/patches/dynsta/*.patch (applied by the body unless present);
# research/tools/static/dynsta_route.sh with '"${ENV%%,*}" = VAL' (helper dynbuf3: a row with env VAL,WRAP38_PORTB=1
# skips the VAL block without it; the 9 patches still apply on top of it); research/tools/ctl/dyn_ctl.sh with
# ctl_widen (landed 9dd33e6c0f: its flip-call fallback; without it every row of 5 kernel/fronts, loop_path@front,
# matrix@front_val(_u4), share_test_2@front, test_memory_12@front_val, comes back CONTROL-FAILED); the staged
# fronts under $SHARED/dyn38 (sha256sum -c of fronts_manifest.sha256 from $SHARED/dyn38: OK at 2026-12-24T16:10:51Z for the pick2 wave's 6 kernel/fronts (259 lines of fronts_manifest.sha256, rc 0; NEG: one hash character changed -> 1 FAILED, rc 1)). It does NOT need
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
NAME=dynbuf_pick2b
RT=research/data/dynbuf/routes_pick2b.tsv; export DYNSTA_ROUTES=$PWD/$RT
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
