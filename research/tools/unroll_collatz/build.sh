#!/usr/bin/env bash
# build.sh FORM NAME SEED SIZES_VH [SIZER 1|0] -- one bench build of a hand-written collatz kernel on the single-loop
# testbed: FORM x2 | x4 (research/data/unroll_collatz/collatz_FORM.v) or a path to a kernel .v (a negative control).
# research/tools/single_loop/build.sh copied and parameterized by form (the single_loop one is not edited), otherwise
# unchanged: cells/hw/build_bench.sh with lane2.sh's board flags (BD_DSP=1 BD_NO_TIGHTEN=1 BD_SIZES_GATE=0
# BD_SIZES=SIZES_VH), NEXTPNR_SEED=SEED, --freq 83 (build_bench.sh), the kernel from BD_KERNEL_V (not bdc/emit.py),
# flow v18's export line, TC=npnr_a18 and, with SIZER=1 (default), nextpnr's in-place line sizing
# (NEXTPNR_SIZER=research/tools/inplace/size_step.sh, as auto_size.sh's build() passes it). A private lane worktree per
# build (as lane2.sh), so builds run side by side. Keeps $RUNS/hw/NAME (bit, sdf, fasm, routed.json, kernel.v,
# build.log, sizes.vh = the sizes the route HAS, sizer rounds) and prints one line.
set -uo pipefail
F=$1; N=$2; S=$3; Z=$(readlink -f "$4"); SZ=${5:-1}
R=$(cd "$(dirname "$0")/../../.." && pwd); RUNS=/tmp/bot/runs/unr   # NOT $RUNS: the shell sets it to the main session's runs dir
export TC=$SHARED/research_tc/npnr_a18
case $F in x2|x4) KV=$R/research/data/unroll_collatz/collatz_$F.v;; *) KV=$(readlink -f "$F");; esac
[ -f "$KV" ] || { echo "$N: no kernel $KV"; exit 1; }
[ "$(sha256sum "$TC/openxc7/bin/nextpnr-xilinx" | cut -c1-16)" = 8eb763d9512916cd ] || { echo "$N: not npnr_a18"; exit 1; }
WT=$RUNS/wt/$N; HW=$RUNS/hw/$N; SD=$RUNS/sizer/$N
rm -rf "$HW" "$SD"; mkdir -p "$HW" "$RUNS/wt" "$RUNS/sizer"
if [ ! -d "$WT" ]; then git -C "$R" worktree add -q --detach "$WT" HEAD || { echo "$N: worktree add failed"; exit 1; }; fi
# the BD_KERNEL_V hook (cells/ is frozen while flow v18 is submitted: applied here, in the lane, never committed)
for P in research/data/single_loop/build_bench_kernel_v.patch research/data/twoport/gls_rule_portb.patch research/data/padstall/corner_audit_padstall.patch; do
  (cd "$WT" && { git apply --reverse --check "$R/$P" 2>/dev/null || git apply "$R/$P"; }) || { echo "$N: patch $P"; exit 1; }; done
rm -rf "$WT/build/frontend"; mkdir -p "$WT/build"; cp -r "$R/build/frontend" "$WT/build/"
source "$TC/openxc7/export.sh" > /dev/null
export CA_JOBS=2 DRAW_JOBS=2 PNR_TIMEOUT=21600 BDC_AUTO_REWRITES=0 CA_BENCHCAP=1 AUTO_TRIM=1 AUTO_TRIM_SCOPE=cycle AUTO_RACE_Z=4.5 AUTO_PROVED_RW=cache AUTO_OVERBUILD=3 AUTO_OVERBUILD_LATE=4 TRIM_STAGEFIX=1 AUTO_RACE_KEEP=1 AUTO_PROVED_RW_CACHE=research/data/autorw/cache_v11.tsv AUTO_LATE_AFTER_SEARCH=1 AUTO_GUARD_E=0.90,1.10 AUTO_RACE_KAPPA=0.13 BDC_MEM_FASTFALL=2 AUTO_TRIM_PORTS=1 AUTO_CKPT=1 AUTO_SEARCH_KEEPDEPTH=1 AUTO_SEARCH_OVERBUILD=4 BDC_SHIFT_MASK=1 DRAW_MODEL=m50 SUITE_CORNERS="slowmax meas" CA_CELL_BAND=m36 AUTO_PNR_RETRY=1 BDC_STORE_LOOPTOKEN=2 BDC_MEM_TOKLINK=1 BDC_STORE_LOOPTOKEN_FIFO=3 BDC_MEM_2PORT=1 BDC_STORE_OPLINK=2 BDC_MEM_TOKLINK_DEPTH=2 CA_PAD_STALL_PS=10 SUITE_NRUNS_NONDEGEN=1 AUTO_SEED_TRIES=1
unset NEXTPNR_ASYNC_GRAPH
SZE=()
[ "$SZ" = 1 ] && SZE=(NEXTPNR_SIZER="$R/research/tools/inplace/size_step.sh" NEXTPNR_SIZER_DIR="$SD" SZ_R="$R" SZ_START="$Z")
t0=$(date +%s)
( cd "$WT/cells" && rm -rf build/hw/collatz_bench_gen build/gen && env ${SZE[@]+"${SZE[@]}"} NEXTPNR_SEED=$S BD_DSP=1 \
    BD_NO_TIGHTEN=1 BD_SIZES_GATE=0 BD_SIZES="$Z" BD_KERNEL_V="$KV" \
    ./hw/build_bench.sh collatz ) > "$HW/build.log" 2>&1 || { echo "$N BUILD FAILED ($(( $(date +%s) - t0 )) s; $HW/build.log)"; exit 1; }
B=$WT/cells/build/hw/collatz_bench_gen
cp "$B"/collatz_bench_gen.{bit,sdf,fasm} "$B/collatz_bench_gen_routed.json" "$WT/cells/build/gen/collatz_kernel_bench.v" "$HW/"
cp "$B/pnr.log" "$HW/" 2>/dev/null
if [ "$SZ" = 1 ]; then
  python3 "$R/research/tools/inplace/size_io.py" cur "$R" "$HW/collatz_bench_gen_routed.json" "$Z" "$HW/sizes.vh"
  for d in "$SD"/*/; do [ -f "$d/status.txt" ] && echo "$(basename "$d") $(cat "$d/status.txt")"; done > "$HW/sizer_rounds.txt"
  cp "$SD/summary.txt" "$HW/sizer_summary.txt" 2>/dev/null
else cp "$Z" "$HW/sizes.vh"; fi
md5=$(md5sum "$HW/collatz_bench_gen.sdf" | cut -c1-8)
cp "$KV" "$HW/kernel_src.v"
echo "$N form=$F seed=$S sdf=$md5 $(( $(date +%s) - t0 ))s ULOOP=$(grep -oP 'ULOOP \K\d+' "$HW/sizes.vh") last-round: $(tail -1 "$HW/sizer_rounds.txt" 2>/dev/null)"
