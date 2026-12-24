#!/bin/bash
# sta_route.sh SPEC OUTDIR -- bench STA of one shipped route at SLOW_MAX (band 1.0, as margin_gate.sh smax) and FAST_MIN
# (GLS_SDF_FIELD=min), on the GLS's own baked netlist (helper benchclk 2026-12-23)
#  1. research/tools/suite/board_rebuild.sh SPEC (rcache hit: the route the spec names, its SDF / fasm md5 checked)
#  2. the route's prjxray SDF (cells/gls/ps/gls_cache.sh gls_xray_sdf, as bench_gate.sh)
#  3. cells/gls/ps/build_ps.sh HW OUT/{smax,min} "" bit with PS_NO_RUN=1 (fasm2net from the bits + gen.py at that column)
#  4. sta_bench.py on both
set -uo pipefail
WT=/tmp/bot/tmp/wt_benchclk; T=$(dirname "$(readlink -f "$0")")
SPEC=$(readlink -f "$1"); O=$2; mkdir -p "$O"; O=$(cd "$O" && pwd)
export TMPDIR=/tmp/bot/tmp/benchclk TC=$SHARED/research_tc/npnr_a18 BD_NPNR_REQUIRE=a18 BQ_RUNS=/tmp/bot/tmp/benchclk/bq BQ_LANE=bq_benchclk BQ_FASM_REPORT=1 COLUMNS=1000
K=$(sed -n 's/^K=//p' "$SPEC" | head -1); S=$(sed -n 's/^SEED=//p' "$SPEC" | head -1); D=${K}_bench_gen
cd "$WT"
taskset -c 54 research/tools/suite/board_rebuild.sh "$SPEC" > "$O/rebuild.log" 2>&1 || { echo "REBUILD-FAILED $(tail -1 "$O/rebuild.log")" > "$O/status.txt"; exit 1; }
HW=$BQ_RUNS/hw/bq_${K}_$S
G=$WT/cells/gls; PX=$TC/openxc7-src/prjxray
. "$G/ps/gls_cache.sh"
[ -s "$O/xray.sdf" ] || taskset -c 54 bash -c ". $G/ps/gls_cache.sh; G=$G PX=$PX gls_xray_sdf $HW $D $O/xray.sdf $O/xray.log" || { echo "XRAY-FAILED" > "$O/status.txt"; exit 1; }
for C in smax min; do
  rm -rf "$O/$C"
  if [ $C = smax ]; then F=(GLS_SDF_FIELD=band GLS_SDF_BAND=1.0 GLS_SDF_BAND_CELL=CARRY4=1.0,SELMUX2_1=1.0,SLICE_FFX=1.0,RAMB18E1_RAMB18E1=1.0)
  else F=(GLS_SDF_FIELD=min); fi
  env "${F[@]}" GLS_SDF=$O/xray.sdf GLS_MODEL=fid PS_DESIGN=$D PS_HOST=ps7_bench.v PYTHONPATH=$PX PS_NO_RUN=1 \
    taskset -c 54 "$G/ps/build_ps.sh" "$HW" "$O/$C" "" bit > "$O/$C.build.log" 2>&1 || { echo "BUILD-$C-FAILED $(tail -1 "$O/$C.build.log")" > "$O/status.txt"; exit 1; }
  taskset -c 54 python3 "$T/sta_bench.py" "$O/$C" "$HW/${D}_routed.json" --out "$O/sta_$C.txt" --top 10 > "$O/sta_$C.log" 2>&1 || { echo "STA-$C-FAILED" > "$O/status.txt"; exit 1; }
  rm -f "$O/$C/netlist.v" "$O/$C/annot.sdf" "$O/$C/routed.sdf"
done
echo "OK $K s$S $(grep -o 'sdf [0-9a-f]*, trimmed fasm [0-9a-f]*\|rcache [a-z]*' "$O/rebuild.log" | tr '\n' ' ')" > "$O/status.txt"
