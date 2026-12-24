#!/bin/bash
# idx_ab.sh -- one task of the select-reset A/B (research/data/idxreset/README.md "The A/B"; PREPARED by helper idxreset
# 2026-12-22, NOT filed): the flow's per-kernel step on one (kernel, seed), with arm sel = the checkout +
# research/data/idxreset/idxreset.patch (bdc/emit.py BDC_SEL_RST: the link on a mux's select is a bdc_link_rst /
# bdc_pipe_rst, bd_latch_rst RESET_VALUE 0; cells/verify/tighten.py and research/tools/corner_audit.py know its
# lat.gbit[i].u cells and its reset pin) committed in a private worktree, with BDC_SEL_RST=1 exported; or arm ctl = the
# checkout as it is. Task N + 36 is task N's ctl, filed in the same request, so both build at the same checkout.
# The patch is committed only in a private worktree of the task ($RUNS/wt_sel, as research/data/exitmerge/v2/em2_ab.sh /
# research/data/ffmem/ffm_ab.sh): lane2.sh builds every route in a lane checked out at HEAD, so an uncommitted patch would
# build the control's routes (ffm_ab's withdrawal, research/data/ffmem/README.md).
# Task N = the N-th non-comment line of research/data/idxreset/tasks.txt ("kernel seed set arm").
# Figure (owner 22:34 / 22:38 UTC): the kernel-only time per call of each arm's shipped route (GLS kernel window, helper
# kwin's field), lines as the static rule set them; the judge reads it from result.txt as the flow at the checkout writes it.
# set h: a headline kernel, suite_x4.sh (x2, then each other form; the faster PASSING one ships), cache_v11.tsv;
# set u8: iterative_sqrt's x8 form exactly as research/data/unroll8/u8b_v30.sh builds it (suite_one.sh SUITE_TAG=u8 on
#   research/data/unroll8/fixtures/K.mlir), the form whose s4 route (sdf fb9daeec) FAILS draw 10403 by the start-up x.
RQ=${RQ:-idx_ab}
set -uo pipefail
D=research/data/idxreset
read -r K S SET ARM < <(grep -v '^#' $D/tasks.txt | sed -n "${TASK}p")
fail() { echo "status=FLOW-FAILED ($*)" > "$OUT/result.txt"; exit 0; }
[ -n "${K:-}" ] && [ -n "${S:-}" ] && [ -n "${SET:-}" ] && [ -n "${ARM:-}" ] || fail "no line $TASK in tasks.txt"
rm -rf research/data/eventgraph/graphs/su_* research/data/eventgraph/graphs/u4_* research/data/eventgraph/graphs/p8_* research/data/eventgraph/graphs/u8_*   # flow v17: no committed graph files under a flow route's name
NT=$SHARED/research_tc/npnr_a18
[ -x "$NT/openxc7/bin/nextpnr-xilinx" ] || fail "no nextpnr at \$SHARED/research_tc/npnr_a18"
[ "$(sha256sum "$NT/openxc7/bin/nextpnr-xilinx" | cut -c1-16)" = "8eb763d9512916cd" ] || fail "npnr_a18 is not 8eb763d9512916cd"
grep -aq "re-place: attempt" "$NT/openxc7/bin/nextpnr-xilinx" || fail "npnr_a18 lacks the in-process re-place"
grep -aq NEXTPNR_SIZER_DIR "$NT/openxc7/bin/nextpnr-xilinx" || fail "npnr_a18 lacks the sizer"
export TC=$NT
TC=$NT BD_TOOLCHAIN_LOG=/dev/null cells/verify/toolchain.sh > "$OUT/toolchain.txt" 2>&1 || fail "toolchain.sh on npnr_a18"
unset NEXTPNR_ASYNC_GRAPH BDC_SEL_RST BDC_LINK_RST
# flow v30's code, or a later flow that keeps it (as em2_ab.sh checks it)
grep -q "^TRIP_FUSE = True" bdc/emit.py && grep -q "^def _sink_classes" bdc/emit.py \
  && grep -q "The lap cut (the rule since flow v29" cells/verify/skew.py && ! grep -q 'X4_ALWAYS:-0' research/tools/suite/suite_x4.sh \
  && grep -q 'BDC_MAX_FUSE_NODES", "128"' bdc/emit.py && grep -q 'for f in u4:x4 p8:p8' research/tools/suite/suite_x4.sh \
  || fail "not flow v30's code"
! grep -q '^SEL_RST = ' bdc/emit.py || fail "the checkout already has BDC_SEL_RST: its ctl would not be the control"
case $SET in
  h) cut -f4 research/data/headline38/ours_v30.tsv | grep -qx "$K" || fail "$K is not a headline kernel"
     [ -f cloud/fixtures/frontend/$K/comp/handshake_transformed.mlir ] || fail "no fixture for $K";;
  u8) [ -f research/data/unroll8/fixtures/$K.mlir ] || fail "no x8 fixture for $K";;
  *) fail "set $SET";;
esac
case $ARM in
  sel) WT=$RUNS/wt_sel; git worktree prune; rm -rf "$WT"
       git worktree add -q --detach "$WT" HEAD > /dev/null 2>&1 || fail "worktree add"
       git -C "$WT" apply "$PWD/$D/idxreset.patch" 2> "$OUT/patch.txt" || fail "idxreset.patch does not apply"
       git -C "$WT" add -A bdc cells/verify research/tools/corner_audit.py > /dev/null 2>&1 || fail "git add in $WT"
       git -C "$WT" -c user.name=idx_ab -c user.email=idx_ab@localhost commit -q -m "idxreset.patch (idx_ab, local only)" \
         || fail "local commit of idxreset.patch"
       cd "$WT" || fail "cd $WT"
       rm -rf research/data/eventgraph/graphs/su_* research/data/eventgraph/graphs/u4_* research/data/eventgraph/graphs/p8_* research/data/eventgraph/graphs/u8_*
       grep -q '^SEL_RST = ' bdc/emit.py && grep -q 'gbit' cells/verify/tighten.py && git diff --quiet HEAD -- bdc cells/verify research/tools \
         || fail "the arm's patch is not committed in $WT"
       export BDC_SEL_RST=1;;
  ctl) ;;
  *) fail "arm $ARM";;
esac
FXD=build/frontend/$K/comp; FXNOTE=""
if ! cmp -s cloud/fixtures/frontend/$K/comp/handshake_transformed.mlir "$FXD/handshake_transformed.mlir" 2>/dev/null; then
  rm -rf build/frontend && mkdir -p build && cp -r cloud/fixtures/frontend build/frontend || fail "build/frontend"
  FXNOTE=" (build/frontend was not cloud/fixtures: refreshed)"
fi
[ $SET = u8 ] && { cp research/data/unroll8/fixtures/$K.mlir "$FXD/handshake_transformed.mlir" || fail "u8 fixture copy"; }
CACHE=research/data/autorw/cache_v11.tsv
export CA_JOBS=2 DRAW_JOBS=2 PNR_TIMEOUT=21600 BDC_AUTO_REWRITES=0 CA_BENCHCAP=1 AUTO_TRIM=1 AUTO_TRIM_SCOPE=cycle AUTO_RACE_Z=4.5 AUTO_PROVED_RW=cache AUTO_OVERBUILD=3 AUTO_OVERBUILD_LATE=4 TRIM_STAGEFIX=1 AUTO_RACE_KEEP=1 AUTO_PROVED_RW_CACHE=$CACHE AUTO_LATE_AFTER_SEARCH=1 AUTO_GUARD_E=0.90,1.10 AUTO_RACE_KAPPA=0.13 BDC_MEM_FASTFALL=2 AUTO_TRIM_PORTS=1 AUTO_CKPT=1 AUTO_SEARCH_KEEPDEPTH=1 AUTO_SEARCH_OVERBUILD=4 BDC_SHIFT_MASK=1 DRAW_MODEL=m50 SUITE_CORNERS="slowmax meas" CA_CELL_BAND=m36 AUTO_PNR_RETRY=1 BDC_STORE_LOOPTOKEN=2 BDC_MEM_TOKLINK=1 BDC_STORE_LOOPTOKEN_FIFO=3 BDC_MEM_2PORT=1 BDC_STORE_OPLINK=2 BDC_MEM_TOKLINK_DEPTH=2 CA_PAD_STALL_PS=10 SUITE_NRUNS_NONDEGEN=1 AUTO_SEED_TRIES=1
export BDC_STORE_LOOPTOKEN_MC=1   # flow v24
echo "$RQ task $TASK: kernel $K seed $S set $SET arm $ARM (flow at $(git rev-parse --short HEAD 2>/dev/null)$([ $ARM = sel ] && echo " = HEAD^ + idxreset.patch $(md5sum < $D/idxreset.patch | cut -c1-8) committed locally, BDC_SEL_RST=1"); fixture md5 $(md5sum < "$FXD/handshake_transformed.mlir" | cut -c1-8); memo $CACHE; nextpnr $(sha256sum "$NT/openxc7/bin/nextpnr-xilinx" | cut -c1-16))$FXNOTE" > "$OUT/task.txt"
python3 research/tools/prof/phase_prof.py $$ "$OUT/phases.txt" 2 & PP=$!   # the task's time by phase
if [ $SET = u8 ]; then T=_u8; N=u8; SUITE_TAG=u8 research/tools/suite/suite_one.sh "$K" "$S" 4 4 > "$OUT/summary.txt" 2>&1
else T=""; N=su; research/tools/suite/suite_x4.sh "$K" "$S" 4 4 > "$OUT/summary.txt" 2>&1; fi
kill $PP 2>/dev/null; wait $PP 2>/dev/null
mkdir -p "$OUT/auto"
cp "$RUNS/suite/${K}_$S$T/"*.txt "$OUT/" 2>/dev/null
for t in u4 p8; do [ $SET = h ] && [ -d "$RUNS/suite/${K}_${S}_$t" ] && { mkdir -p "$OUT/$t"; cp "$RUNS/suite/${K}_${S}_$t/"*.txt "$OUT/$t/" 2>/dev/null; }; done
for M in $N u4 p8; do [ -d "$RUNS/auto/${M}_${K}_$S" ] && { mkdir -p "$OUT/auto/$M"; cp "$RUNS/auto/${M}_${K}_$S/"*.txt "$RUNS/auto/${M}_${K}_$S/"*.vh "$OUT/auto/$M/" 2>/dev/null; }; done
rm -f "$OUT/auto/"*/place_*.txt "$OUT/auto/"*/stk_*.txt "$OUT/auto/"*/rck_*.txt "$OUT/auto/"*/dck_*.txt
cp "$RUNS/r/${N}_${K}_${S}_"*/fid/equiv.txt "$OUT/" 2>/dev/null
# what the routes were built from: each lane's head (the arm: the local idxreset commit) and, per routed netlist, how
# many select links are reset (the arm: every mux's; the ctl: 0)
{ for l in "$RUNS"/wt/*; do [ -d "$l/.git" ] || [ -f "$l/.git" ] || continue; echo "lane $l head $(git -C "$l" log -1 --format='%h %s' 2>/dev/null)"; done
  for v in "$RUNS"/hw/*_${K}_${S}_*/${K}_kernel_bench.v; do [ -f "$v" ] && echo "$(basename "$(dirname "$v")") reset links $(grep -cE '^ *bdc_(link|pipe)_rst #' "$v") muxes $(grep -cE '^ *(bd_mux|bdc_muxn[0-9_]+) #' "$v")"; done; } > "$OUT/built_from.txt" 2>&1
cat "$OUT/result.txt" >> "$OUT/task.txt" 2>/dev/null
grep -q "status=" "$OUT/result.txt" 2>/dev/null || echo "status=FLOW-FAILED (the flow left no result line; summary.txt)" >> "$OUT/result.txt"
exit 0
