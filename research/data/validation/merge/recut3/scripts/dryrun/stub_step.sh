#!/usr/bin/env bash
# === joinrecut3 DRY-RUN STUB of research/tools/suite/suite_x4.sh and suite_one.sh (local dry-run heads only; committed there
# so a private worktree a body makes carries it too): records what the body hands the per-kernel step, then exits.
# (fingerprint text kept for v32_check / v33_check, which grep the real suite_x4.sh: for f in u4:x4 u8:x8 p8:p8)
# Differs from joinrecut's stub_suite_x4.sh: no `env` (BDC_ / rule variable names via compgen -e, values hashed), the
# vectors' case block read from the real suite_one.sh kept beside it as suite_one.sh.orig, and SUITE_TAG recorded.
R=$(cd "$(dirname "$0")/../../.." && pwd); K=$1; S=$2; L=${JR_DRYLOG:-/dev/stderr}
mrow() { [ -f "$1" ] || { echo "-"; return; }; local m r; m=$(md5sum < "$1" | cut -c1-32)
  r=$(awk -F'\t' -v m="$m" '$1 == m' "$R/${AUTO_PROVED_RW_CACHE:-research/data/autorw/cache.tsv}" 2>/dev/null | head -1 | cut -f2-6 | tr '\t' ' ')
  echo "${m:0:8} memo[${r:-NONE}]"; }
knobs() { local v; for v in $(compgen -e | grep -E '^(BDC_|AUTO_|CA_|DRAW_MODEL|SUITE_CORNERS|TRIM_|CERET_)' | sort); do printf '%s=%s\n' "$v" "${!v}"; done | md5sum | cut -c1-8; }
{ echo "STUB $(basename "$0") args: $* SUITE_TAG=${SUITE_TAG:-}"
  echo "  checkout: $(git -C "$R" log -1 --format='%s' | cut -c1-60); cwd is a private worktree: $([ -f "$R/.git" ] && echo yes || echo no)"
  echo "  AUTO_PROVED_RW=${AUTO_PROVED_RW:-} AUTO_PROVED_RW_CACHE=${AUTO_PROVED_RW_CACHE:-} (md5 $(md5sum < "$R/${AUTO_PROVED_RW_CACHE:-/dev/null}" 2>/dev/null | cut -c1-8))"
  echo "  x2 build/frontend/$K: $(mrow "$R/build/frontend/$K/comp/handshake_transformed.mlir")"
  for f in u4 u8 p8; do echo "  $f cloud/fixtures/frontend_$f/$K: $(mrow "$R/cloud/fixtures/frontend_$f/$K/comp/handshake_transformed.mlir")"; done
  V=""; CASE=$(sed -n '/^case \$K in$/,/^esac$/p' "$R/research/tools/suite/suite_one.sh.orig"); V=$(cd "$R" && eval "$CASE" 2>/dev/null; echo "$V")
  echo "  vectors (suite_one.sh's case block): $V $( [ -n "$V" ] && [ -f "$R/$V" ] && echo "md5 $(md5sum < "$R/$V" | cut -c1-8)" || echo MISSING)"
  echo "  knobs: $(knobs) (md5 of the sorted BDC_ / AUTO_ / CA_ / rule variables)"
} >> "$L"
RD=$RUNS/suite/${K}_$S${SUITE_TAG:+_$SUITE_TAG}; mkdir -p "$RD" "$RUNS/auto"   # suite_one.sh's result dir
echo "status=STUB kernel=$K seed=$S (joinrecut3 dry run: the per-kernel step was not run)" > "$RD/result.txt"
exit 0
