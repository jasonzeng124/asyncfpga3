#!/usr/bin/env bash
# bare_rc.sh NAME NETLIST.json XDC [nextpnr args...] -- nextpnr alone (tc/rc, npnr-rc) on a kernel's input netlist as
# the flow calls it (--seed 1 --freq 83 unless given), with the M1 hook NEXTPNR_XRAY_SDF, in runs/rc/NAME, under the
# desktop's one-local-build lock; then check_run.sh on the route it wrote.
set -uo pipefail
D=$HOME/dev2/proj/afpga-npnr; N=$1; J=$(readlink -f "$2"); X=$(readlink -f "$3"); shift 3
ARGS=("$@"); [ ${#ARGS[@]} -eq 0 ] && ARGS=(--seed 1 --freq 83)
O=$D/runs/rc/$N; rm -rf "$O"; mkdir -p "$O"; cd "$O"
unset NEXTPNR_SIZER NEXTPNR_SIZER_DIR NEXTPNR_CYCLE NEXTPNR_NET_WEIGHTS NEXTPNR_SIZE_SET
export XRAY_DB=$HOME/dev2/lib/xray/prjxray-db/zynq7 NEXTPNR_XRAY_SDF=$O/c.sdf NEXTPNR_XRAY_ARCS=$O/c_arcs.tsv \
  NEXTPNR_XRAY_RAW=$O/c_raw.tsv NEXTPNR_XRAY_SELECT=${NEXTPNR_XRAY_SELECT:-bridge_i.udut.}
t0=$(date +%s)
flock "$D/scratch/arm.lock" /usr/bin/time -f "nextpnr: wall %e s, user %U s, maxrss %M KB" nice -n 10 \
  "$D/tc/rc/openxc7/bin/nextpnr-xilinx" --chipdb "$D/tc/rc/openxc7/xc7z010clg400.bin" --xdc "$X" --ignore-loops \
  "${ARGS[@]}" --timing-allow-fail --json "$J" --write routed.json --sdf out.sdf --fasm out.fasm > pnr.log 2>&1
echo "$N nextpnr rc=$? $(( $(date +%s) - t0 )) s"
"$D/scratch/rc/check_run.sh" "$O" routed.json out.sdf
