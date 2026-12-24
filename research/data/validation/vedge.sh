#!/bin/bash
# vedge.sh -- OUR GLS edge on one validation route (research/data/validation/README.md): research/tools/ouredge/
# edge_task.sh on research/data/validation/specs/F/K_sS.spec, as the headline's edge requests run it (tfedge_v28.sh's
# body: TC = npnr_a18, OE_J / CA_JOBS = JOBS, the same outputs kept), with only what a validation kernel needs supplied in
# the task's own checkout, exactly as vbuild.sh supplied it to the build:
#   - the kernel's fixture of the route's FORM as build/frontend/K/comp (the x2 fixture, the form's handshake over it):
#     the spec's MLIR is "-" (rw=none), so the rebuild reads that input, as the build did;
#   - if_loop_3's vectors (research/data/validation/vec/) where suite_one.sh's case block (edge_task.sh's) reads them.
# Task N = the N-th non-comment line of research/data/validation/edge_tasks.txt ("FORM KERNEL SEED").
set -uo pipefail
V=research/data/validation
read -r F K S < <(grep -v '^#' $V/edge_tasks.txt | sed -n "${TASK}p")
[ -n "${F:-}" ] && [ -n "${K:-}" ] && [ -n "${S:-}" ] || { echo "status=FLOW-FAILED (no line $TASK in edge_tasks.txt)" > "$OUT/result.txt"; exit 0; }
SPEC=$V/specs/$F/${K}_s$S.spec
[ -f "$SPEC" ] || { echo "status=FLOW-FAILED (no $SPEC)" > "$OUT/result.txt"; exit 0; }
NT=$SHARED/research_tc/npnr_a18
[ "$(sha256sum "$NT/openxc7/bin/nextpnr-xilinx" 2>/dev/null | cut -c1-16)" = "8eb763d9512916cd" ] || { echo "status=FLOW-FAILED (npnr_a18 is not 8eb763d9512916cd) spec=$SPEC" > "$OUT/result.txt"; exit 0; }
export TC=$NT BQ_FASM_REPORT=1
unset NEXTPNR_ASYNC_GRAPH
TC=$TC BD_TOOLCHAIN_LOG=/dev/null cells/verify/toolchain.sh > "$OUT/toolchain.txt" 2>&1 || { echo "status=FLOW-FAILED (toolchain.sh) spec=$SPEC" > "$OUT/result.txt"; exit 0; }
# (the "is a suite kernel" refusal went with the merge: README "Merged into the suite"; this script is the record of how
# the validation edges were measured, and that table is never re-scored)
# the rebuild is board_rebuild.sh in this checkout: flow v30's code, as vbuild.sh checked it for the build
grep -q "^TRIP_FUSE = True" bdc/emit.py && grep -q "^def _sink_classes" bdc/emit.py \
  && grep -q "The lap cut (the rule since flow v29" cells/verify/skew.py && grep -q 'BDC_MAX_FUSE_NODES", "128"' bdc/emit.py \
  || { echo "status=FLOW-FAILED (not flow v30's code) spec=$SPEC" > "$OUT/result.txt"; exit 0; }
FXD=build/frontend/$K/comp; rm -rf "$FXD" && mkdir -p "$FXD" && cp $V/fixtures/frontend/$K/comp/* "$FXD/" \
  && { [ "$F" = x2 ] || cp $V/fixtures/frontend_$F/$K/comp/handshake_transformed.mlir "$FXD/handshake_transformed.mlir"; } \
  || { echo "status=FLOW-FAILED (fixture copy $K $F)" > "$OUT/result.txt"; exit 0; }
if [ -f $V/vec/$K.hex ]; then
  [ ! -e kernels/$K ] && cp $V/vec/$K.hex research/data/suite/vec/$K.hex || { echo "status=FLOW-FAILED (vec copy)" > "$OUT/result.txt"; exit 0; }
fi
echo "val_edge task $TASK: $SPEC form $F (fixture md5 $(md5sum < "$FXD/handshake_transformed.mlir" | cut -c1-8); nextpnr $(sha256sum "$TC/openxc7/bin/nextpnr-xilinx" | cut -c1-16))" > "$OUT/task.txt"
python3 research/tools/prof/phase_prof.py $$ "$OUT/phases.txt" 2 & PP=$!
OE_J=${JOBS:-2} CA_JOBS=${JOBS:-2} research/tools/ouredge/edge_task.sh "$SPEC" "$RUNS/oe" > "$OUT/edge.log" 2>&1
kill $PP 2>/dev/null; wait $PP 2>/dev/null
E=$RUNS/oe
cp "$E/result.txt" "$OUT/result.txt" 2>/dev/null || echo "status=FLOW-FAILED (edge_task.sh left no result) spec=$SPEC" > "$OUT/result.txt"
for f in log.txt rows.tsv ladder.txt exp.txt ke_iter.out; do [ -f "$E/$f" ] && cp "$E/$f" "$OUT/"; done
tail -3 "$E/rebuild.txt" > "$OUT/rebuild.txt" 2>/dev/null
mkdir -p "$OUT/ke" "$OUT/rungs" "$OUT/g"
cp "$E"/ke/log.txt "$E"/ke/ke_trims.txt "$OUT/ke/" 2>/dev/null
[ -f "$E/ke/ke_step.txt" ] && cp "$E/ke/step_$(cat "$E/ke/ke_step.txt")/ca/rule/lines.tsv" "$OUT/ke/lines.tsv" 2>/dev/null
cp "$E"/rungs/*.txt "$OUT/rungs/" 2>/dev/null
for d in "$E"/g/*/; do n=$(basename "$d"); mkdir -p "$OUT/g/$n"; cp "$d/verdict.txt" "$OUT/g/$n/" 2>/dev/null
  { grep -E '^(BENCHRES|MEMPORT|RUNT)' "$d/benchres.txt"; echo "RAMB18 lines: $(grep -c '^RAMB18' "$d/benchres.txt")"; } > "$OUT/g/$n/benchres.txt" 2>/dev/null; done
for d in "$E"/h/*/; do [ -f "$d/md5.txt" ] && cp "$d/md5.txt" "$OUT/rungs/$(basename "$d").md5"; done
cat "$OUT/result.txt" >> "$OUT/task.txt"
exit 0
