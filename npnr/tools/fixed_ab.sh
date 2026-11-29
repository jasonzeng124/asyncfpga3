#!/usr/bin/env bash
# fixed_ab.sh VARIANT SPEC NAME [VAR=VALUE ...] -- a board spec's route placed and routed AGAIN by the shadow toolchain
# tc/VARIANT under the given environment (e.g. NEXTPNR_ASYNC_GRAPH=...), at the spec's own sizes, seed, MLIR, ENV and
# recorded trims (research/tools/corner/rebuild_variant.sh), then timed by the event graph at the flow column
# (research/tools/corner/p_corner.sh worst).  A fixed-size test: the flow would re-size every line to the new route.
# Work files: ~/dev2/proj/afpga-npnr/runs/fx/NAME.  Prints one line: NAME sdf P trims-refused verdict odata-set.
set -uo pipefail
D=$HOME/dev2/proj/afpga-npnr
V=$1; SPEC=$(readlink -f "$2"); NAME=$3; shift 3
. ~/.venvs/afpga/bin/activate
export XRAY_DB=$HOME/dev2/lib/xray/prjxray-db/zynq7 TC=$D/tc/$V
export BD_TOOLCHAIN_LOG=$D/runs/fx/toolchain.log
OUT=$D/runs/fx/$NAME
mkdir -p "$OUT"
cd $D/repo
get() { sed -n "s/^$1=//p" "$SPEC" | head -1; }
K=$(get K); S=$(get SEED)
VF=kernels/$K/vec.hex; [ -f "$VF" ] || VF=research/data/suite/vec/$K.hex
for kv in "$@"; do export "$kv"; done
nice -n 10 research/tools/corner/rebuild_variant.sh "$SPEC" "$OUT" > "$OUT/rebuild.txt" 2>&1
tail -1 "$OUT/rebuild.txt"
H=$OUT/hw/bq_${K}_$S
# rebuild_variant.sh trims the routed json and the fasm but leaves the .bit untrimmed, and the full stack decodes the
# .bit: remake it from the trimmed fasm as board_rebuild.sh does, or P is the UNTRIMMED circuit's (and the stack says
# NOT EQUIVALENT: the json's trimmed LUTs differ from the bits)
DB=$TC/openxc7/share/nextpnr/prjxray-db/zynq7; PX=$TC/openxc7-src/prjxray; PART=xc7z010clg400-1; B=$H/${K}_bench_gen
cp "$B.bit" "$B.untrimmed.bit"
PYTHONPATH="$PX:$TC/openxc7/lib/python" python3 "$PX/utils/fasm2frames.py" --db-root "$DB" --part "$PART" "$B.fasm" \
  > "$B.frames" 2> "$H/frames.log" && "$TC/openxc7/bin/xc7frames2bit" --part_file "$DB/$PART/part.yaml" \
  --part_name "$PART" --frm_file "$B.frames" --output_file "$B.bit" > "$H/bit.log" 2>&1 || { echo "$NAME: bitstream FAILED"; exit 1; }
grep -h "async-timing\|router2: critical" "$OUT/wt/"*/cells/build/hw/${K}_bench_gen/pnr.log 2>/dev/null | tail -8 > "$OUT/async.txt"
cp "$OUT/wt/"*/cells/build/hw/${K}_bench_gen/pnr.log "$OUT/pnr.log" 2>/dev/null
for kv in "$@"; do unset "${kv%%=*}"; done
nice -n 10 research/tools/corner/p_corner.sh "$H" "$K" "$OUT/pc_worst" "$VF" worst > "$OUT/pc_worst.txt" 2>&1
P=$(grep -o 'P=[0-9]*' "$OUT/pc_worst.txt" | head -1)
VER=$(grep -o 'VERDICT: [A-Z]*' "$OUT/pc_worst.txt" | head -1)
OD=$(grep -o 'odata=[0-9a-f]*' "$OUT/pc_worst.txt" | sort -u | tr '\n' ' ')
echo "$NAME sdf=$(md5sum < "$H/${K}_bench_gen.sdf" | cut -c1-8) $P refused=$(grep -c '^REFUSED' "$H/trim.log" 2>/dev/null) $VER $OD"
