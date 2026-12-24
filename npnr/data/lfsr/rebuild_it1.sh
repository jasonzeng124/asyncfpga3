#!/usr/bin/env bash
# rebuild_it1.sh NAME TCDIR [VAR=VALUE...] -- lfsr helper (2026-12-24): iteration 1 of the task's sizer loop (lfsrfind x2
# s1, su_lfsrfind_1_1) built again alone, as auto_size.sh built it: the same lane2.sh command line and flow environment
# (captured from the tc/m11 run: runs/lfsr/keep/lane2_it1_{cmdline,env}.txt), start_1.vh (a copy) and seed, with another
# toolchain TCDIR and extra VAR=VALUE for nextpnr (e.g. test hooks).  Only the paths move: RUNS -> runs/lfsr/NAME/RUNS,
# NEXTPNR_SIZER_DIR -> runs/lfsr/NAME/sizer, SZ_START / the sizes file -> runs/lfsr/NAME/start_1.vh.  No inplace_done, so
# every round dir keeps its routed.json, arcs.tsv, nextpnr.sdf (a step-command toolchain) and ca/.  Under the lane lock,
# CPUs 6-7, nice 10.
set -u
NAME=$1; T=$(readlink -f "$2"); shift 2
D=$HOME/dev2/proj/afpga-npnr; L=$D/runs/lfsr; RES=$L/res; NM=$L/$NAME; K=$L/keep
[ -s $K/lane2_it1_cmdline.txt ] || { echo "no captured command line"; exit 1; }
rm -rf "$NM"; mkdir -p "$NM"
mapfile -t A < $K/lane2_it1_cmdline.txt
# A: bash lane2.sh LANE NAME KERNEL SIZES SEED VEC ENV...
cp "${A[5]}" "$NM/start_1.vh"
ARGS=("${A[2]}" "${A[3]}" "${A[4]}" "$NM/start_1.vh" "${A[6]}" "${A[7]}")
for a in "${A[@]:8}"; do
  case $a in NEXTPNR_SIZER_DIR=*) ARGS+=("NEXTPNR_SIZER_DIR=$NM/sizer");; SZ_START=*) ARGS+=("SZ_START=$NM/start_1.vh");; *) ARGS+=("$a");; esac
done
ARGS+=("$@")
. ~/.venvs/afpga/bin/activate
while IFS= read -r kv; do case $kv in RUNS=*|TC=*|XRAY_DB=*) ;; *=*) export "$kv";; esac; done < $K/lane2_it1_env.txt
export RUNS=$NM/RUNS TC=$T XRAY_DB=$HOME/dev2/lib/xray/prjxray-db/zynq7 PYTHONDONTWRITEBYTECODE=1
mkdir -p "$RUNS"
{ echo "rebuild $NAME tc $T $(sha256sum < $T/openxc7/bin/nextpnr-xilinx | cut -c1-16) at $(date -u +%FT%TZ)"
  echo "start_1.vh $(md5sum < "$NM/start_1.vh" | cut -c1-32) (= ${A[5]})"
  printf 'arg %s\n' "${ARGS[@]}"; } > "$NM/info.txt"
cd "$RES" || exit 1
t0=$(date +%s)
flock "$D/scratch/arm.lock" nice -n 10 taskset -c 6,7 env LANE_NORUN=1 bash "${A[1]}" "${ARGS[@]}" > "$NM/lane.txt" 2>&1; rc=$?
H=$RUNS/hw/${A[3]}; KK=${A[4]}
{ echo "lane rc $rc $(( $(date +%s) - t0 )) s: $(tail -1 "$NM/lane.txt")"
  echo "sdf $(md5sum < "$H/${KK}_bench_gen.sdf" | cut -c1-8) routed.json $(md5sum < "$H/${KK}_bench_gen_routed.json" | cut -c1-8) fasm $(md5sum < "$H/${KK}_bench_gen.fasm" | cut -c1-8)"
  cat "$NM/sizer/summary.txt"; } >> "$NM/info.txt" 2>&1
cp "$RUNS/wt/${A[2]}/cells/build/hw/${KK}_bench_gen/pnr.log" "$NM/pnr.log" 2>/dev/null
tail -6 "$NM/info.txt"
