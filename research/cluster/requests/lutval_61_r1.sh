#!/bin/bash
#CLUSTER array=1-61 cores=2 mem=32G time=720
# lutval_61_r1 (2026-12-05): lutval_61 again -- its first filing stopped every task at board_rebuild.sh's refusal of the
# specs' FASM=00000000 placeholders (after the sdf matched); v18s1's FASM are now filled (README there). Otherwise unchanged.
# lutval_61: research/data/glsfast/lutvar.patch (FID_LUT6 as three generate-free modules chosen by one generate in
# SLICE_LUTX, + build_ps.sh PS_NO_RUN=1 for fullstack_dump.sh / fullstack_bands.sh) against today's GLS, one route per
# kernel, before it lands (research/data/glsfast/README.md "Compile cost (2026-12-05)": glsfast's per-LUT OUSE generate
# scopes made iverilog ~3x slower on v19; locally on spmv s1 the full-netlist compile 79-131 -> 32-34 s CPU, run logs
# identical). The bar is glsval_61's / gsplitval_61's: the same verdict and every BENCH / RUNT / MEMPORT / RAMB18 line.
# Old arm ("old", this checkout): HEAD as it is (flow v20's GLS: glsfast + gsplit + runt_scalar landed with v19).
# New arm (new1 / new2, a worktree): HEAD + research/data/glsfast/lutvar.patch.
# Routes: research/data/glsfast/routes_v18s1.txt -- flow v18's seed-1 in-place routes of all 61 kernels (parts 1a / 1b /
# 1b_r1, built after the memory-port fix; specs research/data/suite/board/v18s1, INPLACE=1, so glsval.sh rebuilds them with
# board_rebuild.sh and nextpnr's sizer on npnr_a18; the 11 kernels whose fixture v19 / v20 changed rebuild from
# research/data/suite/board/fixtures_pre_v19). Locally before filing (bc6ae9838d, npnr_a18): all 31 memory specs (v18mem:
# the same routes) and 3 non-memory ones (gcd and fold64 on their pre-v19 fixtures, collatz) rebuilt to their sdf, 0
# refused; xorshift was still building.
# Per task: research/tools/glsfast/glsval.sh (rebuild byte for byte, then ONE m50 draw, the flow's, K = 10000 + 100 * seed
# + 1, GATE_RUNTS=1, in the old tree, then twice in the new tree (new1, new2); compared: the verdict line and every BENCH* /
# RUNT* / MEMPORT* / RAMB18 line).
# Pass = 61 / 61 IDENTICAL (same1 and same2). Then lutvar lands with the next flow version (cells/gls and
# research/tools/eventgraph are memo keys of flows in flight), with no switch. Not checked here: fullstack_dump.sh's
# PS_NO_RUN=1 path (the run_baked.vvp it skips is deleted unrun by both callers; spmv s1's dump EQUIVALENT, same BENCHRES).
# PREDICTION: 61 / 61 IDENTICAL; gate wall new2 / old summed 0.70-0.95 (the draw compiles the SPLIT netlist, 21-107 s CPU
# on v19 locally against 38-52 s for v18's whole one; the 3x was the full-netlist compile of the dump, not run here).
set -uo pipefail
IFS=$'\t' read -r SPEC TCN < <(sed -n "${TASK}p" research/data/glsfast/routes_v18s1.txt)
[ -n "$SPEC" ] || { echo "status=FLOW-FAILED (no route $TASK)" > "$OUT/result.txt"; exit 0; }
[ "$TCN" = image ] || export TC=$SHARED/research_tc/$TCN
unset NEXTPNR_ASYNC_GRAPH
TC=$TC BD_TOOLCHAIN_LOG=/dev/null cells/verify/toolchain.sh > "$OUT/toolchain.txt" 2>&1 || { echo "status=FLOW-FAILED (toolchain.sh)" > "$OUT/result.txt"; exit 0; }
NTR=$RUNS/newtree; git worktree add -q --detach "$NTR" HEAD > /dev/null 2>&1 || { echo "status=FLOW-FAILED (worktree)" > "$OUT/result.txt"; exit 0; }
( cd "$NTR" && git apply research/data/glsfast/lutvar.patch ) || { echo "status=FLOW-FAILED (lutvar.patch does not apply)" > "$OUT/result.txt"; exit 0; }
echo "lutval_61 task $TASK: $SPEC (TC $TCN; nextpnr $(sha256sum "$TC/openxc7/bin/nextpnr-xilinx" | cut -c1-16))" > "$OUT/task.txt"
python3 research/tools/prof/phase_prof.py $$ "$OUT/phases.txt" 2 & PP=$!
research/tools/glsfast/glsval.sh "$SPEC" "$NTR" "$RUNS/gv" > "$OUT/glsval.log" 2>&1
kill $PP 2>/dev/null; wait $PP 2>/dev/null
cp "$RUNS/gv/rows.tsv" "$OUT/rows.tsv" 2>/dev/null
for f in "$RUNS"/gv/run/*/*.verdict "$RUNS"/gv/run/*/*.lines.md5 "$RUNS"/gv/bq/*.rebuild.txt; do [ -f "$f" ] && cp "$f" "$OUT/"; done
echo "status=$(cut -f3,4 "$OUT/rows.tsv" 2>/dev/null | tr '\t' '/' | head -1)" > "$OUT/result.txt"
cat "$OUT/result.txt" >> "$OUT/task.txt"
git worktree remove --force "$NTR" > /dev/null 2>&1
exit 0
