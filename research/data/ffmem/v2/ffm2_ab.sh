#!/bin/bash
# ffm2_ab.sh -- one task of the memory fast-fall v2 A/B (research/data/ffmem/v2/README.md "The A/B", section 7 "Re-cut for
# flow v32"): the CURRENT flow's per-kernel step (flow v32: research/data/v32/v32_code.sh's v32_check on its nextpnr
# npnr_a21, v32_tc; research/tools/suite/suite_x4.sh: x2, then x4 / p8 where the kernel has them -- none of the 10 has an
# x8 fixture where suite_x4.sh looks; the faster PASSING one ships) on one
# (kernel, seed), in a private worktree of this checkout ($RUNS/wt_ffm2, as research/data/pmarker/pm_ab.sh / ffmem's
# ffm_ab.sh: the lanes, lane2.sh, check out that worktree's HEAD, so a patch must be COMMITTED there to reach a netlist):
#   ctl  = this checkout [+ research/data/pmarker/pmarker.patch, committed, when the checkout does not have it yet]
#   ffm2 = ctl + research/data/ffmem/v2/ffm2.patch (bdc/emit.py: BDC_AUTO's link / mux fast fall on memory functions too,
#          where bdc/mem.py's station premise holds; + bdc/test_mem_fastfall.py), committed.
# Why pmarker in both arms: ffm_ab2's edn_fir 1.049 was auto_size.sh comparing P read on two loop levels (firffm), which
# pmarker.patch fixes; without it the arm's search refuses its faster route (research/data/ffmem/README.md, firffm).
# Every arm task N has its ctl (same kernel, seed) in the same request, so both build at the same checkout.
# Task N = the N-th non-comment line of research/data/ffmem/v2/tasks.txt ("kernel seed set arm").
# set h: a headline kernel (cloud/fixtures, cache_v11.tsv); set v: a validation kernel (research/data/validation/fixtures,
# cache_val.tsv), before or after the validation join (suitejoin2.patch), as pm_ab.sh's set v.
RQ=${RQ:-ffm2_ab}
set -uo pipefail
D=research/data/ffmem/v2
PMP=research/data/pmarker/pmarker.patch
read -r K S SET ARM < <(grep -v '^#' $D/tasks.txt | sed -n "${TASK}p")
fail() { echo "status=FLOW-FAILED ($*)" > "$OUT/result.txt"; exit 0; }
[ -n "${K:-}" ] && [ -n "${S:-}" ] && [ -n "${SET:-}" ] && [ -n "${ARM:-}" ] || fail "no line $TASK in tasks.txt"
rm -rf research/data/eventgraph/graphs/su_* research/data/eventgraph/graphs/u4_* research/data/eventgraph/graphs/p8_* research/data/eventgraph/graphs/u8_*   # flow v17: no committed graph files under a flow route's name
# the current flow: v32's code and nextpnr (research/data/v32/v32_code.sh, as research/data/v32/v32_build.sh checks them).
# v32_tc: TC = $SHARED/research_tc/npnr_a21 (sha e5015ac1c00ecc25, a21's legaliser literal, the sizer, the in-process
# re-place, toolchain.sh with BD_NPNR_REQUIRE=a21 into $OUT/toolchain.txt; BD_NPNR_REQUIRE stays exported for the step).
# v32_check: v30's code outside the candidates (its link fast fall: no ffm), the x8 forms loop and fixtures, every emit /
# fixture / grep line of research/data/v32/fingerprints.txt (ADOPTED = ifconv,storeonly).
[ -f research/data/v32/v32_code.sh ] || fail "no research/data/v32/v32_code.sh: not flow v32's checkout"
mkdir -p "$RUNS"
. research/data/v32/v32_code.sh
v32_tc > "$RUNS/v32_tc.txt" 2>&1 || fail "$(head -1 "$RUNS/v32_tc.txt")"
NT=$TC
unset NEXTPNR_ASYNC_GRAPH BDC_LINK_FASTFALL
WHY=$(v32_check) || fail "not flow v32's code: $WHY"
# the checkout's bdc must not have the fast fall on memory yet (else its ctl is not the control), and ffm2.patch must apply
grep -q 'BDC_LINK_FASTFALL = not _auto.has_memory(func)' bdc/emit.py && ! grep -q '_ff_station_premise' bdc/emit.py \
  || fail "the checkout's bdc already gives memory functions a fast fall: its ctl would not be the control"
git apply --check "$D/ffm2.patch" 2> "$OUT/patch_check.txt" || fail "ffm2.patch does not apply to this checkout"
# pmarker: in the checkout (landed) or applied to both arms (not landed yet)
if [ -e research/tools/auto/pmark.py ] && grep -q 'pm_lower "\$LC3" "\$X"' research/tools/auto/auto_size.sh; then PM=landed
elif [ ! -e research/tools/auto/pmark.py ] && git apply --check "$PMP" 2>> "$OUT/patch_check.txt"; then PM=patch
else fail "pmarker is neither landed nor applicable (pmark.py present but auto_size.sh lacks pm_lower, or $PMP does not apply)"; fi
case $SET in
  h) cut -f4 research/data/headline38/ours_u8m.tsv | grep -qx "$K" || fail "$K is not a headline kernel (headline38/ours_u8m.tsv, flow v32's rows)"
     [ -f cloud/fixtures/frontend/$K/comp/handshake_transformed.mlir ] || fail "no fixture for $K";;
  v) [ -f research/data/validation/fixtures/frontend/$K/comp/handshake_transformed.mlir ] || fail "no validation fixture for $K";;
  *) fail "set $SET";;
esac
case $ARM in ffm2|ctl) ;; *) fail "arm $ARM";; esac
# the private worktree: HEAD [+ pmarker] [+ ffm2], each committed (local only), so its HEAD and every lane carry them
WT=$RUNS/wt_ffm2; ROOT=$PWD; git worktree prune; rm -rf "$WT"
git worktree add -q --detach "$WT" HEAD > /dev/null 2>&1 || fail "worktree add"
lc() { git -C "$WT" -c user.name=ffm2_ab -c user.email=ffm2_ab@localhost commit -q -m "$1 (ffm2_ab, local only)"; }
PNOTE=" = $(git rev-parse --short HEAD)"
if [ $PM = patch ]; then
  git -C "$WT" apply "$ROOT/$PMP" 2> "$OUT/patch_pm.txt" || fail "pmarker.patch does not apply in $WT"
  git -C "$WT" add -A research/tools/auto > /dev/null 2>&1 && lc "pmarker.patch" || fail "local commit of pmarker.patch"
  PNOTE="$PNOTE + pmarker.patch $(md5sum < $PMP | cut -c1-8)"
fi
if [ $ARM = ffm2 ]; then
  git -C "$WT" apply "$ROOT/$D/ffm2.patch" 2> "$OUT/patch.txt" || fail "ffm2.patch does not apply in $WT"
  git -C "$WT" add -A bdc > /dev/null 2>&1 && lc "ffm2.patch" || fail "local commit of ffm2.patch"
  PNOTE="$PNOTE + ffm2.patch $(md5sum < $D/ffm2.patch | cut -c1-8)"
fi
mkdir -p "$WT/build"; if [ -d build/frontend ]; then cp -r build/frontend "$WT/build/"; else cp -r cloud/fixtures/frontend "$WT/build/frontend"; fi
cd "$WT" || fail "cd $WT"
rm -rf research/data/eventgraph/graphs/su_* research/data/eventgraph/graphs/u4_* research/data/eventgraph/graphs/p8_* research/data/eventgraph/graphs/u8_*
# what the worktree must be: pmarker present (both arms); the fast-fall line and the premise per arm; all committed
[ -x research/tools/auto/pmark.py ] && grep -q 'pm_lower "\$LC3" "\$X"' research/tools/auto/auto_size.sh \
  && git diff --quiet HEAD -- research/tools/auto bdc || fail "$WT is not HEAD + pmarker (+ ffm2), committed"
if [ $ARM = ffm2 ]; then grep -q '_ff_station_premise' bdc/emit.py && ! grep -q 'BDC_LINK_FASTFALL = not _auto.has_memory(func)' bdc/emit.py || fail "$WT lacks ffm2"
else grep -q 'BDC_LINK_FASTFALL = not _auto.has_memory(func)' bdc/emit.py && ! grep -q '_ff_station_premise' bdc/emit.py || fail "the ctl worktree has ffm2"; fi
# the kernel's fixtures, the same in both arms (pm_ab.sh's block)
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
     for f in u4 p8; do   # the A/B's own forms (no x8), where suite_x4.sh looks for them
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
# the A/B's own forms (x2, x4, p8; README section 7): no x8. None of the 10 kernels has a cloud/fixtures/frontend_u8 fixture
# (set v copies only u4 / p8, so edn_fir's validation frontend_u8 is never tried); a task whose kernel gains one is refused,
# because the A/B was priced and sampled without x8.
[ ! -e cloud/fixtures/frontend_u8/$K ] || fail "$K has a cloud/fixtures/frontend_u8 fixture: this A/B was priced without x8"
export CA_JOBS=2 DRAW_JOBS=2 PNR_TIMEOUT=21600 BDC_AUTO_REWRITES=0 CA_BENCHCAP=1 AUTO_TRIM=1 AUTO_TRIM_SCOPE=cycle AUTO_RACE_Z=4.5 AUTO_PROVED_RW=cache AUTO_OVERBUILD=3 AUTO_OVERBUILD_LATE=4 TRIM_STAGEFIX=1 AUTO_RACE_KEEP=1 AUTO_PROVED_RW_CACHE=$CACHE AUTO_LATE_AFTER_SEARCH=1 AUTO_GUARD_E=0.90,1.10 AUTO_RACE_KAPPA=0.13 BDC_MEM_FASTFALL=2 AUTO_TRIM_PORTS=1 AUTO_CKPT=1 AUTO_SEARCH_KEEPDEPTH=1 AUTO_SEARCH_OVERBUILD=4 BDC_SHIFT_MASK=1 DRAW_MODEL=m50 SUITE_CORNERS="slowmax meas" CA_CELL_BAND=m36 AUTO_PNR_RETRY=1 BDC_STORE_LOOPTOKEN=2 BDC_MEM_TOKLINK=1 BDC_STORE_LOOPTOKEN_FIFO=3 BDC_MEM_2PORT=1 BDC_STORE_OPLINK=2 BDC_MEM_TOKLINK_DEPTH=2 CA_PAD_STALL_PS=10 SUITE_NRUNS_NONDEGEN=1 AUTO_SEED_TRIES=1
export BDC_STORE_LOOPTOKEN_MC=1   # flow v24
echo "$RQ task $TASK: kernel $K seed $S set $SET arm $ARM (flow v32 = v30 + x8 + M3 + $(head -1 research/data/v32/ADOPTED), v32_check ok, at $(git rev-parse --short HEAD 2>/dev/null)$PNOTE, committed locally; pmarker $PM; fixture md5 $(md5sum < "$FXD/handshake_transformed.mlir" | cut -c1-8); memo $CACHE; nextpnr $(sha256sum "$NT/openxc7/bin/nextpnr-xilinx" | cut -c1-16))$FXNOTE" > "$OUT/task.txt"
python3 research/tools/prof/phase_prof.py $$ "$OUT/phases.txt" 2 & PP=$!   # the task's time by phase
research/tools/suite/suite_x4.sh "$K" "$S" 4 4 > "$OUT/summary.txt" 2>&1
kill $PP 2>/dev/null; wait $PP 2>/dev/null
mkdir -p "$OUT/auto"
cp "$RUNS/suite/${K}_$S/"*.txt "$OUT/" 2>/dev/null
for t in u4 u8 p8; do [ -d "$RUNS/suite/${K}_${S}_$t" ] && { mkdir -p "$OUT/$t"; cp "$RUNS/suite/${K}_${S}_$t/"*.txt "$OUT/$t/" 2>/dev/null; }; done
for N in su u4 u8 p8; do [ -d "$RUNS/auto/${N}_${K}_$S" ] && { mkdir -p "$OUT/auto/$N"; cp "$RUNS/auto/${N}_${K}_$S/"*.txt "$RUNS/auto/${N}_${K}_$S/"*.vh "$OUT/auto/$N/" 2>/dev/null; }; done
rm -f "$OUT/auto/"*/place_*.txt "$OUT/auto/"*/stk_*.txt "$OUT/auto/"*/rck_*.txt "$OUT/auto/"*/dck_*.txt
cp "$RUNS/r/su_${K}_${S}_"*/fid/equiv.txt "$OUT/" 2>/dev/null
# what the routes were built from: each lane's head and fast-fall line, the compile's auto line, the RFAST / FASTFALL(1)
# count of every netlist (the ffm2 arm: "link fast fall 1" and > the ctl's on a memory kernel), and the P-marker lines
{ for l in "$RUNS"/wt/sl_${K}_$S*; do [ -d "$l" ] && echo "lane $l head $(git -C "$l" log -1 --format='%h %s' 2>/dev/null) premise: $(grep -c '^def _ff_station_premise' "$l/bdc/emit.py") pmark.py: $([ -f "$l/research/tools/auto/pmark.py" ] && echo present || echo absent)"; done
  grep -h 'link fast fall' "$RUNS/suite/${K}_$S/compile/log" 2>/dev/null | tail -1
  for v in "$RUNS"/hw/*_${K}_${S}_*/${K}_kernel_bench.v; do [ -f "$v" ] && echo "$(basename "$(dirname "$v")") RFAST/FASTFALL(1): $(grep -c 'RFAST(1)\|bd_mux #([^;]*FASTFALL(1)' "$v")"; done
  grep -h "P markers:" "$RUNS"/auto/*_${K}_$S/log.txt 2>/dev/null; } > "$OUT/built_from.txt" 2>&1
cat "$OUT/result.txt" >> "$OUT/task.txt" 2>/dev/null
grep -q "status=" "$OUT/result.txt" 2>/dev/null || echo "status=FLOW-FAILED (suite_x4.sh left no result line; summary.txt)" >> "$OUT/result.txt"
exit 0
