#!/bin/bash
# s13x_run.sh K S -- s13x.py (main's extra split rows) on helper h13b's graph of K sS (flow column), folded first when it
# is a stride-2 graph (fold_stride.py, as auto_size.sh's search phase). Run from the top of a checkout (R, default $PWD).
# OUT (default .) must hold farm/K_sS/sizes.vh = the farm row's auto/sizes_<it>.vh (it = auto/result.txt's CLEAN it=);
# writes OUT/out_K_sS.txt and a line in OUT/run.log.  main, 2026-12-25 (research/data/h13d/main_split/).
R=${R:-$PWD}; K=$1; S=$2; D=$R/research/data/h13b/loops/graphs/${K}_s${S}_flow; GD=$D
cd "${OUT:-.}" || exit 1
if grep -q "stride [2-9]" "$D/check.txt"; then
  GD=$PWD/fold/${K}_s$S; rm -rf "$GD"; mkdir -p fold
  python3 "$R/research/tools/eventgraph/fold_stride.py" "$D" "$GD" > "fold_${K}_s$S.txt" 2>&1 || GD=$D
fi
S13D=$R/research/tools/h13d EG=$R/research/tools/eventgraph python3 "$R/research/tools/h13d/s13x.py" "$GD" "farm/${K}_s$S/sizes.vh" > "out_${K}_s$S.txt" 2>&1
echo "$(date -u +%FT%TZ) $K s$S rc=$? $(tail -4 "out_${K}_s$S.txt" | tr '\n' '|' | cut -c1-200)" >> run.log
