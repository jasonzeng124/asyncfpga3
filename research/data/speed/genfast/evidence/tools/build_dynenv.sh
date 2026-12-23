#!/bin/bash
# build_dynenv.sh B NAME -- gls38.sh's steps 1-4 (sanitize, xray, fasm2net, equiv, gen.py, memmap, annot gate) on build dir B,
# written only under /tmp/bot/tmp/genfast/dynenvs/NAME (B is read). The image's toolchain (TC default), as gls38.sh.
set -uo pipefail
B=$1; N=$2; R=/tmp/bot/tmp/genfast/wtb; WORK=/tmp/bot/tmp/genfast/dynenvs/$N; mkdir -p $WORK
export TC=${TC:-$HOME/dev2/lib/fpgatoolchain}; PX=$TC/openxc7-src/prjxray; G=$R/cells/gls
O=$B/route; D=dynsil_top; export PYTHONPATH=$PX; TIMEFORMAT='%R %U %S'
if [ ! -s $O/${D}_routed.json ] && [ -s $O/${D}_routed.json.xz ]; then   # dynbuf keeps the routed json xz-compressed
  L=/tmp/bot/tmp/genfast/dynroutes/$N; mkdir -p $L; xz -dc $O/${D}_routed.json.xz > $L/${D}_routed.json
  for f in $D.bit $D.sdf route.txt; do ln -sf $O/$f $L/$f; done; O=$L
fi
{ time {
python3 "$R/research/tools/dynsil/sanitize_names.py" "$O/${D}_routed.json" "$O/$D.sdf" "$WORK/san_routed.json" "$WORK/san.sdf" > $WORK/san.log 2>&1
python3 "$G/fid/xray_delay.py" --routed "$WORK/san_routed.json" --sdf "$WORK/san.sdf" --out "$WORK/xray.sdf" > "$WORK/xray.log" 2>&1
python3 "$G/fid/fasm2net.py" --ps7 --bit "$O/$D.bit" --out "$WORK/fid" --names "$WORK/san_routed.json" --sdf "$WORK/xray.sdf" > "$WORK/fasm2net.log" 2>&1
python3 "$G/fid/fasm_equiv.py" "$WORK/san_routed.json" "$WORK/fid/fasm_routed.json" "$WORK/fid/routes.tsv" "$WORK/fid/stubs.tsv" --out "$WORK/fid/equiv.txt" --max 4 > "$WORK/equiv.log" 2>&1
cp "$WORK/fid/fasm_routed.json" "$WORK/routed.json"; cp "$WORK/fid/fasm.sdf" "$WORK/routed.sdf"
export GLS_WORK=$WORK GLS_MODEL=fid GLS_SDF_FIELD=band GLS_SDF_BAND=0.2305 GLS_SDF_BAND_CELL=CARRY4=0.365,SELMUX2_1=0.32,SLICE_FFX=0.40,RAMB18E1_RAMB18E1=0.30
unset GLS_SDF_BAND_INST GLS_SCATTER GLS_SCATTER_REGION GLS_SCATTER_MODE GLS_SCATTER_SEED
cd $WORK && python3 "$G/gen.py" > gen.log 2>&1 && python3 "$R/research/tools/dyn38/memmap38.py" "$(cat "$B/memgeo")" dyn38_mem.v "$WORK/san_routed.json" names.map > memmap.log 2>&1
python3 "$R/research/data/speed/gen/annot_gate.py" "$WORK" netlist_baked.v > annotate.log 2>&1
} ; } 2> $WORK/env.time
echo "$B" > $WORK/B.txt; grep -o 'VERDICT.*' $WORK/fid/equiv.txt > $WORK/equiv_verdict.txt
rm -rf $WORK/fid $WORK/san_routed.json $WORK/san.sdf $WORK/xray.sdf $WORK/routed.json $WORK/routed.sdf $WORK/netlist.v $WORK/annot.sdf
echo "$N $(tail -1 $WORK/env.time) $(cat $WORK/equiv_verdict.txt) annot=$(grep -c ANNOTATE_DONE $WORK/annotate.log)"
