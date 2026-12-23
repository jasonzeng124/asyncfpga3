#!/bin/bash
# mkship.sh RCDIR SPEC REF D OUTHW -- auditor: ship's bits from the rcache's untrimmed route + the reference's "trim ship" lines (mkrung.sh)
set -uo pipefail
RC=$(readlink -f "$1"); SPEC=$(readlink -f "$2"); REF=$(readlink -f "$3"); D=$4; H=$5
WT=/tmp/bot/t272/a1/rs; BQ=$RC/bq; mkdir -p "$BQ"
ln -sf "$RC/hw/$D.sdf" "$BQ/$D.sdf"; ln -sf "$RC/hw/${D}_routed.json" "$BQ/${D}_routed.untrimmed.json"; ln -sf "$RC/hw/$D.fasm" "$BQ/$D.untrimmed.fasm"
sed -n 's/^trim ship //p' "$REF" > "$RC/ship_trims.txt"
KE_D=$D "$WT/research/tools/ouredge/mkrung.sh" "$SPEC" "$BQ" "$RC/ship_trims.txt" "$H"
echo "reference: $(grep '^rungmd5 ship' "$REF")"
