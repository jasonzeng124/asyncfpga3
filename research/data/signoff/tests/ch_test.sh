#!/usr/bin/env bash
# ch_test.sh TREE ROUTE_DIR OUT -- rule C's printed RAM hold bound made short (100 ps vs the route's own need) must
# become a gating row Ch (NOT CLEAN); on HEAD the bound is prose and the route stays CLEAN. Needs a route with a RAM.
set -uo pipefail
TREE=$1 RD=$2 OUT=$3; H=$(cd "$(dirname "$0")" && pwd); mkdir -p "$OUT"
export TMPDIR=${TMPDIR:-/tmp/bot/tmp/signoff} PYTHONDONTWRITEBYTECODE=1
BD_SKEW_MUXN=1 PYTHONHASHSEED=1 BD_RAM_GUARD_PS=400 BD_SKEW_STEER_SELF=1 CA_JOINAWARE=1 BD_SKEW_AND_JOIN=1 \
CA_SIZERULE=1 CA_BENCHCAP=1 CA_CELL_BAND=m36 CA_PAD_STALL_PS=10 CA_JOBS=1 \
  python3 "$H/inject_ca.py" "$TREE" ch_short "$RD/seed1" --prefix bridge_i.udut. --band 0.20 \
    --inst-rx '\.chain\.g\[\d+\]\.u$:0.20' --guard-lo 0.90 --guard-hi 1.10 --no-size --out "$OUT/ch_short" > "$OUT/ch_short.txt" 2>&1
grep -q 'TOO SHORT' "$OUT/ch_short/tighten.log" || { echo "FAIL ch_short: injection did not apply (no hold bound line)"; exit 1; }
if tail -n +2 "$OUT/ch_short/negative_sized.tsv" | grep -qE '^Ch	-[0-9]+	Ch bridge_i'; then
  echo "PASS ch_short: $(tail -n +2 "$OUT/ch_short/negative_sized.tsv" | grep -E '^Ch' | head -1 | cut -c1-140)"
else echo "FAIL ch_short: no Ch row ($(tail -n +2 "$OUT/ch_short/negative_sized.tsv" | wc -l) rows)"; exit 1; fi
