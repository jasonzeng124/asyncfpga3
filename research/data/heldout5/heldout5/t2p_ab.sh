#!/bin/bash
# t2p_ab.sh -- one task of the tree-store-on-port-B A/B (research/data/heldout5/README.md; helper heldout5, 2026-12-23),
# sel_ab.sh's frame (research/data/selab) at the CURRENT flow: v33's code (research/data/v33/v33_code.sh v33_check) + the
# landed rule set of the checkout, on its nextpnr npnr_a21 (v32_tc: e5015ac1c00ecc25, toolchain.sh with BD_NPNR_REQUIRE=a21),
# one (kernel, seed) in its shipped form (x2: test_memory_10 / test_memory_18 have no other form), with
#   arm t2p = research/data/heldout5/t2p.patch (bdc/mem.py emit_port_2p_arb + bdc/emit.py BDC_MEM_TREE2P: the tree chain
#             L L S that M3 latches puts its two loads on RAMB18 port A through bd_arbiter, the host slot outside it, and
#             its store alone on port B of bd_mem2p, unchanged) COMMITTED in a private worktree of the task,
#             BDC_MEM_TREE2P=1 exported;
#   arm ctl = the checkout as it is.
# The patch is committed only in the private worktree ($RUNS/wt_t2p): lane2.sh builds every route in a lane checked out at
# HEAD, so an uncommitted patch would build the control (ffm_ab's withdrawal).
# Task N = the N-th non-comment line of research/data/heldout5/tasks.txt ("kernel seed form arm", ab_pair_ctl.py's format);
# every t2p task's control is the ctl task on the next line. The emission each task must build is census.tsv's
# ("kernel form arm md5", v32_emit's environment, + BDC_MEM_TREE2P=1 for t2p); a task whose emission differs is refused
# (FLOW-FAILED), so the request builds what it says.
# Figure (owner 12-22 22:34 / 22:38 UTC, PROGRAM 4.1): kwin= (the GLS kernel window of the call set, ps) of the route as
# SHIPPED, from result.txt; lat_call_sum_ns beside it only. Read: python3 research/tools/ab_pair_ctl.py REQ
# research/data/heldout5 --kwin-only, plus the COLLISION grep of research/data/heldout5/README.md (decision test 1).
RQ=${RQ:-memtree2p_ab}
set -uo pipefail
D=research/data/heldout5
read -r K S FORM ARM < <(grep -v '^#' $D/tasks.txt | sed -n "${TASK}p")
fail() { echo "status=FLOW-FAILED ($*)" > "$OUT/result.txt"; exit 0; }
[ -n "${K:-}" ] && [ -n "${S:-}" ] && [ -n "${FORM:-}" ] && [ -n "${ARM:-}" ] || fail "no line $TASK in $D/tasks.txt"
[ "$FORM" = x2 ] || fail "form $FORM: this A/B builds x2 only"
EXP=$(awk -v k="$K" -v f="$FORM" -v a="$ARM" '$1 == k && $2 == f && $3 == a {print $4}' $D/census.tsv)
[ -n "$EXP" ] || fail "no census.tsv line for $K $FORM $ARM"
rm -rf research/data/eventgraph/graphs/su_* research/data/eventgraph/graphs/u4_* research/data/eventgraph/graphs/p8_* research/data/eventgraph/graphs/u8_*   # flow v17: no committed graph files under a flow route's name
[ -f research/data/v33/v33_code.sh ] || fail "no research/data/v33/v33_code.sh: not flow v33's checkout"
mkdir -p "$RUNS"
. research/data/v33/v33_code.sh
v32_tc > "$RUNS/v32_tc.txt" 2>&1 || fail "$(head -1 "$RUNS/v32_tc.txt")"
NT=$TC
unset NEXTPNR_ASYNC_GRAPH BDC_LINK_FASTFALL BDC_FORK_OUT_FASTFALL BDC_MEM_TREE2P BDC_SEL_INIT
WHY=$(v33_check) || fail "not flow v33's code: $WHY"
grep -q '^MEM_TREE2P = ' bdc/emit.py && fail "the checkout already has BDC_MEM_TREE2P: its ctl would not be the control"
# v32_emit (research/data/v32/v32_code.sh) with BDC_MEM_TREE2P=1: the arm's emission of a fixture
t2p_emit() {
  local FX=$1 W; W=$(mktemp -d "${TMPDIR:-/tmp}/t2pem.XXXXXX")
  ( unset BDC_LINK_FASTFALL BDC_FORK_OUT_FASTFALL BDC_SEL_INIT
    export BDC_AUTO_REWRITES=0 BDC_MEM_FASTFALL=2 BDC_SHIFT_MASK=1 BDC_STORE_LOOPTOKEN=2 BDC_MEM_TOKLINK=1 \
      BDC_STORE_LOOPTOKEN_FIFO=3 BDC_MEM_2PORT=1 BDC_STORE_OPLINK=2 BDC_MEM_TOKLINK_DEPTH=2 BDC_STORE_LOOPTOKEN_MC=1 BDC_MEM_TREE2P=1
    python3 bdc/auto.py "$FX" "$W/auto.mlir" > "$W/log" 2>&1 \
      && BDC_AUTO=1 python3 bdc/emit.py "$W/auto.mlir" --no-top -o "$W/kernel.v" >> "$W/log" 2>&1 ) \
    && tail -n +2 "$W/kernel.v" | md5sum | cut -c1-8 || echo FAIL
  rm -rf "$W"
}
case $ARM in
  t2p) WT=$RUNS/wt_t2p; rm -rf "$WT"; git worktree prune   # rm first: a rerun in the same RUNS left WT registered
       git worktree add -q --detach "$WT" HEAD > /dev/null 2>&1 || fail "worktree add"
       git -C "$WT" apply "$PWD/$D/t2p.patch" 2> "$OUT/patch.txt" || fail "t2p.patch does not apply"
       git -C "$WT" add -A bdc > /dev/null 2>&1 || fail "git add in $WT"
       git -C "$WT" -c user.name=t2p_ab -c user.email=t2p_ab@localhost commit -q -m "t2p.patch ($RQ, local only)" \
         || fail "local commit of t2p.patch"
       cd "$WT" || fail "cd $WT"
       rm -rf research/data/eventgraph/graphs/su_* research/data/eventgraph/graphs/u4_* research/data/eventgraph/graphs/p8_* research/data/eventgraph/graphs/u8_*
       grep -q '^MEM_TREE2P = ' bdc/emit.py && grep -q '^def emit_port_2p_arb' bdc/mem.py && git diff --quiet HEAD -- bdc \
         && [ -z "$(git status --porcelain -- bdc)" ] || fail "the arm's patch is not committed in $WT"
       # with the knob unset the arm's tree must still be flow v33 (the patch changes nothing until BDC_MEM_TREE2P=1)
       WHY=$(v33_check) || fail "the arm's tree, BDC_MEM_TREE2P unset, is not flow v33: $WHY"
       export BDC_MEM_TREE2P=1;;
  ctl) ;;
  *) fail "arm $ARM";;
esac
rm -rf build/frontend && mkdir -p build && cp -r cloud/fixtures/frontend build/frontend || fail "build/frontend"
FXD=build/frontend/$K/comp
[ -f "$FXD/handshake_transformed.mlir" ] || fail "no x2 fixture for $K"
if [ $ARM = t2p ]; then GOT=$(t2p_emit "$FXD/handshake_transformed.mlir"); else GOT=$(v32_emit "$FXD/handshake_transformed.mlir"); fi
[ "$GOT" = "$EXP" ] || fail "$K $FORM arm $ARM emits $GOT, the census (census.tsv) says $EXP"
CACHE=research/data/autorw/cache_v11.tsv
[ -f "$CACHE" ] || fail "no $CACHE"
export CA_JOBS=2 DRAW_JOBS=2 PNR_TIMEOUT=21600 BDC_AUTO_REWRITES=0 CA_BENCHCAP=1 AUTO_TRIM=1 AUTO_TRIM_SCOPE=cycle AUTO_RACE_Z=4.5 AUTO_PROVED_RW=cache AUTO_OVERBUILD=3 AUTO_OVERBUILD_LATE=4 TRIM_STAGEFIX=1 AUTO_RACE_KEEP=1 AUTO_PROVED_RW_CACHE=$CACHE AUTO_LATE_AFTER_SEARCH=1 AUTO_GUARD_E=0.90,1.10 AUTO_RACE_KAPPA=0.13 BDC_MEM_FASTFALL=2 AUTO_TRIM_PORTS=1 AUTO_CKPT=1 AUTO_SEARCH_KEEPDEPTH=1 AUTO_SEARCH_OVERBUILD=4 BDC_SHIFT_MASK=1 DRAW_MODEL=m50 SUITE_CORNERS="slowmax meas" CA_CELL_BAND=m36 AUTO_PNR_RETRY=1 BDC_STORE_LOOPTOKEN=2 BDC_MEM_TOKLINK=1 BDC_STORE_LOOPTOKEN_FIFO=3 BDC_MEM_2PORT=1 BDC_STORE_OPLINK=2 BDC_MEM_TOKLINK_DEPTH=2 CA_PAD_STALL_PS=10 SUITE_NRUNS_NONDEGEN=1 AUTO_SEED_TRIES=1
export BDC_STORE_LOOPTOKEN_MC=1   # flow v24
# local start-tests only (one shared core): fewer parallel workers; corner_audit's workers and the draws are deterministic
# subprocesses, so this moves no result (unset on the farm)
[ -n "${T2P_LOCAL_JOBS:-}" ] && export CA_JOBS=$T2P_LOCAL_JOBS DRAW_JOBS=$T2P_LOCAL_JOBS
echo "$RQ task $TASK: kernel $K seed $S form $FORM arm $ARM (flow v33 code at $(git rev-parse --short HEAD 2>/dev/null)$([ $ARM = t2p ] && echo " = HEAD^ + t2p.patch $(md5sum < $D/t2p.patch | cut -c1-8) committed locally, BDC_MEM_TREE2P=1"); $(bash research/tools/static/rule_code.sh 2>/dev/null | tail -1); v33_check ok; emits $GOT (census $EXP); fixture md5 $(md5sum < "$FXD/handshake_transformed.mlir" | cut -c1-8); nextpnr $(sha256sum "$NT/openxc7/bin/nextpnr-xilinx" | cut -c1-16))" > "$OUT/task.txt"
python3 research/tools/prof/phase_prof.py $$ "$OUT/phases.txt" 2 & PP=$!   # the task's time by phase
research/tools/suite/suite_one.sh "$K" "$S" 4 4 > "$OUT/summary.txt" 2>&1
kill $PP 2>/dev/null; wait $PP 2>/dev/null
N=su; T=
mkdir -p "$OUT/auto"
cp "$RUNS/suite/${K}_$S$T/"*.txt "$OUT/" 2>/dev/null
[ -d "$RUNS/auto/${N}_${K}_$S" ] && cp "$RUNS/auto/${N}_${K}_$S/"*.txt "$RUNS/auto/${N}_${K}_$S/"*.vh "$OUT/auto/" 2>/dev/null
rm -f "$OUT/auto/"place_*.txt "$OUT/auto/"stk_*.txt "$OUT/auto/"rck_*.txt "$OUT/auto/"dck_*.txt
cp "$RUNS/r/${N}_${K}_${S}_"*/fid/equiv.txt "$OUT/" 2>/dev/null
# decision test 1's collision check: every GLS log of the task (draws, corners, kwin) for the RAM models' COLLISION line
COL=$(grep -rlE '^ *RAMB18 COLLISION' "$RUNS" --include='*.log' --include='*.txt' 2>/dev/null | wc -l)
# what the routes were built from: each lane's head (the arm: the local t2p commit), the compiled netlist's md5, and per
# routed netlist its memory ports (the arm: one bdc_memport_2parb; the ctl: none)
{ for l in "$RUNS"/wt/*; do [ -e "$l/.git" ] || continue; echo "lane $l head $(git -C "$l" log -1 --format='%h %s' 2>/dev/null) MEM_TREE2P-line: $(grep -c '^MEM_TREE2P = ' "$l/bdc/emit.py")"; done
  c=$RUNS/suite/${K}_$S$T/compile; [ -f "$c/kernel.v" ] && echo "form $FORM: compiled kernel.v md5 $(tail -n +2 "$c/kernel.v" | md5sum | cut -c1-8) (emission check $GOT)"
  for v in "$RUNS"/hw/*_${K}_${S}_*/${K}_kernel_bench.v; do [ -f "$v" ] && echo "$(basename "$(dirname "$v")") 2parb ports $(grep -cE '^ *bdc_memport_2parb' "$v") bd_mem2p $(grep -c 'bd_mem2p #' "$v")"; done
  echo "files with a RAMB18 COLLISION line under RUNS: $COL"; } > "$OUT/built_from.txt" 2>&1
[ -f "$OUT/result.txt" ] && sed -i "1s/\$/ collision_files=$COL/" "$OUT/result.txt"
cat "$OUT/result.txt" >> "$OUT/task.txt" 2>/dev/null
grep -q "status=" "$OUT/result.txt" 2>/dev/null || echo "status=FLOW-FAILED (suite_one.sh left no result line; summary.txt)" >> "$OUT/result.txt"
exit 0
