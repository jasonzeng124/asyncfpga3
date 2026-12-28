#!/usr/bin/env bash
# ship_bit.sh SPEC OUTDIR -- the farm's half of shipping a judged route's bits to the board (PROGRAM 2026-12-22 23:16
# item 7: ~98 % of a board item's wall time was the desk re-routing routes the farm had already built).
#   1. research/tools/suite/board_rebuild.sh SPEC: the route rebuilt byte for byte exactly as the board rebuilds it (sdf
#      checked; every recorded trim applied; the trimmed fasm md5 checked, or REPORTED when the spec names no judged fasm
#      (FASM=00000000: BQ_FASM_REPORT=1 is set here only then); the bitstream made from the checked trimmed fasm);
#   2. research/tools/suite/bitcfg.py pack: that bitstream as OUTDIR/K_sS.bit.xz.b64 (xz -9e, then base64: a farm task
#      returns text only, research/cluster/README.md), unpacked again and checked;
#   3. OUTDIR/ship.txt: KEY=VALUE lines research/tools/suite/attach_bits.py reads (SPEC, K, SEED, SDF, FASM, BITCFG, the
#      file's name and the md5 of its text, xz bytes, and what made the bits: tree, nextpnr sha256/16, prjxray segbits md5).
# Prints one line: "ship_bit: K sS SHIPPED BITCFG <md5> (<xz bytes> xz)" or "ship_bit: K sS NOT SHIPPED (<why>)"; exit 0 /
# 1. Work: ${BQ_RUNS:-$RUNS/bq} (RUNS from the farm), lane ${BQ_LANE:-ship}. SHIP_REBUILT_LOG=FILE skips step 1 for a caller
# that already rebuilt SPEC with the same BQ_RUNS (FILE = that board_rebuild.sh output; its OK line is required). Needs what board_rebuild.sh needs ($TC with
# cells/verify/toolchain.sh passing, XRAY_DB). A request body runs it once per task, e.g. after its own rebuild checks:
#   research/tools/suite/ship_bit.sh "$SPEC" "$OUT"
set -uo pipefail
R=$(cd "$(dirname "$0")/../../.." && pwd); SPEC=$(readlink -f "${1:?usage: ship_bit.sh SPEC OUTDIR}"); OUT=${2:?usage: ship_bit.sh SPEC OUTDIR}
mkdir -p "$OUT"
get() { sed -n "s/^$1=//p" "$SPEC" | head -1; }
K=$(get K); S=$(get SEED); WS=$(get SDF); WF=$(get FASM)
no() { echo "ship_bit: $K s$S NOT SHIPPED ($*)" | tee "$OUT/ship_status.txt"; exit 1; }
[ -n "$K" ] && [ -n "$S" ] && [ -n "$WS" ] || no "spec $SPEC lacks K / SEED / SDF"
grep -q '^BITCFG=' "$SPEC" && no "the spec already ships bits (BITCFG): ship from the spec it was made from"
BQ=${BQ_RUNS:-${RUNS:-$HOME/runs}/bq}; mkdir -p "$BQ"
FR=0; [ "$WF" = 00000000 ] && FR=1
RL=$OUT/rebuild.txt
if [ -n "${SHIP_REBUILT_LOG:-}" ]; then
  # SHIP_REBUILT_LOG=FILE: the caller already ran board_rebuild.sh on SPEC with this BQ_RUNS (e.g. v32_route.sh); FILE is
  # its output, and only its OK line is taken: the files it left in $BQ/hw/bq_K_S are checked below as after a rebuild here
  RL=$SHIP_REBUILT_LOG
else
  BQ_FASM_REPORT=$FR BQ_RUNS=$BQ BQ_LANE=${BQ_LANE:-ship} "$R/research/tools/suite/board_rebuild.sh" "$SPEC" > "$RL" 2>&1 < /dev/null
fi
grep -q "^board_rebuild: $K seed $S OK" "$RL" || no "rebuild: $(grep '^board_rebuild: ' "$RL" | tail -1 | cut -c1-200)"
D=${K}_bench_gen; H=$BQ/hw/bq_${K}_$S
sdf=$(md5sum < "$H/$D.sdf" | cut -c1-8); fa=$(md5sum < "$H/$D.fasm" | cut -c1-32)
[ "$sdf" = "$WS" ] || no "rebuilt sdf $sdf, not the spec's $WS"
[ "$FR" = 1 ] || [ "${fa:0:8}" = "$WF" ] || no "trimmed fasm ${fa:0:8}, not the spec's $WF"
F=${K}_s$S.bit.xz.b64
P=$(python3 "$R/research/tools/suite/bitcfg.py" pack "$H/$D.bit" "$OUT/$F") || no "pack: $P"
BC=$(echo "$P" | sed -n 's/^BITCFG=\([0-9a-f]*\) .*/\1/p'); XZ=$(echo "$P" | sed -n 's/.* xz=\([0-9]*\).*/\1/p')
DB=$TC/openxc7/share/nextpnr/prjxray-db/zynq7
{
  echo "# ship_bit.sh $(date -u +%FT%TZ): the bits of $K seed $S as board_rebuild.sh made them from the spec below"
  echo "SPEC=$(realpath --relative-to="$R" "$SPEC")"
  echo "K=$K"; echo "SEED=$S"; echo "SDF=$sdf"; echo "FASM=$fa"
  echo "FASM_CHECKED=$([ "$FR" = 1 ] && echo "no (the spec names no judged fasm; reported)" || echo "yes (= the spec's $WF)")"
  echo "BITCFG=$BC"; echo "FILE=$F"; echo "FILE_MD5=$(md5sum < "$OUT/$F" | cut -c1-32)"; echo "XZ_BYTES=$XZ"
  echo "TREE=$(git -C "$R" rev-parse HEAD 2>/dev/null)"
  echo "NEXTPNR=$(sha256sum "$TC/openxc7/bin/nextpnr-xilinx" | cut -c1-16)"
  echo "PRJXRAY_SEGBITS=$(find "$DB" -maxdepth 1 -name 'segbits*.db' | sort | xargs cat | md5sum | cut -c1-16)"
} > "$OUT/ship.txt"
echo "ship_bit: $K s$S SHIPPED BITCFG $BC ($XZ bytes xz; sdf $sdf, trimmed fasm ${fa:0:8})" | tee "$OUT/ship_status.txt"
