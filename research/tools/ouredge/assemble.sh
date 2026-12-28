#!/bin/bash
# assemble.sh ROLES_TSV -- the board specs of item 65 from the ladder: ROLES_TSV has "SEED ROLE RUNG" lines; for each,
# research/data/ouredge/specs/ROLE/collatz_sSEED.spec (mkspec.py: flow v16's spec with TRIMS -> the rung's trims file,
# FASM -> the rung's trimmed fasm md5 as mkrung.sh made it in $O/sSEED/RUNG/hw/md5.txt). ROLE ship is flow v16's spec
# verbatim (item 63's bits). Prints the spec paths.
set -uo pipefail
R=$(cd "$(dirname "$0")/../../.." && pwd); O=${OE_RUNS:-/tmp/bot/runs/ouredge}
while read -r s role rung; do
  [ -n "$s" ] && [ "${s:0:1}" != "#" ] || continue
  if [ "$role" = ship ]; then
    mkdir -p "$R/research/data/ouredge/specs/ship"
    { echo "# collatz seed $s, role ship: flow v16's shipped route exactly as BOARD-QUEUE item 63 ran it (research/data/suite/board/v16/collatz_s$s.spec, copied verbatim below)"
      cat "$R/research/data/suite/board/v16/collatz_s$s.spec"; } > "$R/research/data/ouredge/specs/ship/collatz_s$s.spec"
    echo "$R/research/data/ouredge/specs/ship/collatz_s$s.spec"; continue
  fi
  f=$(awk '{for (i = 1; i < NF; i++) if ($i == "fasm") print $(i + 1)}' "$O/s$s/$rung/hw/md5.txt")
  v=$(awk '{print $1, $2, $3, $4}' "$O/s$s/$rung/gls/verdict.txt" 2>/dev/null)
  python3 "$R/research/tools/ouredge/mkspec.py" "$s" "$rung" "$O/s$s/rungs/$rung.txt" "$f" "role $role; measured-band GLS: ${v:-not run}" > /dev/null
  mkdir -p "$R/research/data/ouredge/specs/$role"
  [ "$rung" = "$role" ] || mv "$R/research/data/ouredge/specs/$rung/collatz_s$s.spec" "$R/research/data/ouredge/specs/$role/collatz_s$s.spec"
  [ "$rung" = "$role" ] || rmdir "$R/research/data/ouredge/specs/$rung" 2>/dev/null
  echo "$R/research/data/ouredge/specs/$role/collatz_s$s.spec"
done < "$1"
