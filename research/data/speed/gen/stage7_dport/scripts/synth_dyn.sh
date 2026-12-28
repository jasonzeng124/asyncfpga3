#!/bin/bash
# synth_dyn.sh FRONT_K_DIR K OUTDIR -- a Dynamatic route's synthesis as research/tools/dyn38/build38.sh does it (stage 7
# census fix): its steps 1-2 (exp38.py for the memory geometry, wrap38.py -> dynsil_top.v) and step 4's yosys
# (cells_sim.v read with -specify, the export's v/*.v + dynsil_top.v, synth_xilinx -top dynsil_top -flatten -nosrl
# -nolutram -nobram -noclkbuf), stopped before LUT mapping (map_luts: DSP48E1 / RAMB18E1 cells are final there).  gen_cover's
# stage 4 census synthesised the export alone (-top K), which is not the route's netlist (share_test_2: its BREG = 0 /
# BCASC cells only appear in the wrapper's flattening).  Writes OUTDIR/dynsil_top.json.
R=${R:-$(cd "$(dirname "$0")/../../../../../.." && pwd)}; TC=${TC:-$HOME/dev2/lib/fpgatoolchain}; D=$R/research/tools/dyn38
FK=$(cd "$1" && pwd); K=$2; mkdir -p "$3"; W=$(cd "$3" && pwd)
rm -rf "$W/v"; cp -r "$FK/v" "$W/v"; chmod -R u+w "$W/v"
for f in export.mlir est.txt vsim.txt vec.src; do cp "$FK/$f" "$W/$f" 2>/dev/null; chmod u+w "$W/$f" 2>/dev/null; done
cp "$FK/vec.hex" "$W/vec_suite.hex" 2>/dev/null; chmod u+w "$W/vec_suite.hex" 2>/dev/null
python3 "$D/exp38.py" "$FK" "$K" "$W" > "$W/exp.log" 2>&1 || { echo "$K: exp38 FAILED: $(tail -1 "$W/exp.log")"; exit 1; }
GEO=$(cat "$W/memgeo")
# shellcheck disable=SC2086
python3 "$D/wrap38.py" "$W/v/$K.v" "$K" $GEO > "$W/dynsil_top.v" 2> "$W/wrap.log" || { echo "$K: wrap38 FAILED: $(tail -1 "$W/wrap.log")"; exit 1; }
"$TC/openxc7/bin/yosys" -p "
read_verilog -lib -specify $TC/openxc7/share/yosys/xilinx/cells_sim.v
read_verilog -lib $TC/openxc7/share/yosys/xilinx/cells_xtra.v
read_verilog $(find "$W/v" -name '*.v' | sort | tr '\n' ' ') $W/dynsil_top.v
synth_xilinx -family xc7 -top dynsil_top -flatten -nosrl -nolutram -nobram -noclkbuf -run begin:map_luts
hierarchy -top dynsil_top
select dynsil_top
write_json -selected $W/dynsil_top.json
stat
" > "$W/synth.log" 2>&1 || { echo "$K: SYNTH FAILED $(tail -2 "$W/synth.log")"; exit 1; }
rm -rf "$W/v"
echo "$K synth ok"
