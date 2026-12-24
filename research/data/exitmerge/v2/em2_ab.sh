#!/bin/bash
# em2_ab.sh -- one task of the exit-merge v2 A/B (research/data/exitmerge/v2/README.md "The A/B"; exitwide helper
# 2026-12-22: research/data/exitmerge/em_ab.sh with v2's patch, fixtures, tasks and memo, nothing else changed): the flow's
# per-kernel step (research/tools/suite/suite_x4.sh: x2, then each other form the kernel has, the faster PASSING one
# ships) on one (kernel, seed), with arm em = the kernel's fixtures as HEAD's frontend +
# research/data/exitmerge/v2/fe_exitmerge_v2.patch makes them with FE_EXITMERGE=1 (bdc/fe_exitmerge.py v2 =
# bdc/frontend.sh step 4h: a break loop's latch of total pure ops folded into its header, one exit steer per trip), or
# arm ctl = the checkout as it is. Every arm task has a ctl task of the same (kernel, seed)
# in the same request, so both build at the same checkout (whatever bdc it has: v30, or v30 + ffm; task.txt says which).
# The farm has no Dynamatic (cloud/setup-toolchain.sh), so no task can run the frontend: the arm's fixtures were made by
# research/data/exitmerge/v2/gen_fx.sh with Dynamatic's build (gen_fx.txt: x2 = fixtures_x2/K; u4 / p8 kept in fixtures_u4 /
# fixtures_p8 only where they differ from x2; and HEAD's frontend without the patch remakes every control fixture of these
# kernels byte for byte, so the arm differs from the control by step 4h alone).
# bdc and the rest of the flow are the checkout's. The patch and the arm's fixtures are committed only in a private
# worktree of the task ($RUNS/wt_em, as research/data/ifconv/if_ab.sh), so its HEAD and every lane (lane2.sh: HEAD,
# build/frontend copied from it) carry them and nothing else filed meanwhile does.
# Task N = the N-th non-comment line of research/data/exitmerge/v2/tasks.txt ("kernel seed set arm"); task N + 6 is task N's ctl.
# set h: a headline kernel (cloud/fixtures, cache_v11.tsv, as research/data/ffmem/ffm_ab.sh's set h);
# set v: a validation kernel (research/data/validation/fixtures, cache_val.tsv, as research/data/validation/vbuild.sh);
# set s: a suite kernel outside the headline 37 (research/tools/suite/kernels.txt, cloud/fixtures, cache_v11.tsv).
# Arm em reads research/data/exitmerge/v2/cache_em.tsv = cache_val.tsv (itself cache_v11.tsv + the validation rows) + one row
# "none ... exitmerge_v2" per arm fixture: no proved rewrite, the fixture as it is (as ifconv's cache_if.tsv; the control's
# rows for these kernels are none too).
RQ=${RQ:-em2_ab}
set -uo pipefail
D=research/data/exitmerge/v2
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
unset NEXTPNR_ASYNC_GRAPH BDC_LINK_FASTFALL FE_EXITMERGE FE_EXITMERGE_NEG
# flow v30's code, or a later flow that keeps it (as if_ab.sh / ffm_ab.sh check it)
grep -q "^TRIP_FUSE = True" bdc/emit.py && grep -q "^def _sink_classes" bdc/emit.py \
  && grep -q "The lap cut (the rule since flow v29" cells/verify/skew.py && ! grep -q 'X4_ALWAYS:-0' research/tools/suite/suite_x4.sh \
  && grep -q 'BDC_MAX_FUSE_NODES", "128"' bdc/emit.py && grep -q 'for f in u4:x4 p8:p8' research/tools/suite/suite_x4.sh \
  || fail "not flow v30's code"
# which fast fall the checkout's bdc has (arm and ctl of a pair build at the same checkout, so this names, not gates)
if grep -q 'BDC_LINK_FASTFALL = not _auto.has_memory(func)' bdc/emit.py; then FF="v30 (no link / mux fast fall on memory kernels)"
elif grep -q '        BDC_LINK_FASTFALL = True' bdc/emit.py; then FF="ffm (link / mux fast fall on memory kernels too)"
else fail "bdc's BDC_AUTO fast-fall line is neither v30's nor ffm's"; fi
[ ! -e bdc/fe_exitmerge.py ] && ! grep -q 'fe_exitmerge' bdc/frontend.sh || fail "the checkout's frontend already has step 4h: its ctl would not be the control"
case $SET in
  h) cut -f4 research/data/headline38/ours_v30.tsv | grep -qx "$K" || fail "$K is not a headline kernel"
     [ -f cloud/fixtures/frontend/$K/comp/handshake_transformed.mlir ] || fail "no fixture for $K";;
  s) grep -qx "$K" research/tools/suite/kernels.txt || fail "$K is not in research/tools/suite/kernels.txt"
     cut -f4 research/data/headline38/ours_v30.tsv | grep -qx "$K" && fail "$K is a headline kernel (set h)"
     [ -f cloud/fixtures/frontend/$K/comp/handshake_transformed.mlir ] || fail "no fixture for $K";;
  v) grep -qx "$K" research/tools/suite/kernels.txt && fail "$K is a suite kernel"
     [ -f research/data/validation/fixtures/frontend/$K/comp/handshake_transformed.mlir ] || fail "no validation fixture for $K";;
  *) fail "set $SET";;
esac
FXD=build/frontend/$K/comp
case $ARM in
  em) [ -f $D/fixtures_x2/$K/handshake_transformed.mlir ] || fail "no arm fixture $D/fixtures_x2/$K"
      grep -q "^$K x2 md5=[0-9a-f]* .*SAME-as-fixtures_x2" $D/gen_fx.txt || fail "gen_fx.txt has no check of $K's x2"
      WT=$RUNS/wt_em; git worktree prune; rm -rf "$WT"
      git worktree add -q --detach "$WT" HEAD > /dev/null 2>&1 || fail "worktree add"
      git -C "$WT" apply "$PWD/$D/fe_exitmerge_v2.patch" 2> "$OUT/patch.txt" || fail "fe_exitmerge_v2.patch does not apply"
      # the arm's forms where suite_x4.sh and suite_one.sh read them; a form dir the control has and the arm's frontend
      # does not make (same as its x2) is removed, as the flow would not have it
      for f in x2 u4 p8; do
        if [ $f = x2 ]; then FD=cloud/fixtures/frontend/$K; else FD=cloud/fixtures/frontend_$f/$K; fi
        rm -rf "${WT:?}/$FD"
        [ -f $D/fixtures_$f/$K/handshake_transformed.mlir ] || continue
        mkdir -p "$WT/$FD/comp" && cp $D/fixtures_$f/$K/handshake_transformed.mlir "$WT/$FD/comp/" || fail "arm fixture $f copy"
      done
      git -C "$WT" add -A bdc cloud/fixtures > /dev/null 2>&1 || fail "git add in $WT"
      git -C "$WT" -c user.name=em_ab -c user.email=em_ab@localhost commit -q -m "fe_exitmerge_v2.patch + $K's arm fixtures (em2_ab, local only)" \
        || fail "local commit of fe_exitmerge_v2.patch"
      cd "$WT" || fail "cd $WT"
      rm -rf research/data/eventgraph/graphs/su_* research/data/eventgraph/graphs/u4_* research/data/eventgraph/graphs/p8_* research/data/eventgraph/graphs/u8_*
      [ -f bdc/fe_exitmerge.py ] && grep -q 'python3 bdc/fe_exitmerge.py' bdc/frontend.sh && git diff --quiet HEAD -- bdc cloud/fixtures \
        || fail "the arm's step 4h is not committed in $WT"
      rm -rf build/frontend; mkdir -p build; cp -r cloud/fixtures/frontend build/frontend || fail "build/frontend"
      cmp -s $D/fixtures_x2/$K/handshake_transformed.mlir "$FXD/handshake_transformed.mlir" || fail "build/frontend/$K is not the arm's x2"
      CACHE=$D/cache_em.tsv
      head -n "$(wc -l < research/data/validation/autorw/cache_val.tsv)" $CACHE | cmp -s - research/data/validation/autorw/cache_val.tsv \
        || fail "cache_em.tsv does not start with cache_val.tsv"
      FXNOTE=" arm forms: x2 $(md5sum < "$FXD/handshake_transformed.mlir" | cut -c1-8)$(for f in u4 p8; do [ -f cloud/fixtures/frontend_$f/$K/comp/handshake_transformed.mlir ] && echo -n " $f $(md5sum < cloud/fixtures/frontend_$f/$K/comp/handshake_transformed.mlir | cut -c1-8)"; done)"
      if [ $SET = v ] && [ -f research/data/validation/vec/$K.hex ]; then
        [ ! -e kernels/$K ] || fail "$K has a kernels/ dir and a validation vec"
        cp research/data/validation/vec/$K.hex research/data/suite/vec/$K.hex || fail "vec copy"
      fi;;
  ctl) FXNOTE=""
      case $SET in
        h|s) CACHE=research/data/autorw/cache_v11.tsv
           if ! cmp -s cloud/fixtures/frontend/$K/comp/handshake_transformed.mlir "$FXD/handshake_transformed.mlir" 2>/dev/null; then
             mkdir -p "$FXD" && cp cloud/fixtures/frontend/$K/comp/handshake_transformed.mlir "$FXD/" || fail "fixture refresh"
             FXNOTE=" (build/frontend/$K was not the fixture: refreshed from cloud/fixtures)"
           fi;;
        v) V=research/data/validation; CACHE=$V/autorw/cache_val.tsv
           rm -rf "$FXD" && mkdir -p "$FXD" && cp "$V"/fixtures/frontend/$K/comp/* "$FXD/" || fail "fixture copy"
           for f in u4 p8; do   # the forms v30 tries, where suite_x4.sh looks for them
             [ -f "$V/fixtures/frontend_$f/$K/comp/handshake_transformed.mlir" ] || continue
             [ ! -e cloud/fixtures/frontend_$f/$K ] || fail "cloud/fixtures/frontend_$f/$K exists"
             mkdir -p cloud/fixtures/frontend_$f/$K/comp && cp "$V/fixtures/frontend_$f/$K/comp/handshake_transformed.mlir" cloud/fixtures/frontend_$f/$K/comp/ \
               || fail "$f fixture copy"
           done
           if [ -f "$V/vec/$K.hex" ]; then
             [ ! -e kernels/$K ] || fail "$K has a kernels/ dir and a validation vec"
             cp "$V/vec/$K.hex" research/data/suite/vec/$K.hex || fail "vec copy"
           fi;;
      esac;;
  *) fail "arm $ARM";;
esac
[ -f "$CACHE" ] || fail "no $CACHE"
export CA_JOBS=2 DRAW_JOBS=2 PNR_TIMEOUT=21600 BDC_AUTO_REWRITES=0 CA_BENCHCAP=1 AUTO_TRIM=1 AUTO_TRIM_SCOPE=cycle AUTO_RACE_Z=4.5 AUTO_PROVED_RW=cache AUTO_OVERBUILD=3 AUTO_OVERBUILD_LATE=4 TRIM_STAGEFIX=1 AUTO_RACE_KEEP=1 AUTO_PROVED_RW_CACHE=$CACHE AUTO_LATE_AFTER_SEARCH=1 AUTO_GUARD_E=0.90,1.10 AUTO_RACE_KAPPA=0.13 BDC_MEM_FASTFALL=2 AUTO_TRIM_PORTS=1 AUTO_CKPT=1 AUTO_SEARCH_KEEPDEPTH=1 AUTO_SEARCH_OVERBUILD=4 BDC_SHIFT_MASK=1 DRAW_MODEL=m50 SUITE_CORNERS="slowmax meas" CA_CELL_BAND=m36 AUTO_PNR_RETRY=1 BDC_STORE_LOOPTOKEN=2 BDC_MEM_TOKLINK=1 BDC_STORE_LOOPTOKEN_FIFO=3 BDC_MEM_2PORT=1 BDC_STORE_OPLINK=2 BDC_MEM_TOKLINK_DEPTH=2 CA_PAD_STALL_PS=10 SUITE_NRUNS_NONDEGEN=1 AUTO_SEED_TRIES=1
export BDC_STORE_LOOPTOKEN_MC=1   # flow v24
echo "$RQ task $TASK: kernel $K seed $S set $SET arm $ARM (flow at $(git rev-parse --short HEAD 2>/dev/null)$([ $ARM = em ] && echo " = HEAD^ + fe_exitmerge_v2.patch $(md5sum < $D/fe_exitmerge_v2.patch | cut -c1-8) + the arm's fixtures, committed locally"); fixture md5 $(md5sum < "$FXD/handshake_transformed.mlir" | cut -c1-8); memo $CACHE; bdc fast fall $FF; nextpnr $(sha256sum "$NT/openxc7/bin/nextpnr-xilinx" | cut -c1-16))$FXNOTE" > "$OUT/task.txt"
python3 research/tools/prof/phase_prof.py $$ "$OUT/phases.txt" 2 & PP=$!   # the task's time by phase
research/tools/suite/suite_x4.sh "$K" "$S" 4 4 > "$OUT/summary.txt" 2>&1
kill $PP 2>/dev/null; wait $PP 2>/dev/null
mkdir -p "$OUT/auto"
cp "$RUNS/suite/${K}_$S/"*.txt "$OUT/" 2>/dev/null
for t in u4 p8; do [ -d "$RUNS/suite/${K}_${S}_$t" ] && { mkdir -p "$OUT/$t"; cp "$RUNS/suite/${K}_${S}_$t/"*.txt "$OUT/$t/" 2>/dev/null; }; done
for N in su u4 p8; do [ -d "$RUNS/auto/${N}_${K}_$S" ] && { mkdir -p "$OUT/auto/$N"; cp "$RUNS/auto/${N}_${K}_$S/"*.txt "$RUNS/auto/${N}_${K}_$S/"*.vh "$OUT/auto/$N/" 2>/dev/null; }; done
rm -f "$OUT/auto/"*/place_*.txt "$OUT/auto/"*/stk_*.txt "$OUT/auto/"*/rck_*.txt "$OUT/auto/"*/dck_*.txt
cp "$RUNS/r/su_${K}_${S}_"*/fid/equiv.txt "$OUT/" 2>/dev/null
# what the routes were built from: the lane's head and frontend, the fixture each form's compile read, and the steers
# (cond_br) in bdc's input (the arm must show the local exitmerge commit, fe_exitmerge.py and the arm fixture's cond_br
# count, gen_fx.txt -- prime: 12, as many as the control, because the exit block X's dispatch steer takes the place of the
# latch's back steer; ns_search: 35, the control 34, as v1's arm in loopexit_ab: v2 == v1 there)
{ for l in "$RUNS"/wt/sl_${K}_$S; do [ -d "$l" ] && echo "lane $l head $(git -C "$l" log -1 --format='%h %s' 2>/dev/null) fe_exitmerge.py: $([ -f "$l/bdc/fe_exitmerge.py" ] && echo present || echo absent); its build/frontend/$K md5 $(md5sum < "$l/build/frontend/$K/comp/handshake_transformed.mlir" | cut -c1-8)"; done
  for t in "" _u4 _p8; do c=$RUNS/suite/${K}_$S$t/compile; [ -f "$c/auto.mlir" ] && echo "form ${t:-_x2}: compile read cond_br $(grep -c ' = cond_br ' "$c/auto.mlir"), control_merge $(grep -c 'control_merge \[' "$c/auto.mlir")"; done
  for v in "$RUNS"/hw/*_${K}_${S}_*/${K}_kernel_bench.v; do [ -f "$v" ] && echo "$(basename "$(dirname "$v")") netlist bd_cond_br instances: $(grep -c '^ *bd_cond_br\|^ *bdc_cond_br\|cond_br.* u_\| cond_br[0-9]* *(' "$v")"; done; } > "$OUT/built_from.txt" 2>&1
cat "$OUT/result.txt" >> "$OUT/task.txt" 2>/dev/null
grep -q "status=" "$OUT/result.txt" 2>/dev/null || echo "status=FLOW-FAILED (suite_x4.sh left no result line; summary.txt)" >> "$OUT/result.txt"
exit 0
