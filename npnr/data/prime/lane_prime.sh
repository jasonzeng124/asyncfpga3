#!/usr/bin/env bash
# lane_prime.sh SPEC NAME TCDIR RESDIR [VAR=VALUE...] -- scratch/m5c2/lane_m5c2.sh with its bulk in runs/prime/NAME
# (KEEP touched at once): npnr/data/cyc/rebuild_variant_ip.sh in the research checkout RESDIR (its
# research/tools/inplace/size_step.sh is the step nextpnr runs each round: at c100d8aad5 the corner sign-off) with the
# toolchain TCDIR.  Under the desktop's one-local-build lock, nice 10, pinned to CPUS (default 2,3: two cores, as the
# step runs its SLOW and FAST corners at once).  Writes NAME/lane.done (or lane.failed) when the lane ends.
set -uo pipefail
D=$HOME/dev2/proj/afpga-npnr; SPEC=$(readlink -f "$1"); N=$2; T=$(readlink -f "$3"); RES=$(readlink -f "$4"); shift 4
O=$D/runs/prime/$N; CPUS=${CPUS:-2,3}
get() { sed -n "s/^$1=//p" "$SPEC" | head -1; }
K=$(get K); S=$(get SEED)
[ -e "$O" ] && { echo "$O exists: give a new NAME"; exit 2; }
mkdir -p "$O"; touch "$O/KEEP"
. ~/.venvs/afpga/bin/activate
export XRAY_DB=$HOME/dev2/lib/xray/prjxray-db/zynq7 TC=$T RV_R=$RES
for kv in "$@"; do export "$kv"; done
{ echo "spec $SPEC"; echo "rebuild script ${RVS:-rebuild_variant_ip.sh}; SZR ${SZR:-the same tree} $([ -n "${SZR:-}" ] && git -C "$SZR" rev-parse --short=10 HEAD)"; echo "tc $T $(sha256sum < "$T/openxc7/bin/nextpnr-xilinx" | cut -c1-16)"; echo "res $RES $(git -C "$RES" rev-parse --short=10 HEAD)"
  echo "size_step $(md5sum < "$RES/research/tools/inplace/size_step.sh" | cut -c1-8)"; echo "env $*"; echo "cpus $CPUS"; } > "$O/info.txt"
t0=$(date +%s)
echo "waiting for the lock from $(date -u +%H:%M:%S)" >> "$O/info.txt"
flock "$D/scratch/arm.lock" sh -c 'echo "lock taken $(date -u +%H:%M:%S)" >> "$1/info.txt"; shift; exec "$@"' sh "$O" \
  taskset -c "$CPUS" /usr/bin/time -o "$O/time.txt" -f "lane %e s wall, %U s user, %S s sys (children), max RSS %M KB" \
  nice -n 10 "${RVS:-$D/repo/npnr/data/cyc/rebuild_variant_ip.sh}" "$SPEC" "$O/lane" > "$O/lane.txt" 2>&1
rc=$?
echo "$N lane rc=$rc $(( $(date +%s) - t0 )) s (with the lock wait): $(tail -1 "$O/lane.txt")" | tee -a "$O/info.txt"
H=$O/lane/hw/bq_${K}_$S; B=${K}_bench_gen
cp "$O/lane/wt/vb_lane/cells/build/hw/$B/pnr.log" "$O/pnr.log" 2>/dev/null
{ echo "final sdf $(md5sum < "$H/$B.sdf" | cut -c1-8) routed.untrimmed $(md5sum < "$H/${B}_routed.untrimmed.json" | cut -c1-8) fasm $(md5sum < "$H/$B.fasm" | cut -c1-8)"
  cat "$O/lane/sizer/bq_${K}_$S/summary.txt"; } >> "$O/info.txt" 2>&1
[ $rc = 0 ] && touch "$O/lane.done" || touch "$O/lane.failed"
exit $rc
