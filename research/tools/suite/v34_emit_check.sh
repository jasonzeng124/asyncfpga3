#!/usr/bin/env bash
# v34_emit_check.sh ROUTES.tsv OUT.tsv [WORKDIR] -- the netlist check of mk_v34_specs.py --emits (helper board80, BOARD-QUEUE
# item 80): for each (kernel, form, BUILD) of ROUTES.tsv (mk_v34_specs.py's), the MLIR the spec names, read AT BUILD as
# board_rebuild.sh reads it (x2: BUILD's cloud/fixtures/frontend/K; else BUILD's cloud/fixtures/frontend_F/K), emitted by
# BUILD's own bdc with flow v34's BDC_* environment (research/data/v32/v32_code.sh's v32_emit, as research/data/v34/
# v34_build.sh checks its form's fixture before building).  Writes "kernel form mlir_md5 emits build" lines; the farm task
# emitted the md5 its task.txt names ("emits F:MD5"), and mk_v34_specs.py refuses a row where the two differ: a spec whose
# MLIR is another form's (the u4 / x4 caveat: x2 input for a u4 route) fails here, before any farm time is spent.
# WORKDIR (default ${TMPDIR:-/tmp}/v34emit): one code-only worktree per BUILD (sparse: research/data/v32 only), removed after.
set -uo pipefail
R=$(cd "$(dirname "$0")/../../.." && pwd); RT=$(readlink -f "$1"); OT=$2; W=${3:-${TMPDIR:-/tmp}/v34emit}
mkdir -p "$W"; : > "$OT"
awk -F'\t' '!/^#/ && $14 == "SPEC" {print $11}' "$RT" | sort -u | while read -r b; do
  B=$(git -C "$R" rev-parse -q --verify "$b^{commit}") || { echo "v34_emit_check: BUILD $b is not a commit here" >&2; exit 1; }
  D=$W/b_${B:0:12}; rm -rf "$D"; git -C "$R" worktree prune
  git -C "$R" worktree add -q --detach --no-checkout "$D" "$B" && git -C "$D" sparse-checkout set --no-cone '/*' '!/research/data/' '/research/data/v32/' \
    && git -C "$D" checkout -q || { echo "v34_emit_check: no worktree at $B" >&2; exit 1; }
  awk -F'\t' -v b="$b" '!/^#/ && $14 == "SPEC" && $11 == b {print $2, $4}' "$RT" | sort -u | while read -r K F; do
    if [ "$F" = x2 ]; then P=cloud/fixtures/frontend/$K/comp/handshake_transformed.mlir; else P=cloud/fixtures/frontend_$F/$K/comp/handshake_transformed.mlir; fi
    M=$W/in_${K}_$F.mlir; git -C "$R" show "$B:$P" > "$M" 2>/dev/null || { printf '%s\t%s\tNO-MLIR\tFAIL\t%s\n' "$K" "$F" "${B:0:12}" >> "$OT"; continue; }
    E=$(cd "$D" && . research/data/v32/v32_code.sh && v32_emit "$M")
    printf '%s\t%s\t%s\t%s\t%s\n' "$K" "$F" "$(md5sum < "$M" | cut -c1-8)" "$E" "${B:0:12}" >> "$OT"
  done
  git -C "$R" worktree remove --force "$D"; git -C "$R" worktree prune
done
echo "v34_emit_check: $(grep -c . "$OT") (kernel, form) emissions, $(grep -c 'FAIL' "$OT") FAIL"
