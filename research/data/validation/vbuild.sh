#!/bin/bash
# vbuild.sh -- one validation build task (research/data/validation/README.md): flow v30 on one (kernel, seed, form) of the
# held-out set, exactly as research/data/unroll8/u8_v30.sh runs a headline kernel (the same toolchain checks, the same
# export line, the same suite_one.sh call), with only what a new kernel needs supplied in the task's own checkout:
#   - the kernel's frontend output: research/data/validation/fixtures/frontend/K/comp (HEAD's bdc/frontend.sh, genfx.sh)
#     copied to build/frontend/K/comp; for another form, fixtures/frontend_F/K's handshake over it (as suite_x4.sh does);
#   - the proved-rewrite memo: research/data/validation/autorw/cache_val.tsv (= cache_v11.tsv + the validation fixtures'
#     rows, made as cache_v11's were; other forms' rows "none", as the headline's x4 / p8 / x8 rows);
#   - if_loop_3's vectors (research/data/validation/vec/; Dynamatic's own main never divides) where suite_one.sh reads a
#     Dynamatic test's vectors (research/data/suite/vec/K.hex). Every other kernel's vectors are where suite_one.sh looks.
# Task N = the N-th non-comment line of research/data/validation/tasks_build.txt ("kernel seed form"). The forms are run
# as separate tasks; suite_x4.sh's rule (another form ships only if the x2 route PASSES with rw=none and the form PASSES
# with a smaller lat_call_sum_ns, rule-clean where x2 is) is applied when the rows are assembled.
# Until the merge these kernels were kept out of research/tools/suite/kernels.txt, suite_x4.sh, the A/Bs and the adoption
# rules; since it (README "Merged into the suite", owner 2026-12-22 02:05 UTC) they are suite kernels, and this script is
# the record of how the validation rows were built (that table is never re-scored). Its "is a suite kernel" refusal went
# with the merge.
RQ=${RQ:-val_build}
set -uo pipefail
V=research/data/validation
read -r K S F < <(grep -v '^#' $V/tasks_build.txt | sed -n "${TASK}p")
[ -n "${K:-}" ] && [ -n "${S:-}" ] && [ -n "${F:-}" ] || { echo "status=FLOW-FAILED (no line $TASK in tasks_build.txt)" > "$OUT/result.txt"; exit 0; }
rm -rf research/data/eventgraph/graphs/su_* research/data/eventgraph/graphs/u4_* research/data/eventgraph/graphs/p8_* research/data/eventgraph/graphs/u8_*   # flow v17: no committed graph files under a flow route's name
NT=$SHARED/research_tc/npnr_a18
[ -x "$NT/openxc7/bin/nextpnr-xilinx" ] || { echo "status=FLOW-FAILED (no nextpnr at \$SHARED/research_tc/npnr_a18)" > "$OUT/result.txt"; exit 0; }
[ "$(sha256sum "$NT/openxc7/bin/nextpnr-xilinx" | cut -c1-16)" = "8eb763d9512916cd" ] || { echo "status=FLOW-FAILED (npnr_a18 is not 8eb763d9512916cd)" > "$OUT/result.txt"; exit 0; }
grep -aq "re-place: attempt" "$NT/openxc7/bin/nextpnr-xilinx" || { echo "status=FLOW-FAILED (npnr_a18 lacks the in-process re-place)" > "$OUT/result.txt"; exit 0; }
grep -aq NEXTPNR_SIZER_DIR "$NT/openxc7/bin/nextpnr-xilinx" || { echo "status=FLOW-FAILED (npnr_a18 lacks the sizer)" > "$OUT/result.txt"; exit 0; }
export TC=$NT
TC=$NT BD_TOOLCHAIN_LOG=/dev/null cells/verify/toolchain.sh > "$OUT/toolchain.txt" 2>&1 || { echo "status=FLOW-FAILED (toolchain.sh on npnr_a18)" > "$OUT/result.txt"; exit 0; }
unset NEXTPNR_ASYNC_GRAPH
# flow v30's code (as u8_v30.sh checks it)
grep -q "^TRIP_FUSE = True" bdc/emit.py && grep -q "^def _sink_classes" bdc/emit.py \
  && grep -q "The lap cut (the rule since flow v29" cells/verify/skew.py && ! grep -q 'X4_ALWAYS:-0' research/tools/suite/suite_x4.sh \
  && grep -q 'BDC_MAX_FUSE_NODES", "128"' bdc/emit.py && grep -q 'for f in u4:x4 p8:p8' research/tools/suite/suite_x4.sh \
  || { echo "status=FLOW-FAILED (not flow v30's code)" > "$OUT/result.txt"; exit 0; }
SRC=$V/fixtures/frontend/$K/comp
[ -f "$SRC/handshake_transformed.mlir" ] || { echo "status=FLOW-FAILED (no validation fixture for $K)" > "$OUT/result.txt"; exit 0; }
FXD=build/frontend/$K/comp
rm -rf "$FXD" && mkdir -p "$FXD" && cp "$SRC"/* "$FXD/" || { echo "status=FLOW-FAILED (fixture copy)" > "$OUT/result.txt"; exit 0; }
case $F in
  x2) T=""; N=su; TAG="";;
  u4|p8|u8) T=_$F; N=$F; TAG=$F
     FF=$V/fixtures/frontend_$F/$K/comp/handshake_transformed.mlir
     [ -f "$FF" ] || { echo "status=FLOW-FAILED (no $F fixture for $K)" > "$OUT/result.txt"; exit 0; }
     cp "$FF" "$FXD/handshake_transformed.mlir" || { echo "status=FLOW-FAILED ($F fixture copy)" > "$OUT/result.txt"; exit 0; };;
  *) echo "status=FLOW-FAILED (form $F)" > "$OUT/result.txt"; exit 0;;
esac
if [ -f "$V/vec/$K.hex" ]; then
  [ ! -e kernels/$K ] || { echo "status=FLOW-FAILED ($K has a kernels/ dir and a validation vec)" > "$OUT/result.txt"; exit 0; }
  cp "$V/vec/$K.hex" research/data/suite/vec/$K.hex || { echo "status=FLOW-FAILED (vec copy)" > "$OUT/result.txt"; exit 0; }
fi
export CA_JOBS=2 DRAW_JOBS=2 PNR_TIMEOUT=21600 BDC_AUTO_REWRITES=0 CA_BENCHCAP=1 AUTO_TRIM=1 AUTO_TRIM_SCOPE=cycle AUTO_RACE_Z=4.5 AUTO_PROVED_RW=cache AUTO_OVERBUILD=3 AUTO_OVERBUILD_LATE=4 TRIM_STAGEFIX=1 AUTO_RACE_KEEP=1 AUTO_PROVED_RW_CACHE=research/data/autorw/cache_v11.tsv AUTO_LATE_AFTER_SEARCH=1 AUTO_GUARD_E=0.90,1.10 AUTO_RACE_KAPPA=0.13 BDC_MEM_FASTFALL=2 AUTO_TRIM_PORTS=1 AUTO_CKPT=1 AUTO_SEARCH_KEEPDEPTH=1 AUTO_SEARCH_OVERBUILD=4 BDC_SHIFT_MASK=1 DRAW_MODEL=m50 SUITE_CORNERS="slowmax meas" CA_CELL_BAND=m36 AUTO_PNR_RETRY=1 BDC_STORE_LOOPTOKEN=2 BDC_MEM_TOKLINK=1 BDC_STORE_LOOPTOKEN_FIFO=3 BDC_MEM_2PORT=1 BDC_STORE_OPLINK=2 BDC_MEM_TOKLINK_DEPTH=2 CA_PAD_STALL_PS=10 SUITE_NRUNS_NONDEGEN=1 AUTO_SEED_TRIES=1
export BDC_STORE_LOOPTOKEN_MC=1   # flow v24
# the one difference from the headline's export line: the memo that knows these fixtures (cache_v11.tsv's rows + theirs)
export AUTO_PROVED_RW_CACHE=$V/autorw/cache_val.tsv
[ -f "$AUTO_PROVED_RW_CACHE" ] || { echo "status=FLOW-FAILED (no $AUTO_PROVED_RW_CACHE)" > "$OUT/result.txt"; exit 0; }
echo "$RQ task $TASK: kernel $K seed $S form $F (flow v30 at $(git rev-parse --short HEAD 2>/dev/null); fixture md5 $(md5sum < "$FXD/handshake_transformed.mlir" | cut -c1-8); nextpnr $(sha256sum "$NT/openxc7/bin/nextpnr-xilinx" | cut -c1-16))" > "$OUT/task.txt"
python3 research/tools/prof/phase_prof.py $$ "$OUT/phases.txt" 2 & PP=$!   # the task's time by phase
if [ -n "$TAG" ]; then SUITE_TAG=$TAG research/tools/suite/suite_one.sh "$K" "$S" 4 4 > "$OUT/summary.txt" 2>&1
else research/tools/suite/suite_one.sh "$K" "$S" 4 4 > "$OUT/summary.txt" 2>&1; fi
kill $PP 2>/dev/null; wait $PP 2>/dev/null
mkdir -p "$OUT/auto"
cp "$RUNS/suite/${K}_$S$T/"*.txt "$OUT/" 2>/dev/null
cp "$RUNS/auto/${N}_${K}_$S/"*.txt "$RUNS/auto/${N}_${K}_$S/"*.vh "$OUT/auto/" 2>/dev/null
rm -f "$OUT/auto/"place_*.txt "$OUT/auto/"stk_*.txt "$OUT/auto/"rck_*.txt "$OUT/auto/"dck_*.txt
cp "$RUNS/r/${N}_${K}_${S}_"*/fid/equiv.txt "$OUT/" 2>/dev/null
cat "$OUT/result.txt" >> "$OUT/task.txt" 2>/dev/null
grep -q "status=" "$OUT/result.txt" 2>/dev/null || echo "status=FLOW-FAILED (suite_one.sh left no result line; summary.txt)" >> "$OUT/result.txt"
exit 0
