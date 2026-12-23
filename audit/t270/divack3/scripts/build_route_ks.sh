#!/usr/bin/env bash
# build_route.sh ARM SIZES_VH -- one plain route (no in-nextpnr sizer) of test_divui seed 1 in tree_ARM, as
# research/tools/fifteen/lane2.sh (LANE_NORUN=1) builds it, but in a plain tree copy instead of a git worktree.
set -euo pipefail
ARM=$1; Z=$(readlink -f "$2"); K=$3; S=$4
B=/tmp/bot/t270/divack3/build; WT=$B/tree_$ARM
export TC=$SHARED/research_tc/npnr_a18
source "$TC/openxc7/export.sh" > /dev/null   # as lane2.sh does (it re-points TC at an identical copy)
export TC=$SHARED/research_tc/npnr_a18
export RUNS=$B/runs_$ARM; N=route_${K}_$S; HW=$RUNS/hw/$N; RD=$RUNS/r/$N
unset NEXTPNR_ASYNC_GRAPH BDC_LINK_FASTFALL NEXTPNR_SIZER NEXTPNR_SIZER_DIR SZ_R SZ_START MLIR_OVERRIDE BD_DEFINES \
      BD_PNR_EXTRA BD_PLACE_FROM BD_REGION_RX BD_AUTONAME 2>/dev/null || true
mkdir -p "$HW" "$RD"
cp "$Z" "$HW/sizes.vh"
# flow v30's export line (research/data/divack3/divack3_ab.sh): the knobs build_bench.sh / bdc read
FLOWENV=(PNR_TIMEOUT=21600 BDC_AUTO_REWRITES=0 BDC_MEM_FASTFALL=2 BDC_SHIFT_MASK=1 BDC_STORE_LOOPTOKEN=2 BDC_MEM_TOKLINK=1
  BDC_STORE_LOOPTOKEN_FIFO=3 BDC_MEM_2PORT=1 BDC_STORE_OPLINK=2 BDC_MEM_TOKLINK_DEPTH=2 BDC_STORE_LOOPTOKEN_MC=1)
echo "start $(date -u +%FT%TZ) arm $ARM sizes $Z ($(md5sum < "$Z" | cut -c1-8))" > "$HW/env.txt"
echo "env ${FLOWENV[*]} LANE_NORUN=1 BDC_AUTO=1 NEXTPNR_SEED=$S BD_DSP=1 BD_NO_TIGHTEN=1 BD_SIZES_GATE=0 BD_SIZES=$Z TC=$TC RUNS=$RUNS" >> "$HW/env.txt"
( cd "$WT/cells" && rm -rf build/hw/${K}_bench_gen build/gen && \
  env "${FLOWENV[@]}" LANE_NORUN=1 BDC_AUTO=1 NEXTPNR_SEED=$S BD_DSP=1 BD_NO_TIGHTEN=1 BD_SIZES_GATE=0 BD_SIZES="$Z" \
    timeout 21000 ./hw/build_bench.sh "$K" ) > "$HW/build.log" 2>&1 \
  || { echo "BUILD FAILED rc=$? (see $HW/build.log)" | tee -a "$HW/env.txt"; exit 1; }
BB=$WT/cells/build/hw/${K}_bench_gen
cp "$BB/${K}_bench_gen".{bit,sdf,fasm} "$BB/${K}_bench_gen_routed.json" "$WT/cells/build/gen/${K}_kernel_bench.v" "$HW/"
cp "$BB/pnr.log" "$BB/toolchain.txt" "$HW/" 2>/dev/null || true
python3 "$WT/research/tools/ffmux_scan.py" "$HW/${K}_bench_gen.fasm" > "$HW/ffmux.txt" 2>&1 && echo ffmux-clean >> "$HW/env.txt" || echo FFMUX-FLAG >> "$HW/env.txt"
# the prjxray SDF as research/tools/inplace/size_step.sh makes it
PYTHONPATH=$TC/openxc7-src/prjxray python3 "$WT/cells/gls/fid/xray_delay.py" \
  --routed "$HW/${K}_bench_gen_routed.json" --sdf "$HW/${K}_bench_gen.sdf" --out "$RD/xray.sdf" --arcs "$RD/arcs.tsv" \
  > "$RD/xray.log" 2>&1 || { echo "XRAY FAILED (see $RD/xray.log)" | tee -a "$HW/env.txt"; exit 1; }
P=$B/route_${ARM}_${K}_$S/seed1/pnr; rm -rf "$P"; mkdir -p "$P"
cp "$RD/xray.sdf" "$P/soak_xray.sdf"; cp "$HW/${K}_bench_gen_routed.json" "$P/soak_routed.json"; cp "$Z" "$P/sizes.vh"
echo "done $(date -u +%FT%TZ)" >> "$HW/env.txt"
md5sum "$P"/* | tee -a "$HW/env.txt"
