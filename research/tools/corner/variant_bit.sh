#!/usr/bin/env bash
# variant_bit.sh SRC_HW DST_HW K trimmed|untrimmed -- a copy of a route's hw dir (board_rebuild.sh / rebuild_variant.sh:
# K_bench_gen_routed.json + .fasm, their .untrimmed copies, .sdf, the bench sources) whose .bit is made from the fasm it
# carries, so that p_corner.sh (which decodes the .bit) times the circuit the json names and its provenance says
# EQUIVALENT. `untrimmed`: the json and fasm are the route as placed and routed, before the spec's trims -- the fair
# arm for a fixed-size A/B of two placements (claude/npnr FOR-RESEARCH 2026-11-30 00:53: recorded trims chosen for one
# route's margins can break another placement's route). `trimmed`: the json / fasm as trimmed.
# Why: rebuild_variant.sh (before 2026-11-30 01:4x) left the .bit of the UNTRIMMED route beside the trimmed json, so its
# routes were timed untrimmed against trimmed baselines (claude/npnr FOR-RESEARCH 2026-11-30 00:4x).
set -uo pipefail
S=$(readlink -f "$1"); mkdir -p "$2"; H=$(cd "$2" && pwd); K=$3; MODE=$4; D=${K}_bench_gen
TC=${TC:-$HOME/dev2/lib/fpgatoolchain}
case "$MODE" in trimmed|untrimmed) ;; *) echo "variant_bit: mode must be trimmed or untrimmed"; exit 2;; esac
[ -f "$S/${D}_routed.untrimmed.json" ] && [ -f "$S/$D.untrimmed.fasm" ] || { echo "variant_bit: $S lacks the untrimmed json / fasm"; exit 2; }
cp -r "$S"/. "$H"/
if [ "$MODE" = untrimmed ]; then
  cp "$S/${D}_routed.untrimmed.json" "$H/${D}_routed.json"; cp "$S/$D.untrimmed.fasm" "$H/$D.fasm"
fi
rm -f "$H/$D.bit" "$H/$D.frames"
P=xc7z010clg400-1; DB=$TC/openxc7/share/nextpnr/prjxray-db/zynq7; PX=$TC/openxc7-src/prjxray
PYTHONPATH="$PX:$TC/openxc7/lib/python" python3 "$PX/utils/fasm2frames.py" --db-root "$DB" --part "$P" "$H/$D.fasm" \
  > "$H/$D.frames" 2> "$H/frames.log" &&
"$TC/openxc7/bin/xc7frames2bit" --part_file "$DB/$P/part.yaml" --part_name "$P" --frm_file "$H/$D.frames" \
  --output_file "$H/$D.bit" > "$H/bit.log" 2>&1 || { echo "variant_bit: bitstream FAILED (see $H/frames.log, bit.log)"; exit 1; }
echo "variant_bit: $K $MODE: fasm $(md5sum < "$H/$D.fasm" | cut -c1-8) bit $(md5sum < "$H/$D.bit" | cut -c1-8) json $(md5sum < "$H/${D}_routed.json" | cut -c1-8) in $H"
