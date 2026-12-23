#!/bin/bash
# build_env.sh NAME SPEC -- auditor b3: rebuild one route from its spec (board_rebuild.sh, rcache) and build the GLS env
# (netlist_baked.v) at SLOW_MAX (band 1.0, as margin_gate.sh smax) and FAST_MIN (GLS_SDF_FIELD=min), PS_NO_RUN=1.
set -uo pipefail
N=$1; SPEC=$(readlink -f "$2"); CPU=${CPU:-60}
WT=/tmp/bot/t273/b3/rs; O=/tmp/bot/t273/b3/sta/$N; mkdir -p "$O"
export TMPDIR=/tmp/bot/t273/b3/tmp TC=$SHARED/research_tc/npnr_a18 BD_NPNR_REQUIRE=a18 BQ_RUNS=/tmp/bot/t273/b3/bq BQ_LANE=bq_b3_$N BQ_FASM_REPORT=1 COLUMNS=1000
K=$(sed -n 's/^K=//p' "$SPEC" | head -1); S=$(sed -n 's/^SEED=//p' "$SPEC" | head -1); D=${K}_bench_gen
grep -q '^BUILD=' "$SPEC" && { echo "REFUSE spec has BUILD (git worktree ops)" > "$O/status.txt"; exit 1; }
cd "$WT"
taskset -c $CPU research/tools/suite/board_rebuild.sh "$SPEC" > "$O/rebuild.log" 2>&1 || { echo "REBUILD-FAILED $(tail -1 "$O/rebuild.log")" > "$O/status.txt"; exit 1; }
HW=$BQ_RUNS/hw/bq_${K}_$S
G=$WT/cells/gls; PX=$TC/openxc7-src/prjxray
[ -s "$O/xray.sdf" ] || taskset -c $CPU bash -c ". $G/ps/gls_cache.sh; G=$G PX=$PX gls_xray_sdf $HW $D $O/xray.sdf $O/xray.log" || { echo "XRAY-FAILED" > "$O/status.txt"; exit 1; }
for C in smax min; do
  rm -rf "$O/$C"
  if [ $C = smax ]; then F=(GLS_SDF_FIELD=band GLS_SDF_BAND=1.0 GLS_SDF_BAND_CELL=CARRY4=1.0,SELMUX2_1=1.0,SLICE_FFX=1.0,RAMB18E1_RAMB18E1=1.0)
  else F=(GLS_SDF_FIELD=min); fi
  env "${F[@]}" GLS_SDF=$O/xray.sdf GLS_MODEL=fid PS_DESIGN=$D PS_HOST=ps7_bench.v PYTHONPATH=$PX PS_NO_RUN=1 \
    taskset -c $CPU "$G/ps/build_ps.sh" "$HW" "$O/$C" "" bit > "$O/$C.build.log" 2>&1 || { echo "BUILD-$C-FAILED $(tail -1 "$O/$C.build.log")" > "$O/status.txt"; exit 1; }
done
md5sum "$HW/$D.sdf" "$HW/${D}_routed.json" "$HW"/*.fasm "$HW"/*.bit "$O"/xray.sdf "$O"/*/netlist_baked.v > "$O/md5.txt" 2>&1
echo "OK $K s$S $(grep -o 'sdf [0-9a-f]*, trimmed fasm [0-9a-f]*\|rcache [a-z]*.*' "$O/rebuild.log" | tr '\n' ' ')" > "$O/status.txt"
