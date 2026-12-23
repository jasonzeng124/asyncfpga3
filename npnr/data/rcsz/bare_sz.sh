#!/usr/bin/env bash
# bare_sz.sh NAME NETLIST.json XDC [nextpnr args...] -- M1b: nextpnr alone (tc/rcsz) on a netlist with the M1 hook and NEXTPNR_XRAY_CHECK=1
# (the listing's output checked against writeSDF's text, the template path and a second cached pass), as the flow calls
# it (--seed 1 --freq 83 unless given), in runs/rcsz/NAME; a dev test (one nextpnr, not a flow: no lock); then M1's
# check_run.sh (xray_delay.py on the route it wrote, cmp, compare.py).
set -uo pipefail
D=$HOME/dev2/proj/afpga-npnr; N=$1; J=$(readlink -f "$2"); X=$(readlink -f "$3"); shift 3
ARGS=("$@"); [ ${#ARGS[@]} -eq 0 ] && ARGS=(--seed 1 --freq 83)
O=$D/runs/rcsz/$N; rm -rf "$O"; mkdir -p "$O"; cd "$O"
unset NEXTPNR_SIZER NEXTPNR_SIZER_DIR NEXTPNR_CYCLE NEXTPNR_NET_WEIGHTS NEXTPNR_SIZE_SET
export XRAY_DB=$HOME/dev2/lib/xray/prjxray-db/zynq7 NEXTPNR_XRAY_SDF=$O/c.sdf NEXTPNR_XRAY_ARCS=$O/c_arcs.tsv \
  NEXTPNR_XRAY_RAW=$O/c_raw.tsv NEXTPNR_XRAY_CHECK=1
t0=$(date +%s)
/usr/bin/time -f "nextpnr: wall %e s, user %U s, maxrss %M KB" nice -n 10 \
  "$D/tc/rcsz/openxc7/bin/nextpnr-xilinx" --chipdb "$D/tc/rcsz/openxc7/xc7z010clg400.bin" --xdc "$X" --ignore-loops \
  "${ARGS[@]}" --timing-allow-fail --json "$J" --write routed.json --sdf out.sdf --fasm out.fasm > pnr.log 2>&1
echo "$N nextpnr rc=$? $(( $(date +%s) - t0 )) s"
"$D/scratch/rc/check_run.sh" "$O" routed.json out.sdf
