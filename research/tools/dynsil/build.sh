#!/usr/bin/env bash
# build.sh KERNEL OUT [SEED] -- Dynamatic's circuit for KERNEL, made exactly as research/tools/suite/dyn_all.sh makes it
# (dynamatic-opt on-merges buffers, canonicalize / hoist, unit impl attrs, lower-handshake-to-hw; hw.mlir's md5 must
# equal research/data/suite/dynamatic/routed/K/hw_mlir_md5.txt; research/tools/suite/dyn_export.py), but inside
# research/tools/dynsil/dynsil_wrap.py's FUNCTIONAL wrapper (PS7 host, FCLK0 clock) instead of cells/hw/dyn_wrap.py's
# I/O-bound one, then routed with dyn_route.sh's synthesis and nextpnr flags (synth_xilinx -flatten -nosrl -nolutram
# -nobram -noclkbuf; nextpnr --ignore-loops --freq 250 --timing-allow-fail, --seed SEED, default 1), plus --sdf /
# --fasm, cells/verify/fasm_audit.py and a bitstream (prjxray fasm2frames + xc7frames2bit, build_hw.sh's recipe).
# Also: the estimator's run and dyn_vsim.py on the export (zero-delay, as dyn_all.sh), the C oracle's expected answers,
# and a zero-delay RTL run of the wrapper + export + behavioural host, judged (research/tools/dynsil/judge.py).
# cells/verify/toolchain.sh is run first and must pass; its sha256 goes into OUT/toolchain.txt.
# Writes OUT/{hw.mlir, v/, dynsil_top.v, host/, est.txt, vsim.txt, vec.hex, vec.exp, rtl/, route/}.
set -euo pipefail
K=$1; mkdir -p "$2"; W=$(cd "$2" && pwd); SEED=${3:-1}
R=$(cd "$(dirname "$0")/../../.." && pwd); D=$R/research/tools/dynsil
TC=${TC:-$HOME/dev2/lib/fpgatoolchain}
NEXTPNR=${NEXTPNR:-$TC/openxc7/bin/nextpnr-xilinx}
DYN=${DYN:-$HOME/dynamatic}; DOPT=$DYN/build/bin/dynamatic-opt
PRJXRAY_DB=$TC/openxc7/share/nextpnr/prjxray-db/zynq7; PRJXRAY_SRC=$TC/openxc7-src/prjxray; PART=xc7z010clg400-1
REC=$R/research/data/suite/dynamatic/routed/$K
"$R/cells/verify/toolchain.sh" "$NEXTPNR" > "$W/toolchain.check" 2>&1 || { echo "$K: toolchain.sh FAILED"; exit 1; }
{ printf 'nextpnr %s  %s\n' "$(sha256sum "$NEXTPNR" | cut -c1-16)" "$NEXTPNR"; cat "$W/toolchain.check"; } > "$W/toolchain.txt"
FX=$R/build/frontend/$K/comp/handshake_transformed.mlir
"$DOPT" "$FX" --handshake-set-buffering-properties=version=fpga20 \
    "--handshake-place-buffers=algorithm=on-merges timing-models=$DYN/data/components.json" > "$W/buffered.mlir" 2> "$W/dopt.err"
"$DOPT" "$W/buffered.mlir" --handshake-canonicalize --handshake-hoist-ext-instances > "$W/export.mlir" 2>> "$W/dopt.err"
"$DOPT" "$W/export.mlir" "--handshake-set-unit-impl-attr=timing-models=$DYN/data/components.json impl=flopoco" \
    > "$W/export_impl.mlir" 2>> "$W/dopt.err"
"$DOPT" "$W/export_impl.mlir" --lower-handshake-to-hw > "$W/hw.mlir" 2>> "$W/dopt.err"
m=$(md5sum < "$W/hw.mlir" | cut -c1-32); mr=$(cut -c1-32 "$REC/hw_mlir_md5.txt")
[ "$m" = "$mr" ] || { echo "$K: hw.mlir md5 $m, the record's $mr: not the circuit the headline routed"; exit 1; }
rm -rf "$W/v"; python3 "$R/research/tools/suite/dyn_export.py" "$W/hw.mlir" "$W/v" > "$W/export.log" 2>&1
case $K in
  xorshift) V=research/data/eventgraph/gate/xor19.hex;; collatz) V=research/data/eventgraph/gate/col18.hex;;
  *) echo "$K: no vector file chosen in build.sh"; exit 1;;
esac
cp "$R/$V" "$W/vec.hex"
( cd "$R" && python3 research/tools/suite/dynamatic_est.py "$K" "$V" ) > "$W/est.txt" 2>&1
python3 "$R/research/tools/suite/dyn_vsim.py" "$W/v" "$K" "$W/est.txt" --buffered "$W/export.mlir" --vectors "$R/$V" \
    > "$W/vsim.txt" 2>&1 || { echo "$K: dyn_vsim FAILED: $(tail -1 "$W/vsim.txt")"; exit 1; }
"$D/oracle.sh" "$K" < "$W/vec.hex" > "$W/vec.exp"
python3 "$D/dynsil_wrap.py" "$W/v/$K.v" "$K" > "$W/dynsil_top.v" 2> "$W/wrap.log"
NW=$(grep -oP '\d+(?= argument words)' "$W/wrap.log"); echo "$NW" > "$W/nwords"
python3 "$D/gen_host.py" "$W/host"
# zero-delay RTL check of the wrapper (the harness itself), at a nominal 10 ns
mkdir -p "$W/rtl"; echo 'module tb; dynsil_top top_i (); endmodule' > "$W/rtl/tb.v"
iverilog -g2012 -o "$W/rtl/sim" -s tb "$W/rtl/tb.v" "$W/dynsil_top.v" "$W"/v/*.v "$W/host/dynsil_ps7_rtl.v" \
    "$W/host/dynsil_ps7.v" > "$W/rtl/compile.log" 2>&1
vvp -n "$W/rtl/sim" +FCLK_PS=10000 +NWORDS="$NW" +VECFILE="$W/vec.hex" > "$W/rtl/rtl.log" 2>&1 || true
python3 "$D/judge.py" "$W/rtl/rtl.log" "$W/vec.exp" "$W/est.txt" > "$W/rtl/judge.txt" || { echo "$K: RTL check FAILED"; cat "$W/rtl/judge.txt"; exit 1; }
echo "rtl: $(head -1 "$W/rtl/judge.txt")"
# synthesis + route (dyn_route.sh's flags), SDF, FASM, audit, bitstream
O=$W/route; mkdir -p "$O"
cat > "$O/dynsil_top.xdc" <<'XDC'
set_property PACKAGE_PIN W14 [get_ports led_red]
set_property IOSTANDARD LVCMOS33 [get_ports led_red]
set_property PACKAGE_PIN W13 [get_ports led_green]
set_property IOSTANDARD LVCMOS33 [get_ports led_green]
XDC
"$TC/openxc7/bin/yosys" -p "
read_verilog -lib -specify $TC/openxc7/share/yosys/xilinx/cells_sim.v
read_verilog -lib $TC/openxc7/share/yosys/xilinx/cells_xtra.v
read_verilog $(find "$W/v" -name '*.v' | sort | tr '\n' ' ') $W/dynsil_top.v
synth_xilinx -family xc7 -top dynsil_top -flatten -nosrl -nolutram -nobram -noclkbuf
write_json $O/dynsil_top.json
stat
" > "$O/synth.log" 2>&1 || { echo "$K: SYNTH FAILED"; tail -5 "$O/synth.log"; exit 1; }
"$NEXTPNR" --chipdb "$TC/openxc7/xc7z010clg400.bin" --xdc "$O/dynsil_top.xdc" --ignore-loops --seed "$SEED" \
    --freq 250 --timing-allow-fail --json "$O/dynsil_top.json" --write "$O/dynsil_top_routed.json" \
    --sdf "$O/dynsil_top.sdf" --fasm "$O/dynsil_top.fasm" > "$O/pnr.log" 2>&1 || { echo "$K: PNR FAILED"; tail -5 "$O/pnr.log"; exit 1; }
cp "$W/toolchain.txt" "$O/toolchain.txt"
f=$(grep -oP "(?<=Max frequency for clock 'clk': )[0-9.]+" "$O/pnr.log" | tail -1)
( cd "$R/cells" && python3 verify/fasm_audit.py "$O/dynsil_top_routed.json" "$O/dynsil_top.fasm" --synth "$O/dynsil_top.json" ) \
    > "$O/fasm_audit.log" 2>&1 || { echo "$K: FASM AUDIT FAILED"; tail -5 "$O/fasm_audit.log"; exit 1; }
PYTHONPATH="$PRJXRAY_SRC:$TC/openxc7/lib/python${PYTHONPATH:+:$PYTHONPATH}" python3 "$PRJXRAY_SRC/utils/fasm2frames.py" \
    --db-root "$PRJXRAY_DB" --part "$PART" "$O/dynsil_top.fasm" > "$O/dynsil_top.frames" 2> "$O/frames.log"
"$TC/openxc7/bin/xc7frames2bit" --part_file "$PRJXRAY_DB/$PART/part.yaml" --part_name "$PART" \
    --frm_file "$O/dynsil_top.frames" --output_file "$O/dynsil_top.bit" > "$O/bit.log" 2>&1
[ -s "$O/dynsil_top.bit" ] || { echo "$K: no bitstream"; exit 1; }
luts=$(grep -E "^\s+[0-9]+\s+LUT[1-6]$" "$O/synth.log" | tail -6 | awk '{s += $1} END {print s + 0}')
echo "$K seed $SEED: nextpnr Fmax $f MHz (period $(python3 -c "print('%.3f' % (1000.0 / $f))") ns); synth LUTs $luts; nextpnr $(head -1 "$W/toolchain.txt" | cut -d' ' -f2); bit $(md5sum < "$O/dynsil_top.bit" | cut -c1-8)" | tee "$O/route.txt"
