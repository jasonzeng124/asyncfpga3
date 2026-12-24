#!/bin/bash
# build_env.sh NAME SPEC [CORNERS] -- benchclk3: rebuild one route from its spec (rcache entry by key-ours, the spec's sdf
# check, the spec's trims with this checkout's trim_lines.py, the bit from the trimmed fasm: the audit's own_rebuild.sh),
# then the GLS env at each corner (smax = band 1.0 as margin_gate.sh smax; worst = fullstack_dump's column; meas), PS_NO_RUN=1.
set -uo pipefail
N=$1; SPEC=$(readlink -f "$2"); CORN=${3:-smax}; CPU=${CPU:-16}
R=/tmp/bot/tmp/wt_bc3; O=/tmp/bot/tmp/bc3/sta/$N; mkdir -p "$O"
export TMPDIR=/tmp/bot/tmp/bc3/tmp TC=$SHARED/research_tc/npnr_a18 COLUMNS=1000
get() { sed -n "s/^$1=//p" "$SPEC" | head -1; }
K=$(get K); S=$(get SEED); TR=$(get TRIMS); XE=$(get ENV); WS=$(get SDF); D=${K}_bench_gen
B=/tmp/bot/tmp/bc3/bq; H=$B/hw/bq_${K}_$S; RD=$B/r/${K}_$S; SDZ=$B/sizer/${K}_$S
if [ ! -s "$O/rebuild.log" ]; then
rm -rf "$H" "$RD" "$SDZ"; mkdir -p "$(dirname $H)" "$(dirname $RD)" "$(dirname $SDZ)"
RCN=$(cd $R && python3 research/tools/rcache/rcache.py key-ours "$SPEC" 2>&1 | tail -1)
(cd $R && python3 research/tools/rcache/rcache.py get "$RCN" "hw/=$H/" "r/=$RD/" "sizer/=$SDZ/") > "$O/rcache.txt" 2>&1 || { echo "RCACHE-FAILED $RCN" > "$O/status.txt"; exit 1; }
sdf=$(md5sum < "$H/$D.sdf" | cut -c1-8); [ "$sdf" = "$WS" ] || { echo "SDF $sdf != $WS" > "$O/status.txt"; exit 1; }
cp "$H/${D}_routed.json" "$H/${D}_routed.untrimmed.json"; cp "$H/$D.fasm" "$H/$D.untrimmed.fasm"; [ -f "$H/$D.bit" ] && mv "$H/$D.bit" "$H/$D.untrimmed.bit"
if [ "$TR" != - ] && [ -n "$TR" ]; then
  (cd $R && env $XE python3 research/tools/auto/trim_lines.py --partial "$H/${D}_routed.untrimmed.json" "$H/$D.untrimmed.fasm" \
      "$H/${D}_routed.json" "$H/$D.fasm" $(cat "$R/$TR")) > "$H/trim.log" 2>&1 || { echo "TRIM-FAILED" > "$O/status.txt"; exit 1; }
  grep -q '^REFUSED' "$H/trim.log" && { echo "TRIM-REFUSED" > "$O/status.txt"; exit 1; }
fi
fa=$(md5sum < "$H/$D.fasm" | cut -c1-8)
P=xc7z010clg400-1; DB=$TC/openxc7/share/nextpnr/prjxray-db/zynq7; PX=$TC/openxc7-src/prjxray
PYTHONPATH="$PX:$TC/openxc7/lib/python" taskset -c $CPU python3 "$PX/utils/fasm2frames.py" --db-root "$DB" --part "$P" "$H/$D.fasm" > "$H/$D.frames" 2> "$H/frames.log" &&
"$TC/openxc7/bin/xc7frames2bit" --part_file "$DB/$P/part.yaml" --part_name "$P" --frm_file "$H/$D.frames" --output_file "$H/$D.bit" > "$H/bit.log" 2>&1 || { echo "BIT-FAILED" > "$O/status.txt"; exit 1; }
rm -f "$H/$D.frames"
echo "rebuilt $RCN sdf $sdf, trimmed fasm $fa (spec FASM $(get FASM))" > "$O/rebuild.log"
fi
G=$R/cells/gls; PX=$TC/openxc7-src/prjxray
[ -s "$O/xray.sdf" ] || taskset -c $CPU bash -c ". $G/ps/gls_cache.sh; G=$G PX=$PX gls_xray_sdf $H $D $O/xray.sdf $O/xray.log" || { echo "XRAY-FAILED" > "$O/status.txt"; exit 1; }
for C in $CORN; do
  [ -s "$O/$C/netlist_baked.v" ] && continue
  rm -rf "$O/$C"; BI=()
  case $C in
    smax) F=(GLS_SDF_FIELD=band GLS_SDF_BAND=1.0 GLS_SDF_BAND_CELL=CARRY4=1.0,SELMUX2_1=1.0,SLICE_FFX=1.0,RAMB18E1_RAMB18E1=1.0);;
    worst) python3 "$R/research/tools/band_inst_list.py" "$H/${D}_routed.json" '\.chain\.g\[\d+\]\.u$' 0.21 "$O/chains_worst.band" > /dev/null
           F=(GLS_SDF_FIELD=band GLS_SDF_BAND=0.288 GLS_SDF_BAND_CELL=CARRY4=1,SELMUX2_1=1,SLICE_FFX=1,RAMB18E1_RAMB18E1=1 GLS_SDF_BAND_INST=@$O/chains_worst.band);;
    meas) F=(GLS_SDF_FIELD=band GLS_SDF_BAND=0.2305 GLS_SDF_BAND_CELL=CARRY4=0.365,SELMUX2_1=0.32,SLICE_FFX=0.40,RAMB18E1_RAMB18E1=0.30);;
    min) F=(GLS_SDF_FIELD=min);;
  esac
  env "${F[@]}" GLS_SDF=$O/xray.sdf GLS_MODEL=fid PS_DESIGN=$D PS_HOST=ps7_bench.v PYTHONPATH=$PX PS_NO_RUN=1 \
    taskset -c $CPU "$G/ps/build_ps.sh" "$H" "$O/$C" "" bit > "$O/$C.build.log" 2>&1 || { echo "BUILD-$C-FAILED $(tail -1 "$O/$C.build.log")" > "$O/status.txt"; exit 1; }
  rm -f "$O/$C/netlist.v" "$O/$C/annot.sdf" "$O/$C"/*.vvp
done
md5sum "$H/$D.sdf" "$H/${D}_routed.json" "$H/$D.fasm" "$H/$D.bit" "$O"/xray.sdf "$O"/*/netlist_baked.v > "$O/md5.txt" 2>&1
echo "OK $K s$S $(cat "$O/rebuild.log")" > "$O/status.txt"
