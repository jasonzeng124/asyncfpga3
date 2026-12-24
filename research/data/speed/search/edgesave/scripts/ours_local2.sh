#!/bin/bash
# ours_local.sh -- the local check on our side (edgesave): research/data/validation/vedge.sh's body for val_edge task 45
# (test_memory_12 seed 4, form x2; farm: results/val_edge_b2/45, EDGE ke / FIRST_FAIL ke1, 5 runs) in the helper's
# worktree at HEAD with bench_gate_stop.patch (v2: bench_gate.sh + edge_task.sh, opt-in GATE_STOP_FIRST) applied, OE_J=2 (the farm's JOBS=2), npnr_a18. Output on local disk.
set -uo pipefail
WD=$SHARED/helpers/edgesave; cd $WD/wt || exit 1
export TMPDIR=/tmp/bot/edgesave/tmp   # yosys 0.62's abc hangs with TMPDIR on /orcd/scratch
O=${OL:-/tmp/bot/edgesave/ol2}; mkdir -p $O; RUNS=$O/runs; OUT=$O/out; mkdir -p $RUNS $OUT
sha256sum -c $WD/keep/patches/bench_gate_stop.sha256 || { echo "patch not applied"; exit 1; }
V=research/data/validation; F=x2; K=test_memory_12; S=4
SPEC=$V/specs/$F/${K}_s$S.spec
NT=$SHARED/research_tc/npnr_a18
[ "$(sha256sum "$NT/openxc7/bin/nextpnr-xilinx" | cut -c1-16)" = 8eb763d9512916cd ] || { echo "npnr_a18 differs"; exit 1; }
export TC=$NT BQ_FASM_REPORT=1; unset NEXTPNR_ASYNC_GRAPH
TC=$TC BD_TOOLCHAIN_LOG=/dev/null cells/verify/toolchain.sh > $OUT/toolchain.txt 2>&1 || { echo "toolchain.sh FAILED"; exit 1; }
echo "toolchain ok: nextpnr $(sha256sum "$TC/openxc7/bin/nextpnr-xilinx" | cut -c1-16)"
FXD=build/frontend/$K/comp; rm -rf "$FXD" && mkdir -p "$FXD" && cp $V/fixtures/frontend/$K/comp/* "$FXD/" || { echo "fixture"; exit 1; }
if [ -f $V/vec/$K.hex ] && [ ! -e kernels/$K ]; then cp $V/vec/$K.hex research/data/suite/vec/$K.hex; fi
date -u +"%FT%TZ edge_task start"
OE_J=2 CA_JOBS=2 research/tools/ouredge/edge_task.sh "$SPEC" "$RUNS/oe" > "$OUT/edge.log" 2>&1
date -u +"%FT%TZ edge_task done"; cat $RUNS/oe/result.txt; cat $RUNS/oe/rows.tsv
