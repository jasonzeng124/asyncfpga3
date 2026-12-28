#!/bin/bash
# mkenv.sh CPU SPEC OUT -- rebuild a shipped route (rcache) and build its SLOW_MAX GLS environment (as margin_gate smax),
# plus the kernel-window monitor (as bench_gate.sh) -> OUT/env, OUT/hw -> the hw dir (helper benchclk v2)
set -uo pipefail
CPU=$1; SPEC=$(readlink -f "$2"); O=$3; mkdir -p "$O"; O=$(cd "$O" && pwd)
WT=/tmp/bot/tmp/wt_bc2; G=$WT/cells/gls
K=$(sed -n 's/^K=//p' "$SPEC" | head -1); S=$(sed -n 's/^SEED=//p' "$SPEC" | head -1); D=${K}_bench_gen
export TMPDIR=/tmp/bot/tmp/bc2/tmp TC=$SHARED/research_tc/npnr_a18 BD_NPNR_REQUIRE=a18 BQ_RUNS=/tmp/bot/tmp/bc2/bq BQ_LANE=bq_bc2_${K}_$S BQ_FASM_REPORT=1 COLUMNS=1000
mkdir -p "$TMPDIR"
cd "$WT"
taskset -c $CPU research/tools/suite/board_rebuild.sh "$SPEC" > "$O/rebuild.log" 2>&1 || { echo "REBUILD-FAILED $(tail -1 "$O/rebuild.log")" > "$O/status.txt"; exit 1; }
HW=$BQ_RUNS/hw/bq_${K}_$S; ln -sfn "$HW" "$O/hw"
PX=$TC/openxc7-src/prjxray
taskset -c $CPU bash -c ". $G/ps/gls_cache.sh; G=$G PX=$PX gls_xray_sdf $HW $D $O/xray.sdf $O/xray.log" || { echo "XRAY-FAILED" > "$O/status.txt"; exit 1; }
rm -rf "$O/env"
env GLS_SDF_FIELD=band GLS_SDF_BAND=1.0 GLS_SDF_BAND_CELL=CARRY4=1.0,SELMUX2_1=1.0,SLICE_FFX=1.0,RAMB18E1_RAMB18E1=1.0 \
  GLS_SDF=$O/xray.sdf GLS_MODEL=fid PS_DESIGN=$D PS_HOST=ps7_bench.v PYTHONPATH=$PX PS_NO_RUN=1 \
  taskset -c $CPU "$G/ps/build_ps.sh" "$HW" "$O/env" "" bit > "$O/env.build.log" 2>&1 || { echo "BUILD-FAILED $(tail -1 "$O/env.build.log")" > "$O/status.txt"; exit 1; }
(cd "$O/env" && python3 "$G/ps/gen_kwin_mon.py" . kwin_mon.v > kwin_mon.log 2>&1) || { echo "KWINMON-FAILED" > "$O/status.txt"; exit 1; }
(cd "$O/env" && taskset -c $CPU python3 "$G/ps/bench_sta.py" . "$HW/${D}_routed.json" > bench_sta.txt 2>&1)
echo "OK $K s$S $(grep -o 'sdf [0-9a-f]*, trimmed fasm [0-9a-f]*' "$O/rebuild.log" | head -1) | $(grep ^BENCHSTA "$O/env/bench_sta.txt")" > "$O/status.txt"
