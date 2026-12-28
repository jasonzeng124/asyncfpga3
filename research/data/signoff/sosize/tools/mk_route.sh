#!/usr/bin/env bash
# mk_route.sh NAME HWDIR K START_VH OUT -- a corner_audit route dir OUT/NAME/seed1/pnr from a built route (routed json,
# nextpnr sdf): prjxray SDF (four values) by xray_delay.py, sizes.vh by size_io.py cur (as setup_routes.sh / size_step.sh)
set -uo pipefail
n=$1 h=$2 k=$3 start=$4 OUT=$5
R=/tmp/bot/tmp/wt_sosize; TC=${TC:-$SHARED/research_tc/npnr_a18}
d=$OUT/$n/seed1/pnr; mkdir -p "$d"
ln -sf "$h/${k}_bench_gen_routed.json" "$d/soak_routed.json"
python3 "$R/research/tools/inplace/size_io.py" cur "$R" "$h/${k}_bench_gen_routed.json" "$start" "$d/sizes.vh" > "$OUT/$n/size_io.log" 2>&1 || echo "$n size_io FAILED"
PYTHONPATH=$TC/openxc7-src/prjxray python3 "$R/cells/gls/fid/xray_delay.py" --routed "$h/${k}_bench_gen_routed.json" \
  --sdf "$h/${k}_bench_gen.sdf" --out "$d/soak_xray.sdf" > "$OUT/$n/xray.log" 2>&1 || echo "$n xray FAILED"
grep -c 'FAST_MAX' "$d/soak_xray.sdf" | sed "s/^/$n FAST_MAX comments: /"
