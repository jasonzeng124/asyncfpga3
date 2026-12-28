#!/usr/bin/env bash
# s_route_test.sh TREE ROUTE_DIR OUT -- rule S on a real memory route (corner_audit --no-size, band 0.20, the shipped
# flow's env): PASS iff the route has an S row, no latch is left as G I-capture, and every station-fed rule I gap is
# COVERED by its S row.  Base (A113): FAIL (G I-capture rows, no rule S).
set -uo pipefail
TREE=$1 RD=$2 OUT=$3; H=$(cd "$(dirname "$0")" && pwd); . "$H/env.sh"; mkdir -p "$(dirname "$OUT")"
python3 "$TREE/research/tools/corner_audit.py" "$RD/seed1" "${CA_ARGS[@]}" --out "$OUT" > "$OUT.txt" 2>&1 || { echo "FAIL: corner_audit rc $?"; exit 1; }
v=$(head -1 "$OUT/verdict.tsv"); ns=$(grep -c "^  S  " "$OUT/report.txt"); ng=$(grep -cP "^GATE\tG\t.*G I-capture" "$OUT/verdict.tsv")
nc=$(grep -cP "^COVERED\tG\t.*\tby S " "$OUT/verdict.tsv")
echo "  $v"; echo "  S rows $ns, G I-capture gates $ng, gaps covered by S $nc"
grep "^  S  " "$OUT/report.txt" | sed 's/ from .*margin/ ... margin/' | cut -c1-160
if [ "$ns" -ge 1 ] && [ "$ng" -eq 0 ] && [ "$nc" -ge 1 ]; then echo "PASS"; else echo "FAIL"; exit 1; fi
