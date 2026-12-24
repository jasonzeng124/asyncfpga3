#!/bin/bash
# pm_ab.sh -- one task of the P-marker A/B (research/data/pmarker/README.md "The A/B" and "Re-cut for flow v32"): the
# CURRENT flow's per-kernel step (flow v32 since the re-cut of 2026-12-23: research/data/v32/v32_code.sh's v32_check on its
# nextpnr npnr_a21, v32_tc; research/tools/suite/suite_x4.sh: x2, then x4 / p8 where the kernel has them -- the A/B's own
# forms: x8 is taken out of the task's checkout, README "Re-cut for flow v32" says why --, the faster PASSING one ships) on one
# (kernel, seed), with arm pm = research/data/pmarker/pmarker.patch on this checkout (research/tools/auto/pmark.py +
# auto_size.sh: the search's ship decision and each trim round compare two routes on ONE quantity -- P when both P's were
# read on one loop, else the latency per call), or arm ctl = the checkout as it is. Every arm task has a ctl task of the
# same (kernel, seed) in the same request, so both build at the same checkout. The fixtures, bdc and every build are the
# checkout's in both arms: the patch changes no route, only which route ships, and only at a comparison whose two P's
# are not shown to be periods of one loop (the arm's auto log.txt says so on a "NOT one loop" line). A pair with no such
# line must therefore be the same task twice (same sdf, same lat_call_sum_ns): research/data/pmarker/pm_judge.py checks it.
# The patch is committed only in a private worktree of the task ($RUNS/wt_pm, as research/data/ifconv/if_ab.sh), so its
# HEAD and every lane (lane2.sh: HEAD, build/frontend copied from it) carry it and nothing else filed meanwhile does.
# Task N = the N-th non-comment line of research/data/pmarker/tasks.txt ("kernel seed set arm").
# set h: a headline kernel (cloud/fixtures, cache_v11.tsv, as research/data/ffmem/ffm_ab.sh's set h);
# set v: a validation kernel (research/data/validation/fixtures, cache_val.tsv, as research/data/validation/vbuild.sh).
RQ=${RQ:-pm_ab}
set -uo pipefail
D=research/data/pmarker
read -r K S SET ARM < <(grep -v '^#' $D/tasks.txt | sed -n "${TASK}p")
fail() { echo "status=FLOW-FAILED ($*)" > "$OUT/result.txt"; exit 0; }
[ -n "${K:-}" ] && [ -n "${S:-}" ] && [ -n "${SET:-}" ] && [ -n "${ARM:-}" ] || fail "no line $TASK in tasks.txt"
rm -rf research/data/eventgraph/graphs/su_* research/data/eventgraph/graphs/u4_* research/data/eventgraph/graphs/p8_* research/data/eventgraph/graphs/u8_*   # flow v17: no committed graph files under a flow route's name
# the current flow: v32's code and nextpnr (research/data/v32/v32_code.sh, as research/data/v32/v32_build.sh checks them).
# v32_tc: TC = $SHARED/research_tc/npnr_a21 (sha e5015ac1c00ecc25, a21's legaliser literal, the sizer, the in-process
# re-place, toolchain.sh with BD_NPNR_REQUIRE=a21 into $OUT/toolchain.txt; BD_NPNR_REQUIRE stays exported for the step).
# v32_check: v30's code outside the candidates, the x8 forms loop and fixtures, every emit / fixture / grep line of
# research/data/v32/fingerprints.txt (ADOPTED = ifconv,storeonly).
[ -f research/data/v32/v32_code.sh ] || fail "no research/data/v32/v32_code.sh: not flow v32's checkout"
mkdir -p "$RUNS"
. research/data/v32/v32_code.sh
v32_tc > "$RUNS/v32_tc.txt" 2>&1 || fail "$(head -1 "$RUNS/v32_tc.txt")"
NT=$TC
unset NEXTPNR_ASYNC_GRAPH BDC_LINK_FASTFALL
WHY=$(v32_check) || fail "not flow v32's code: $WHY"
# the checkout must not have the fix already (its ctl would not be the control), and must still compare P as one number
[ ! -e research/tools/auto/pmark.py ] && grep -q '\[ "\$P3" -lt "\$P0" \]' research/tools/auto/auto_size.sh \
  && grep -q '\[ "\$pnow" -ge "\$pprev" \]' research/tools/auto/auto_size.sh \
  || fail "the checkout's auto_size.sh is not the one pmarker.patch fixes: its ctl would not be the control"
case $SET in
  h) cut -f4 research/data/headline38/ours_u8m.tsv | grep -qx "$K" || fail "$K is not a headline kernel (headline38/ours_u8m.tsv, flow v32's rows)"
     [ -f cloud/fixtures/frontend/$K/comp/handshake_transformed.mlir ] || fail "no fixture for $K";;
  v) # (no "is a suite kernel" refusal: research filed this after preparing the validation merge, suitejoin2.patch, which
     # lists the 21 in kernels.txt; research/data/validation/merge/suitejoin2_abguards.patch made the same change to fofall / divack3)
     [ -f research/data/validation/fixtures/frontend/$K/comp/handshake_transformed.mlir ] || fail "no validation fixture for $K";;
  *) fail "set $SET";;
esac
PNOTE=""
case $ARM in
  pm) WT=$RUNS/wt_pm; git worktree prune; rm -rf "$WT"
      git worktree add -q --detach "$WT" HEAD > /dev/null 2>&1 || fail "worktree add"
      git -C "$WT" apply "$PWD/$D/pmarker.patch" 2> "$OUT/patch.txt" || fail "pmarker.patch does not apply"
      git -C "$WT" add -A research/tools/auto > /dev/null 2>&1 || fail "git add in $WT"
      git -C "$WT" -c user.name=pm_ab -c user.email=pm_ab@localhost commit -q -m "pmarker.patch (pm_ab, local only)" \
        || fail "local commit of pmarker.patch"
      mkdir -p "$WT/build"; if [ -d build/frontend ]; then cp -r build/frontend "$WT/build/"; else cp -r cloud/fixtures/frontend "$WT/build/frontend"; fi
      cd "$WT" || fail "cd $WT"
      rm -rf research/data/eventgraph/graphs/su_* research/data/eventgraph/graphs/u4_* research/data/eventgraph/graphs/p8_* research/data/eventgraph/graphs/u8_*
      [ -x research/tools/auto/pmark.py ] && grep -q 'pm_lower "\$LC3" "\$X"' research/tools/auto/auto_size.sh \
        && git diff --quiet HEAD -- research/tools/auto || fail "the arm's pmarker.patch is not committed in $WT"
      PNOTE=" = HEAD^ + pmarker.patch $(md5sum < $D/pmarker.patch | cut -c1-8), committed locally";;
  ctl) ;;
  *) fail "arm $ARM";;
esac
# the kernel's fixtures, the same in both arms (the arm runs this in its worktree, the ctl in the checkout)
FXD=build/frontend/$K/comp
FXNOTE=""
case $SET in
  h) CACHE=research/data/autorw/cache_v11.tsv
     if ! cmp -s cloud/fixtures/frontend/$K/comp/handshake_transformed.mlir "$FXD/handshake_transformed.mlir" 2>/dev/null; then
       mkdir -p "$FXD" && cp cloud/fixtures/frontend/$K/comp/handshake_transformed.mlir "$FXD/" || fail "fixture refresh"
       FXNOTE=" (build/frontend/$K was not the fixture: refreshed from cloud/fixtures)"
     fi;;
  v) V=research/data/validation; CACHE=$V/autorw/cache_val.tsv
     rm -rf "$FXD" && mkdir -p "$FXD" && cp "$V"/fixtures/frontend/$K/comp/* "$FXD/" || fail "fixture copy"
     for f in u4 p8; do   # the A/B's own forms (x8 not tried), where suite_x4.sh looks for them
       [ -f "$V/fixtures/frontend_$f/$K/comp/handshake_transformed.mlir" ] || continue
       # after the merge the same file is committed there: then it must be byte-identical, else it is copied as before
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
esac
[ -f "$CACHE" ] || fail "no $CACHE"
# the A/B's own forms (x2, x4, p8): the x8 fixture is taken out of this task's checkout, so suite_x4.sh does not try x8
# (README "Re-cut for flow v32": the kernels and the PREDICTION come from P-level jumps on x2 / x4 routes; fold64 x8 never
# finished inside 720 min; x8 decisions under the patch are NOT judged here). set v copies only u4 / p8 (edn_fir's
# validation frontend_u8 is never put where suite_x4.sh looks).
rm -f cloud/fixtures/frontend_u8/$K/comp/handshake_transformed.mlir
[ ! -e cloud/fixtures/frontend_u8/$K/comp/handshake_transformed.mlir ] || fail "x8 fixture still present"
export CA_JOBS=2 DRAW_JOBS=2 PNR_TIMEOUT=21600 BDC_AUTO_REWRITES=0 CA_BENCHCAP=1 AUTO_TRIM=1 AUTO_TRIM_SCOPE=cycle AUTO_RACE_Z=4.5 AUTO_PROVED_RW=cache AUTO_OVERBUILD=3 AUTO_OVERBUILD_LATE=4 TRIM_STAGEFIX=1 AUTO_RACE_KEEP=1 AUTO_PROVED_RW_CACHE=$CACHE AUTO_LATE_AFTER_SEARCH=1 AUTO_GUARD_E=0.90,1.10 AUTO_RACE_KAPPA=0.13 BDC_MEM_FASTFALL=2 AUTO_TRIM_PORTS=1 AUTO_CKPT=1 AUTO_SEARCH_KEEPDEPTH=1 AUTO_SEARCH_OVERBUILD=4 BDC_SHIFT_MASK=1 DRAW_MODEL=m50 SUITE_CORNERS="slowmax meas" CA_CELL_BAND=m36 AUTO_PNR_RETRY=1 BDC_STORE_LOOPTOKEN=2 BDC_MEM_TOKLINK=1 BDC_STORE_LOOPTOKEN_FIFO=3 BDC_MEM_2PORT=1 BDC_STORE_OPLINK=2 BDC_MEM_TOKLINK_DEPTH=2 CA_PAD_STALL_PS=10 SUITE_NRUNS_NONDEGEN=1 AUTO_SEED_TRIES=1
export BDC_STORE_LOOPTOKEN_MC=1   # flow v24
echo "$RQ task $TASK: kernel $K seed $S set $SET arm $ARM (flow v32 = v30 + x8 + M3 + $(head -1 research/data/v32/ADOPTED), v32_check ok, x8 not tried, at $(git rev-parse --short HEAD 2>/dev/null)$PNOTE; fixture md5 $(md5sum < "$FXD/handshake_transformed.mlir" | cut -c1-8); memo $CACHE; nextpnr $(sha256sum "$NT/openxc7/bin/nextpnr-xilinx" | cut -c1-16))$FXNOTE" > "$OUT/task.txt"
python3 research/tools/prof/phase_prof.py $$ "$OUT/phases.txt" 2 & PP=$!   # the task's time by phase
research/tools/suite/suite_x4.sh "$K" "$S" 4 4 > "$OUT/summary.txt" 2>&1
kill $PP 2>/dev/null; wait $PP 2>/dev/null
mkdir -p "$OUT/auto"
cp "$RUNS/suite/${K}_$S/"*.txt "$OUT/" 2>/dev/null
for t in u4 p8; do [ -d "$RUNS/suite/${K}_${S}_$t" ] && { mkdir -p "$OUT/$t"; cp "$RUNS/suite/${K}_${S}_$t/"*.txt "$OUT/$t/" 2>/dev/null; }; done
for N in su u4 p8; do [ -d "$RUNS/auto/${N}_${K}_$S" ] && { mkdir -p "$OUT/auto/$N"; cp "$RUNS/auto/${N}_${K}_$S/"*.txt "$RUNS/auto/${N}_${K}_$S/"*.vh "$OUT/auto/$N/" 2>/dev/null; }; done
rm -f "$OUT/auto/"*/place_*.txt "$OUT/auto/"*/stk_*.txt "$OUT/auto/"*/rck_*.txt "$OUT/auto/"*/dck_*.txt
cp "$RUNS/r/su_${K}_${S}_"*/fid/equiv.txt "$OUT/" 2>/dev/null
# what the routes were built from: the lane's head (the arm: the local pmarker commit) and whether its auto_size.sh has the fix
{ for l in "$RUNS"/wt/sl_${K}_$S*; do [ -d "$l" ] && echo "lane $l head $(git -C "$l" log -1 --format='%h %s' 2>/dev/null) pmark.py: $([ -f "$l/research/tools/auto/pmark.py" ] && echo present || echo absent)"; done
  echo "this task's auto_size.sh: $(md5sum < research/tools/auto/auto_size.sh | cut -c1-8) pmark.py: $([ -f research/tools/auto/pmark.py ] && echo present || echo absent)"
  grep -h "P markers:" "$RUNS"/auto/*_${K}_$S/log.txt 2>/dev/null; } > "$OUT/built_from.txt" 2>&1
cat "$OUT/result.txt" >> "$OUT/task.txt" 2>/dev/null
grep -q "status=" "$OUT/result.txt" 2>/dev/null || echo "status=FLOW-FAILED (suite_x4.sh left no result line; summary.txt)" >> "$OUT/result.txt"
exit 0
