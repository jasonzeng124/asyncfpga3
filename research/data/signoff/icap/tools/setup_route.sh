#!/usr/bin/env bash
# setup_route.sh NAME SPECNAME K N: a rebuilt route (board_rebuild, bq/hw/N) as a corner_audit route dir, prjxray SDF from
# the patched worktree's xray_delay.py (FAST_MAX comments), sizes.vh from size_io.py cur (as signoff's setup_routes.sh)
set -uo pipefail
n=$1 spec=$2 k=$3 N=$4
S=$SHARED; TC=$S/research_tc/npnr_a18; R=/tmp/bot/tmp/wt_icap; RB=/tmp/bot/tmp/wt_icap_rb
export TMPDIR=/tmp/bot/tmp/icap_tmp
H=/tmp/bot/runs/icap/bq/hw/$N; OUT=/tmp/bot/runs/icap/routes/$n; d=$OUT/seed1/pnr
mkdir -p "$d"
cp "$H/${k}_bench_gen_routed.json" "$d/soak_routed.json"; cp "$H/${k}_bench_gen.sdf" "$OUT/nextpnr.sdf"
start=$RB/$(grep '^SIZES=' "$RB/research/data/tripfuse/board_cutall/$spec.spec" | cut -d= -f2)
python3 "$R/research/tools/inplace/size_io.py" cur "$R" "$d/soak_routed.json" "$start" "$d/sizes.vh" > "$OUT/size_io.log" 2>&1 || echo "$n size_io FAILED"
PYTHONPATH=$TC/openxc7-src/prjxray python3 "$R/cells/gls/fid/xray_delay.py" --routed "$d/soak_routed.json" \
  --sdf "$OUT/nextpnr.sdf" --out "$d/soak_xray.sdf" --arcs "$OUT/arcs.tsv" > "$OUT/xray.log" 2>&1 || echo "$n xray FAILED"
echo "nextpnr npnr_a18 8eb763d9512916cd; rebuilt by board_rebuild.sh at 45dc3ba2c1 ($spec: sdf $(md5sum < "$OUT/nextpnr.sdf" | cut -c1-8))" > "$d/toolchain.txt"
echo "$n setup done $(date -u +%H:%M:%S): $(cat $d/toolchain.txt)"
