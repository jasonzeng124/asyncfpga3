#!/bin/bash
# sel_ab.sh -- one task of the loop-header select A/B (research/data/selfork/README.md "The A/B"; PREPARED by helper
# selfork 2026-12-23, NOT filed): the flow's per-kernel step on one (kernel, seed) in the kernel's v30 shipped form, with
# arm sel = the checkout + research/data/selfork/selinit.patch (bdc/selinit.py + bdc/emit.py BDC_SEL_INIT: every loop
# header that leaves only at its back-edge test reads its mux selects from the test's fork through bdc_pipe_init, a
# 2-stage 1-bit link whose last stage comes up holding the entry's index; cells/verify/tighten.py and
# research/tools/corner_audit.py know its bd_latch_rst bits) committed in a private worktree, with BDC_SEL_INIT=1
# exported; or arm ctl = the checkout as it is. Task N + 24 is task N's ctl, filed in the same request.
# The patch is committed only in a private worktree ($RUNS/wt_sel, as idx_ab.sh / em2_ab.sh): lane2.sh builds every route
# in a lane checked out at HEAD, so an uncommitted patch would build the control (ffm_ab's withdrawal).
# Task N = the N-th non-comment line of research/data/selfork/tasks.txt ("kernel seed form arm").
# Figure (owner 22:34 / 22:38 UTC): the kernel-only time per call of each arm's shipped route (GLS kernel window, helper
# kwin's field), lines as the static rule set them; the judge reads it from result.txt as the flow at the checkout writes it.
RQ=${RQ:-sel_ab}
set -uo pipefail
D=research/data/selfork
read -r K S FORM ARM < <(grep -v '^#' $D/tasks.txt | sed -n "${TASK}p")
fail() { echo "status=FLOW-FAILED ($*)" > "$OUT/result.txt"; exit 0; }
[ -n "${K:-}" ] && [ -n "${S:-}" ] && [ -n "${FORM:-}" ] && [ -n "${ARM:-}" ] || fail "no line $TASK in tasks.txt"
rm -rf research/data/eventgraph/graphs/su_* research/data/eventgraph/graphs/u4_* research/data/eventgraph/graphs/p8_* research/data/eventgraph/graphs/u8_*
NT=$SHARED/research_tc/npnr_a18
[ -x "$NT/openxc7/bin/nextpnr-xilinx" ] || fail "no nextpnr at \$SHARED/research_tc/npnr_a18"
[ "$(sha256sum "$NT/openxc7/bin/nextpnr-xilinx" | cut -c1-16)" = "8eb763d9512916cd" ] || fail "npnr_a18 is not 8eb763d9512916cd"
grep -aq NEXTPNR_SIZER_DIR "$NT/openxc7/bin/nextpnr-xilinx" || fail "npnr_a18 lacks the sizer"
export TC=$NT
TC=$NT BD_TOOLCHAIN_LOG=/dev/null cells/verify/toolchain.sh > "$OUT/toolchain.txt" 2>&1 || fail "toolchain.sh on npnr_a18"
unset NEXTPNR_ASYNC_GRAPH BDC_SEL_INIT BDC_SEL_INIT_WRONG BDC_SEL_INIT_REPORT BDC_SEL_RST BDC_LINK_RST
! grep -q '^SEL_INIT = ' bdc/emit.py || fail "the checkout already has BDC_SEL_INIT: its ctl would not be the control"
SPEC=$(awk -F'\t' -v k=$K -v s=$S 'NR>1 && $4==k && $5==s {print $19}' research/data/headline38/ours_v30.tsv | head -1)
[ -f "$SPEC" ] || fail "no v30 spec for $K s$S"
[ "$(awk -F'\t' -v k=$K -v s=$S 'NR>1 && $4==k && $5==s {print $18}' research/data/headline38/ours_v30.tsv | head -1)" = "$FORM" ] \
  || fail "$K s$S did not ship form $FORM at v30"
case $FORM in x2) TAG=""; FD=cloud/fixtures/frontend;; x4) TAG=u4; FD=cloud/fixtures/frontend_u4;; p8) TAG=p8; FD=cloud/fixtures/frontend_p8;; *) fail "form $FORM";; esac
[ -f $FD/$K/comp/handshake_transformed.mlir ] || fail "no $FORM fixture for $K"
case $ARM in
  sel) WT=$RUNS/wt_sel; git worktree prune; rm -rf "$WT"
       git worktree add -q --detach "$WT" HEAD > /dev/null 2>&1 || fail "worktree add"
       git -C "$WT" apply "$PWD/$D/selinit.patch" 2> "$OUT/patch.txt" || fail "selinit.patch does not apply"
       git -C "$WT" add -A bdc cells/verify research/tools/corner_audit.py > /dev/null 2>&1 || fail "git add in $WT"
       git -C "$WT" -c user.name=sel_ab -c user.email=sel_ab@localhost commit -q -m "selinit.patch (sel_ab, local only)" \
         || fail "local commit of selinit.patch"
       cd "$WT" || fail "cd $WT"
       rm -rf research/data/eventgraph/graphs/su_* research/data/eventgraph/graphs/u4_* research/data/eventgraph/graphs/p8_* research/data/eventgraph/graphs/u8_*
       grep -q '^SEL_INIT = ' bdc/emit.py && grep -q 'gbit' cells/verify/tighten.py && git diff --quiet HEAD -- bdc cells/verify research/tools \
         || fail "the arm's patch is not committed in $WT"
       export BDC_SEL_INIT=1;;
  ctl) ;;
  *) fail "arm $ARM";;
esac
rm -rf build/frontend && mkdir -p build && cp -r cloud/fixtures/frontend build/frontend || fail "build/frontend"
FXD=build/frontend/$K/comp
cp $FD/$K/comp/handshake_transformed.mlir "$FXD/handshake_transformed.mlir" || fail "fixture copy"
# the v30 spec's ENV (the form's own knobs: x4 BDC_TRIP_SPLIT / X4_ALWAYS, p8 the fusion caps), as the shipped route was built
XE=$(sed -n 's/^ENV=//p' "$SPEC")
[ -n "$XE" ] || fail "no ENV in $SPEC"
export $XE
echo "$RQ task $TASK: kernel $K seed $S form $FORM arm $ARM (flow at $(git rev-parse --short HEAD 2>/dev/null)$([ $ARM = sel ] && echo " = HEAD^ + selinit.patch $(md5sum < $OLDPWD/$D/selinit.patch 2>/dev/null | cut -c1-8) committed locally, BDC_SEL_INIT=1"); fixture md5 $(md5sum < "$FXD/handshake_transformed.mlir" | cut -c1-8); env $SPEC; nextpnr $(sha256sum "$NT/openxc7/bin/nextpnr-xilinx" | cut -c1-16))" > "$OUT/task.txt"
python3 research/tools/prof/phase_prof.py $$ "$OUT/phases.txt" 2 & PP=$!
SUITE_TAG=$TAG research/tools/suite/suite_one.sh "$K" "$S" 4 4 > "$OUT/summary.txt" 2>&1
kill $PP 2>/dev/null; wait $PP 2>/dev/null
N=${TAG:-su}; T=${TAG:+_$TAG}
mkdir -p "$OUT/auto"
cp "$RUNS/suite/${K}_$S$T/"*.txt "$OUT/" 2>/dev/null
[ -d "$RUNS/auto/${N}_${K}_$S" ] && cp "$RUNS/auto/${N}_${K}_$S/"*.txt "$RUNS/auto/${N}_${K}_$S/"*.vh "$OUT/auto/" 2>/dev/null
rm -f "$OUT/auto/"place_*.txt "$OUT/auto/"stk_*.txt "$OUT/auto/"rck_*.txt "$OUT/auto/"dck_*.txt
cp "$RUNS/r/${N}_${K}_${S}_"*/fid/equiv.txt "$OUT/" 2>/dev/null
# what the routes were built from: each lane's head (the arm: the local selinit commit) and, per routed netlist, how many
# init links (the arm: one per converted loop header; the ctl: 0) and muxes
{ for l in "$RUNS"/wt/*; do [ -d "$l/.git" ] || [ -f "$l/.git" ] || continue; echo "lane $l head $(git -C "$l" log -1 --format='%h %s' 2>/dev/null)"; done
  for v in "$RUNS"/hw/*_${K}_${S}_*/${K}_kernel_bench.v; do [ -f "$v" ] && echo "$(basename "$(dirname "$v")") init links $(grep -cE '^ *bdc_pipe_init #' "$v") muxes $(grep -cE '^ *(bd_mux|bdc_muxn[0-9_]+) #' "$v")"; done; } > "$OUT/built_from.txt" 2>&1
cat "$OUT/result.txt" >> "$OUT/task.txt" 2>/dev/null
grep -q "status=" "$OUT/result.txt" 2>/dev/null || echo "status=FLOW-FAILED (the flow left no result line; summary.txt)" >> "$OUT/result.txt"
exit 0
