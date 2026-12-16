#!/bin/bash
# mkrung.sh SPEC BQHW TRIMS RUNGHW -- one rung of the ladder: the route SPEC names (rebuilt byte for byte by
# board_rebuild.sh into BQHW, which keeps its untrimmed json / fasm), with the trims in TRIMS (MACRO=LEN per line, every
# line that differs from the spec's SIZES) applied by LUT INIT only, exactly as board_rebuild.sh applies a spec's TRIMS
# (research/tools/auto/trim_lines.py --partial under the spec's ENV, then fasm2frames + xc7frames2bit, ffmux_scan).
# Writes RUNGHW/{collatz_bench_gen.{bit,sdf,fasm},_routed.json} (what margin_gate.sh reads), RUNGHW/trim.log,
# RUNGHW/md5.txt (sdf, trimmed fasm: the two md5s a spec checks). Refuses (exit 1) on any REFUSED trim.
set -uo pipefail
SPEC=$(readlink -f "$1"); BQ=$(readlink -f "$2"); TR=$(readlink -f "$3"); H=$4
R=$(cd "$(dirname "$0")/../../.." && pwd); D=${KE_D:-collatz_bench_gen}
export TC=${OE_TC:-$SHARED/research_tc/npnr_a13}   # the a13 binary that routed flow v16 (not the shell TC)
XE=$(sed -n 's/^ENV=//p' "$SPEC" | head -1)
mkdir -p "$H"; H=$(cd "$H" && pwd)
cp "$BQ/$D.sdf" "$H/"; cp "$BQ/toolchain.txt" "$H/" 2>/dev/null
[ -f "$BQ/${D}_routed.untrimmed.json" ] && [ -f "$BQ/$D.untrimmed.fasm" ] || { echo "mkrung: no untrimmed route in $BQ"; exit 1; }
if [ -s "$TR" ]; then
  env $XE python3 "$R/research/tools/auto/trim_lines.py" --partial "$BQ/${D}_routed.untrimmed.json" "$BQ/$D.untrimmed.fasm" \
    "$H/${D}_routed.json" "$H/$D.fasm" $(cat "$TR") > "$H/trim.log" 2>&1 || { echo "mkrung: trim FAILED ($H/trim.log)"; exit 1; }
  grep -q '^REFUSED' "$H/trim.log" && { echo "mkrung: $(grep -c '^REFUSED' "$H/trim.log") trim(s) refused ($H/trim.log)"; exit 1; }
else
  cp "$BQ/${D}_routed.untrimmed.json" "$H/${D}_routed.json"; cp "$BQ/$D.untrimmed.fasm" "$H/$D.fasm"; : > "$H/trim.log"
fi
P=xc7z010clg400-1; DB=$TC/openxc7/share/nextpnr/prjxray-db/zynq7; PX=$TC/openxc7-src/prjxray
PYTHONPATH="$PX:$TC/openxc7/lib/python" python3 "$PX/utils/fasm2frames.py" --db-root "$DB" --part "$P" "$H/$D.fasm" \
  > "$H/$D.frames" 2> "$H/frames.log" &&
"$TC/openxc7/bin/xc7frames2bit" --part_file "$DB/$P/part.yaml" --part_name "$P" --frm_file "$H/$D.frames" \
  --output_file "$H/$D.bit" > "$H/bit.log" 2>&1 || { echo "mkrung: bitstream FAILED"; exit 1; }
rm -f "$H/$D.frames"
python3 "$R/research/tools/ffmux_scan.py" "$H/$D.fasm" > "$H/ffmux.txt" 2>&1 || { echo "mkrung: ffmux_scan flags the fasm"; exit 1; }
echo "sdf $(md5sum < "$H/$D.sdf" | cut -c1-8) fasm $(md5sum < "$H/$D.fasm" | cut -c1-8) bit-from-sync $(python3 "$R/research/tools/dynsil/board/bitmd5.py" "$H/$D.bit" | cut -c1-8) trims $(grep -c . "$TR" 2>/dev/null || echo 0)" | tee "$H/md5.txt"
