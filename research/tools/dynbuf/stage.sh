#!/usr/bin/env bash
# stage.sh RUNS DEST TASKS_OUT MANIFEST_OUT [SEEDS_PICK] -- the farm part's inputs from a local sweep: every DISTINCT
# placement (hw.mlir md5) of every kernel in RUNS (front_milp.sh dirs RUNS/K/ARM; the first arm of each md5 group)
# copied as a front.sh-style K dir to DEST/K__ARM (v/, export.mlir, est.txt, vsim.txt, vec.src, vec.hex, hw.mlir,
# shape.txt, line.txt; what build38.sh / exp38.py read), sha256 of every staged file -> MANIFEST_OUT (paths relative
# to DEST's parent), and TASKS_OUT rows "K ARM DESTNAME SEED": seed 1 for every distinct placement; seeds 2-5 for
# on-merges and for the arms listed in SEEDS_PICK ("K ARM" lines: table.py's picks).
set -euo pipefail
RU=$1; DEST=$2; TO=$3; MO=$4; PK=${5:-/dev/null}
mkdir -p "$DEST"; : > "$TO"
declare -A seen
for l in $(ls "$RU"/*/*/line.txt | sort); do
  d=$(dirname "$l"); A=$(basename "$d"); K=$(basename "$(dirname "$d")")
  grep -q "| ok |" "$l" || continue
  hw=$(md5sum < "$d/hw.mlir" | cut -c1-32); [ -z "${seen[$K$hw]:-}" ] || continue; seen[$K$hw]=1
  N=${K}__$A; rm -rf "$DEST/$N"; mkdir -p "$DEST/$N"
  cp -r "$d/v" "$DEST/$N/"; for f in export.mlir est.txt vsim.txt vec.src vec.hex hw.mlir shape.txt line.txt; do cp "$d/$f" "$DEST/$N/"; done
  ss="1"; { [ "$A" = om ] || grep -qx "$K $A" "$PK"; } && ss="1 2 3 4 5"
  for s in $ss; do printf '%s\t%s\t%s\t%s\n' "$K" "$A" "$(basename "$DEST")/$N" "$s" >> "$TO"; done
done
( cd "$(dirname "$DEST")" && find "$(basename "$DEST")" -type f | sort | xargs sha256sum ) > "$MO"
echo "staged $(ls "$DEST" | wc -l) placements, $(wc -l < "$TO") tasks"
