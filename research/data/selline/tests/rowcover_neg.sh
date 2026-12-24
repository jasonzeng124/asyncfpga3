#!/bin/bash
# rowcover_neg.sh HEAD_ROWS ARM_ROWS -- rowcover.py must pass on the pair as given (rc 0) and must FAIL (rc 1, a LOST line)
# when the arm's A'm rows at mux legs are removed, which is exactly selline v1's defect (every A'm mux row gone).
# rc 0 = both outcomes as required.
set -uo pipefail
H=$(cd "$(dirname "$0")/.." && pwd)
T=$(mktemp -d "${TMPDIR:-/tmp}/rcneg.XXXXXX"); trap 'rm -rf "$T"' EXIT
python3 "$H/rowcover.py" "$1" "$2" > "$T/pos.txt"; P=$?
n=$(grep -c "^A'm [^ ]*\.umux[0-9]*\.uleg[0-9]*	" "$2")
grep -v "^A'm [^ ]*\.umux[0-9]*\.uleg[0-9]*	" "$2" > "$T/arm_v1like.tsv"
python3 "$H/rowcover.py" "$1" "$T/arm_v1like.tsv" > "$T/neg.txt"; N=$?
echo "pos rc=$P ($(tail -1 "$T/pos.txt")); NEG (A'm leg rows removed: $n) rc=$N ($(grep -c '^LOST' "$T/neg.txt") LOST)"
[ "$n" -gt 0 ] || { echo "NEG VOID: the arm rows have no A'm leg row to remove"; exit 1; }
[ $P = 0 ] && [ $N = 1 ] && grep -q '^LOST' "$T/neg.txt" && { echo "rowcover_neg: OK"; exit 0; }
echo "rowcover_neg: FAILED"; exit 1
