#!/usr/bin/env bash
# m15b copy of scratch/m15pre/lane_m15.sh: bulk in runs/m15b/NAME (otherwise unchanged).
# m15pre copy of scratch/m14/lane_m14.sh: bulk in runs/m15/NAME (otherwise unchanged; LANE_CPUS from the caller).
# m14 copy of scratch/m13/lane_m13.sh: bulk in runs/m14/NAME.
# m13 copy of scratch/m12/lane_m12.sh: bulk in runs/m13/NAME (otherwise unchanged).
# m10 copy of scratch/m9lane/lane_m9.sh: bulk in runs/m10/NAME, the lane pinned to CPUs ${LANE_CPUS:-4,5} (taskset) besides nice 10.
# lane_m10.sh SPEC NAME TCDIR RESDIR [VAR=VALUE...]: scratch/m5d/lane_m5d.sh with its bulk in runs/m9/NAME
# (INPLACE=1 kept), built by npnr/data/cyc/rebuild_variant_ip.sh in the research checkout RESDIR (its
# research/tools/inplace/size_step.sh is the step nextpnr runs each round) with the toolchain TCDIR; VAR=VALUE are
# exported for nextpnr (e.g. NEXTPNR_SIZER_INPROC=1).  Bulk in runs/m5b/NAME; the sizer's round dirs stay in
# NAME/lane/sizer/bq_K_S.  Under the desktop's one-local-build lock, nice 10.  M5B_REBUILD=<script> (a VAR=VALUE): the
# review tests' copy scratch/m5b/rebuild_variant_ip_cmd.sh (its M5B_SIZER_CMD replaces the step command).
set -uo pipefail
D=$HOME/dev2/proj/afpga-npnr; SPEC=$(readlink -f "$1"); N=$2; T=$(readlink -f "$3"); RES=$(readlink -f "$4"); shift 4
O=$D/runs/m15b/$N
get() { sed -n "s/^$1=//p" "$SPEC" | head -1; }
K=$(get K); S=$(get SEED)
rm -rf "$O"; mkdir -p "$O"
. ~/.venvs/afpga/bin/activate
export XRAY_DB=$HOME/dev2/lib/xray/prjxray-db/zynq7 TC=$T RV_R=$RES
for kv in "$@"; do export "$kv"; done
{ echo "spec $SPEC"; echo "tc $T $(sha256sum < "$T/openxc7/bin/nextpnr-xilinx" | cut -c1-16)"; echo "res $RES $(git -C "$RES" rev-parse --short=10 HEAD)"
  echo "size_step $(md5sum < "$RES/research/tools/inplace/size_step.sh" | cut -c1-8)"; echo "env $*"; } > "$O/info.txt"
t0=$(date +%s)
flock "$D/scratch/arm.lock" taskset -c ${LANE_CPUS:-4,5} /usr/bin/time -o "$O/time.txt" -f "lane %e s wall, %U s user, %S s sys (children), max RSS %M KB" \
  nice -n 10 "${M5B_REBUILD:-$D/repo/npnr/data/cyc/rebuild_variant_ip.sh}" "$SPEC" "$O/lane" > "$O/lane.txt" 2>&1
rc=$?
echo "$N lane rc=$rc $(( $(date +%s) - t0 )) s: $(tail -1 "$O/lane.txt")" | tee -a "$O/info.txt"
H=$O/lane/hw/bq_${K}_$S; B=${K}_bench_gen
cp "$O/lane/wt/vb_lane/cells/build/hw/$B/pnr.log" "$O/pnr.log" 2>/dev/null
{ echo "final sdf $(md5sum < "$H/$B.sdf" | cut -c1-8) routed.untrimmed $(md5sum < "$H/${B}_routed.untrimmed.json" | cut -c1-8) fasm $(md5sum < "$H/$B.fasm" | cut -c1-8)"
  cat "$O/lane/sizer/bq_${K}_$S/summary.txt"; } >> "$O/info.txt" 2>&1
# the rounds' own timings (nextpnr's log lines) and the peak memory of the build's processes
grep -E "sizer: (round [0-9]+: (in-process round|  band|xray in-process|IN-PROCESS|.* took )|M5 in-process|wrote )" "$O/pnr.log" > "$O/rounds.txt" 2>/dev/null
exit $rc
