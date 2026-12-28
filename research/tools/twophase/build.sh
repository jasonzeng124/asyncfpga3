#!/usr/bin/env bash
# build.sh NAME SEED SIZES_VH -- one bench build of the two-phase collatz (research/data/twophase/collatz_2p.v with
# research/data/twophase/cells/bd_tp.v appended), research/tools/unroll_collatz/build.sh copied (not edited) with:
# RUNS=/tmp/bot/runs/twophase; the kernel file = collatz_2p.v + cells/bd_tp.v (written to $RUNS/kv/NAME.v);
# BD_DEFINES=-DBD_SYMTRIM (every symmetric bd_delay a side-input LUT2 chain, so the one matched delay can be cut by LUT
# INIT on its own route); NO in-place sizer (the flow's rules time four-phase arcs; research/data/twophase/README.md).
# Otherwise unchanged: cells/hw/build_bench.sh with lane2.sh's board flags (BD_DSP=1 BD_NO_TIGHTEN=1 BD_SIZES_GATE=0
# BD_SIZES=SIZES_VH), NEXTPNR_SEED=SEED, --freq 83 (build_bench.sh), the kernel from BD_KERNEL_V, flow v18's export
# line, TC=npnr_a18, a private lane worktree per build.  Keeps $RUNS/hw/NAME (bit, sdf, fasm, routed.json, kernel.v,
# build.log, pnr.log, sizes.vh) and prints one line.
set -uo pipefail
N=$1; S=$2; Z=$(readlink -f "$3")
R=$(cd "$(dirname "$0")/../../.." && pwd); RUNS=/tmp/bot/runs/twophase   # NOT $RUNS (the main session's)
export TC=$SHARED/research_tc/npnr_a18
[ "$(sha256sum "$TC/openxc7/bin/nextpnr-xilinx" | cut -c1-16)" = 8eb763d9512916cd ] || { echo "$N: not npnr_a18"; exit 1; }
mkdir -p "$RUNS/kv"; KV=$RUNS/kv/$N.v
cat "$R/research/data/twophase/collatz_2p.v" "$R/research/data/twophase/cells/bd_tp.v" > "$KV"
WT=$RUNS/wt/$N; HW=$RUNS/hw/$N
rm -rf "$HW"; mkdir -p "$HW" "$RUNS/wt"
if [ ! -d "$WT" ]; then git -C "$R" worktree add -q --detach "$WT" HEAD || { echo "$N: worktree add failed"; exit 1; }; fi
for P in research/data/single_loop/build_bench_kernel_v.patch research/data/twoport/gls_rule_portb.patch research/data/padstall/corner_audit_padstall.patch; do
  (cd "$WT" && { git apply --reverse --check "$R/$P" 2>/dev/null || git apply "$R/$P"; }) || { echo "$N: patch $P"; exit 1; }; done
rm -rf "$WT/build/frontend"; mkdir -p "$WT/build"; cp -r "$R/build/frontend" "$WT/build/"
source "$TC/openxc7/export.sh" > /dev/null
export CA_JOBS=2 DRAW_JOBS=2 PNR_TIMEOUT=21600 BDC_AUTO_REWRITES=0 CA_BENCHCAP=1 AUTO_TRIM=1 AUTO_TRIM_SCOPE=cycle AUTO_RACE_Z=4.5 AUTO_PROVED_RW=cache AUTO_OVERBUILD=3 AUTO_OVERBUILD_LATE=4 TRIM_STAGEFIX=1 AUTO_RACE_KEEP=1 AUTO_PROVED_RW_CACHE=research/data/autorw/cache_v11.tsv AUTO_LATE_AFTER_SEARCH=1 AUTO_GUARD_E=0.90,1.10 AUTO_RACE_KAPPA=0.13 BDC_MEM_FASTFALL=2 AUTO_TRIM_PORTS=1 AUTO_CKPT=1 AUTO_SEARCH_KEEPDEPTH=1 AUTO_SEARCH_OVERBUILD=4 BDC_SHIFT_MASK=1 DRAW_MODEL=m50 SUITE_CORNERS="slowmax meas" CA_CELL_BAND=m36 AUTO_PNR_RETRY=1 BDC_STORE_LOOPTOKEN=2 BDC_MEM_TOKLINK=1 BDC_STORE_LOOPTOKEN_FIFO=3 BDC_MEM_2PORT=1 BDC_STORE_OPLINK=2 BDC_MEM_TOKLINK_DEPTH=2 CA_PAD_STALL_PS=10 SUITE_NRUNS_NONDEGEN=1 AUTO_SEED_TRIES=1
unset NEXTPNR_ASYNC_GRAPH NEXTPNR_SIZER
t0=$(date +%s)
( cd "$WT/cells" && rm -rf build/hw/collatz_bench_gen build/gen && env NEXTPNR_SEED=$S BD_DSP=1 \
    BD_NO_TIGHTEN=1 BD_SIZES_GATE=0 BD_SIZES="$Z" BD_KERNEL_V="$KV" BD_DEFINES=-DBD_SYMTRIM \
    ./hw/build_bench.sh collatz ) > "$HW/build.log" 2>&1 || { echo "$N BUILD FAILED ($(( $(date +%s) - t0 )) s; $HW/build.log)"; exit 1; }
B=$WT/cells/build/hw/collatz_bench_gen
cp "$B"/collatz_bench_gen.{bit,sdf,fasm} "$B/collatz_bench_gen_routed.json" "$WT/cells/build/gen/collatz_kernel_bench.v" "$HW/"
cp "$B/pnr.log" "$HW/" 2>/dev/null; cp "$Z" "$HW/sizes.vh"; cp "$KV" "$HW/kernel_src.v"; echo "$S" > "$HW/seed.txt"
md5=$(md5sum "$HW/collatz_bench_gen.sdf" | cut -c1-8)
echo "$N seed=$S sdf=$md5 $(( $(date +%s) - t0 ))s ULOOP=$(grep -oP 'ULOOP \K\d+' "$HW/sizes.vh") $(grep -m1 -oE 'Max frequency for clock[^)]*' "$HW/pnr.log" | tail -1)"
