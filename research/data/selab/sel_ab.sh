#!/bin/bash
# sel_ab.sh -- one task of the loop-header select A/B, re-cut for flow v33 (research/data/selab/README.md; helper selab,
# 2026-12-23; first cut research/data/selfork/sel_ab.sh for flow v30 on npnr_a18). The CURRENT flow (v33 =
# research/data/v33/v33_code.sh's v33_check: v32 (v30 + x8 + M3 + ifconv, storeonly) + 4g prefetch + 4h exitmerge v2) on
# its nextpnr npnr_a21 (v32_tc: e5015ac1c00ecc25, toolchain.sh with BD_NPNR_REQUIRE=a21), one (kernel, seed) in the
# kernel's SHIPPED form at v33, with
#   arm sel = research/data/selab/selinit_v33.patch (bdc/selinit.py + bdc/emit.py BDC_SEL_INIT: every loop header that
#             leaves only at its back-edge test reads its mux selects from the test's fork through bdc_pipe_init, a
#             2-stage 1-bit link whose last stage comes up holding the entry's index; cells/verify/tighten.py and
#             research/tools/corner_audit.py know its bd_latch_rst bits) COMMITTED in a private worktree of the task,
#             BDC_SEL_INIT=1 exported;
#   arm ctl = the checkout as it is.
# The patch is committed only in the private worktree ($RUNS/wt_sel, as fofall_ab.sh / idx_ab.sh): lane2.sh builds every
# route in a lane checked out at HEAD, so an uncommitted patch would build the control (ffm_ab's withdrawal).
# Task N = the N-th non-comment line of research/data/selab/tasks.txt ("kernel seed form arm expect"); every sel task's
# control is the ctl task on the next line.  form: x2 | x4 | x8 | p8, built alone through suite_one.sh exactly as
# research/tools/suite/suite_x4.sh builds that form (the form's fixture copied over build/frontend/K, SUITE_TAG u4 / u8 /
# p8; x2 as is).  expect: the md5 of the form's emission (v32_emit's environment, + BDC_SEL_INIT=1 for sel) from the
# emission census; a task whose emission differs is refused (FLOW-FAILED), so the request builds what it says.
# Figure (owner 12-22 22:34 / 22:38 UTC, PROGRAM 4.1): kwin= (the GLS kernel window of the call set, ps) of the route
# as SHIPPED (lines as the static rule set them), from result.txt; lat_call_sum_ns beside it only.
RQ=${RQ:-selab_ab}
set -uo pipefail
D=research/data/selab
read -r K S FORM ARM EXP < <(grep -v '^#' $D/tasks.txt | sed -n "${TASK}p")
fail() { echo "status=FLOW-FAILED ($*)" > "$OUT/result.txt"; exit 0; }
[ -n "${K:-}" ] && [ -n "${S:-}" ] && [ -n "${FORM:-}" ] && [ -n "${ARM:-}" ] && [ -n "${EXP:-}" ] || fail "no line $TASK in $D/tasks.txt"
case $FORM in
  x2) TAG=""; FD=cloud/fixtures/frontend;;
  x4) TAG=u4; FD=cloud/fixtures/frontend_u4;;
  x8) TAG=u8; FD=cloud/fixtures/frontend_u8;;
  p8) TAG=p8; FD=cloud/fixtures/frontend_p8;;
  *) fail "form $FORM";;
esac
rm -rf research/data/eventgraph/graphs/su_* research/data/eventgraph/graphs/u4_* research/data/eventgraph/graphs/p8_* research/data/eventgraph/graphs/u8_*   # flow v17: no committed graph files under a flow route's name
# the current flow: v33's code (v33_check) and nextpnr (v32_tc: npnr_a21; BD_NPNR_REQUIRE=a21 stays exported, so every
# toolchain.sh the step runs asks for a21 too)
[ -f research/data/v33/v33_code.sh ] || fail "no research/data/v33/v33_code.sh: not flow v33's checkout"
mkdir -p "$RUNS"
. research/data/v33/v33_code.sh
v32_tc > "$RUNS/v32_tc.txt" 2>&1 || fail "$(head -1 "$RUNS/v32_tc.txt")"
NT=$TC
unset NEXTPNR_ASYNC_GRAPH BDC_LINK_FASTFALL BDC_FORK_OUT_FASTFALL BDC_SEL_INIT BDC_SEL_INIT_WRONG BDC_SEL_INIT_REPORT BDC_SEL_RST BDC_LINK_RST
WHY=$(v33_check) || fail "not flow v33's code: $WHY"
{ grep -q '^SEL_INIT = ' bdc/emit.py || [ -f bdc/selinit.py ]; } && fail "the checkout already has BDC_SEL_INIT: its ctl would not be the control"
# v32_emit (research/data/v32/v32_code.sh) with BDC_SEL_INIT=1: the arm's emission of a fixture
sel_emit() {
  local FX=$1 W; W=$(mktemp -d "${TMPDIR:-/tmp}/selem.XXXXXX")
  ( for v in $(compgen -e | grep '^BDC_'); do unset "$v"; done
    export BDC_AUTO_REWRITES=0 BDC_MEM_FASTFALL=2 BDC_SHIFT_MASK=1 BDC_STORE_LOOPTOKEN=2 BDC_MEM_TOKLINK=1 \
      BDC_STORE_LOOPTOKEN_FIFO=3 BDC_MEM_2PORT=1 BDC_STORE_OPLINK=2 BDC_MEM_TOKLINK_DEPTH=2 BDC_STORE_LOOPTOKEN_MC=1 BDC_SEL_INIT=1
    python3 bdc/auto.py "$FX" "$W/auto.mlir" > "$W/log" 2>&1 \
      && BDC_AUTO=1 python3 bdc/emit.py "$W/auto.mlir" --no-top -o "$W/kernel.v" >> "$W/log" 2>&1 ) \
    && tail -n +2 "$W/kernel.v" | md5sum | cut -c1-8 || echo FAIL
  rm -rf "$W"
}
case $ARM in
  sel) WT=$RUNS/wt_sel; rm -rf "$WT"; git worktree prune   # rm first: a rerun in the same RUNS left WT registered
       git worktree add -q --detach "$WT" HEAD > /dev/null 2>&1 || fail "worktree add"
       git -C "$WT" apply "$PWD/$D/selinit_v33.patch" 2> "$OUT/patch.txt" || fail "selinit_v33.patch does not apply"
       git -C "$WT" add -A bdc cells/verify research/tools/corner_audit.py > /dev/null 2>&1 || fail "git add in $WT"
       git -C "$WT" -c user.name=sel_ab -c user.email=sel_ab@localhost commit -q -m "selinit_v33.patch (selab_ab, local only)" \
         || fail "local commit of selinit_v33.patch"
       cd "$WT" || fail "cd $WT"
       rm -rf research/data/eventgraph/graphs/su_* research/data/eventgraph/graphs/u4_* research/data/eventgraph/graphs/p8_* research/data/eventgraph/graphs/u8_*
       grep -q '^SEL_INIT = ' bdc/emit.py && [ -f bdc/selinit.py ] && grep -q 'gbit' cells/verify/tighten.py \
         && grep -q 'gbit' research/tools/corner_audit.py && git diff --quiet HEAD -- bdc cells research/tools \
         && [ -z "$(git status --porcelain -- bdc cells/verify research/tools)" ] \
         || fail "the arm's patch is not committed in $WT"
       # with the knob unset the arm's tree must still be flow v33 (the patch changes nothing until BDC_SEL_INIT=1)
       WHY=$(v33_check) || fail "the arm's tree, BDC_SEL_INIT unset, is not flow v33: $WHY"
       export BDC_SEL_INIT=1;;
  ctl) ;;
  *) fail "arm $ARM";;
esac
rm -rf build/frontend && mkdir -p build && cp -r cloud/fixtures/frontend build/frontend || fail "build/frontend"
FXD=build/frontend/$K/comp
[ -f $FD/$K/comp/handshake_transformed.mlir ] || fail "no $FORM fixture for $K ($FD/$K)"
cp $FD/$K/comp/handshake_transformed.mlir "$FXD/handshake_transformed.mlir" || fail "fixture copy"
if [ $ARM = sel ]; then GOT=$(sel_emit "$FXD/handshake_transformed.mlir"); else GOT=$(v32_emit "$FXD/handshake_transformed.mlir"); fi
[ "$GOT" = "$EXP" ] || fail "$K $FORM arm $ARM emits $GOT, the census (tasks.txt) says $EXP"
CACHE=research/data/autorw/cache_v11.tsv
[ -f "$CACHE" ] || fail "no $CACHE"
export CA_JOBS=2 DRAW_JOBS=2 PNR_TIMEOUT=21600 BDC_AUTO_REWRITES=0 CA_BENCHCAP=1 AUTO_TRIM=1 AUTO_TRIM_SCOPE=cycle AUTO_RACE_Z=4.5 AUTO_PROVED_RW=cache AUTO_OVERBUILD=3 AUTO_OVERBUILD_LATE=4 TRIM_STAGEFIX=1 AUTO_RACE_KEEP=1 AUTO_PROVED_RW_CACHE=$CACHE AUTO_LATE_AFTER_SEARCH=1 AUTO_GUARD_E=0.90,1.10 AUTO_RACE_KAPPA=0.13 BDC_MEM_FASTFALL=2 AUTO_TRIM_PORTS=1 AUTO_CKPT=1 AUTO_SEARCH_KEEPDEPTH=1 AUTO_SEARCH_OVERBUILD=4 BDC_SHIFT_MASK=1 DRAW_MODEL=m50 SUITE_CORNERS="slowmax meas" CA_CELL_BAND=m36 AUTO_PNR_RETRY=1 BDC_STORE_LOOPTOKEN=2 BDC_MEM_TOKLINK=1 BDC_STORE_LOOPTOKEN_FIFO=3 BDC_MEM_2PORT=1 BDC_STORE_OPLINK=2 BDC_MEM_TOKLINK_DEPTH=2 CA_PAD_STALL_PS=10 SUITE_NRUNS_NONDEGEN=1 AUTO_SEED_TRIES=1
export BDC_STORE_LOOPTOKEN_MC=1   # flow v24
# local start-tests only (a 3-core budget): fewer parallel workers; corner_audit's workers and the draws are deterministic
# subprocesses, so this moves no result (unset on the farm)
[ -n "${SEL_LOCAL_JOBS:-}" ] && export CA_JOBS=$SEL_LOCAL_JOBS DRAW_JOBS=$SEL_LOCAL_JOBS
echo "$RQ task $TASK: kernel $K seed $S form $FORM arm $ARM (flow v33 at $(git rev-parse --short HEAD 2>/dev/null)$([ $ARM = sel ] && echo " = HEAD^ + selinit_v33.patch $(md5sum < $D/selinit_v33.patch | cut -c1-8) committed locally, BDC_SEL_INIT=1"); v33_check ok; emits $GOT (census $EXP); fixture md5 $(md5sum < "$FXD/handshake_transformed.mlir" | cut -c1-8); nextpnr $(sha256sum "$NT/openxc7/bin/nextpnr-xilinx" | cut -c1-16))" > "$OUT/task.txt"
python3 research/tools/prof/phase_prof.py $$ "$OUT/phases.txt" 2 & PP=$!   # the task's time by phase
SUITE_TAG=$TAG research/tools/suite/suite_one.sh "$K" "$S" 4 4 > "$OUT/summary.txt" 2>&1
kill $PP 2>/dev/null; wait $PP 2>/dev/null
N=${TAG:-su}; T=${TAG:+_$TAG}
mkdir -p "$OUT/auto"
cp "$RUNS/suite/${K}_$S$T/"*.txt "$OUT/" 2>/dev/null
[ -d "$RUNS/auto/${N}_${K}_$S" ] && cp "$RUNS/auto/${N}_${K}_$S/"*.txt "$RUNS/auto/${N}_${K}_$S/"*.vh "$OUT/auto/" 2>/dev/null
rm -f "$OUT/auto/"place_*.txt "$OUT/auto/"stk_*.txt "$OUT/auto/"rck_*.txt "$OUT/auto/"dck_*.txt
cp "$RUNS/r/${N}_${K}_${S}_"*/fid/equiv.txt "$OUT/" 2>/dev/null
# what the routes were built from: each lane's head (the arm: the local selinit commit), the compiled netlist's md5, and per
# routed netlist the init links (the arm: one per converted loop header, as the census; the ctl: 0) and muxes
{ for l in "$RUNS"/wt/*; do [ -e "$l/.git" ] || continue; echo "lane $l head $(git -C "$l" log -1 --format='%h %s' 2>/dev/null) SEL_INIT-line: $(grep -c '^SEL_INIT = ' "$l/bdc/emit.py")"; done
  c=$RUNS/suite/${K}_$S$T/compile; [ -f "$c/kernel.v" ] && echo "form $FORM: compiled kernel.v md5 $(tail -n +2 "$c/kernel.v" | md5sum | cut -c1-8) (emission check $GOT)"
  for v in "$RUNS"/hw/*_${K}_${S}_*/${K}_kernel_bench.v; do [ -f "$v" ] && echo "$(basename "$(dirname "$v")") init links $(grep -cE '^ *bdc_pipe_init #' "$v") muxes $(grep -cE '^ *(bd_mux|bdc_muxn[0-9_]+) #' "$v")"; done; } > "$OUT/built_from.txt" 2>&1
cat "$OUT/result.txt" >> "$OUT/task.txt" 2>/dev/null
grep -q "status=" "$OUT/result.txt" 2>/dev/null || echo "status=FLOW-FAILED (suite_one.sh left no result line; summary.txt)" >> "$OUT/result.txt"
exit 0
