#!/usr/bin/env bash
# k38.sh [FRONT_ROOT] -- research/data/dynsil/k38.txt: the 38 kernels of the v16 headline, derived (not typed): the rows of
# research/data/suite/headline_v16/v16final_corner_namefix.md with a number in the "ratio headline" column, minus
# research/tools/corner/corner_table.py's --no-ratio default (isprime, stencil_2d: kept out of every mean). With
# FRONT_ROOT (research/tools/dyn38/front.sh's output) each kernel's class is added from its shape.txt.
set -euo pipefail
R=$(cd "$(dirname "$0")/../../.." && pwd); FR=${1:-}
NR=$(grep -oP 'add_argument\("--no-ratio", default="\K[^"]+' "$R/research/tools/corner/corner_table.py")
echo "# The 38 kernels of the v16 headline (research/data/suite/headline_v16/README.md: \"the SAME 38 kernels\"), derived by"
echo "# research/tools/dyn38/k38.sh: the rows of research/data/suite/headline_v16/v16final_corner_namefix.md with a number in"
echo "# the \"ratio headline\" column (40; divmods, divmodu, gcd, test_stdint have '-'), minus corner_table.py's --no-ratio"
echo "# default ($NR: kept out of every mean) = 38, the count its geomean lines print. digitdiv and digitsum carry the"
echo "# same Dynamatic figures in that table (--once counts digitsum once) but are two circuits (hw.mlir md5 0018019b /"
echo "# e87fda1a): both are run. Class from research/tools/dyn38/shape.py on research/tools/dyn38/front.sh's export:"
echo "# scalar | memory-load (memrefs, no store) | memory-store; -div appended when the circuit has a divider unit (slow to"
echo "# simulate: its own farm part)."
python3 - "$R/research/data/suite/headline_v16/v16final_corner_namefix.md" "$NR" <<'PY' | while read -r k; do
import sys
nr = set(sys.argv[2].split(","))
for l in open(sys.argv[1]):
    f = [x.strip() for x in l.split("|")]
    if len(f) > 6 and f[1] not in ("kernel", "---") and f[6] not in ("-", "") and f[1] not in nr:
        print(f[1])
PY
  c=""
  if [ -n "$FR" ]; then
    m=$(grep -oP '^mems=\K.*' "$FR/$k/shape.txt"); s=$(grep -oP '^stores=\K.*' "$FR/$k/shape.txt" || true)
    if [ "$m" = "-" ]; then c=scalar; elif [ "$s" = 1 ]; then c=memory-store; else c=memory-load; fi
    # a divider unit (Dynamatic's 36-stage divui / divsi / remui / remsi): ~2500 LUTs, a GLS run ~10x a collatz run
    ls "$FR/$k/v" | grep -qE '^(divui|divsi|remui|remsi)\.v$' && c=$c-div
  fi
  echo "$k $c"
done
