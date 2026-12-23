#!/usr/bin/env bash
# mkroute.sh NAME SPEC_REL -- auditor c4 (T274): one shipped route from its spec, no board_rebuild (no git worktree ops):
#  1 rcache.py get (read-only) of key-ours -> routes/NAME/{hw,r,sizer}; 2 own md5: sdf == spec SDF;
#  3 spec trims with HEAD's trim_lines.py --partial (env = spec ENV); trimmed fasm md5 (== spec FASM when pinned);
#  4 bit from trimmed fasm (fasm2frames + xc7frames2bit); 5 xray SDF (gls_cache.sh gls_xray_sdf);
#  6 corner_audit route dir seed1/pnr: soak_routed.json (trimmed), soak_xray.sdf (fresh, untrimmed route), sizes.vh
#  7 GLS envs at SLOW_MAX (band 1.0) and FAST_MIN (min) by build_ps.sh ... bit, PS_NO_RUN=1
set -uo pipefail
N=$1; SP=$2; B=/tmp/bot/t274/c4; RS=$B/rs; O=$B/routes/$N; CPU=${CPU:-0-2}
export TC=$SHARED/research_tc/npnr_a18 TMPDIR=$B/tmp COLUMNS=1000; mkdir -p $TMPDIR
get() { sed -n "s/^$1=//p" "$RS/$SP" | head -1; }
K=$(get K); S=$(get SEED); WS=$(get SDF); WF=$(get FASM); XE=$(get ENV); TR=$(get TRIMS); Z=$(get SIZES); D=${K}_bench_gen
rm -rf $O; mkdir -p $O
KEY=$(cd $RS && python3 -I research/tools/rcache/rcache.py key-ours "$RS/$SP" | tail -1) || { echo "$N: no key"; exit 1; }
(cd $RS && python3 -I research/tools/rcache/rcache.py get "$KEY" "hw/=$O/hw/" "r/=$O/r/" "sizer/=$O/sizer/") > $O/rcache.txt 2>&1 || { echo "$N: rcache get failed"; cat $O/rcache.txt; exit 1; }
H=$O/hw; s=$(md5sum < $H/$D.sdf | cut -c1-8)
echo "$N: spec $SP"; echo "$N: rcache $KEY"
echo "$N: sdf $s (spec $WS) $([ "$s" = "$WS" ] && echo SDF-OK || echo SDF-MISMATCH)"
cp $H/${D}_routed.json $H/${D}_routed.untrimmed.json; cp $H/$D.fasm $H/$D.untrimmed.fasm; [ -f $H/$D.bit ] && mv $H/$D.bit $H/$D.untrimmed.bit
if [ -n "$TR" ] && [ "$TR" != - ]; then
  (cd $RS && env $XE python3 research/tools/auto/trim_lines.py --partial $H/${D}_routed.untrimmed.json $H/$D.untrimmed.fasm \
      $H/${D}_routed.json $H/$D.fasm $(cat $RS/$TR)) > $H/trim.log 2>&1 || echo "$N: trim FAILED"
  echo "$N: trims $(wc -w < $RS/$TR) words, refused $(grep -c '^REFUSED' $H/trim.log)"
fi
f=$(md5sum < $H/$D.fasm | cut -c1-8); echo "$N: trimmed fasm $f (spec $WF) $([ "$f" = "$WF" ] && echo FASM-OK || { [ "$WF" = 00000000 ] && echo FASM-UNPINNED || echo FASM-MISMATCH; })"
P=xc7z010clg400-1; DB=$TC/openxc7/share/nextpnr/prjxray-db/zynq7; PX=$TC/openxc7-src/prjxray
PYTHONPATH="$PX:$TC/openxc7/lib/python" taskset -c $CPU python3 "$PX/utils/fasm2frames.py" --db-root "$DB" --part "$P" "$H/$D.fasm" > "$H/$D.frames" 2> "$H/frames.log" &&
"$TC/openxc7/bin/xc7frames2bit" --part_file "$DB/$P/part.yaml" --part_name "$P" --frm_file "$H/$D.frames" --output_file "$H/$D.bit" > "$H/bit.log" 2>&1 || echo "$N: BIT FAILED"
echo "$N: bit $(md5sum < $H/$D.bit | cut -c1-8)"
G=$RS/cells/gls
taskset -c $CPU bash -c ". $G/ps/gls_cache.sh; G=$G PX=$PX gls_xray_sdf $H $D $O/xray.sdf $O/xray.log" || echo "$N: XRAY FAILED"
echo "$N: xray.sdf $(md5sum < $O/xray.sdf | cut -c1-8)"
Pd=$O/seed1/pnr; mkdir -p $Pd; cp $H/${D}_routed.json $Pd/soak_routed.json
PYTHONPATH=$PX taskset -c $CPU python3 $G/fid/xray_delay.py --routed $H/${D}_routed.untrimmed.json --sdf $H/$D.sdf --out $Pd/soak_xray.sdf > $O/xray_untrimmed.log 2>&1 || echo "$N: xray(untrimmed) FAILED"
echo "$N: rule soak_xray.sdf (untrimmed route) $(md5sum < $Pd/soak_xray.sdf | cut -c1-8); r/xray.sdf in entry $(md5sum < $O/r/xray.sdf 2>/dev/null | cut -c1-8)"
python3 $RS/research/tools/inplace/size_io.py cur $RS $Pd/soak_routed.json $RS/$Z $Pd/sizes.vh > $O/size_io.log 2>&1 || echo "$N: size_io FAILED"
echo "$N: routed(trimmed) $(md5sum < $Pd/soak_routed.json | cut -c1-8) sizes.vh $(grep -c define $Pd/sizes.vh) lines"
for C in smax min; do
  if [ $C = smax ]; then F=(GLS_SDF_FIELD=band GLS_SDF_BAND=1.0 GLS_SDF_BAND_CELL=CARRY4=1.0,SELMUX2_1=1.0,SLICE_FFX=1.0,RAMB18E1_RAMB18E1=1.0)
  else F=(GLS_SDF_FIELD=min); fi
  env "${F[@]}" GLS_SDF=$O/xray.sdf GLS_MODEL=fid PS_DESIGN=$D PS_HOST=ps7_bench.v PYTHONPATH=$PX PS_NO_RUN=1 \
    taskset -c $CPU "$G/ps/build_ps.sh" "$H" "$O/$C" "" bit > "$O/$C.build.log" 2>&1 || echo "$N: BUILD-$C FAILED $(tail -1 $O/$C.build.log)"
  echo "$N: gls env $C: $(grep -o 'VERDICT.*' $O/$C/provenance.txt | head -1) netlist_baked $(md5sum < $O/$C/netlist_baked.v | cut -c1-8)"
done
