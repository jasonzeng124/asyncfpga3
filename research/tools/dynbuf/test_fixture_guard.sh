#!/bin/bash
# test_fixture_guard.sh -- fixture_guard.sh against a staged front with two versions of its fixture from git (helper dynedge,
# 2026-12-24). Needs $SHARED/dyn38/front/binary_search (the staged on-merges front) and DYN (default $SHARED/dynbuf_tc/dyn,
# the farm's Dynamatic copy). Run from the top of a checkout (its git history holds both fixture versions).
#   G1 the version the front was made from (07f2ae7bea, = the MILP sweep 3be9f8fd2ec's) -> MATCH, exit 0
#   N1 flow v33's version (a909b5f2861: what dynbuf_milp_next1 read) -> DIFFERS, exit 1
#   N2 no fixture file -> MISSING, exit 1
#   N3 a front dir without hw.mlir -> NO-REF, exit 1
set -uo pipefail
R=$(git rev-parse --show-toplevel) || exit 2
DYN=${DYN:-$SHARED/dynbuf_tc/dyn}; export DYN
G=$R/research/tools/dynbuf/fixture_guard.sh; REF=$SHARED/dyn38/front/binary_search; P=cloud/fixtures/frontend/binary_search/comp
W=$(mktemp -d "${TMPDIR:-/tmp}/tfg.XXXX") || exit 2
trap 'rm -rf "$W"' EXIT
fails=0; ok() { echo "PASS $1"; }; no() { echo "FAIL $1"; fails=$((fails + 1)); }
for c in 07f2ae7bea a909b5f2861; do
  mkdir -p "$W/$c/binary_search/comp"
  git -C "$R" show "$c:$P/handshake_transformed.mlir" > "$W/$c/binary_search/comp/handshake_transformed.mlir" || exit 2
done
out=$(bash "$G" binary_search "$W/07f2ae7bea" "$REF" "$W/g1"); rc=$?
[ $rc = 0 ] && [ "$out" = "binary_search fixture MATCH" ] && ok "G1 the front's own fixture: MATCH" || no "G1 rc=$rc '$out'"
out=$(bash "$G" binary_search "$W/a909b5f2861" "$REF" "$W/n1"); rc=$?
[ $rc = 1 ] && [[ "$out" == "binary_search fixture DIFFERS"* ]] && ok "N1 the v33 fixture: DIFFERS, exit 1" || no "N1 rc=$rc '$out'"
out=$(bash "$G" binary_search "$W/none" "$REF" "$W/n2"); rc=$?
[ $rc = 1 ] && [[ "$out" == "binary_search fixture MISSING"* ]] && ok "N2 no fixture: MISSING, exit 1" || no "N2 rc=$rc '$out'"
mkdir -p "$W/noref"; out=$(bash "$G" binary_search "$W/07f2ae7bea" "$W/noref" "$W/n3"); rc=$?
[ $rc = 1 ] && [[ "$out" == "binary_search fixture NO-REF"* ]] && ok "N3 no front hw.mlir: NO-REF, exit 1" || no "N3 rc=$rc '$out'"
[ $fails = 0 ] && { echo "PASS test_fixture_guard.sh"; exit 0; } || { echo "FAIL test_fixture_guard.sh ($fails)"; exit 1; }
