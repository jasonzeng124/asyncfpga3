#!/usr/bin/env bash
# dyn_corner.sh KERNEL OUTROOT -- Dynamatic's routed circuit for KERNEL (research/data/suite/dynamatic/routed/K/), its
# period re-timed at one corner per column, with the prjxray delay calculator our own simulation uses.
#   1. the buffered, lowered circuit exactly as research/tools/suite/dyn_all.sh makes it (dynamatic-opt on-merges,
#      canonicalize / hoist, unit impl attrs, lower-handshake-to-hw); hw.mlir's md5 must equal K/hw_mlir_md5.txt;
#   2. research/tools/suite/dyn_export.py, cells/hw/dyn_wrap.py and the synthesis of research/tools/suite/dyn_route.sh;
#   3. every seed of K/route.txt routed again (dyn_route.sh's nextpnr command, plus --sdf: output only), and its Fmax
#      must equal the recorded one to the digit (else the route is not the one the headline used: no row);
#   4. cells/gls/fid/xray_delay.py -> the route's prjxray SDF (FAST_MIN : SLOW_MIN : SLOW_MAX per arc);
#   5. research/tools/suite/dyn_sta.py: on nextpnr's own SDF (must give nextpnr's period: the check of the tool), and on
#      the prjxray SDF at: slowmax (band 1), meas (the board's measured band: LUT / routing / FF 0.2305, CARRY4 0.365,
#      MUXF7 / F8 0.32 -- BOARD-QUEUE item 36, 2026-11-29), worst (our simulation's flow column: 0.288, CARRY4 / F7F8 /
#      FF at 1) and fastmin (band 0).
# Writes OUTROOT/K/{hw.mlir, v/, route/{routed_S.json.xz, S.sdf.xz, xray_S.sdf.xz, pnr_S.log, sta_S_*.json}} and
# prints one TSV row per seed: K seed nextpnr_ps sta_nextpnr_ps slowmax_ps meas_ps worst_ps fastmin_ps unsorted_pins.
set -uo pipefail
K=$1; OR=$2
R=$(cd "$(dirname "$0")/../../.." && pwd)
TC=${TC:-$HOME/dev2/lib/fpgatoolchain}; PX=$TC/openxc7-src/prjxray
NEXTPNR=${NEXTPNR:-$TC/openxc7/bin/nextpnr-xilinx}
DYN=${DYN:-$HOME/dynamatic}; DOPT=$DYN/build/bin/dynamatic-opt
REC=$R/research/data/suite/dynamatic/routed/$K
W=$OR/$K; rm -rf "$W"; mkdir -p "$W"; W=$(cd "$W" && pwd)
[ -f "$REC/route.txt" ] || { echo "$K: no routed record ($REC/route.txt)"; exit 1; }
FX=$R/build/frontend/$K/comp/handshake_transformed.mlir
"$DOPT" "$FX" --handshake-set-buffering-properties=version=fpga20 \
    "--handshake-place-buffers=algorithm=on-merges timing-models=$DYN/data/components.json" > "$W/buffered.mlir" 2> "$W/dopt.err" \
  && "$DOPT" "$W/buffered.mlir" --handshake-canonicalize --handshake-hoist-ext-instances > "$W/export.mlir" 2>> "$W/dopt.err" \
  && "$DOPT" "$W/export.mlir" "--handshake-set-unit-impl-attr=timing-models=$DYN/data/components.json impl=flopoco" \
       > "$W/export_impl.mlir" 2>> "$W/dopt.err" \
  && "$DOPT" "$W/export_impl.mlir" --lower-handshake-to-hw > "$W/hw.mlir" 2>> "$W/dopt.err" \
  || { echo "$K: dynamatic-opt FAILED"; exit 1; }
m=$(md5sum < "$W/hw.mlir" | cut -c1-32); mr=$(cut -c1-32 "$REC/hw_mlir_md5.txt")
[ "$m" = "$mr" ] || { echo "$K: hw.mlir md5 $m, the record's $mr: not the circuit routed"; exit 1; }
python3 "$R/research/tools/suite/dyn_export.py" "$W/hw.mlir" "$W/v" > "$W/export.log" 2>&1 || { echo "$K: export FAILED"; exit 1; }
O=$W/route; mkdir -p "$O"
cat > "$O/dyn_top.xdc" <<'XDC'
set_property PACKAGE_PIN W14 [get_ports led_red]
set_property IOSTANDARD LVCMOS33 [get_ports led_red]
set_property PACKAGE_PIN W13 [get_ports led_green]
set_property IOSTANDARD LVCMOS33 [get_ports led_green]
set_property PACKAGE_PIN U18 [get_ports clk_p]
set_property IOSTANDARD LVCMOS33 [get_ports clk_p]
XDC
python3 "$R/cells/hw/dyn_wrap.py" "$W/v/$K.v" "$K" > "$O/dyn_top.v" || { echo "$K: WRAP FAILED"; exit 1; }
V=$W/v
"$TC/openxc7/bin/yosys" -p "
read_verilog -lib -specify $TC/openxc7/share/yosys/xilinx/cells_sim.v
read_verilog -lib $TC/openxc7/share/yosys/xilinx/cells_xtra.v
read_verilog $(find "$V" -name '*.v' | sort | tr '\n' ' ') $O/dyn_top.v
synth_xilinx -family xc7 -top dyn_top -flatten -nosrl -nolutram -nobram -noclkbuf
write_json $O/dyn_top.json
" > "$O/synth.log" 2>&1 || { echo "$K: SYNTH FAILED"; exit 1; }
STA=$R/research/tools/suite/dyn_sta.py
grep -E "^$K seed [0-9]+ Fmax" "$REC/route.txt" | while read -r _ _ S _ F _; do
  "$NEXTPNR" --chipdb "$TC/openxc7/xc7z010clg400.bin" --xdc "$O/dyn_top.xdc" --ignore-loops --seed "$S" \
      --freq 250 --timing-allow-fail --json "$O/dyn_top.json" --write "$O/routed_$S.json" --sdf "$O/$S.sdf" \
      > "$O/pnr_$S.log" 2>&1 || { echo "$K seed $S: PNR FAILED"; continue; }
  f=$(grep -oP "(?<=Max frequency for clock 'clk': )[0-9.]+" "$O/pnr_$S.log" | tail -1)
  [ "$f" = "$F" ] || { echo "$K seed $S: Fmax $f, the record's $F: not the route the headline used"; continue; }
  PYTHONPATH=$PX python3 "$R/cells/gls/fid/xray_delay.py" --routed "$O/routed_$S.json" --sdf "$O/$S.sdf" \
      --out "$O/xray_$S.sdf" > "$O/xray_$S.log" 2>&1 || { echo "$K seed $S: xray_delay FAILED"; continue; }
  pn=$(python3 -c "print('%.1f' % (1e6 / $f))")
  sn=$(python3 "$STA" "$O/$S.sdf" --band 1 --json "$O/sta_${S}_nextpnr.json" --paths 0 | grep -oP '(?<=period_ps )\S+')
  sm=$(python3 "$STA" "$O/xray_$S.sdf" --band 1 --json "$O/sta_${S}_slowmax.json" --paths 0 | grep -oP '(?<=period_ps )\S+')
  me=$(python3 "$STA" "$O/xray_$S.sdf" --band 0.2305 --cell CARRY4=0.365,SELMUX2_1=0.32 --json "$O/sta_${S}_meas.json" --paths 0 | grep -oP '(?<=period_ps )\S+')
  wo=$(python3 "$STA" "$O/xray_$S.sdf" --band 0.288 --cell CARRY4=1,SELMUX2_1=1,SLICE_FFX=1,RAMB18E1_RAMB18E1=1 --json "$O/sta_${S}_worst.json" --paths 0 | grep -oP '(?<=period_ps )\S+')
  fm=$(python3 "$STA" "$O/xray_$S.sdf" --band 0 --json "$O/sta_${S}_fastmin.json" --paths 0 | grep -oP '(?<=period_ps )\S+')
  un=$(python3 -c "import json; print(json.load(open('$O/sta_${S}_slowmax.json'))['n_unsorted'])")
  xz -T1 -9 -f "$O/routed_$S.json" "$O/$S.sdf" "$O/xray_$S.sdf"
  printf '%s\t%s\t%s\t%s\t%s\t%s\t%s\t%s\t%s\n' "$K" "$S" "$pn" "$sn" "$sm" "$me" "$wo" "$fm" "$un"
done
