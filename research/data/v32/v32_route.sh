#!/bin/bash
# v32_route.sh -- one task of flow v32 under the STATIC headline (owner 2026-12-22 22:38, PROGRAM "the headline is STATIC
# timing on both sides": no edge search is filed for a new flow version). It checks that a ship route v32 reuses (an A/B arm
# route, research/data/v32/reuse_counts.tsv -> the e1 lines of edge_tasks.txt, made by mk_v32_specs.sh e1) IS a route of
# flow v32's toolchain: flow v32's nextpnr (v32_code.sh v32_tc: a21) rebuilds the spec, exactly as edge_task.sh's step 1
# does (board_rebuild.sh for an INPLACE spec, else rebuild_prefix.sh), and the rebuilt route's sdf must be the arm's.
#   SAME-ROUTE      the arm's route is v32's route: its ship figures (and kwin's kernel-window re-time) stand for v32;
#   ROUTE-DIFFERS   v32's toolchain places it otherwise: (kernel, seed) becomes a v32b build (mk_v32.py --rebuild K:S);
#   REBUILD-FAILED  the rebuild did not finish (log tail in the line).
# Task N = the N-th line of research/data/v32/edge_tasks.txt ("part set form kernel seed spec") whose part is $PART (e1V / e1L /
# e1S: mk_v32.py's requests v32r_v / v32r_l / v32r_s), or the N-th e1 line in file order when PART is unset. The checks before the rebuild are v32_edge.sh's (spec, fixture, vectors, v32_check).
# No GLS, no edge.
set -uo pipefail
D=research/data/v32
# The request's PART (e1V / e1L / e1S) arrives in the ENVIRONMENT ("PART=e1S exec bash ..."), and cells/hw/build_bench.sh
# reads PART as the FPGA part (${PART:-xc7z010clg400-1}): left exported, the rebuild routes and then fails at fasm2frames
# ("Part None not found"; helper x8land's real a21 run of if_convert s1, 2026-12-22). Take it and unset it.
P_=${PART:-}; unset PART
IFS=$'\t' read -r PT SET F K S SPEC < <(grep -v '^#' $D/edge_tasks.txt | awk -F'\t' -v p="$P_" '$1 ~ /^e1/ && (p == "" || $1 == p)' | sed -n "${TASK}p")
fail() { echo "status=FLOW-FAILED ($*) spec=${SPEC:-}" > "$OUT/result.txt"; exit 0; }
[ -n "${SPEC:-}" ] || fail "no e1 line $TASK${P_:+ of part $P_} in edge_tasks.txt"
[ -f "$SPEC" ] || fail "no $SPEC"
. $D/v32_code.sh
v32_tc > "$RUNS/v32_tc.txt" || fail "$(head -1 "$RUNS/v32_tc.txt")"
export BQ_FASM_REPORT=1
unset NEXTPNR_ASYNC_GRAPH BDC_LINK_FASTFALL
why=$(v32_check) || fail "$why"
[ "$(sed -n 's/^K=//p' "$SPEC")" = "$K" ] && [ "$(sed -n 's/^SEED=//p' "$SPEC" | head -1)" = "$S" ] || fail "spec is not $K s$S"
FXD=build/frontend/$K/comp
case $SET in
  h|f) if ! cmp -s cloud/fixtures/frontend/$K/comp/handshake_transformed.mlir "$FXD/handshake_transformed.mlir" 2>/dev/null; then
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
WS=$(sed -n 's/^SDF=//p' "$SPEC")
echo "v32_route e1 task $TASK ($PT): $SPEC set $SET form $F, arm sdf $WS (flow v32 = v30 + x8 form (u8m) + M3 + $(head -1 $D/ADOPTED | tr -s ' ,' ',') at $(git rev-parse --short HEAD 2>/dev/null); fixture md5 $(md5sum < "$FXD/handshake_transformed.mlir" | cut -c1-8); nextpnr $(sha256sum "$TC/openxc7/bin/nextpnr-xilinx" | cut -c1-16))" > "$OUT/task.txt"
python3 research/tools/prof/phase_prof.py $$ "$OUT/phases.txt" 2 & PP=$!
BQ=$RUNS/bq; mkdir -p "$BQ"
if grep -q '^INPLACE=1' "$SPEC"; then
  BQ_RUNS=$BQ BQ_LANE=v32r research/tools/suite/board_rebuild.sh --fresh "$SPEC" > "$OUT/rebuild.log" 2>&1 < /dev/null
else
  research/tools/rebuild_prefix.sh "$SPEC" "$BQ" v32r > "$OUT/rebuild.log" 2>&1 < /dev/null
fi
rc=$?
kill $PP 2>/dev/null; wait $PP 2>/dev/null
GS=$(md5sum 2>/dev/null < "$BQ/hw/bq_${K}_$S/${K}_bench_gen.sdf" | cut -c1-8)
L=$(grep -E "^board_rebuild: " "$OUT/rebuild.log" | tail -1 | cut -c1-200)
if grep -q "board_rebuild: $K seed $S OK" "$OUT/rebuild.log" && [ "$GS" = "$WS" ]; then st=SAME-ROUTE
elif grep -q "^board_rebuild: sdf [0-9a-f]*, not $WS" "$OUT/rebuild.log"; then st=ROUTE-DIFFERS
else st=REBUILD-FAILED; fi
# shipped bits (helper boardtool 2026-12-23, PROGRAM 2026-12-22 23:16 item 7): a SAME-ROUTE rebuild's bitstream comes back
# as text (research/tools/suite/ship_bit.sh with SHIP_REBUILT_LOG: no second build; K_sS.bit.xz.b64 + ship.txt, ~150-300 KB),
# so a board item of v32's routes programs it without re-routing (research/tools/suite/attach_bits.py). ship=BITCFG/8 or
# ship=FAILED in the line below; it never changes st.
SH=""
if [ "$st" = SAME-ROUTE ]; then
  SHIP_REBUILT_LOG="$OUT/rebuild.log" BQ_RUNS=$BQ research/tools/suite/ship_bit.sh "$SPEC" "$OUT" > /dev/null 2>&1 < /dev/null
  if grep -q SHIPPED "$OUT/ship_status.txt" 2>/dev/null; then SH=" ship=$(sed -n 's/^BITCFG=//p' "$OUT/ship.txt" | cut -c1-8)"; else SH=" ship=FAILED"; fi
fi
echo "status=$st kernel=$K seed=$S form=$F set=$SET arm_sdf=$WS sdf=${GS:-NA} rc=$rc$SH nextpnr=$(sha256sum "$TC/openxc7/bin/nextpnr-xilinx" | cut -c1-16) ($L)" > "$OUT/result.txt"
cat "$OUT/result.txt" >> "$OUT/task.txt"
exit 0
