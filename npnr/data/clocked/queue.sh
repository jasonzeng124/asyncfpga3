#!/usr/bin/env bash
# queue.sh -- the clocked check's routes, all under one hold of scratch/arm.lock, nice 10 (about 2 cores: one job at a time).
# For each Dynamatic route (task 152 mul_example s2 front_v22; task 174 share_test_2 s1 front):
#   1. research's build38.sh with TC=tc/a21 (research tree runs/clocked/rtree = ec1908c88c + the 9 dynsta patches, staged
#      export runs/clocked/shared), laid out as dynsta_route.sh lays it out (OUT/dyn38/K_sS), so npsdf (nextpnr's SDF with
#      OUT's path replaced by "OUT") is comparable with the farm's dynsta_a21 rows;
#   2. nextpnr alone on build38's synthesized netlist (route/dynsil_top.json + .xdc) with build38.sh's arguments, one arm
#      at a time: binaries base / inst (the installed one, run in place) / a21 / v34 / v34b, and the bisect build a21k
#      (a21 + NEXTPNR_LUT_PIN_DELAY=0 / NEXTPNR_LUT_A6=0 off-switches) with parts A-D turned on / off by env.
# Writes runs/clocked/np/N/ARM/{pnr.log, np.fasm, info.txt} and one line per arm to runs/clocked/np/results.tsv.
set -uo pipefail
D=$HOME/dev2/proj/afpga-npnr; C=$D/runs/clocked; R=$C/rtree
. ~/.venvs/afpga/bin/activate
export XRAY_DB=$HOME/dev2/lib/xray/prjxray-db/zynq7 TMPDIR=$C/tmp XRAY_DB_ORDER=1
for v in $(env | grep -oE '^NEXTPNR_[A-Z0-9_]*'); do unset "$v"; done
unset DYN38_ABC9 XRAY_DSP_REG BD_NPNR_REQUIRE
mkdir -p "$C/np" "$C/tmp"
while [ ! -e "$C/build-a21k.done" ]; do sleep 20; done          # the bisect build first: 2 cores at a time
exec 9> "$D/scratch/arm.lock"; flock 9
echo "lock taken $(date -u +%FT%TZ)"
STOP=$(date -u -d 'today 22:15' +%s)                              # nothing new starts after 22:15 UTC
K21=$C/build-a21k/nextpnr-xilinx
declare -A BIN=([base]=$D/tc/base/openxc7/bin/nextpnr-xilinx [inst]=$HOME/dev2/lib/fpgatoolchain/openxc7/bin/nextpnr-xilinx
  [a21]=$D/tc/a21/openxc7/bin/nextpnr-xilinx [v34]=$D/tc/v34/openxc7/bin/nextpnr-xilinx [v34b]=$D/tc/v34b/openxc7/bin/nextpnr-xilinx)
CHIPDB=$D/tc/base/openxc7/xc7z010clg400.bin
P0="NEXTPNR_ASYNC_PREDICT=0"; B0="NEXTPNR_ROUTER_CRITW=0"; C0="NEXTPNR_LUT_PIN_DELAY=0"; D0="NEXTPNR_LUT_A6=0"
# arm name | binary | env
ARMS="base|base|
inst|inst|
a21|a21|
v34|v34|
v34b|v34b|
k|k|
k_off4|k|$P0 $B0 $C0 $D0
k_onA|k|$B0 $C0 $D0
k_onB|k|$P0 $C0 $D0
k_onC|k|$P0 $B0 $D0
k_onD|k|$P0 $B0 $C0
k_offA|k|$P0
k_offB|k|$B0
k_offC|k|$C0
k_offD|k|$D0
k_offAB|k|$P0 $B0
v34_hchk|v34|NEXTPNR_HOLD_CHECK=1
v34_hfix|v34|NEXTPNR_HOLD_FIX=1"
npsdf() { python3 -c "import sys; sys.stdout.write(open(sys.argv[1]).read().replace(sys.argv[2], 'OUT'))" "$1" "$2" | md5sum | cut -c1-12; }
RES=$C/np/results.tsv
[ -s "$RES" ] || printf 'task\tarm\tbinary\tenv\trc\ts\tfasm\tsdf\tnpsdf\tfmax_last\tA6\tpins\tcritw\tdpath1\tflags\n' > "$RES"
for spec in 152:mul_example:2:front_v22 174:share_test_2:1:front; do
  IFS=: read -r N K S FR <<< "$spec"
  O=$C/t$N; B=$O/dyn38/${K}_s$S
  if [ ! -s "$B/route/dynsil_top.json" ]; then
    rm -rf "$O"; mkdir -p "$O/dyn38"
    t0=$(date +%s)
    ( cd "$R" && TC=$D/tc/a21 nice -n 10 research/tools/dyn38/build38.sh "$C/shared/dyn38/$FR/$K" "$K" "$B" "$S" ) > "$O/build.log" 2>&1
    echo "build38 $N $K s$S rc $? $(( $(date +%s) - t0 )) s: fasm $(md5sum < "$B/route/dynsil_top.fasm" | cut -c1-12) npsdf $(npsdf "$B/route/dynsil_top.sdf" "$O") json $(md5sum < "$B/route/dynsil_top.json" | cut -c1-12); $(tail -1 "$B/route/route.txt")" | tee "$O/info.txt"
  fi
  RT=$B/route
  while IFS='|' read -r ARM BK ENVS; do
    [ "$(date -u +%s)" -lt "$STOP" ] || { echo "STOP time reached: $N $ARM not run"; continue; }
    W=$C/np/$N/$ARM; [ -s "$W/info.txt" ] && continue
    rm -rf "$W"; mkdir -p "$W"
    if [ "$BK" = k ]; then BINF=$K21; else BINF=${BIN[$BK]}; fi
    t0=$(date +%s)
    ( cd "$W" && env $ENVS nice -n 10 timeout 1800 "$BINF" --chipdb "$CHIPDB" --xdc "$RT/dynsil_top.xdc" --ignore-loops --seed "$S" \
        --freq 250 --timing-allow-fail --json "$RT/dynsil_top.json" --write routed.json --sdf np.sdf --fasm np.fasm > pnr.log 2>&1 )
    rc=$?; dt=$(( $(date +%s) - t0 ))
    L=$W/pnr.log
    fm=$(grep -oP "(?<=Max frequency for clock 'clk': )[0-9.]+" "$L" | tail -1)
    a6=$(grep -m1 'LUT A6: ' "$L" | sed -nE 's/.*LUT A6: ([0-9]+) LUTs alone.* on ([0-9]+), swapped with A6.s on ([0-9]+).*/\1\/\2\/\3/p')
    grep -q 'LUT A6: pass skipped' "$L" && a6=off
    pins=$(grep -m1 'LUT pin delays: ' "$L" | sed -nE 's/.*LUT pin delays: ([0-9]+) LUT input pin wires .* and ([0-9]+) nodal .*; ([0-9]+) permutation pips from A6.*/\1\/\2\/\3/p')
    grep -m1 'LUT pin delays: ' "$L" | grep -q 'off for routing' && pins=off
    [ -n "$pins" ] || pins=-
    grep -q 'router2: critical arcs route for delay' "$L" && cw=on || cw=-
    dp=$(grep -oP 'async-dpath: template-free: call 1: \K.*' "$L" | head -1 | grep -oE '[0-9.]+' | tr '\n' '/' | sed 's|/$||')
    fl=$(grep -oE 're-place:|legaliser: no free fit|Unable to find legal|post-placement validity|sizer:|hold_fix|cycle:|cw: |net weights:|ERROR' "$L" | sort | uniq -c | awk '{printf "%s%s(%d)", (NR>1?",":""), $2, $1}')
    printf '%s\t%s\t%s\t%s\t%s\t%s\t%s\t%s\t%s\t%s\t%s\t%s\t%s\t%s\t%s\n' "$N" "$ARM" "$(sha256sum < "$BINF" | cut -c1-16)" "${ENVS:--}" "$rc" "$dt" \
      "$(md5sum < "$W/np.fasm" 2>/dev/null | cut -c1-12)" "$(md5sum < "$W/np.sdf" 2>/dev/null | cut -c1-12)" "$(npsdf "$W/np.sdf" "$O" 2>/dev/null)" \
      "${fm:--}" "${a6:--}" "$pins" "$cw" "${dp:--}" "${fl:--}" | tee -a "$RES" > "$W/info.txt"
    tail -1 "$RES"
    rm -f "$W/routed.json"
  done <<< "$ARMS"
done
echo "queue done $(date -u +%FT%TZ)"
