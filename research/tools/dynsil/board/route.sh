#!/usr/bin/env bash
# route.sh SRC OUT SEED -- synthesis, route and bitstream of the board design whose Verilog is SRC/dynb_top.v +
# SRC/v/*.v (research/tools/dynsil/board/build.sh writes both; research/data/dynsil/board/src/ holds the committed copy),
# with research/tools/dynsil/build.sh's recipe unchanged: yosys synth_xilinx -flatten -nosrl -nolutram -nobram
# -noclkbuf; nextpnr-xilinx --ignore-loops --freq 250 --timing-allow-fail --seed SEED (dyn_route.sh's flags; --freq
# applies to both clocks, the host's FCLK0 only has to meet 100 MHz), --sdf / --fasm; cells/verify/fasm_audit.py;
# prjxray fasm2frames + xc7frames2bit. cells/verify/toolchain.sh is run first and must pass.
# Writes OUT/{toolchain.txt, dynb_top.json, dynb_top_routed.json, dynb_top.sdf, dynb_top.fasm, dynb_top.bit, pnr.log,
# route.txt}; route.txt's one line: kernel, seed, nextpnr's Fmax for 'clk' (FCLK1, the kernel) and 'hclk' (FCLK0),
# nextpnr sha256, FASM md5, bitstream md5 from the sync word on (bitmd5.py). Same SRC + same nextpnr + same seed ->
# the same FASM (the dynsil study rebuilt seed 1 twice: byte-identical).
set -euo pipefail
S=$(cd "$1" && pwd); mkdir -p "$2"; O=$(cd "$2" && pwd); SEED=$3
R=$(cd "$(dirname "$0")/../../../.." && pwd); D=$R/research/tools/dynsil/board
TC=${TC:-$HOME/dev2/lib/fpgatoolchain}
NEXTPNR=${NEXTPNR:-$TC/openxc7/bin/nextpnr-xilinx}
PRJXRAY_DB=$TC/openxc7/share/nextpnr/prjxray-db/zynq7; PRJXRAY_SRC=$TC/openxc7-src/prjxray; PART=xc7z010clg400-1
K=$(cat "$S/kernel")
"$R/cells/verify/toolchain.sh" "$NEXTPNR" > "$O/toolchain.check" 2>&1 || { echo "toolchain.sh FAILED"; tail -3 "$O/toolchain.check"; exit 1; }
{ printf 'nextpnr %s  %s\n' "$(sha256sum "$NEXTPNR" | cut -c1-16)" "$NEXTPNR"; cat "$O/toolchain.check"; } > "$O/toolchain.txt"
cat > "$O/dynb_top.xdc" <<'XDC'
set_property PACKAGE_PIN W14 [get_ports led_red]
set_property IOSTANDARD LVCMOS33 [get_ports led_red]
set_property PACKAGE_PIN W13 [get_ports led_green]
set_property IOSTANDARD LVCMOS33 [get_ports led_green]
XDC
"$TC/openxc7/bin/yosys" -p "
read_verilog -lib -specify $TC/openxc7/share/yosys/xilinx/cells_sim.v
read_verilog -lib $TC/openxc7/share/yosys/xilinx/cells_xtra.v
read_verilog $(find -L "$S/v" -name '*.v' | sort | tr '\n' ' ') $S/dynb_top.v
synth_xilinx -family xc7 -top dynb_top -flatten -nosrl -nolutram -nobram -noclkbuf
write_json $O/dynb_top.json
stat
" > "$O/synth.log" 2>&1 || { echo "$K: SYNTH FAILED"; tail -5 "$O/synth.log"; exit 1; }
"$NEXTPNR" --chipdb "$TC/openxc7/xc7z010clg400.bin" --xdc "$O/dynb_top.xdc" --ignore-loops --seed "$SEED" \
    --freq 250 --timing-allow-fail --json "$O/dynb_top.json" --write "$O/dynb_top_routed.json" \
    --sdf "$O/dynb_top.sdf" --fasm "$O/dynb_top.fasm" > "$O/pnr.log" 2>&1 || { echo "$K: PNR FAILED"; tail -5 "$O/pnr.log"; exit 1; }
fk=$(grep -oP "Max frequency for clock\s+'clk': \K[0-9.]+" "$O/pnr.log" | tail -1 || true)
fh=$(grep -oP "Max frequency for clock\s+'hclk': \K[0-9.]+" "$O/pnr.log" | tail -1 || true)
[ -n "$fk" ] && [ -n "$fh" ] || { echo "$K: nextpnr reported no Fmax for 'clk' ($fk) or 'hclk' ($fh)"; exit 1; }
( cd "$R/cells" && python3 verify/fasm_audit.py "$O/dynb_top_routed.json" "$O/dynb_top.fasm" --synth "$O/dynb_top.json" ) \
    > "$O/fasm_audit.log" 2>&1 || { echo "$K: FASM AUDIT FAILED"; tail -5 "$O/fasm_audit.log"; exit 1; }
PYTHONPATH="$PRJXRAY_SRC:$TC/openxc7/lib/python${PYTHONPATH:+:$PYTHONPATH}" python3 "$PRJXRAY_SRC/utils/fasm2frames.py" \
    --db-root "$PRJXRAY_DB" --part "$PART" "$O/dynb_top.fasm" > "$O/dynb_top.frames" 2> "$O/frames.log"
"$TC/openxc7/bin/xc7frames2bit" --part_file "$PRJXRAY_DB/$PART/part.yaml" --part_name "$PART" \
    --frm_file "$O/dynb_top.frames" --output_file "$O/dynb_top.bit" > "$O/bit.log" 2>&1
[ -s "$O/dynb_top.bit" ] || { echo "$K: no bitstream"; exit 1; }
rm -f "$O/dynb_top.frames"
luts=$(grep -E "^\s+[0-9]+\s+LUT[1-6]$" "$O/synth.log" | tail -6 | awk '{s += $1} END {print s + 0}')
fm=$(md5sum < "$O/dynb_top.fasm" | cut -c1-32); bm=$(python3 "$D/bitmd5.py" "$O/dynb_top.bit" | cut -d' ' -f1)
echo "$K seed $SEED: nextpnr Fmax clk (FCLK1, kernel) $fk MHz (period $(python3 -c "print('%.3f' % (1000.0 / $fk))") ns), hclk (FCLK0, host) $fh MHz; synth LUTs $luts; nextpnr $(head -1 "$O/toolchain.txt" | cut -d' ' -f2); fasm $fm; bit $bm" \
    | tee "$O/route.txt"
