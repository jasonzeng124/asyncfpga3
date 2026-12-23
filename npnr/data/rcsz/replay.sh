#!/usr/bin/env bash
# replay.sh NAME FROM NETLIST.json XDC TCDIR [VAR=VALUE...] -- nextpnr (TCDIR) on a lane's input netlist with its sizer
# replaying the finished sizer dir FROM (replay_step.sh: each round's proposal of FROM, no rule), as build_bench.sh
# calls it (--seed 1 --freq 83; REPLAY_ARGS to change); VAR=VALUE exported (NEXTPNR_SIZER_XRAY_CHECK=1, ...).  A fast
# check that a binary makes the same edits / routes / files per round as the run FROM.  Bulk in runs/rcsz/NAME.
set -uo pipefail
D=$HOME/dev2/proj/afpga-npnr; N=$1; F=$(readlink -f "$2"); J=$(readlink -f "$3"); X=$(readlink -f "$4"); T=$(readlink -f "$5"); shift 5
O=$D/runs/rcsz/$N; rm -rf "$O"; mkdir -p "$O"; cd "$O"
unset NEXTPNR_CYCLE NEXTPNR_NET_WEIGHTS NEXTPNR_SIZE_SET NEXTPNR_XRAY_SDF
export XRAY_DB=$HOME/dev2/lib/xray/prjxray-db/zynq7 NEXTPNR_SIZER=$D/scratch/rcsz/replay_step.sh NEXTPNR_SIZER_DIR=$O/sizer REPLAY_FROM=$F
for kv in "$@"; do export "$kv"; done
echo "replay $N from $F tc $T $(sha256sum < "$T/openxc7/bin/nextpnr-xilinx" | cut -c1-16) env $*" > info.txt
t0=$(date +%s)
/usr/bin/time -f "nextpnr: wall %e s, user %U s, maxrss %M KB" nice -n ${REPLAY_NICE:-10} "$T/openxc7/bin/nextpnr-xilinx" \
  --chipdb "$T/openxc7/xc7z010clg400.bin" --xdc "$X" --ignore-loops ${REPLAY_ARGS:---seed 1 --freq 83} --timing-allow-fail \
  --json "$J" --write routed.json --sdf out.sdf --fasm out.fasm > pnr.log 2>&1
echo "$N nextpnr rc=$? $(( $(date +%s) - t0 )) s; final sdf $(md5sum < out.sdf | cut -c1-8) routed $(md5sum < routed.json | cut -c1-8)" | tee -a info.txt
tail -2 pnr.log | head -1 >> info.txt
