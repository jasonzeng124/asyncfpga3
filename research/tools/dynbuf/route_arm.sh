#!/usr/bin/env bash
# route_arm.sh FRONT_K K OUT SEED... -- one arm (one buffered circuit) routed at several placer seeds and timed
# statically, as the headline times Dynamatic:
#   first seed: research/tools/dyn38/build38.sh (toolchain.sh; exp38 / wrap38 / host38; the zero-delay RTL run of the
#     dynsil_top wrapper + export + host judged by judge38.py against the C (every call's result and arrays); yosys
#     synth_xilinx; nextpnr-xilinx --ignore-loops --freq 250 --timing-allow-fail --seed S; fasm_audit; bitstream);
#   later seeds: the first seed's synthesized JSON and xdc, nextpnr with build38.sh's flags and --seed S (no fasm /
#     bitstream: nothing here goes to the board);
#   every seed: research/tools/dynsil/sanitize_names.py + cells/gls/fid/xray_delay.py (gls38.sh's first two steps) ->
#     gls/{san_routed.json, xray.sdf}; research/tools/suite/dyn_sta.py (helper sta's DSP / RAMB fill, keep/dyn_sta.py)
#     at the GLS band (edge38.sh / dynsta_cols.sh's sta_meas: 0.2305, CARRY4 0.365, SELMUX2_1 0.32, SLICE_FFX 0.40,
#     RAMB18E1 0.30) and at SLOW_MAX (band 1); nextpnr's own period.
#   and at helper sta's sta_rule corner (our sizing rule's data corner; x 1.03 = the matched margin, MARGIN.md).
# Prints one TSV row per seed: K seed nextpnr_ps sta_meas_ps sta_smax_ps luts ramb18 dsp nextpnr_sha untimed sta_rule_ps
set -uo pipefail
FK=$(cd "$1" && pwd); K=$2; mkdir -p "$3"; O=$(cd "$3" && pwd); shift 3
R=${R:-$(cd "$(dirname "$0")/../../.." && pwd)}
TC=${TC:?TC}; export TC; NEXTPNR=$TC/openxc7/bin/nextpnr-xilinx; PX=$TC/openxc7-src/prjxray
STA=$R/research/tools/suite/dyn_sta.py
GC=CARRY4=0.365,SELMUX2_1=0.32,SLICE_FFX=0.40,RAMB18E1_RAMB18E1=0.30
RC=CARRY4=0.482,SELMUX2_1=0.431,SLICE_FFX=1,RAMB18E1_RAMB18E1=1,DSP48E1_DSP48E1=0.31   # helper sta's sta_rule corner
S0=$1
B0=$O/s$S0
for S in "$@"; do
  B=$O/s$S
  if [ -s "$B/row.tsv" ]; then cat "$B/row.tsv"; continue; fi
  if [ "$S" = "$S0" ]; then
    "$R/research/tools/dyn38/build38.sh" "$FK" "$K" "$B" "$S" > "$B.build.log" 2>&1 \
      || { echo "$K seed $S BUILD-FAILED $(tail -1 "$B.build.log")"; [ "$S" = "$S0" ] && exit 1; continue; }
  else
    mkdir -p "$B/route"; cp "$B0/route/dynsil_top.xdc" "$B/route/"
    timeout ${PNR_TIMEOUT:-5400} "$NEXTPNR" --chipdb "$TC/openxc7/xc7z010clg400.bin" --xdc "$B/route/dynsil_top.xdc" --ignore-loops \
        --seed "$S" --freq 250 --timing-allow-fail --json "$B0/route/dynsil_top.json" --write "$B/route/dynsil_top_routed.json" \
        --sdf "$B/route/dynsil_top.sdf" > "$B/route/pnr.log" 2>&1 || { echo "$K seed $S PNR-FAILED"; continue; }
  fi
  G=$B/gls; mkdir -p "$G"
  PYTHONPATH=$PX python3 "$R/research/tools/dynsil/sanitize_names.py" "$B/route/dynsil_top_routed.json" "$B/route/dynsil_top.sdf" \
      "$G/san_routed.json" "$G/san.sdf" > "$G/san.log" 2>&1 || { echo "$K seed $S SANITIZE-FAILED"; continue; }
  PYTHONPATH=$PX python3 "$R/cells/gls/fid/xray_delay.py" --routed "$G/san_routed.json" --sdf "$G/san.sdf" --out "$G/xray.sdf" \
      > "$G/xray.log" 2>&1 || { echo "$K seed $S XRAY-FAILED"; continue; }
  f=$(grep -oP "(?<=Max frequency for clock 'clk': )[0-9.]+" "$B/route/pnr.log" | tail -1)
  pn=$(python3 -c "print('%.1f' % (1e6 / $f))")
  python3 "$STA" "$G/xray.sdf" --band 0.2305 --cell $GC --paths 1 --census > "$G/sta_meas.txt" 2> "$G/sta_meas.err"
  python3 "$STA" "$G/xray.sdf" --band 1 --paths 1 > "$G/sta_smax.txt" 2> "$G/sta_smax.err"
  python3 "$STA" "$G/xray.sdf" --band 0.31 --cell $RC --setup-add RAMB18E1_RAMB18E1=400 --paths 1 > "$G/sta_rule.txt" 2> "$G/sta_rule.err"
  me=$(grep -oP '(?<=period_ps )\S+' "$G/sta_meas.txt" | head -1); sm=$(grep -oP '(?<=period_ps )\S+' "$G/sta_smax.txt" | head -1)
  ru=$(grep -oP '(?<=period_ps )\S+' "$G/sta_rule.txt" | head -1)
  unt=$(grep -oP '(?<=no arc after the fill\): ).*' "$G/sta_meas.txt" | tr ' ' ','); [ -n "$unt" ] || unt=-
  SL=$B0/route/synth.log
  luts=$(grep -E "^\s+[0-9]+\s+LUT[1-6]$" "$SL" | tail -6 | awk '{s += $1} END {print s + 0}')
  br=$({ grep -E "^\s+[0-9]+\s+RAMB18E1$" "$SL" || true; } | tail -1 | awk '{print $1 + 0}')
  dsp=$({ grep -E "^\s+[0-9]+\s+DSP48E1$" "$SL" || true; } | tail -1 | awk '{print $1 + 0}')
  printf '%s\t%s\t%s\t%s\t%s\t%s\t%s\t%s\t%s\t%s\t%s\n' "$K" "$S" "$pn" "${me:-NA}" "${sm:-NA}" "$luts" "${br:-0}" "${dsp:-0}" \
      "$(sha256sum "$NEXTPNR" | cut -c1-16)" "$unt" "${ru:-NA}" | tee "$B/row.tsv"
  rm -f "$G/san.sdf" "$B/route/dynsil_top.frames"; xz -T1 -f "$B/route/dynsil_top_routed.json" "$G/san_routed.json" "$G/xray.sdf"
done
