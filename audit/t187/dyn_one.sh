#!/usr/bin/env bash
# T187: Dynamatic's circuit for kernel K rebuilt as research's dyn_all.sh / dyn_route.sh do (the artefact under test:
# same passes, same exporter, same wrapper, same yosys / nextpnr flags, seeds), but with --sdf and the routed JSON
# KEPT, then timed by the audit's own STA (audit/tools/sta_band.py) at nextpnr's corner (must equal nextpnr's Fmax),
# at prjxray SLOW_MAX (xray_delay.py SDF, col 3), at research's P band convention (LUT + wire 0.288, CARRY4 / F7F8 /
# FF / RAMB at 1.0: research/tools/eventgraph/fullstack_dump.sh) and at uniform 0.288.
# usage: dyn_one.sh K SEED...    (env: R = research worktree, OUT = output root)
set -uo pipefail
K=$1; shift
R=${R:-/tmp/bot/wt-r}; OUT=${OUT:-/tmp/bot/t187}; A=$(cd "$(dirname "$0")/.." && pwd)
DYN=$HOME/dynamatic; DOPT=$DYN/build/bin/dynamatic-opt
W=$OUT/$K; rm -rf "$W"; mkdir -p "$W/v" "$W/route"; L=$W/summary.txt
FX=$R/cloud/fixtures/frontend/$K/comp/handshake_transformed.mlir
[ -f "$FX" ] || { echo "$K no fixture" > $L; exit 1; }
"$DOPT" "$FX" --handshake-set-buffering-properties=version=fpga20 \
    "--handshake-place-buffers=algorithm=on-merges timing-models=$DYN/data/components.json" > "$W/buffered.mlir" 2> "$W/dopt.err" \
  && "$DOPT" "$W/buffered.mlir" --handshake-canonicalize --handshake-hoist-ext-instances > "$W/export.mlir" 2>> "$W/dopt.err" \
  && "$DOPT" "$W/export.mlir" "--handshake-set-unit-impl-attr=timing-models=$DYN/data/components.json impl=flopoco" > "$W/export_impl.mlir" 2>> "$W/dopt.err" \
  && "$DOPT" "$W/export_impl.mlir" --lower-handshake-to-hw > "$W/hw.mlir" 2>> "$W/dopt.err" || { echo "$K dopt FAILED" > $L; exit 1; }
want=$(cat $R/research/data/suite/dynamatic/routed/$K/hw_mlir_md5.txt 2>/dev/null)
echo "$K hw.mlir $(md5sum < $W/hw.mlir | cut -c1-32) research $want" > $L
python3 "$R/research/tools/suite/dyn_export.py" "$W/hw.mlir" "$W/v" > "$W/export.log" 2>&1 || { echo "export FAILED" >> $L; exit 1; }
O=$W/route
cat > "$O/dyn_top.xdc" <<'XDC'
set_property PACKAGE_PIN W14 [get_ports led_red]
set_property IOSTANDARD LVCMOS33 [get_ports led_red]
set_property PACKAGE_PIN W13 [get_ports led_green]
set_property IOSTANDARD LVCMOS33 [get_ports led_green]
set_property PACKAGE_PIN U18 [get_ports clk_p]
set_property IOSTANDARD LVCMOS33 [get_ports clk_p]
XDC
python3 "$R/cells/hw/dyn_wrap.py" "$W/v/$K.v" "$K" > "$O/dyn_top.v" || { echo "wrap FAILED" >> $L; exit 1; }
"$TC/openxc7/bin/yosys" -p "
read_verilog -lib -specify $TC/openxc7/share/yosys/xilinx/cells_sim.v
read_verilog -lib $TC/openxc7/share/yosys/xilinx/cells_xtra.v
read_verilog $(find "$W/v" -name '*.v' | sort | tr '\n' ' ') $O/dyn_top.v
synth_xilinx -family xc7 -top dyn_top -flatten -nosrl -nolutram -nobram -noclkbuf
write_json $O/dyn_top.json
" > "$O/synth.log" 2>&1 || { echo "synth FAILED" >> $L; exit 1; }
echo "cells: $(grep -E '^\s+[0-9]+\s+(DSP48E1|CARRY4|MUXF7|MUXF8|FDRE|FDSE|FDCE|FDPE)$' $O/synth.log | tail -8 | awk '{printf "%s %s, ", $2, $1}')" >> $L
for S in "$@"; do
  timeout 3600 "$TC/openxc7/bin/nextpnr-xilinx" --chipdb "$TC/openxc7/xc7z010clg400.bin" --xdc "$O/dyn_top.xdc" --ignore-loops --seed "$S" \
      --freq 250 --timing-allow-fail --json "$O/dyn_top.json" --write "$O/routed_$S.json" --sdf "$O/routed_$S.sdf" > "$O/pnr_$S.log" 2>&1 \
    || { echo "seed $S PNR FAILED" >> $L; continue; }
  f=$(grep -oP "(?<=Max frequency for clock 'clk': )[0-9.]+" "$O/pnr_$S.log" | tail -1)
  rf=$(grep -oP "(?<=seed $S Fmax )[0-9.]+" $R/research/data/suite/dynamatic/routed/$K/route.txt)
  PYTHONPATH=$TC/openxc7-src/prjxray python3 "$R/cells/gls/fid/xray_delay.py" --routed "$O/routed_$S.json" --sdf "$O/routed_$S.sdf" --out "$O/xray_$S.sdf" > "$O/xray_$S.log" 2>&1
  n=$(python3 -I $A/tools/sta_band.py "$O/routed_$S.sdf" --corner nextpnr --quiet | awk '{print $2}')
  x=$(python3 -I $A/tools/sta_band.py "$O/xray_$S.sdf" --corner max --quiet | awk '{print $2}')
  b=$(python3 -I $A/tools/sta_band.py "$O/xray_$S.sdf" --corner band --band 0.288 --cell CARRY4=1,SELMUX2_1=1,SLICE_FFX=1,RAMB18E1_RAMB18E1=1 --quiet | awk '{print $2}')
  u=$(python3 -I $A/tools/sta_band.py "$O/xray_$S.sdf" --corner band --band 0.288 --quiet | awk '{print $2}')
  m=$(python3 -I $A/tools/sta_band.py "$O/xray_$S.sdf" --corner min --quiet | awk '{print $2}')
  echo "seed $S Fmax $f (research $rf) nextpnr_period_ps $(python3 -c "print('%.0f' % (1e6/$f))") own_sta_nextpnr $n xray_max $x band_P $b uniform288 $u fastmin $m" >> $L
done
echo DONE >> $L
