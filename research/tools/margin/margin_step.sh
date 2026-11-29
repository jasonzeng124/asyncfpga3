#!/usr/bin/env bash
# margin_step.sh SPEC BASE_RUNS MACRO LEN OUTDIR -- one step of "make it fail on purpose" (owner, PROGRAM.md 2026-11-29
# 20:40 UTC): the route of a board spec (research/tools/suite/board_rebuild.sh, already run with BQ_RUNS=BASE_RUNS: the
# route byte for byte, its untrimmed json / fasm kept), with ONE matched-delay line set to LEN elements by the trim step
# (research/tools/auto/trim_lines.py --partial: LUT INITs only -- the line's entry moves, nothing is placed or routed
# again) on top of the spec's own recorded trims. Writes OUTDIR/hw/bq_K_S/{K_bench_gen.fasm, _routed.json, .bit, .sdf}
# and prints one line: LEN, whether the trim applied, how many FASM lines differ from the spec's judged bits (only that
# line's LUT INITs may), and the fasm / bit md5s. Exit 1 if the trim was refused or anything else moved.
set -uo pipefail
R=$(cd "$(dirname "$0")/../../.." && pwd); SPEC=$(readlink -f "$1"); BR=$2; MAC=$3; L=$4; mkdir -p "$5"; OUT=$(cd "$5" && pwd)
TC=${TC:-$HOME/dev2/lib/fpgatoolchain}
get() { sed -n "s/^$1=//p" "$SPEC" | head -1; }
K=$(get K); S=$(get SEED); TR=$(get TRIMS); XE=$(get ENV)
N=bq_${K}_$S; D=${K}_bench_gen; B=$BR/hw/$N; H=$OUT/hw/$N
[ -f "$B/${D}_routed.untrimmed.json" ] || { echo "margin_step: no rebuilt route in $B (run board_rebuild.sh with BQ_RUNS=$BR first)"; exit 2; }
mkdir -p "$H"
cp "$B/${D}_routed.untrimmed.json" "$B/$D.untrimmed.fasm" "$B/$D.sdf" "$H/"
cp "$B/${D}_kernel_bench.v" "$B/${K}_kernel_bench.v" "$H/" 2>/dev/null
for f in "$B"/*; do [ -e "$H/$(basename "$f")" ] || cp -r "$f" "$H/"; done    # everything else the gate reads, as built
TL=$(mktemp); { [ "$TR" != - ] && [ -n "$TR" ] && grep -v "^$MAC=" "$R/$TR"; echo "$MAC=$L"; } > "$TL"
cd "$R"
env $XE python3 research/tools/auto/trim_lines.py --partial "$H/${D}_routed.untrimmed.json" "$H/$D.untrimmed.fasm" \
  "$H/${D}_routed.json" "$H/$D.fasm" $(cat "$TL") > "$H/trim.log" 2>&1 || { echo "margin_step: $MAC=$L trim FAILED (see $H/trim.log)"; exit 1; }
rm -f "$TL"
if grep -q "^REFUSED" "$H/trim.log"; then echo "margin_step: $MAC=$L REFUSED: $(grep '^REFUSED' "$H/trim.log" | head -2 | tr '\n' ' ')"; exit 1; fi
P=xc7z010clg400-1; DB=$TC/openxc7/share/nextpnr/prjxray-db/zynq7; PX=$TC/openxc7-src/prjxray
PYTHONPATH="$PX:$TC/openxc7/lib/python" python3 "$PX/utils/fasm2frames.py" --db-root "$DB" --part "$P" "$H/$D.fasm" \
  > "$H/$D.frames" 2> "$H/frames.log" &&
"$TC/openxc7/bin/xc7frames2bit" --part_file "$DB/$P/part.yaml" --part_name "$P" --frm_file "$H/$D.frames" \
  --output_file "$H/$D.bit" > "$H/bit.log" 2>&1 || { echo "margin_step: bitstream FAILED"; exit 1; }
nd=$(diff <(sort "$B/$D.fasm") <(sort "$H/$D.fasm") | grep -c '^[<>]')
other=$(diff <(sort "$B/$D.fasm") <(sort "$H/$D.fasm") | grep '^[<>]' | grep -vc 'LUT.INIT' || true)
echo "margin_step: $K s$S $MAC=$L: trim applied; $nd fasm lines differ from the judged bits ($other not a LUT INIT); fasm $(md5sum < "$H/$D.fasm" | cut -c1-8) bit $(md5sum < "$H/$D.bit" | cut -c1-8) in $H"
[ "$other" = 0 ] || exit 1
