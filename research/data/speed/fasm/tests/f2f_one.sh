#!/bin/bash
# f2f_one.sh FASM OUTDIR ARM(textx|antlr) -- fasm2frames + xc7frames2bit exactly as cells/hw/build_bench.sh runs them,
# with the fasm package from $TC (textx: the image's pure-Python one) or from $FASM_ANTLR_PY (antlr: the 4.10 build).
# Prints: ARM fasm-md5 frames-md5 payload-md5 f2f_user f2f_sys f2f_wall f2f_maxrss_kb f2b_user f2b_sys
set -uo pipefail
F=$1; O=$2; ARM=$3; mkdir -p "$O"
PART=xc7z010clg400-1; DB=$TC/openxc7/share/nextpnr/prjxray-db/zynq7; PX=$TC/openxc7-src/prjxray
case $ARM in textx) LIBPY=$TC/openxc7/lib/python;; antlr) LIBPY=$FASM_ANTLR_PY;; *) echo bad arm; exit 2;; esac
PYTHONPATH="$PX:$LIBPY" /usr/bin/time -f "%U %S %e %M" -o "$O/f2f.time" python3 "$PX/utils/fasm2frames.py" --db-root "$DB" --part "$PART" \
    "$F" > "$O/out.frames" 2> "$O/frames.log" || { echo "$ARM FASM2FRAMES FAILED"; exit 1; }
/usr/bin/time -f "%U %S %e %M" -o "$O/f2b.time" "$TC/openxc7/bin/xc7frames2bit" --part_file "$DB/$PART/part.yaml" --part_name "$PART" \
    --frm_file "$O/out.frames" --output_file "$O/out.bit" > "$O/bit.log" 2>&1 || { echo "$ARM FRAMES2BIT FAILED"; exit 1; }
# payload from the sync word (the .bit header carries the frames path and a date)
pay=$(python3 -c 'import sys,hashlib; b=open(sys.argv[1],"rb").read(); i=b.find(bytes.fromhex("aa995566")); print(hashlib.md5(b[i:]).hexdigest()[:16] if i>=0 else "NOSYNC")' "$O/out.bit")
grep -q "Falling back" "$O/frames.log" && impl=textx-fallback || impl=antlr-or-silent
echo "$ARM $(md5sum < "$F" | cut -c1-16) $(md5sum < "$O/out.frames" | cut -c1-16) $pay $(cat "$O/f2f.time") $(cut -d' ' -f1,2 "$O/f2b.time") $impl"
