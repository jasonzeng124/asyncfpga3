#!/bin/bash
# test_dynsta_env.sh [DYNSTA_ROUTE_SH] -- dynsta_route.sh's env handling (helper dynbuf3, 2026-12-23): runs ITS OWN lines,
# from "unset WRAP38_PORTB DYN38_WIDE_ARGS" to the "fi" that closes the VAL block, in a scratch tree, for four routes-file
# envs, and checks what each sets up: WRAP38_PORTB exported, and the VAL block's effect (the validation fixture copied to
# build/frontend/K/comp). "VAL,WRAP38_PORTB=1" must give both (a MILP row of a validation kernel whose default wrapper
# collides, rtl_scan.tsv); before the '"${ENV%%,*}" = VAL' change it gave port B without the VAL set-up (FAIL here).
set -uo pipefail
R0=$(cd "$(dirname "$0")/../../.." && pwd); RS=${1:-$R0/research/tools/static/dynsta_route.sh}
T=$(mktemp -d); trap 'rm -rf "$T"' EXIT
awk '/^unset WRAP38_PORTB DYN38_WIDE_ARGS$/ {on = 1} on {print} on && /^fi$/ {exit}' "$RS" > "$T/envblock.sh"
grep -q 'VAL' "$T/envblock.sh" || { echo "FAIL: no env block in $RS"; exit 1; }
run() {   # ENV K F -> "portb=<0|1> val=<0|1>"
  rm -rf "$T/R"; mkdir -p "$T/R/research/data/validation/fixtures/frontend/$2/comp" "$T/R/research/data/validation/dyn"
  echo "fixture of $2" > "$T/R/research/data/validation/fixtures/frontend/$2/comp/handshake_transformed.mlir"
  : > "$T/R/research/data/validation/dyn/wide_args.txt"; : > "$T/R/research/data/validation/dyn/narrow_args.txt"
  ( R=$T/R; ENV=$1; K=$2; F=$3; note() { :; }; fin() { echo "fin($*)"; exit 0; }
    . "$T/envblock.sh"
    echo "portb=${WRAP38_PORTB:-0} val=$([ -f "$T/R/build/frontend/$2/comp/handshake_transformed.mlir" ] && echo 1 || echo 0)" )
}
bad=0
for c in "VAL|portb=0 val=1" "VAL,WRAP38_PORTB=1|portb=1 val=1" "WRAP38_PORTB=1|portb=1 val=0" "-|portb=0 val=0"; do
  env=${c%%|*}; want=${c#*|}; got=$(run "$env" test_memory_10 x2)
  [ "$got" = "$want" ] && echo "ok   env=$env: $got" || { echo "FAIL env=$env: got '$got', want '$want'"; bad=$((bad + 1)); }
done
[ $bad = 0 ] && echo "PASS test_dynsta_env ($RS)" || { echo "FAIL test_dynsta_env: $bad of 4 ($RS)"; exit 1; }
