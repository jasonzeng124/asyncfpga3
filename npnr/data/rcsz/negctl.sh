#!/usr/bin/env bash
# negctl.sh NAME MODE:ROUND -- M1b's negative control: nextpnr (tc/rcsz) on countloop s1's lane netlist with its in-place
# sizer running research's size_step.sh AS PATCHED (runs/rcsz/resb), the spec's ENV, told to plant round ROUND-1's xray
# files in round ROUND's dir and write nothing there (NEXTPNR_SIZER_XRAY_NEGCTL=MODE:ROUND; stale: a fresh stamp in the
# step's environment, as if nextpnr had written them; skip: no stamp).  Bulk in runs/rcsz/NAME.  A dev run (no lock).
set -uo pipefail
D=$HOME/dev2/proj/afpga-npnr; N=$1; M=$2; O=$D/runs/rcsz/$N; RES=$D/runs/rcsz/resb
SPEC=$D/repo/npnr/data/cyc/specs/countloop_s1.spec; IN=$D/runs/rcsz/inputs/countloop
get() { sed -n "s/^$1=//p" "$SPEC" | head -1; }
rm -rf "$O"; mkdir -p "$O"; cd "$O"
. ~/.venvs/afpga/bin/activate
unset NEXTPNR_CYCLE NEXTPNR_NET_WEIGHTS NEXTPNR_SIZE_SET NEXTPNR_XRAY_SDF
export XRAY_DB=$HOME/dev2/lib/xray/prjxray-db/zynq7 TC=$D/tc/rcsz SZ_R=$RES SZ_START=$RES/$(get SIZES) \
  NEXTPNR_SIZER=$RES/research/tools/inplace/size_step.sh NEXTPNR_SIZER_DIR=$O/sizer NEXTPNR_SIZER_XRAY_NEGCTL=$M \
  NEXTPNR_SIZER_XRAY_KEEP=1
for kv in $(get ENV); do export "$kv"; done
echo "negctl $N $M tc $(sha256sum < "$TC/openxc7/bin/nextpnr-xilinx" | cut -c1-16) step $(md5sum < "$NEXTPNR_SIZER" | cut -c1-8)" > info.txt
t0=$(date +%s)
nice -n 10 "$TC/openxc7/bin/nextpnr-xilinx" --chipdb "$TC/openxc7/xc7z010clg400.bin" --xdc "$IN/countloop_bench_gen.xdc" \
  --ignore-loops --seed 1 --freq 83 --timing-allow-fail --json "$IN/countloop_bench_gen.json" --write routed.json \
  --sdf out.sdf --fasm out.fasm > pnr.log 2>&1
echo "nextpnr rc=$? $(( $(date +%s) - t0 )) s" >> info.txt
