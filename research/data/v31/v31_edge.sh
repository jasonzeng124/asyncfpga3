#!/bin/bash
# v31_edge.sh -- OUR GLS edge on one of flow v31's shipped routes (research/data/v31/README.md): research/tools/ouredge/
# edge_task.sh on research/data/v31/specs/FORM/K_sS.spec, as the v30 headline's (tfedge_cut1 / _comp*) and the validation's
# (research/data/validation/vedge.sh) edge requests run it: TC = npnr_a18 8eb763d9512916cd, OE_J = CA_JOBS = JOBS, the same
# outputs kept.
# Task N = the N-th line of research/data/v31/edge_tasks.txt whose part is $PART ("part set form kernel seed spec"; the
# request sets PART).
#   set h: a headline kernel; build/frontend/K is cloud/fixtures/frontend/K (refreshed if not), an x4 / p8 spec names its
#          form's fixture in MLIR=, as research/data/tripfuse/mk_cut_specs.sh's;
#   set v: a validation kernel; the route's FORM fixture as build/frontend/K/comp (the x2 fixture, the form's handshake over
#          it) and if_loop_3's vectors, exactly as vbuild.sh / vedge.sh supplied them (spec MLIR=-).
# The rebuild (board_rebuild.sh, a lane worktree at HEAD) must be flow v31's code: checked by emission
# (research/data/v31/v31_code.sh) before it, and edge_task.sh's own sdf check after it (REBUILD-FAILED otherwise).
set -uo pipefail
D=research/data/v31
IFS=$'\t' read -r PT SET F K S SPEC < <(grep -v '^#' $D/edge_tasks.txt | awk -F'\t' -v p="${PART:-}" '$1 == p' | sed -n "${TASK}p")
fail() { echo "status=FLOW-FAILED ($*) spec=${SPEC:-}" > "$OUT/result.txt"; exit 0; }
[ -n "${SPEC:-}" ] || fail "no line $TASK of part ${PART:-unset} in edge_tasks.txt"
[ -f "$SPEC" ] || fail "no $SPEC"
NT=$SHARED/research_tc/npnr_a18
[ "$(sha256sum "$NT/openxc7/bin/nextpnr-xilinx" 2>/dev/null | cut -c1-16)" = "8eb763d9512916cd" ] || fail "npnr_a18 is not 8eb763d9512916cd"
export TC=$NT BQ_FASM_REPORT=1
unset NEXTPNR_ASYNC_GRAPH BDC_LINK_FASTFALL
TC=$TC BD_TOOLCHAIN_LOG=/dev/null cells/verify/toolchain.sh > "$OUT/toolchain.txt" 2>&1 || fail "toolchain.sh"
. $D/v31_code.sh
why=$(v31_check) || fail "$why"
[ "$(sed -n 's/^K=//p' "$SPEC")" = "$K" ] && [ "$(sed -n 's/^SEED=//p' "$SPEC" | head -1)" = "$S" ] || fail "spec is not $K s$S"
FXD=build/frontend/$K/comp
case $SET in
  h) if ! cmp -s cloud/fixtures/frontend/$K/comp/handshake_transformed.mlir "$FXD/handshake_transformed.mlir" 2>/dev/null; then
       mkdir -p "$FXD" && cp cloud/fixtures/frontend/$K/comp/handshake_transformed.mlir "$FXD/" || fail "fixture refresh"
     fi
     ML=$(sed -n 's/^MLIR=//p' "$SPEC")
     case $F in x2) [ "$ML" = - ] || fail "x2 spec with MLIR=$ML";; *) [ "$ML" = cloud/fixtures/frontend_$F/$K/comp/handshake_transformed.mlir ] || fail "$F spec with MLIR=$ML";; esac;;
  v) V=research/data/validation
     rm -rf "$FXD" && mkdir -p "$FXD" && cp $V/fixtures/frontend/$K/comp/* "$FXD/" \
       && { [ "$F" = x2 ] || cp $V/fixtures/frontend_$F/$K/comp/handshake_transformed.mlir "$FXD/handshake_transformed.mlir"; } \
       || fail "fixture copy $K $F"
     if [ -f $V/vec/$K.hex ]; then
       [ ! -e kernels/$K ] || fail "$K has a kernels/ dir and a validation vec"
       [ ! -f research/data/suite/vec/$K.hex ] || cmp -s $V/vec/$K.hex research/data/suite/vec/$K.hex || fail "research/data/suite/vec/$K.hex differs from the validation vec"
       cp $V/vec/$K.hex research/data/suite/vec/$K.hex || fail "vec copy"
     fi;;
  *) fail "set $SET";;
esac
echo "v31_edge part $PT task $TASK: $SPEC set $SET form $F (flow v31 at $(git rev-parse --short HEAD 2>/dev/null); fixture md5 $(md5sum < "$FXD/handshake_transformed.mlir" | cut -c1-8); nextpnr $(sha256sum "$TC/openxc7/bin/nextpnr-xilinx" | cut -c1-16))" > "$OUT/task.txt"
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
