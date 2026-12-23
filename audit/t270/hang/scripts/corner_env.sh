#!/usr/bin/env bash
# corner_env.sh R HW K W BAND CELL CHAINBAND [EXTRA_INST_FILE] -- fullstack_bands.sh's environment step (as p_corner.sh
# runs it): prjxray SDF, chains band list, build_ps.sh PS_NO_RUN=1 from the .bit -> W/netlist_baked.v (delays baked),
# W/routed.json, nets.map, fid/equiv.txt. EXTRA_INST_FILE: more "BEL band" lines appended to the INST list (wins over CELL).
set -euo pipefail
R=$1; HW=$(cd "$2" && pwd); K=$3; mkdir -p "$4"; W=$(cd "$4" && pwd); B=$5; CELL=$6; CH=$7; EX=${8:-}
D=${K}_bench_gen; G=$R/cells/gls; PX=$TC/openxc7-src/prjxray
XS=$W/xray.sdf
PYTHONPATH=$PX python3 "$G/fid/xray_delay.py" --routed "$HW/${D}_routed.json" --sdf "$HW/$D.sdf" --out "$XS" > "$W/xray.log" 2>&1
python3 "$R/research/tools/band_inst_list.py" "$HW/${D}_routed.json" '\.chain\.g\[\d+\]\.u$' "$CH" "$W/chains.band" > /dev/null
[ -n "$EX" ] && cat "$EX" >> "$W/chains.band"
export GLS_SDF=$XS GLS_SDF_FIELD=band GLS_SDF_BAND=$B GLS_SDF_BAND_CELL=$CELL GLS_SDF_BAND_INST=@$W/chains.band \
       GLS_MODEL=fid PS_DESIGN=$D PS_HOST=ps7_bench.v PYTHONPATH=$PX
PS_NO_RUN=1 "$G/ps/build_ps.sh" "$HW" "$W" "" bit > "$W/build.log" 2>&1
cp "$HW/${D}_routed.json" "$W/hw_routed.json"; cd "$W"
mb=$(awk '$2=="bridge_i.mem_busy"{print $1}' nets.map | head -1)
{ echo "module dump_keep;"; [ -n "$mb" ] && echo "  wire k_mem_busy = tb_ps.dut.$mb;"; echo "endmodule"; } > keep.v
grep -o "VERDICT.*" fid/equiv.txt || true
grep -i "GLS_SDF_BAND_INST" build.log | head -2
