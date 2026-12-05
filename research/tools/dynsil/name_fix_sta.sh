#!/usr/bin/env bash
# name_fix_sta.sh ROUTE_DIR OUT -- the size of the backslash-name defect (sanitize_names.py) on routes made by
# research/tools/suite/dyn_corner.sh (ROUTE_DIR = its OUTROOT/K/route: routed_S.json.xz, S.sdf.xz, xray_S.sdf.xz,
# xray_S.log): per seed, how many cells carry a backslash, how many arcs xray_delay.py kept from nextpnr for want of a
# cell, and dyn_sta.py's period at prjxray SLOW_MAX and at dyn_corner.sh's `meas` (LUT / routing / FF 0.2305, CARRY4
# 0.365, SELMUX2_1 0.32) on the route's prjxray SDF as dyn_corner.sh made it (defect) and as made from sanitized names
# (fixed). The route itself is not touched. Prints one TSV row per seed (header first); scratch in OUT.
set -euo pipefail
RD=$(cd "$1" && pwd); mkdir -p "$2"; O=$(cd "$2" && pwd)
R=$(cd "$(dirname "$0")/../../.." && pwd); STA=$R/research/tools/suite/dyn_sta.py
TC=${TC:-$HOME/dev2/lib/fpgatoolchain}; export PYTHONPATH=$TC/openxc7-src/prjxray
per() { python3 "$STA" "$1" --band "$2" ${3:+--cell "$3"} --paths 0 | grep -oP '(?<=period_ps )\S+'; }
printf 'seed\tbackslash_cells\tdefect_nocell_arcs\tfixed_nocell_arcs\tdefect_slowmax_ps\tfixed_slowmax_ps\tdefect_meas_ps\tfixed_meas_ps\n'
for J in "$RD"/routed_*.json.xz; do
  S=${J##*/routed_}; S=${S%.json.xz}
  xz -dkc "$J" > "$O/routed_$S.json"; xz -dkc "$RD/$S.sdf.xz" > "$O/$S.sdf"; xz -dkc "$RD/xray_$S.sdf.xz" > "$O/xray_defect_$S.sdf"
  n=$(python3 "$(dirname "$0")/sanitize_names.py" "$O/routed_$S.json" "$O/$S.sdf" "$O/san_$S.json" "$O/san_$S.sdf" | grep -oP '\d+(?= cells renamed)')
  python3 "$R/cells/gls/fid/xray_delay.py" --routed "$O/san_$S.json" --sdf "$O/san_$S.sdf" --out "$O/xray_fixed_$S.sdf" \
      > "$O/xray_fixed_$S.log" 2>&1
  dn=$(grep -oP 'ic_kept_nextpnr_nocell\s+\K\d+' "$RD/xray_$S.log" || echo 0)
  fn=$(grep -oP 'ic_kept_nextpnr_nocell\s+\K\d+' "$O/xray_fixed_$S.log" || echo 0)
  M=CARRY4=0.365,SELMUX2_1=0.32
  printf '%s\t%s\t%s\t%s\t%s\t%s\t%s\t%s\n' "$S" "$n" "$dn" "$fn" "$(per "$O/xray_defect_$S.sdf" 1)" "$(per "$O/xray_fixed_$S.sdf" 1)" \
      "$(per "$O/xray_defect_$S.sdf" 0.2305 $M)" "$(per "$O/xray_fixed_$S.sdf" 0.2305 $M)"
done
