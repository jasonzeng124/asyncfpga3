#!/bin/bash
# divack3_ab.sh -- one task of the divack v3 A/B (research/data/divack3/README.md, sections 5 and 6; DRAFT, NOT filed): the
# CURRENT flow's per-kernel step (flow v32 since the re-cut of 2026-12-23: research/data/v32/v32_code.sh's v32_check on its
# nextpnr npnr_a21, v32_tc; research/tools/suite/suite_x4.sh) on one (kernel, seed), from this task's own checkout, in one of
# TWO arms (every (kernel, seed) in both):
#   base: the checkout as it is -- since 078d2d23c0 it carries divack3's two tool fixes with no knob
#         (corner_audit.scale_line_exact: a scaled line's verify keeps its rounding residual; ce_return.dead_lut_arcs:
#         INIT-dead LUT arcs cut from C-element returns), so the old "tls" arm IS the base now;
#   dv3:  base + research/data/divack3/divack_recut.patch = research/data/divack/divack.patch v2 re-cut on 61d6c3a6bd (signoff's
#         gates.patch inserted its gap triage where divack inserts its ack cut in corner_audit.py, so v2 no longer applies;
#         the re-cut keeps both blocks and adds / removes exactly v2's lines: README section 6): the divider's uhold as
#         one LUT6_2 + corner_audit's ack cut.
# The patch is COMMITTED only in a private worktree of the task (divack_ab.sh's mechanism), so the lanes build it and
# nothing else filed meanwhile does.  divack's ratio is dv3 / base (was dv3 / tls; the tools' own tls / base is gone: they
# landed).  Re-cut 2026-12-23 by helper heldab: no CA_SCALE_EXACT / CERET_PRUNE_DEAD (the landed code reads neither), no
# tls tasks, flow v32's checks (README section 6).
# Task N = the N-th non-comment line of research/data/divack3/tasks.txt ("kernel seed set arm").
RQ=${RQ:-divack3_ab}
set -uo pipefail
D=research/data/divack3
read -r K S SET ARM < <(grep -v '^#' $D/tasks.txt | sed -n "${TASK}p")
fail() { echo "status=FLOW-FAILED ($*)" > "$OUT/result.txt"; exit 0; }
[ -n "${K:-}" ] && [ -n "${S:-}" ] && [ -n "${SET:-}" ] && [ -n "${ARM:-}" ] || fail "no line $TASK in tasks.txt"
rm -rf research/data/eventgraph/graphs/su_* research/data/eventgraph/graphs/u4_* research/data/eventgraph/graphs/p8_* research/data/eventgraph/graphs/u8_*   # flow v17: no committed graph files under a flow route's name
# the current flow: v32's code and nextpnr (research/data/v32/v32_code.sh, as research/data/v32/v32_build.sh checks them).
# v32_tc: TC = $SHARED/research_tc/npnr_a21 (sha e5015ac1c00ecc25, a21's legaliser literal, the sizer, the in-process
# re-place, toolchain.sh with BD_NPNR_REQUIRE=a21 into $OUT/toolchain.txt; BD_NPNR_REQUIRE stays exported for the step).
# v32_check: v30's code outside the candidates, the x8 forms loop and fixtures, every emit / fixture / grep line of
# research/data/v32/fingerprints.txt -- among them digitdiv emits 20898c34 and corner_audit.py has no install_ackcut
# (divack NOT adopted), so base cannot already carry divack.
[ -f research/data/v32/v32_code.sh ] || fail "no research/data/v32/v32_code.sh: not flow v32's checkout"
mkdir -p "$RUNS"
. research/data/v32/v32_code.sh
v32_tc > "$RUNS/v32_tc.txt" 2>&1 || fail "$(head -1 "$RUNS/v32_tc.txt")"
NT=$TC
unset NEXTPNR_ASYNC_GRAPH BDC_LINK_FASTFALL CA_SCALE_EXACT CERET_PRUNE_DEAD
WHY=$(v32_check) || fail "not flow v32's code: $WHY"
# divack3's tool fixes, landed at 078d2d23c0 with no knob: base must carry them (else base is the old base, not the old tls)
grep -q '^def scale_line_exact' research/tools/corner_audit.py && grep -q '^def dead_lut_arcs' research/tools/ce_return.py \
  && grep -q 'no internal return within loop' research/tools/ceret_gate.py \
  && ! grep -q 'CA_SCALE_EXACT' research/tools/corner_audit.py research/tools/ca_fast.py \
  && ! grep -q 'CERET_PRUNE_DEAD' research/tools/ce_return.py research/tools/ceret_gate.py \
  || fail "the checkout lacks divack3's landed tool fixes (078d2d23c0: scale_line_exact, dead_lut_arcs, no knob)"
! grep -q 'LUT6_2 #(.INIT(64.hCCCC_CCCC_EEEE_EEEE)) uhold' bdc/compute.py && ! grep -q '^def ack_cut' research/tools/corner_audit.py \
  || fail "the checkout already carries divack: base would not be the control"
if grep -q 'BDC_LINK_FASTFALL = not _auto.has_memory(func)' bdc/emit.py; then FF="v30 (no memory)"
elif grep -q '^        BDC_LINK_FASTFALL = True' bdc/emit.py; then FF="ffm (every function)"
else fail "bdc's BDC_AUTO fast-fall line is neither v30's nor ffm's"; fi
case $ARM in
  dv3)
       WT=$RUNS/wt_$ARM; rm -rf "$WT"; git worktree prune   # rm first: a rerun in the same RUNS left WT registered
       git worktree add -q --detach "$WT" HEAD > /dev/null 2>&1 || fail "worktree add"
       git -C "$WT" apply "$PWD/$D/divack_recut.patch" 2>> "$OUT/patch.txt" || fail "divack_recut.patch does not apply"
       PM="divack_recut.patch $(md5sum < $D/divack_recut.patch | cut -c1-8) (divack.patch v2, re-cut on 61d6c3a6bd)"   # before cd "$WT"
       git -C "$WT" -c user.name=divack3_ab -c user.email=divack3_ab@localhost commit -q -m "divack3 dv3: divack_recut.patch (local only)" \
         bdc/compute.py research/tools/corner_audit.py || fail "local commit of divack_recut.patch"
       mkdir -p "$WT/build"; if [ -d build/frontend ]; then cp -r build/frontend "$WT/build/"; else cp -r cloud/fixtures/frontend "$WT/build/frontend"; fi
       cd "$WT" || fail "cd $WT"
       rm -rf research/data/eventgraph/graphs/su_* research/data/eventgraph/graphs/u4_* research/data/eventgraph/graphs/p8_* research/data/eventgraph/graphs/u8_*
       grep -q 'LUT6_2 #(.INIT(64.hCCCC_CCCC_EEEE_EEEE)) uhold' bdc/compute.py && grep -q '^def ack_cut' research/tools/corner_audit.py \
         && grep -q '^    wf._ackcut_inner = wf_inner' research/tools/corner_audit.py && grep -q '^def _same_pin' research/tools/corner_audit.py \
         && grep -q '^def scale_line_exact' research/tools/corner_audit.py && grep -q '^def dead_lut_arcs' research/tools/ce_return.py \
         && git diff --quiet HEAD -- bdc research/tools && [ -z "$(git status --porcelain -- bdc research/tools)" ] \
         || fail "the dv3 arm is not base + divack_recut.patch (divack v2) committed";;
  base) ;;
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
     fi;;
  v) V=research/data/validation; CACHE=$V/autorw/cache_val.tsv
     # (no "is a suite kernel" refusal since the validation merge: research/data/validation/README.md "Merged into the suite")
     [ -f "$V/fixtures/frontend/$K/comp/handshake_transformed.mlir" ] || fail "no validation fixture for $K"
     rm -rf "$FXD" && mkdir -p "$FXD" && cp "$V"/fixtures/frontend/$K/comp/* "$FXD/" || fail "fixture copy"
     for f in u4 p8; do   # the forms suite_x4.sh tries for these kernels (none has an x8 fixture, checked below)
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
# forms: none of divack's 7 kernels has an x8 fixture (cloud/fixtures/frontend_u8, validation frontend_u8), so flow v32's step
# is x2 / x4 / p8 for them, as priced (README section 6); a new x8 fixture would change the price: refused, not run
[ ! -e cloud/fixtures/frontend_u8/$K ] && [ ! -e research/data/validation/fixtures/frontend_u8/$K ] || fail "$K has an x8 fixture: this A/B was priced without x8"
export CA_JOBS=2 DRAW_JOBS=2 PNR_TIMEOUT=21600 BDC_AUTO_REWRITES=0 CA_BENCHCAP=1 AUTO_TRIM=1 AUTO_TRIM_SCOPE=cycle AUTO_RACE_Z=4.5 AUTO_PROVED_RW=cache AUTO_OVERBUILD=3 AUTO_OVERBUILD_LATE=4 TRIM_STAGEFIX=1 AUTO_RACE_KEEP=1 AUTO_PROVED_RW_CACHE=$CACHE AUTO_LATE_AFTER_SEARCH=1 AUTO_GUARD_E=0.90,1.10 AUTO_RACE_KAPPA=0.13 BDC_MEM_FASTFALL=2 AUTO_TRIM_PORTS=1 AUTO_CKPT=1 AUTO_SEARCH_KEEPDEPTH=1 AUTO_SEARCH_OVERBUILD=4 BDC_SHIFT_MASK=1 DRAW_MODEL=m50 SUITE_CORNERS="slowmax meas" CA_CELL_BAND=m36 AUTO_PNR_RETRY=1 BDC_STORE_LOOPTOKEN=2 BDC_MEM_TOKLINK=1 BDC_STORE_LOOPTOKEN_FIFO=3 BDC_MEM_2PORT=1 BDC_STORE_OPLINK=2 BDC_MEM_TOKLINK_DEPTH=2 CA_PAD_STALL_PS=10 SUITE_NRUNS_NONDEGEN=1 AUTO_SEED_TRIES=1
export BDC_STORE_LOOPTOKEN_MC=1   # flow v24
echo "$RQ task $TASK: kernel $K seed $S set $SET arm $ARM (flow v32 = v30 + x8 + M3 + $(head -1 research/data/v32/ADOPTED), v32_check ok, at $(git rev-parse --short HEAD 2>/dev/null)$([ $ARM = dv3 ] && echo " = HEAD^ + $PM, committed locally"); fixture md5 $(md5sum < "$FXD/handshake_transformed.mlir" | cut -c1-8); nextpnr $(sha256sum "$NT/openxc7/bin/nextpnr-xilinx" | cut -c1-16); bdc fast fall $FF)$FXNOTE" > "$OUT/task.txt"
python3 research/tools/prof/phase_prof.py $$ "$OUT/phases.txt" 2 & PP=$!   # the task's time by phase
research/tools/suite/suite_x4.sh "$K" "$S" 4 4 > "$OUT/summary.txt" 2>&1
kill $PP 2>/dev/null; wait $PP 2>/dev/null
mkdir -p "$OUT/auto"
cp "$RUNS/suite/${K}_$S/"*.txt "$OUT/" 2>/dev/null
for t in u4 u8 p8; do [ -d "$RUNS/suite/${K}_${S}_$t" ] && { mkdir -p "$OUT/$t"; cp "$RUNS/suite/${K}_${S}_$t/"*.txt "$OUT/$t/" 2>/dev/null; }; done
for N in su u4 u8 p8; do [ -d "$RUNS/auto/${N}_${K}_$S" ] && { mkdir -p "$OUT/auto/$N"; cp "$RUNS/auto/${N}_${K}_$S/"*.txt "$RUNS/auto/${N}_${K}_$S/"*.vh "$OUT/auto/$N/" 2>/dev/null; }; done
rm -f "$OUT/auto/"*/place_*.txt "$OUT/auto/"*/stk_*.txt "$OUT/auto/"*/rck_*.txt "$OUT/auto/"*/dck_*.txt
cp "$RUNS/r/su_${K}_${S}_"*/fid/equiv.txt "$OUT/" 2>/dev/null
# what the routes were built from: the lane's head, its uhold / ack-cut lines, and the fractured uholds in the netlist
# that shipped (dv3 must show 1 / 1 and as many LUT6_2 uholds as the kernel has dividers; base 0 / 0 / 0); both arms
# scale_exact 1 / ceret_dead 1 (landed)
{ for l in "$RUNS"/wt/sl_${K}_$S; do [ -d "$l" ] && echo "lane $l head $(git -C "$l" log -1 --format='%h %s' 2>/dev/null) uhold-LUT6_2: $(grep -c 'LUT6_2 #(.INIT(64.hCCCC_CCCC_EEEE_EEEE)) uhold' "$l/bdc/compute.py") ack_cut: $(grep -c '^def ack_cut' "$l/research/tools/corner_audit.py") scale_exact: $(grep -c '^def scale_line_exact' "$l/research/tools/corner_audit.py") ceret_dead: $(grep -c '^def dead_lut_arcs' "$l/research/tools/ce_return.py")"; done
  for v in "$RUNS"/hw/*_${K}_${S}_*/${K}_kernel_bench.v; do [ -f "$v" ] && echo "$(basename "$(dirname "$v")") LUT6_2 uholds: $(grep -c 'LUT6_2 #(.INIT(64.hCCCC_CCCC_EEEE_EEEE)) uhold' "$v")"; done
  grep -h "ACKCUT\|ack cut" "$RUNS"/auto/*_${K}_${S}/*.txt 2>/dev/null | tail -3; } > "$OUT/built_from.txt" 2>&1
cat "$OUT/result.txt" >> "$OUT/task.txt" 2>/dev/null
grep -q "status=" "$OUT/result.txt" 2>/dev/null || echo "status=FLOW-FAILED (suite_x4.sh left no result line; summary.txt)" >> "$OUT/result.txt"
exit 0
