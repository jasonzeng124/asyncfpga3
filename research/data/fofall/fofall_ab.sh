#!/bin/bash
# fofall_ab.sh -- one task of the fork-output fast-fall A/B (research/data/fofall/README.md): the CURRENT flow's per-kernel
# step (flow v32 since the re-cut of 2026-12-23: research/data/v32/v32_code.sh's v32_check -- v30 + the x8 form + M3 +
# ADOPTED (ifconv, storeonly) -- on its nextpnr, npnr_a21, v32_tc) on one (kernel, seed), with
# arm fof = research/data/fofall/fofall.patch applied to this task's own checkout (bdc/emit.py: under BDC_AUTO a
# fork-output link -- ulink_<v>_folink, BDC_FORK_OUT_LINK's and BDC_RING_FUSE=2's -- takes the function's
# BDC_LINK_FASTFALL, i.e. rtl/bd_link.v RFAST wherever a bare link has it; rule F audits the drain) or arm ctl = the
# checkout as it is.
# The branch's bdc stays as it is: the patch is committed only in a private worktree of the task, so nothing else filed
# meanwhile builds it.  (divack_ab.sh's body, the same checks and export line; only the arm differs.)
# Task N = the N-th non-comment line of research/data/fofall/tasks.txt ("kernel seed set arm [form]").
# form (5th column, default main):
#   main: research/tools/suite/suite_x4.sh (x2, then x4 / p8 where the kernel has them; the faster PASSING one ships) with
#         the x8 form taken OUT of this task (its fixture removed from the task's own checkout): x2 + x4 + x8 does not fit
#         one 720-min task on several kernels (suite_x4.sh's header; u8_v30: x8 alone 2-10 h, 5 of 16 TIMEOUT at 720);
#   u8:   the x8 form alone, suite_one.sh with SUITE_TAG=u8 on the x8 fixture (as suite_x4.sh runs it; as
#         research/data/unroll8/u8_v30.sh and v32_build.sh's set f / v do).  fof_judge.py applies suite_x4.sh's rule to the
#         per-form lines (x8 tried after x4, only after a PASSING x2 route with rw=none, replaces the best so far only if it
#         PASSES, is rule-clean where that one is, and has a smaller lat_call_sum_ns) and judges the assembled shipped line.
# set h: a headline kernel (cloud/fixtures, the headline's export line, as research/data/unroll8/u8_v30.sh);
# set v: a validation kernel (research/data/validation/fixtures, cache_val.tsv, its vectors, as
#        research/data/validation/vbuild.sh), its fixtures put where suite_x4.sh reads a kernel's forms.
# The control of every (kernel, seed, form) is this request's ctl task of the same (kernel, seed, form), built from the
# SAME checkout without the patch.  v30's records (headline38/ours_v30.tsv, validation/table/ours_val.tsv) are a
# secondary reference only.  task.txt records which fast-fall rule the checkout's bdc has (v30's or ffm's).
RQ=${RQ:-fofall_ab}
set -uo pipefail
D=research/data/fofall
read -r K S SET ARM FORM < <(grep -v '^#' $D/tasks.txt | sed -n "${TASK}p")
FORM=${FORM:-main}
fail() { echo "status=FLOW-FAILED ($*)" > "$OUT/result.txt"; exit 0; }
[ -n "${K:-}" ] && [ -n "${S:-}" ] && [ -n "${SET:-}" ] && [ -n "${ARM:-}" ] || fail "no line $TASK in tasks.txt"
case $FORM in main|u8) ;; *) fail "form $FORM";; esac
rm -rf research/data/eventgraph/graphs/su_* research/data/eventgraph/graphs/u4_* research/data/eventgraph/graphs/p8_* research/data/eventgraph/graphs/u8_*   # flow v17: no committed graph files under a flow route's name
# the current flow: v32's code and nextpnr (research/data/v32/v32_code.sh, as research/data/v32/v32_build.sh checks them).
# v32_tc: TC = $SHARED/research_tc/npnr_a21 (sha e5015ac1c00ecc25, a21's legaliser literal, the sizer, the in-process
# re-place, cells/verify/toolchain.sh with BD_NPNR_REQUIRE=a21 into $OUT/toolchain.txt; BD_NPNR_REQUIRE stays exported so
# every toolchain.sh the step runs asks for a21 too).  v32_check: v30's code outside the candidates (trip fusion, sink
# classes, the lap cut, caps 128, v30's link fast fall -- no ffm), the x8 forms loop 'for f in u4:x4 u8:x8 p8:p8' and
# fixtures, and every emission / fixture / grep line of research/data/v32/fingerprints.txt (ADOPTED = ifconv,storeonly).
[ -f research/data/v32/v32_code.sh ] || fail "no research/data/v32/v32_code.sh: not flow v32's checkout"
mkdir -p "$RUNS"
. research/data/v32/v32_code.sh
v32_tc > "$RUNS/v32_tc.txt" 2>&1 || fail "$(head -1 "$RUNS/v32_tc.txt")"
NT=$TC
unset NEXTPNR_ASYNC_GRAPH BDC_LINK_FASTFALL BDC_FORK_OUT_FASTFALL
WHY=$(v32_check) || fail "not flow v32's code: $WHY"
if grep -q 'BDC_LINK_FASTFALL = not _auto.has_memory(func)' bdc/emit.py; then FF="v30 (no memory)"
elif grep -q '^        BDC_LINK_FASTFALL = True' bdc/emit.py; then FF="ffm (every function)"
else fail "bdc's BDC_AUTO fast-fall line is neither v30's nor ffm's"; fi
grep -q 'FORK_OUT_FASTFALL = BDC_LINK_FASTFALL' bdc/emit.py && fail "the checkout's bdc already has fofall: its ctl would not be the control"
case $ARM in
  fof) # The flow builds each route in its own lane worktree checked out at HEAD (research/tools/fifteen/lane2.sh), so an
       # uncommitted patch never reaches the netlist (ffm_ab, withdrawn: its local pilot built v30's sdf). As
       # research/tools/rebuild_prefix.sh does: a private worktree, the patch COMMITTED there (local only), and the flow
       # run from it, so its HEAD and every lane carry the patch.
       WT=$RUNS/wt_fof; rm -rf "$WT"; git worktree prune   # rm first: a rerun in the same RUNS left WT registered
       git worktree add -q --detach "$WT" HEAD > /dev/null 2>&1 || fail "worktree add"
       git -C "$WT" apply "$PWD/$D/fofall.patch" 2> "$OUT/patch.txt" || fail "fofall.patch does not apply"
       git -C "$WT" add bdc > /dev/null 2>&1 || fail "git add in $WT"
       git -C "$WT" -c user.name=fofall_ab -c user.email=fofall_ab@localhost commit -q -m "fofall.patch (local only)" \
         || fail "local commit of fofall.patch"
       mkdir -p "$WT/build"; if [ -d build/frontend ]; then cp -r build/frontend "$WT/build/"; else cp -r cloud/fixtures/frontend "$WT/build/frontend"; fi
       cd "$WT" || fail "cd $WT"
       rm -rf research/data/eventgraph/graphs/su_* research/data/eventgraph/graphs/u4_* research/data/eventgraph/graphs/p8_* research/data/eventgraph/graphs/u8_*
       grep -q '^        FORK_OUT_FASTFALL = BDC_LINK_FASTFALL' bdc/emit.py && grep -q 'global MERGE_OUT_LINK, MERGE_RES_LINK, FORK_OUT_LINK, BDC_LINK_FASTFALL, FORK_OUT_FASTFALL' bdc/emit.py \
         && [ -f bdc/test_fork_out_fastfall.py ] && git diff --quiet HEAD -- bdc && [ -z "$(git status --porcelain -- bdc)" ] \
         || fail "the arm's bdc is not committed with fofall.patch";;
  ctl) ;;
  *) fail "arm $ARM";;
esac
FXD=build/frontend/$K/comp
FXNOTE=""
case $SET in
  h) CACHE=research/data/autorw/cache_v11.tsv
     [ -f cloud/fixtures/frontend/$K/comp/handshake_transformed.mlir ] || fail "no fixture for $K"
     if ! cmp -s cloud/fixtures/frontend/$K/comp/handshake_transformed.mlir "$FXD/handshake_transformed.mlir" 2>/dev/null; then
       mkdir -p "$FXD" && cp cloud/fixtures/frontend/$K/comp/handshake_transformed.mlir "$FXD/" || fail "fixture refresh"
       FXNOTE=" (build/frontend/$K was not the fixture: refreshed from cloud/fixtures)"
     fi
     U8=cloud/fixtures/frontend_u8/$K/comp/handshake_transformed.mlir;;
  v) V=research/data/validation; CACHE=$V/autorw/cache_val.tsv
     # (no "is a suite kernel" refusal since the validation merge: research/data/validation/README.md "Merged into the suite")
     [ -f "$V/fixtures/frontend/$K/comp/handshake_transformed.mlir" ] || fail "no validation fixture for $K"
     rm -rf "$FXD" && mkdir -p "$FXD" && cp "$V"/fixtures/frontend/$K/comp/* "$FXD/" || fail "fixture copy"
     U8=$V/fixtures/frontend_u8/$K/comp/handshake_transformed.mlir
     for f in u4 p8; do   # the forms a main task tries (x8 is a task of its own, form u8), where suite_x4.sh looks for them
       [ -f "$V/fixtures/frontend_$f/$K/comp/handshake_transformed.mlir" ] || continue
       # since the merge the same file is committed there: then it must be byte-identical, else it is copied as before
       if [ -e cloud/fixtures/frontend_$f/$K/comp/handshake_transformed.mlir ]; then
         cmp -s "$V/fixtures/frontend_$f/$K/comp/handshake_transformed.mlir" cloud/fixtures/frontend_$f/$K/comp/handshake_transformed.mlir \
           || fail "cloud/fixtures/frontend_$f/$K differs from the validation fixture"
       else
         [ ! -e cloud/fixtures/frontend_$f/$K ] || fail "cloud/fixtures/frontend_$f/$K exists"
         mkdir -p cloud/fixtures/frontend_$f/$K/comp && cp "$V/fixtures/frontend_$f/$K/comp/handshake_transformed.mlir" cloud/fixtures/frontend_$f/$K/comp/ \
           || fail "$f fixture copy"
       fi
     done
     if [ -f "$V/vec/$K.hex" ]; then
       [ ! -e kernels/$K ] || fail "$K has a kernels/ dir and a validation vec"
       cp "$V/vec/$K.hex" research/data/suite/vec/$K.hex || fail "vec copy"
     fi;;
  *) fail "set $SET";;
esac
[ -f "$CACHE" ] || fail "no $CACHE"
case $FORM in
  main) # x8 is its own task: the step here tries x2, x4, p8 (suite_x4.sh tries a form whose cloud/fixtures file exists)
        rm -f cloud/fixtures/frontend_u8/$K/comp/handshake_transformed.mlir
        [ ! -e cloud/fixtures/frontend_u8/$K/comp/handshake_transformed.mlir ] || fail "x8 fixture still present in a main task";;
  u8)   [ -f "$U8" ] || fail "no x8 fixture for $K ($U8)"
        cp "$U8" "$FXD/handshake_transformed.mlir" || fail "x8 fixture copy";;
esac
# part B (a memory port): fofall follows the function's link fast fall, which a v30 checkout keeps off on memory
# functions, so there the arm would build the ctl's netlist; refused rather than run (README "The A/B")
if [ "${FF%% *}" = v30 ] && grep -q 'mem_controller' "$FXD/handshake_transformed.mlir"; then
  fail "memory kernel at a v30-fast-fall checkout: fofall changes nothing here (part B needs ffm.patch in the checkout)"
fi
export CA_JOBS=2 DRAW_JOBS=2 PNR_TIMEOUT=21600 BDC_AUTO_REWRITES=0 CA_BENCHCAP=1 AUTO_TRIM=1 AUTO_TRIM_SCOPE=cycle AUTO_RACE_Z=4.5 AUTO_PROVED_RW=cache AUTO_OVERBUILD=3 AUTO_OVERBUILD_LATE=4 TRIM_STAGEFIX=1 AUTO_RACE_KEEP=1 AUTO_PROVED_RW_CACHE=$CACHE AUTO_LATE_AFTER_SEARCH=1 AUTO_GUARD_E=0.90,1.10 AUTO_RACE_KAPPA=0.13 BDC_MEM_FASTFALL=2 AUTO_TRIM_PORTS=1 AUTO_CKPT=1 AUTO_SEARCH_KEEPDEPTH=1 AUTO_SEARCH_OVERBUILD=4 BDC_SHIFT_MASK=1 DRAW_MODEL=m50 SUITE_CORNERS="slowmax meas" CA_CELL_BAND=m36 AUTO_PNR_RETRY=1 BDC_STORE_LOOPTOKEN=2 BDC_MEM_TOKLINK=1 BDC_STORE_LOOPTOKEN_FIFO=3 BDC_MEM_2PORT=1 BDC_STORE_OPLINK=2 BDC_MEM_TOKLINK_DEPTH=2 CA_PAD_STALL_PS=10 SUITE_NRUNS_NONDEGEN=1 AUTO_SEED_TRIES=1
export BDC_STORE_LOOPTOKEN_MC=1   # flow v24
# local pilots only (a 3-core budget): fewer parallel workers; corner_audit's workers and the draws are deterministic
# subprocesses, so this moves no result (unset on the farm)
[ -n "${FOF_LOCAL_JOBS:-}" ] && export CA_JOBS=$FOF_LOCAL_JOBS DRAW_JOBS=$FOF_LOCAL_JOBS
echo "$RQ task $TASK: kernel $K seed $S set $SET arm $ARM form $FORM (flow v32 = v30 + x8 + M3 + $(head -1 research/data/v32/ADOPTED), v32_check ok, at $(git rev-parse --short HEAD 2>/dev/null)$([ $ARM = fof ] && echo " = HEAD^ + fofall.patch $(md5sum < $D/fofall.patch | cut -c1-8), committed locally"); fixture md5 $(md5sum < "$FXD/handshake_transformed.mlir" | cut -c1-8); nextpnr $(sha256sum "$NT/openxc7/bin/nextpnr-xilinx" | cut -c1-16); bdc fast fall $FF)$FXNOTE" > "$OUT/task.txt"
python3 research/tools/prof/phase_prof.py $$ "$OUT/phases.txt" 2 & PP=$!   # the task's time by phase
if [ $FORM = u8 ]; then SUITE_TAG=u8 research/tools/suite/suite_one.sh "$K" "$S" 4 4 > "$OUT/summary.txt" 2>&1
else research/tools/suite/suite_x4.sh "$K" "$S" 4 4 > "$OUT/summary.txt" 2>&1; fi
kill $PP 2>/dev/null; wait $PP 2>/dev/null
mkdir -p "$OUT/auto"
if [ $FORM = u8 ]; then   # the x8 run's files at the top (result.txt = the x8 line), its sizes in auto/u8 (fof_judge.py's maxline)
  cp "$RUNS/suite/${K}_${S}_u8/"*.txt "$OUT/" 2>/dev/null
  [ -d "$RUNS/auto/u8_${K}_$S" ] && { mkdir -p "$OUT/auto/u8"; cp "$RUNS/auto/u8_${K}_$S/"*.txt "$RUNS/auto/u8_${K}_$S/"*.vh "$OUT/auto/u8/" 2>/dev/null; }
  cp "$RUNS/r/u8_${K}_${S}_"*/fid/equiv.txt "$OUT/" 2>/dev/null
else
  cp "$RUNS/suite/${K}_$S/"*.txt "$OUT/" 2>/dev/null
  for t in u4 p8; do [ -d "$RUNS/suite/${K}_${S}_$t" ] && { mkdir -p "$OUT/$t"; cp "$RUNS/suite/${K}_${S}_$t/"*.txt "$OUT/$t/" 2>/dev/null; }; done
  for N in su u4 p8; do [ -d "$RUNS/auto/${N}_${K}_$S" ] && { mkdir -p "$OUT/auto/$N"; cp "$RUNS/auto/${N}_${K}_$S/"*.txt "$RUNS/auto/${N}_${K}_$S/"*.vh "$OUT/auto/$N/" 2>/dev/null; }; done
  cp "$RUNS/r/su_${K}_${S}_"*/fid/equiv.txt "$OUT/" 2>/dev/null
fi
rm -f "$OUT/auto/"*/place_*.txt "$OUT/auto/"*/stk_*.txt "$OUT/auto/"*/rck_*.txt "$OUT/auto/"*/dck_*.txt
# what the routes were built from: the lane's head and its fofall line, the compile steps' "fork out fast fall" lines, and
# per netlist built the fork-output links and how many carry RFAST (the arm: = the function's link fast fall, so every
# folink of a function without memory -- with ffm every function -- RFAST; the control: none)
{ for l in "$RUNS"/wt/sl_${K}_$S; do [ -d "$l" ] && echo "lane $l head $(git -C "$l" log -1 --format='%h %s' 2>/dev/null) fofall-line: $(grep -c '^        FORK_OUT_FASTFALL = BDC_LINK_FASTFALL' "$l/bdc/emit.py")"; done
  for t in "" _u4 _u8 _p8; do c=$RUNS/suite/${K}_$S$t/compile/log; [ -f "$c" ] && echo "form ${t:-_x2}: $(grep -h 'fork out fast fall\|link fast fall' "$c" | sed 's/merge out.res links.*fork out links \[[^]]*\];//' | sort -u | tr '\n' ' ')"; done
  for v in "$RUNS"/hw/*_${K}_${S}_*/${K}_kernel_bench.v; do [ -f "$v" ] && echo "$(basename "$(dirname "$v")") folinks: $(grep -c 'bd_link #(.*) ulink_.*_folink (' "$v") RFAST folinks: $(grep 'bd_link #(.*) ulink_.*_folink (' "$v" | grep -c 'RFAST(1)') RFAST/FASTFALL(1) all: $(grep -c 'RFAST(1)\|FASTFALL(1)' "$v")"; done; } > "$OUT/built_from.txt" 2>&1
cat "$OUT/result.txt" >> "$OUT/task.txt" 2>/dev/null
grep -q "status=" "$OUT/result.txt" 2>/dev/null || echo "status=FLOW-FAILED ($([ $FORM = u8 ] && echo suite_one.sh || echo suite_x4.sh) left no result line; summary.txt)" >> "$OUT/result.txt"
exit 0
