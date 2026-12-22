#!/usr/bin/env bash
# lane_rc.sh SPEC NAME -- a research board spec (INPLACE removed: one plain route, no sizer) built by
# npnr/data/cyc/rebuild_variant_ip.sh in a claude/research checkout (runs/rc/res) with tc/rc (npnr-rc) and the M1 hook
# NEXTPNR_XRAY_SDF set, so the flow's own nextpnr call writes the C++ delays of its route; then check_run.sh on the
# routed JSON + SDF that call wrote.  Bulk in runs/rc/NAME; under the desktop's one-local-build lock.
set -uo pipefail
D=$HOME/dev2/proj/afpga-npnr; SPEC=$(readlink -f "$1"); N=$2; O=$D/runs/rc/$N
get() { sed -n "s/^$1=//p" "$SPEC" | head -1; }
K=$(get K); S=$(get SEED)
rm -rf "$O"; mkdir -p "$O"
. ~/.venvs/afpga/bin/activate
export XRAY_DB=$HOME/dev2/lib/xray/prjxray-db/zynq7 TC=$D/tc/rc RV_R=$D/runs/rc/res
export NEXTPNR_XRAY_SDF=$O/c.sdf NEXTPNR_XRAY_ARCS=$O/c_arcs.tsv NEXTPNR_XRAY_RAW=$O/c_raw.tsv
t0=$(date +%s)
flock "$D/scratch/arm.lock" nice -n 10 "$D/repo/npnr/data/cyc/rebuild_variant_ip.sh" "$SPEC" "$O/lane" > "$O/lane.txt" 2>&1
echo "$N lane rc=$? $(( $(date +%s) - t0 )) s: $(tail -1 "$O/lane.txt")"
H=$O/lane/hw/bq_${K}_$S; B=${K}_bench_gen
grep "xray_rc:" "$O/lane/wt/vb_lane/cells/build/hw/$B/pnr.log" > "$O/pnr_xray_rc.txt" 2>/dev/null
cp "$O/lane/wt/vb_lane/cells/build/hw/$B/pnr.log" "$O/pnr.log" 2>/dev/null
"$D/scratch/rc/check_run.sh" "$O" "$H/${B}_routed.untrimmed.json" "$H/$B.sdf"
