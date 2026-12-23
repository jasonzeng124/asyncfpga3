#!/usr/bin/env bash
# try_request.sh TASK NAME -- np_hold_dyn.sh's body run on the desktop as the farm would run it: in runs/holddyn/rtree
# (research ec1908c88c with the dynsta patches present and the local staging edits), SHARED=runs/holddyn/shared
# (its npnr/tc/hold3 a link to tc/hold3), NPW = tc/hold3's sha. Under scratch/arm.lock, nice 10.
set -uo pipefail
D=$HOME/dev2/proj/afpga-npnr; H=$D/runs/holddyn
export TASK=$1 OUT=$H/req/$2 SHARED=$H/shared RUNS=$H/req/runs_$2 TMPDIR=$H/tmp
rm -rf "$OUT" "$RUNS"; mkdir -p "$OUT" "$RUNS"
NP=$(sha256sum < "$D/tc/hold3/openxc7/bin/nextpnr-xilinx" | cut -c1-16)
sed "s/^NPW=FILL_FROM_np_build_hold3/NPW=$NP/" "$D/scratch/holddyn/np_hold_dyn.sh" > "$H/req/np_hold_dyn_local.sh"
. ~/.venvs/afpga/bin/activate
export XRAY_DB=$HOME/dev2/lib/xray/prjxray-db/zynq7
cd "$H/rtree"
[ "${ARM_LOCK_HELD:-0}" = 1 ] || { exec 9> "$D/scratch/arm.lock"; flock 9; }
nice -n 10 bash "$H/req/np_hold_dyn_local.sh" > "$OUT/request.out" 2>&1
echo "rc $?"; cat "$OUT/request.out"
