#!/usr/bin/env bash
# run.sh RESEARCH_CHECKOUT ROUTE_DIR OUT_PREFIX -- formal A120: collide_route.py at FAST_MIN (band 0), the measured band
# (0.2305; CARRY4 0.365, SELMUX2_1 0.32, SLICE_FFX 0.40, as A104) and SLOW_MAX (band 1), on one route.
# ROUTE_DIR holds the route's xray.sdf (cells/gls/fid/xray_delay.py's output, which the flow writes per sizer round) and
# routed.json. Untrusted Python; the bound's composition is Formal/Signoff/Collide.lean.
set -euo pipefail
R=$1 D=$2 O=$3
H=$(cd "$(dirname "$0")" && pwd)
for b in 0 meas 1; do
  if [ $b = meas ]; then extra=(--band 0.2305 --cell CARRY4=0.365,SELMUX2_1=0.32,SLICE_FFX=0.40); else extra=(--band $b); fi
  python3 "$R/research/tools/corner_sdf.py" "$D/xray.sdf" "$D/routed.json" "$O.c_$b.sdf" "${extra[@]}" > "$O.c_$b.log" 2>&1
  { echo "# band $b; route $D (xray.sdf $(md5sum < "$D/xray.sdf" | cut -c1-8), routed.json $(md5sum < "$D/routed.json" | cut -c1-8))"
    python3 "$H/collide_route.py" "$R" "$O.c_$b.sdf" 2>&1 | grep -v '^skew: walk() compiled'; } > "$O.band_$b.tsv"
  rm -f "$O.c_$b.sdf"
done
