#!/usr/bin/env bash
# retime.sh VARIANT OUTDIR K S -- remake a fixed_ab.sh route's bitstream from its TRIMMED fasm and time it again
# (p_corner.sh worst -> OUTDIR/pc_worst_t): for routes timed before fixed_ab.sh remade the bit (their P was untrimmed).
set -uo pipefail
D=$HOME/dev2/proj/afpga-npnr; V=$1; OUT=$(readlink -f "$2"); K=$3; S=$4
. ~/.venvs/afpga/bin/activate
export XRAY_DB=$HOME/dev2/lib/xray/prjxray-db/zynq7 TC=$D/tc/$V
cd $D/repo
H=$OUT/hw/bq_${K}_$S; B=$H/${K}_bench_gen
DB=$TC/openxc7/share/nextpnr/prjxray-db/zynq7; PX=$TC/openxc7-src/prjxray; PART=xc7z010clg400-1
[ -f "$B.untrimmed.bit" ] || cp "$B.bit" "$B.untrimmed.bit"
PYTHONPATH="$PX:$TC/openxc7/lib/python" python3 "$PX/utils/fasm2frames.py" --db-root "$DB" --part "$PART" "$B.fasm" \
  > "$B.frames" 2> "$H/frames.log" && "$TC/openxc7/bin/xc7frames2bit" --part_file "$DB/$PART/part.yaml" \
  --part_name "$PART" --frm_file "$B.frames" --output_file "$B.bit" > "$H/bit.log" 2>&1 || { echo "bitstream FAILED"; exit 1; }
VF=kernels/$K/vec.hex; [ -f "$VF" ] || VF=research/data/suite/vec/$K.hex
nice -n 10 research/tools/corner/p_corner.sh "$H" "$K" "$OUT/pc_worst_t" "$VF" worst > "$OUT/pc_worst_t.txt" 2>&1
echo "$(basename $OUT) trimmed: $(grep -o 'P=[0-9]*' "$OUT/pc_worst_t.txt" | head -1) $(grep -o 'VERDICT: [A-Z ]*' "$OUT/pc_worst_t.txt" | head -1) $(grep -o 'odata=[0-9a-f]*' "$OUT/pc_worst_t.txt" | sort -u | tr '\n' ' ')"
