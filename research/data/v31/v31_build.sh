#!/bin/bash
# v31_build.sh -- one build task of flow v31's re-time (research/data/v31/README.md): flow v31 = flow v30 + M3 (the tree
# port's latch, fcb428e871) + ffm (link / mux fast fall on memory kernels too, research/data/ffmem/ffm.patch), on one
# (kernel, seed) whose circuit v31 changes and that has no v31-equivalent build yet.
# Task N = the N-th non-comment line of research/data/v31/tasks_build.txt ("kernel seed set form expect").
#   set h: a headline kernel: the flow's per-kernel step, research/tools/suite/suite_x4.sh, on cloud/fixtures, with the
#          headline's export line (research/data/ffmem/ffm_ab.sh's set h, itself u8_v30.sh's);
#   set v: a validation kernel: one form through suite_one.sh, exactly as research/data/validation/vbuild.sh (the validation
#          fixture, its memo cache_val.tsv, if_loop_3's vectors where suite_one.sh reads them).
# The checkout must BE flow v31 (ffm committed on the branch: the flow builds every route in a lane worktree checked out at
# HEAD, research/tools/fifteen/lane2.sh, so an uncommitted patch never reaches a netlist -- ffm_ab's lesson): checked by
# emission (research/data/v31/v31_code.sh), and the task's own fixtures must emit the md5s its line expects.
# Output layout: set h as ffm_ab.sh (auto/su, auto/u4, auto/p8; u4/, p8/), set v as vbuild.sh (auto/), so
# research/data/v31/mk_v31_specs.sh reads ffm_ab2's routes and these the same way.
RQ=${RQ:-v31b}
set -uo pipefail
D=research/data/v31
read -r K S SET F EXP < <(grep -v '^#' $D/tasks_build.txt | sed -n "${TASK}p")
fail() { echo "status=FLOW-FAILED ($*)" > "$OUT/result.txt"; exit 0; }
[ -n "${K:-}" ] && [ -n "${S:-}" ] && [ -n "${SET:-}" ] && [ -n "${F:-}" ] && [ -n "${EXP:-}" ] || fail "no line $TASK in tasks_build.txt"
rm -rf research/data/eventgraph/graphs/su_* research/data/eventgraph/graphs/u4_* research/data/eventgraph/graphs/p8_* research/data/eventgraph/graphs/u8_*   # flow v17: no committed graph files under a flow route's name
NT=$SHARED/research_tc/npnr_a18
[ -x "$NT/openxc7/bin/nextpnr-xilinx" ] || fail "no nextpnr at \$SHARED/research_tc/npnr_a18"
[ "$(sha256sum "$NT/openxc7/bin/nextpnr-xilinx" | cut -c1-16)" = "8eb763d9512916cd" ] || fail "npnr_a18 is not 8eb763d9512916cd"
grep -aq "re-place: attempt" "$NT/openxc7/bin/nextpnr-xilinx" || fail "npnr_a18 lacks the in-process re-place"
grep -aq NEXTPNR_SIZER_DIR "$NT/openxc7/bin/nextpnr-xilinx" || fail "npnr_a18 lacks the sizer"
export TC=$NT
TC=$NT BD_TOOLCHAIN_LOG=/dev/null cells/verify/toolchain.sh > "$OUT/toolchain.txt" 2>&1 || fail "toolchain.sh on npnr_a18"
unset NEXTPNR_ASYNC_GRAPH BDC_LINK_FASTFALL
. $D/v31_code.sh
why=$(v31_check) || fail "$why"
FXD=build/frontend/$K/comp
FXNOTE=""
case $SET in
  h) [ "$F" = step ] || fail "set h takes form step, not $F"
     CACHE=research/data/autorw/cache_v11.tsv
     [ -f cloud/fixtures/frontend/$K/comp/handshake_transformed.mlir ] || fail "no fixture for $K"
     if ! cmp -s cloud/fixtures/frontend/$K/comp/handshake_transformed.mlir "$FXD/handshake_transformed.mlir" 2>/dev/null; then
       mkdir -p "$FXD" && cp cloud/fixtures/frontend/$K/comp/handshake_transformed.mlir "$FXD/" || fail "fixture refresh"
       FXNOTE=" (build/frontend/$K was not the fixture: refreshed from cloud/fixtures)"
     fi
     # the forms suite_x4.sh will try (x2, then cloud/fixtures/frontend_u4 / _p8 where they exist): each must be expected
     FORMS="x2:$FXD/handshake_transformed.mlir"
     for f in u4 p8; do x=cloud/fixtures/frontend_$f/$K/comp/handshake_transformed.mlir; [ -f $x ] && FORMS="$FORMS $f:$x"; done;;
  v) V=research/data/validation; CACHE=$V/autorw/cache_val.tsv
     SRC=$V/fixtures/frontend/$K/comp
     [ -f "$SRC/handshake_transformed.mlir" ] || fail "no validation fixture for $K"
     # since the validation merge (research/data/validation/merge) the same x2 file may be committed in cloud/fixtures:
     # then it must be byte-identical
     [ ! -f cloud/fixtures/frontend/$K/comp/handshake_transformed.mlir ] \
       || cmp -s "$SRC/handshake_transformed.mlir" cloud/fixtures/frontend/$K/comp/handshake_transformed.mlir \
       || fail "cloud/fixtures/frontend/$K differs from the validation fixture"
     rm -rf "$FXD" && mkdir -p "$FXD" && cp "$SRC"/* "$FXD/" || fail "fixture copy"
     case $F in
       x2) T=""; N=su; TAG="";;
       u4|p8) T=_$F; N=$F; TAG=$F
          FF=$V/fixtures/frontend_$F/$K/comp/handshake_transformed.mlir
          [ -f "$FF" ] || fail "no $F fixture for $K"
          cp "$FF" "$FXD/handshake_transformed.mlir" || fail "$F fixture copy";;
       *) fail "form $F";;
     esac
     FORMS="$F:$FXD/handshake_transformed.mlir"
     if [ -f "$V/vec/$K.hex" ]; then
       if [ -e kernels/$K ]; then fail "$K has a kernels/ dir and a validation vec"; fi
       if [ -f research/data/suite/vec/$K.hex ] && ! cmp -s "$V/vec/$K.hex" research/data/suite/vec/$K.hex; then
         fail "research/data/suite/vec/$K.hex differs from the validation vec"; fi
       cp "$V/vec/$K.hex" research/data/suite/vec/$K.hex || fail "vec copy"
     fi;;
  *) fail "set $SET";;
esac
[ -f "$CACHE" ] || fail "no $CACHE"
# the task's own inputs emit v31's netlists (and nothing else: a form the line does not expect is refused)
EM=""
for fx in $FORMS; do
  f=${fx%%:*}; got=$(v31_emit "${fx#*:}"); want=$(echo ",$EXP," | grep -o ",$f:[0-9a-f]*," | tr -d , | cut -d: -f2)
  EM="$EM $f:$got"
  [ -n "$want" ] || fail "form $f of $K is not in the task line's expect ($EXP)"
  [ "$got" = "$want" ] || fail "$K $f emits $got, flow v31 emits $want"
done
export CA_JOBS=2 DRAW_JOBS=2 PNR_TIMEOUT=21600 BDC_AUTO_REWRITES=0 CA_BENCHCAP=1 AUTO_TRIM=1 AUTO_TRIM_SCOPE=cycle AUTO_RACE_Z=4.5 AUTO_PROVED_RW=cache AUTO_OVERBUILD=3 AUTO_OVERBUILD_LATE=4 TRIM_STAGEFIX=1 AUTO_RACE_KEEP=1 AUTO_PROVED_RW_CACHE=$CACHE AUTO_LATE_AFTER_SEARCH=1 AUTO_GUARD_E=0.90,1.10 AUTO_RACE_KAPPA=0.13 BDC_MEM_FASTFALL=2 AUTO_TRIM_PORTS=1 AUTO_CKPT=1 AUTO_SEARCH_KEEPDEPTH=1 AUTO_SEARCH_OVERBUILD=4 BDC_SHIFT_MASK=1 DRAW_MODEL=m50 SUITE_CORNERS="slowmax meas" CA_CELL_BAND=m36 AUTO_PNR_RETRY=1 BDC_STORE_LOOPTOKEN=2 BDC_MEM_TOKLINK=1 BDC_STORE_LOOPTOKEN_FIFO=3 BDC_MEM_2PORT=1 BDC_STORE_OPLINK=2 BDC_MEM_TOKLINK_DEPTH=2 CA_PAD_STALL_PS=10 SUITE_NRUNS_NONDEGEN=1 AUTO_SEED_TRIES=1
export BDC_STORE_LOOPTOKEN_MC=1   # flow v24
echo "$RQ task $TASK: kernel $K seed $S set $SET form $F arm v31 (flow v31 at $(git rev-parse --short HEAD 2>/dev/null); emits$EM; nextpnr $(sha256sum "$NT/openxc7/bin/nextpnr-xilinx" | cut -c1-16))$FXNOTE" > "$OUT/task.txt"
python3 research/tools/prof/phase_prof.py $$ "$OUT/phases.txt" 2 & PP=$!   # the task's time by phase
if [ "$SET" = h ]; then research/tools/suite/suite_x4.sh "$K" "$S" 4 4 > "$OUT/summary.txt" 2>&1
elif [ -n "$TAG" ]; then SUITE_TAG=$TAG research/tools/suite/suite_one.sh "$K" "$S" 4 4 > "$OUT/summary.txt" 2>&1
else research/tools/suite/suite_one.sh "$K" "$S" 4 4 > "$OUT/summary.txt" 2>&1; fi
kill $PP 2>/dev/null; wait $PP 2>/dev/null
mkdir -p "$OUT/auto"
if [ "$SET" = h ]; then   # ffm_ab.sh's layout
  cp "$RUNS/suite/${K}_$S/"*.txt "$OUT/" 2>/dev/null
  for t in u4 p8; do [ -d "$RUNS/suite/${K}_${S}_$t" ] && { mkdir -p "$OUT/$t"; cp "$RUNS/suite/${K}_${S}_$t/"*.txt "$OUT/$t/" 2>/dev/null; }; done
  for N in su u4 p8; do [ -d "$RUNS/auto/${N}_${K}_$S" ] && { mkdir -p "$OUT/auto/$N"; cp "$RUNS/auto/${N}_${K}_$S/"*.txt "$RUNS/auto/${N}_${K}_$S/"*.vh "$OUT/auto/$N/" 2>/dev/null; }; done
  rm -f "$OUT/auto/"*/place_*.txt "$OUT/auto/"*/stk_*.txt "$OUT/auto/"*/rck_*.txt "$OUT/auto/"*/dck_*.txt
  cp "$RUNS/r/su_${K}_${S}_"*/fid/equiv.txt "$OUT/" 2>/dev/null
else                      # vbuild.sh's layout
  cp "$RUNS/suite/${K}_$S$T/"*.txt "$OUT/" 2>/dev/null
  cp "$RUNS/auto/${N}_${K}_$S/"*.txt "$RUNS/auto/${N}_${K}_$S/"*.vh "$OUT/auto/" 2>/dev/null
  rm -f "$OUT/auto/"place_*.txt "$OUT/auto/"stk_*.txt "$OUT/auto/"rck_*.txt "$OUT/auto/"dck_*.txt
  cp "$RUNS/r/${N}_${K}_${S}_"*/fid/equiv.txt "$OUT/" 2>/dev/null
fi
# what the routes were built from (ffm_ab.sh's built_from.txt): the lane's head, bdc's fast-fall line, the RFAST count of
# each route's netlist (v31: > 0 on every one of these kernels; research/data/v31/changed.tsv rfast_v31)
{ for l in "$RUNS"/wt/sl_${K}_$S; do [ -d "$l" ] && echo "lane $l head $(git -C "$l" log -1 --format='%h %s' 2>/dev/null)"; done
  grep -h 'link fast fall' "$RUNS/suite/${K}_$S$([ "$SET" = v ] && echo "${T:-}")/compile/log" 2>/dev/null | tail -1
  for v in "$RUNS"/hw/*_${K}_${S}_*/${K}_kernel_bench.v; do [ -f "$v" ] && echo "$(basename "$(dirname "$v")") RFAST/FASTFALL(1): $(grep -c 'RFAST(1)\|FASTFALL(1)' "$v")"; done; } > "$OUT/built_from.txt" 2>&1
cat "$OUT/result.txt" >> "$OUT/task.txt" 2>/dev/null
grep -q "status=" "$OUT/result.txt" 2>/dev/null || echo "status=FLOW-FAILED ($([ "$SET" = h ] && echo suite_x4.sh || echo suite_one.sh) left no result line; summary.txt)" >> "$OUT/result.txt"
exit 0
