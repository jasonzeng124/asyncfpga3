#!/usr/bin/env bash
# lane_v34b.sh SPEC NAME TCDIR RESDIR [VAR=VALUE...] -- v34b (= npnr/data/v34/lane_v34.sh with its bulk in runs/v34b/NAME; LANE_NOPRUNE=1 leaves the bulk for a comparison, the queue prunes it then): a research board spec WITH nextpnr's in-place sizer
# (INPLACE=1 kept), built by npnr/data/cyc/rebuild_variant_ip.sh in the research checkout RESDIR (its
# research/tools/inplace/size_step.sh is the step nextpnr runs each round) with the toolchain TCDIR; VAR=VALUE are
# exported for nextpnr (e.g. NEXTPNR_CYCLE=..., or a test build's hooks).  Bulk in runs/v34b/NAME; the sizer's round dirs stay in
# NAME/lane/sizer/bq_K_S.  Under the desktop's one-local-build lock, nice 10.
set -uo pipefail
D=$HOME/dev2/proj/afpga-npnr; SPEC=$(readlink -f "$1"); N=$2; T=$(readlink -f "$3"); RES=$(readlink -f "$4"); shift 4
O=$D/runs/v34b/$N
get() { sed -n "s/^$1=//p" "$SPEC" | head -1; }
K=$(get K); S=$(get SEED)
rm -rf "$O"; mkdir -p "$O"
. ~/.venvs/afpga/bin/activate
export XRAY_DB=$HOME/dev2/lib/xray/prjxray-db/zynq7 TC=$T RV_R=$RES
for kv in "$@"; do export "$kv"; done
{ echo "spec $SPEC"; echo "tc $T $(sha256sum < "$T/openxc7/bin/nextpnr-xilinx" | cut -c1-16)"; echo "res $RES $(git -C "$RES" rev-parse --short=10 HEAD)"
  echo "size_step $(md5sum < "$RES/research/tools/inplace/size_step.sh" | cut -c1-8)"; echo "env $*"; } > "$O/info.txt"
t0=$(date +%s)
flock "$D/scratch/arm.lock" /usr/bin/time -o "$O/time.txt" -f "lane %e s wall, %U s user, %S s sys (children), max RSS %M KB" \
  nice -n 10 "$D/repo/npnr/data/cyc/rebuild_variant_ip.sh" "$SPEC" "$O/lane" > "$O/lane.txt" 2>&1
rc=$?
echo "$N lane rc=$rc $(( $(date +%s) - t0 )) s: $(tail -1 "$O/lane.txt")" | tee -a "$O/info.txt"
H=$O/lane/hw/bq_${K}_$S; B=${K}_bench_gen
cp "$O/lane/wt/vb_lane/cells/build/hw/$B/pnr.log" "$O/pnr.log" 2>/dev/null
{ echo "final sdf $(md5sum < "$H/$B.sdf" | cut -c1-8) routed.untrimmed $(md5sum < "$H/${B}_routed.untrimmed.json" | cut -c1-8) fasm $(md5sum < "$H/$B.fasm" | cut -c1-8)"
  cat "$O/lane/sizer/bq_${K}_$S/summary.txt"; } >> "$O/info.txt" 2>&1
# the rounds' own timings (nextpnr's log lines) and the peak memory of the build's processes
grep -E "sizer: (round [0-9]+: (in-process round|  band|xray in-process|IN-PROCESS|  races|.* took )|M5 in-process|in-process rounds|TEST|wrote )" "$O/pnr.log" > "$O/rounds.txt" 2>/dev/null
# the route's bulk goes once the rows above exist (npnr/tools/prune_lane.sh; a KEEP file in $O keeps it; a failed lane stays for a look)
[ $rc = 0 ] && [ -z "${LANE_NOPRUNE:-}" ] && "$D/repo/npnr/tools/prune_lane.sh" "$O"
exit $rc
