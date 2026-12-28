#!/usr/bin/env bash
# s_failclosed_test.sh TREE ROUTE_DIR OUT -- rule C made unpairable on a real route (s_inject.py c_cannot): rule S must not
# pair either, so every station-fed latch keeps its G I-capture row.  PASS iff no S row and >= 1 G I-capture gate.
set -uo pipefail
TREE=$1 RD=$2 OUT=$3; H=$(cd "$(dirname "$0")" && pwd); . "$H/env.sh"; mkdir -p "$(dirname "$OUT")"
python3 "$H/s_inject.py" "$TREE" c_cannot "$RD/seed1" "${CA_ARGS[@]}" --out "$OUT" > "$OUT.txt" 2>&1 || { echo "FAIL: rc $?"; exit 1; }
ns=$(grep -c "^  S  " "$OUT/report.txt"); ng=$(grep -cP "^GATE\tG\t.*G I-capture" "$OUT/verdict.tsv")
echo "  $(head -1 "$OUT/verdict.tsv")"; echo "  S rows $ns, G I-capture gates $ng"
grep -P "^GATE\tG\t.*G I-capture" "$OUT/verdict.tsv" | grep -o "rule S did not pair.*" | head -2
if [ "$ns" -eq 0 ] && [ "$ng" -ge 1 ]; then echo "PASS"; else echo "FAIL"; exit 1; fi
