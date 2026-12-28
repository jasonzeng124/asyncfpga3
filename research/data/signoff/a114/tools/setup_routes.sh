#!/usr/bin/env bash
# setup_routes.sh NAME HWDIR KERNEL SPEC -- one sample route as a corner_audit route dir (a113's tools/setup_routes.sh,
# with the a114 trees): trimmed routed json, prjxray SDF with FAST_MAX (xray_delay.py + xray_fastmax.patch, from wt_a114),
# sizes.vh from size_io.py cur.
set -uo pipefail
TC=$SHARED/research_tc/npnr_a18; R=/tmp/bot/tmp/wt_a114; export TMPDIR=/tmp/bot/tmp/a114_tmp
n=$1 g=$2 k=$3 spec=/tmp/bot/repo/$4; OUT=/tmp/bot/tmp/a114_routes; d=$OUT/$n/seed1/pnr
mkdir -p "$d"
cp "$g/${k}_bench_gen_routed.json" "$d/soak_routed.json"; cp "$g/${k}_bench_gen.sdf" "$OUT/$n/nextpnr.sdf"
echo "$n sdf $(md5sum < "$g/${k}_bench_gen.sdf" | cut -c1-8) fasm $(md5sum < "$g/${k}_bench_gen.fasm" | cut -c1-8) routed $(md5sum < "$d/soak_routed.json" | cut -c1-8)" > "$OUT/$n/ident.txt"
start=/tmp/bot/repo/$(grep '^SIZES=' "$spec" | cut -d= -f2)
python3 "$R/research/tools/inplace/size_io.py" cur "$R" "$d/soak_routed.json" "$start" "$d/sizes.vh" > "$OUT/$n/size_io.log" 2>&1 || echo "$n size_io FAILED"
PYTHONPATH=$TC/openxc7-src/prjxray taskset -c 16,17,18 python3 "$R/cells/gls/fid/xray_delay.py" --routed "$d/soak_routed.json" \
  --sdf "$OUT/$n/nextpnr.sdf" --out "$d/soak_xray.sdf" --arcs "$OUT/$n/arcs.tsv" > "$OUT/$n/xray.log" 2>&1 || echo "$n xray FAILED"
echo "$n done $(date -u +%T) $(cat $OUT/$n/ident.txt) FAST_MAX $(grep -c 'FAST_MAX [0-9-]* \*/' $d/soak_xray.sdf)"
