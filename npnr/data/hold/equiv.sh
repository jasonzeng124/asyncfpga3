#!/usr/bin/env bash
# equiv.sh ROUTED_JSON FASM SDF WORK -- the flow's bitstream equivalence check on one route, as cells/gls/ps/build_ps.sh
# does it for a bench ("bit" mode): FASM -> frames -> bit (build38.sh's recipe), cells/gls/fid/fasm2net.py --ps7 (the
# netlist decoded from the bits), cells/gls/fid/fasm_equiv.py against the routed JSON (VERDICT must be EQUIVALENT).
set -uo pipefail
D=$HOME/dev2/proj/afpga-npnr; C=$D/repo/cells; J=$(readlink -f "$1"); F=$(readlink -f "$2"); S=$(readlink -f "$3"); W=$4
mkdir -p "$W"; W=$(cd "$W" && pwd)
. ~/.venvs/afpga/bin/activate
export TC=$D/tc/hold; PRJXRAY_DB=$TC/openxc7/share/nextpnr/prjxray-db/zynq7; PRJXRAY_SRC=$TC/openxc7-src/prjxray; PART=xc7z010clg400-1
export XRAY_DB=$HOME/dev2/lib/xray/prjxray-db/zynq7
PYTHONPATH="$PRJXRAY_SRC:$TC/openxc7/lib/python${PYTHONPATH:+:$PYTHONPATH}" nice -n 10 python3 "$PRJXRAY_SRC/utils/fasm2frames.py" \
    --db-root "$PRJXRAY_DB" --part "$PART" "$F" > "$W/x.frames" 2> "$W/frames.log" || { echo "fasm2frames FAILED"; exit 1; }
"$TC/openxc7/bin/xc7frames2bit" --part_file "$PRJXRAY_DB/$PART/part.yaml" --part_name "$PART" \
    --frm_file "$W/x.frames" --output_file "$W/x.bit" > "$W/bit.log" 2>&1; rm -f "$W/x.frames"
[ -s "$W/x.bit" ] || { echo "no bitstream"; exit 1; }
PYTHONPATH="$PRJXRAY_SRC" nice -n 10 python3 "$C/gls/fid/fasm2net.py" --ps7 --bit "$W/x.bit" --out "$W/fid" --names "$J" --sdf "$S" > "$W/fasm2net.log" 2>&1 || { echo "fasm2net FAILED: $(tail -1 $W/fasm2net.log)"; exit 1; }
PYTHONPATH="$PRJXRAY_SRC" nice -n 10 python3 "$C/gls/fid/fasm_equiv.py" "$J" "$W/fid/fasm_routed.json" "$W/fid/routes.tsv" \
    "$W/fid/stubs.tsv" --out "$W/fid/equiv.txt" --max 4 > "$W/equiv.log" 2>&1
echo "bit $(md5sum < "$W/x.bit" | cut -c1-8): $(grep -o 'VERDICT.*' "$W/fid/equiv.txt" | head -1)"
