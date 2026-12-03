#!/usr/bin/env bash
# v16_shipped_p.sh SPEC NAME: v16's shipped P measured locally -- the route rebuilt by sz_build.sh (sizer off; must match
# the spec's SDF), the recorded trims applied by LUT INIT as board_rebuild.sh applies them (must match the spec's FASM),
# then the full stack (fs_only.sh) on the trimmed route. Calibrates local P against the farm's.
D=$HOME/dev2/proj/afpga-npnr; SPEC=$(readlink -f "$1"); NAME=$2; R=$D/wt/res17s
get() { sed -n "s/^$1=//p" "$SPEC" | head -1; }
K=$(get K); TR=$(get TRIMS); XE=$(get ENV); WS=$(get SDF); WF=$(get FASM); Dn=${K}_bench_gen; H=$D/runs/sz/hw/$NAME
TC=$D/tc/x27 "$D/scratch/sizing/sz_build.sh" "$SPEC" "$NAME" ${LANE:-sz3} PNR_TIMEOUT=3600 > /dev/null
sdf=$(md5sum < "$H/$Dn.sdf" | cut -c1-8); [ "$sdf" = "$WS" ] || { echo "$NAME sdf $sdf not $WS"; exit 1; }
cp "$H/${Dn}_routed.json" "$H/${Dn}_routed.untrimmed.json"; cp "$H/$Dn.fasm" "$H/$Dn.untrimmed.fasm"
. ~/.venvs/afpga/bin/activate
if [ "$TR" != - ] && [ -n "$TR" ]; then
  ( cd "$R" && env $XE python3 research/tools/auto/trim_lines.py --partial "$H/${Dn}_routed.untrimmed.json" "$H/$Dn.untrimmed.fasm" \
    "$H/${Dn}_routed.json" "$H/$Dn.fasm" $(cat "$D/wt/res17/$TR") ) > "$H/trim.log" 2>&1 || { echo "$NAME trim failed"; exit 1; }
  grep -q '^REFUSED' "$H/trim.log" && { echo "$NAME trims refused"; exit 1; }
fi
fa=$(md5sum < "$H/$Dn.fasm" | cut -c1-8); echo "$NAME sdf $sdf (spec $WS) trimmed fasm $fa (spec $WF)"
"$D/scratch/sizing/fs_only.sh" "$NAME" "$K" 2>&1 | tail -1
