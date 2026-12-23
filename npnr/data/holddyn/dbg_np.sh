#!/usr/bin/env bash
# dbg_np.sh NAME RUN_DIR SEED [VAR=VALUE...] -- nextpnr (tc/hold3) alone on a dynsta run's synthesized design
# (RUN_DIR/dyn38/*/route/dynsil_top.json, build38.sh's arguments: the same route as RUN_DIR's when the hold code is off),
# with VAR=VALUE exported (NEXTPNR_HOLD_*); output in runs/holddyn/dbg/NAME. Under scratch/arm.lock, nice 10.
set -uo pipefail
D=$HOME/dev2/proj/afpga-npnr; N=$1; RD=$(readlink -f "$2"); SEED=$3; shift 3
O=$D/runs/holddyn/dbg/$N; rm -rf "$O"; mkdir -p "$O"; cd "$O"
R=$(ls -d "$RD"/dyn38/*/route | head -1); T=$D/tc/hold3
export XRAY_DB=$HOME/dev2/lib/xray/prjxray-db/zynq7 XRAY_DB_ORDER=1
for kv in "$@"; do export "$kv"; done
echo "nextpnr $(sha256sum < $T/openxc7/bin/nextpnr-xilinx | cut -c1-16) on $R, env $*" > info.txt
[ "${ARM_LOCK_HELD:-0}" = 1 ] || { exec 9> "$D/scratch/arm.lock"; flock 9; }
t0=$(date +%s)
nice -n 10 "$T/openxc7/bin/nextpnr-xilinx" --chipdb "$T/openxc7/xc7z010clg400.bin" --xdc "$R/dynsil_top.xdc" --ignore-loops \
  --seed "$SEED" --freq 250 --timing-allow-fail --json "$R/dynsil_top.json" --write routed.json --sdf np.sdf --fasm np.fasm > pnr.log 2>&1
echo "rc $? $(( $(date +%s) - t0 )) s; fasm $(md5sum < np.fasm | cut -c1-12) (run's $(md5sum < "$R/dynsil_top.fasm" | cut -c1-12))" | tee -a info.txt
grep 'hold_fix' pnr.log | grep -v 'hold_fix: debug' | grep -E 'hold3|registered|before:|after|failing|nothing|Warning' | cut -c1-300 | head -20
