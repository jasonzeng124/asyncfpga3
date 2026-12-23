#!/usr/bin/env bash
# replay_hold_cl.sh NAME (countloop x4 s1, cl_a: sdf 254909f6, --seed 1) -- as replay_hold.sh: [VAR=VALUE...] -- horner x8 s2 (research's u8s1 horner_s2.spec; shipped route sdf 5378bc4f) as the
# flow builds it: nextpnr tc/hold on the lane's input netlist, --seed 1 --freq 83, its in-place sizer replaying hn_a's
# five rounds (scratch/rcsz/replay_step.sh: each round's proposal, no rule), then the hold check / repair at the end of
# routing (VAR=VALUE exported: NEXTPNR_HOLD_FIX=1, NEXTPNR_HOLD_CHECK=1, NEXTPNR_HOLD_REPORT=..., ...).  Under
# scratch/arm.lock, nice 10.  Bulk in runs/hold/NAME.
set -uo pipefail
D=$HOME/dev2/proj/afpga-npnr; N=$1; shift
F=$(ls -d $D/runs/rcsz/cl_a/lane/sizer/*/ | head -1); J=$D/runs/rcsz/inputs/countloop/countloop_bench_gen.json
X=$D/runs/rcsz/inputs/countloop/countloop_bench_gen.xdc; T=$D/tc/hold
O=$D/runs/hold/$N; rm -rf "$O"; mkdir -p "$O"; cd "$O"
unset NEXTPNR_CYCLE NEXTPNR_NET_WEIGHTS NEXTPNR_SIZE_SET NEXTPNR_XRAY_SDF NEXTPNR_HOLD_FIX NEXTPNR_HOLD_CHECK
export XRAY_DB=$HOME/dev2/lib/xray/prjxray-db/zynq7 NEXTPNR_SIZER=$D/scratch/rcsz/replay_step.sh NEXTPNR_SIZER_DIR=$O/sizer REPLAY_FROM=$F
for kv in "$@"; do export "$kv"; done
echo "replay_hold $N from $F tc $T $(sha256sum < "$T/openxc7/bin/nextpnr-xilinx" | cut -c1-16) env $*" > info.txt
exec 9> $D/scratch/arm.lock; flock 9
t0=$(date +%s)
/usr/bin/time -f "nextpnr: wall %e s, user %U s, maxrss %M KB" nice -n 10 "$T/openxc7/bin/nextpnr-xilinx" \
  --chipdb "$T/openxc7/xc7z010clg400.bin" --xdc "$X" --ignore-loops --seed 1 --freq 83 --timing-allow-fail \
  --json "$J" --write routed.json --sdf out.sdf --fasm out.fasm > pnr.log 2>&1
echo "$N nextpnr rc=$? $(( $(date +%s) - t0 )) s; final sdf $(md5sum < out.sdf | cut -c1-8) routed $(md5sum < routed.json | cut -c1-8) fasm $(md5sum < out.fasm | cut -c1-8)" | tee -a info.txt
tail -2 pnr.log | head -1 >> info.txt
