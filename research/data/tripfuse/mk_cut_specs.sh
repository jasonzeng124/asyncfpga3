#!/bin/bash
# mk_cut_specs.sh OUTDIR [REQ] -- board / edge specs (mk_board_specs.py --all --inplace --stagefix --part-env) for the
# landed routes of farm request REQ (default tripcut_a: the arm + the lap cut).  A form=x4 task's route is its u4/auto
# run (suite_x4.sh), and its MLIR the frontend_u4 fixture: mk_board_specs.py alone would pair the x4 sdf with the x2
# run's sizes and input (12-13 01:46 UTC: 9 of tfedge_arm's 122 specs).  Rebuild one x4 spec before filing.
R=$(cd "$(dirname "$0")/../../.." && pwd); O=$(mkdir -p "$1" && cd "$1" && pwd); Q=${2:-tripcut_a}
W=$(mktemp -d "${TMPDIR:-/tmp}/cutspec.XXXXXX"); cd "$R" || exit 1
git fetch -q origin claude/cluster && git archive origin/claude/cluster "results/$Q" | tar -x -C "$W" || exit 1
P=$W/part/$Q; mkdir -p "$P"
for d in "$W/results/$Q"/*/; do t=$(basename "$d"); [ -s "$d/result.txt" ] || continue
  mkdir -p "$P/$t"; cp "$d/result.txt" "$P/$t/"
  if grep -q ' form=x4' "$d/result.txt"; then a=$d/u4/auto; else a=$d/auto; fi
  [ -d "$a" ] && ln -s "$a" "$P/$t/auto"
done
python3 research/tools/suite/mk_board_specs.py --all --inplace --stagefix --part-env "research/cluster/requests/$Q.sh" \
  "$(realpath --relative-to="$R" "$O")" "$P"     # relative: the specs' SIZES / TRIMS paths are the repo's
for s in "$O"/*.spec; do
  grep -q 'shipped route u4_' "$s" || continue
  k=$(sed -n 's/^K=//p' "$s"); sed -i "s#^MLIR=-\$#MLIR=cloud/fixtures/frontend_u4/$k/comp/handshake_transformed.mlir#" "$s"
  grep -q "^MLIR=cloud/fixtures/frontend_u4/$k/" "$s" || echo "$s: x4 route but MLIR is $(sed -n 's/^MLIR=//p' "$s")"
done
sed -i "s#$W/part/#results/#g" "$O"/*.spec
rm -rf "$W"
