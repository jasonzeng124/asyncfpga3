#!/usr/bin/env bash
# === joinrecut DRY-RUN STUB of research/tools/suite/suite_x4.sh (local dry-run heads only; committed there so a private
# worktree a body makes carries it too): records what the body hands the per-kernel step, then exits ===
R=$(cd "$(dirname "$0")/../../.." && pwd); K=$1; S=$2; L=${JR_DRYLOG:-/dev/stderr}
mrow() { [ -f "$1" ] || { echo "-"; return; }; local m; m=$(md5sum < "$1" | cut -c1-32); local r; r=$(awk -F'\t' -v m="$m" '$1 == m' "$R/${AUTO_PROVED_RW_CACHE:-research/data/autorw/cache.tsv}" 2>/dev/null | head -1 | cut -f2-6 | tr '\t' ' '); echo "${m:0:8} memo[${r:-NONE}]"; }
{ echo "STUB suite_x4.sh args: $*"
  echo "  checkout: $(git -C "$R" log -1 --format='%s' | cut -c1-60); cwd is a private worktree: $([ "$R" = "$(git -C "$R" rev-parse --show-toplevel)" ] && [ -f "$R/.git" ] && echo yes || echo no)"
  echo "  AUTO_PROVED_RW=${AUTO_PROVED_RW:-} AUTO_PROVED_RW_CACHE=${AUTO_PROVED_RW_CACHE:-} (md5 $(md5sum < "$R/${AUTO_PROVED_RW_CACHE:-/dev/null}" 2>/dev/null | cut -c1-8))"
  echo "  x2 build/frontend/$K: $(mrow "$R/build/frontend/$K/comp/handshake_transformed.mlir")"
  for f in u4 u8 p8; do echo "  $f cloud/fixtures/frontend_$f/$K: $(mrow "$R/cloud/fixtures/frontend_$f/$K/comp/handshake_transformed.mlir")"; done
  V=""; CASE=$(sed -n '/^case \$K in$/,/^esac$/p' "$R/research/tools/suite/suite_one.sh"); V=$(cd "$R" && eval "$CASE" 2>/dev/null; echo "$V")
  echo "  vectors (suite_one.sh's case block): $V $( [ -n "$V" ] && [ -f "$R/$V" ] && echo "md5 $(md5sum < "$R/$V" | cut -c1-8)" || echo MISSING)"
  echo "  knobs: $(env | grep -E '^(BDC_|AUTO_TRIM=|CA_CELL_BAND|DRAW_MODEL|SUITE_CORNERS|CA_SCALE_EXACT|CERET_PRUNE_DEAD)' | sort | md5sum | cut -c1-8) (md5 of the sorted BDC_/rule env)"
} >> "$L"
mkdir -p "$RUNS/suite/${K}_$S"; echo "status=STUB kernel=$K seed=$S (joinrecut dry run: suite_x4.sh was not run)" > "$RUNS/suite/${K}_$S/result.txt"
exit 0
