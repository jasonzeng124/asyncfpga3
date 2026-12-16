#!/bin/bash
# mk_comp_specs.sh OUTDIR REQ "TASK ..." [TASK=LOCALDIR ...] -- edge / board specs for the flow v29 candidate
# composition's own routes (comp_ab.py's sources): mk_cut_specs.sh's recipe (mk_board_specs.py --all --inplace --stagefix
# --part-env research/cluster/requests/REQ.sh; a form=x4 task's route is its u4/auto run and its MLIR the frontend_u4
# fixture), but only for the listed farm tasks of REQ, plus tasks rerun locally (TASK=LOCALDIR: LOCALDIR/out/result.txt
# and LOCALDIR/out/auto, the lp_task.sh layout) for farm tasks that died on their nodes.  OUTDIR must be inside the repo
# (the specs' SIZES / TRIMS paths are repo-relative).  Rebuild one spec of each new kind before filing.
R=$(cd "$(dirname "$0")/../../.." && pwd); O=$(mkdir -p "$1" && cd "$1" && pwd); Q=$2; TASKS=$3; shift 3
W=$(mktemp -d "${TMPDIR:-/tmp}/compspec.XXXXXX"); cd "$R" || exit 1
git fetch -q origin claude/cluster && git archive origin/claude/cluster "results/$Q" | tar -x -C "$W" || exit 1
P=$W/part/$Q; mkdir -p "$P"
add() {   # add TASK DIR-with-result.txt-and-auto
  local t=$1 d=$2 a
  [ -s "$d/result.txt" ] || { echo "task $t: no result in $d"; return; }
  mkdir -p "$P/$t"; cp "$d/result.txt" "$P/$t/"
  # the shipped form's run: x4 -> u4/, p8 -> p8/ (flow v30), else the default run
  if grep -q ' form=x4' "$d/result.txt"; then a=$d/u4/auto; elif grep -q ' form=p8' "$d/result.txt"; then a=$d/p8/auto; else a=$d/auto; fi
  [ -d "$a" ] && ln -s "$a" "$P/$t/auto" || echo "task $t: no $a"
}
for t in $TASKS; do add "$t" "$W/results/$Q/$t"; done
declare -A LOC
for x in "$@"; do t=${x%%=*}; d=${x#*=}; LOC[$t]=$d; rm -rf "${P:?}/$t"; add "$t" "$d/out"; done
python3 research/tools/suite/mk_board_specs.py --all --inplace --stagefix --part-env "research/cluster/requests/$Q.sh" \
  "$(realpath --relative-to="$R" "$O")" "$P"
for s in "$O"/*.spec; do
  f=$(sed -n 's/.*shipped route \(u4\|p8\)_.*/\1/p' "$s"); [ -n "$f" ] || continue   # an x4 (u4_) or p8 (p8_) route
  k=$(sed -n 's/^K=//p' "$s"); sed -i "s#^MLIR=-\$#MLIR=cloud/fixtures/frontend_$f/$k/comp/handshake_transformed.mlir#" "$s"
  grep -q "^MLIR=cloud/fixtures/frontend_$f/$k/" "$s" || echo "$s: $f route but MLIR is $(sed -n 's/^MLIR=//p' "$s")"
done
for t in "${!LOC[@]}"; do sed -i "s#(farm results $Q/$t)#(local rerun of $Q/$t: ${LOC[$t]})#" "$O"/*.spec; done
sed -i "s#$W/part/#results/#g" "$O"/*.spec
grep -l "$W" "$O"/* && echo "WARNING: a scratch path is left in the specs above"
rm -rf "$W"
