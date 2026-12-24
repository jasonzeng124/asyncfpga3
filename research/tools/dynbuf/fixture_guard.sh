#!/bin/bash
# fixture_guard.sh K FIXROOT FRONT_K WORK -- is FIXROOT/K/comp/handshake_transformed.mlir the fixture the staged front
# FRONT_K ($SHARED/dyn38/<front>/K) was made from? Its on-merges circuit (front.sh's four dynamatic-opt calls, with
# $DYN/build/bin/dynamatic-opt and $DYN/data/components.json) must equal FRONT_K/hw.mlir byte for byte: fixhist.sh's test,
# on the one version given. Prints "K fixture MATCH" (exit 0), else "K fixture DIFFERS ..." / "... on-merges FAILED ..." /
# "... MISSING" / "... NO-REF" (exit 1). Work files in WORK.
# Why (helper dynedge, 2026-12-24): a MILP arm reads its fixture from the request's own checkout, and the request's input
# check (milp_in.sha256, the fronts' vec lines) does not cover it. Flow v33 (a909b5f2861) changed the fixtures of 4 kernels
# after their fronts were staged; dynbuf_milp_next1 (at 02396e6dce7) then placed binary_search's v33 circuit under the
# old front's name and failed on ns_search's (Dynamatic's CFG check), with every input check OK.
set -uo pipefail
K=$1; FR=$2; REF=$3; G=$4; DYN=${DYN:?DYN = the Dynamatic tree of the arms}
DO=$DYN/build/bin/dynamatic-opt; CM=$DYN/data/components.json; F=$FR/$K/comp/handshake_transformed.mlir
mkdir -p "$G" || exit 1
[ -s "$F" ] || { echo "$K fixture MISSING $F"; exit 1; }
[ -s "$REF/hw.mlir" ] || { echo "$K fixture NO-REF $REF/hw.mlir"; exit 1; }
"$DO" "$F" --handshake-set-buffering-properties=version=fpga20 \
    "--handshake-place-buffers=algorithm=on-merges timing-models=$CM" > "$G/b.mlir" 2> "$G/err" \
  && "$DO" "$G/b.mlir" --handshake-canonicalize --handshake-hoist-ext-instances > "$G/e.mlir" 2>> "$G/err" \
  && "$DO" "$G/e.mlir" "--handshake-set-unit-impl-attr=timing-models=$CM impl=flopoco" > "$G/i.mlir" 2>> "$G/err" \
  && "$DO" "$G/i.mlir" --lower-handshake-to-hw > "$G/hw.mlir" 2>> "$G/err" \
  || { echo "$K fixture on-merges FAILED ($(tail -1 "$G/err" | cut -c1-100))"; exit 1; }
cmp -s "$G/hw.mlir" "$REF/hw.mlir" || { echo "$K fixture DIFFERS: its on-merges hw.mlir is not $REF/hw.mlir"; exit 1; }
echo "$K fixture MATCH"
