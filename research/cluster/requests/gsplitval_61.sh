#!/bin/bash
#CLUSTER array=1-61 cores=2 mem=32G time=720
# gsplitval_61: the GLS with the clocked bench harness at cycle level, against today's GLS, one route per kernel, before it
# replaces it (owner, PROGRAM 2026-12-04 19:00 "take the harness out of the gate-level simulation": "The bar is glsfast's:
# the same verdict and the same per-call times on one route of every kernel (glsval-style, 61 routes), before it replaces
# the old path, with no switch afterwards").
# Old arm ("old", this checkout): HEAD + the flow's two task patches + research/data/glsfast/glsfast.patch -- today's GLS as
# it lands (glsval_61 passed it 61 / 61).
# New arm (new1 / new2, a worktree): the same + research/data/gsplit/gsplit.patch (research/tools/gsplit/: gsplit.py splits
# the decoded netlist -- the kernel, the harness logic that launches its inputs back to the first flops, the logic that
# captures its outputs up to the first flops, self-looping harness logic, latches, RAMs, the PS7 model and the clock buffer
# stay gate-level with their SDF; the other ~1800 flops / 3800 LUTs become one process per clock edge, a flop's Q driven
# at the exact time the gate's would move -- and the GLS_SPLIT=1 hook in cells/gls/ps/build_ps.sh) + runt_scalar.patch
# (the runt monitor watches each net on its own instead of one 161-wide vector). README: research/data/gsplit/README.md.
# Local (the helper, 2026-12-04): collatz s1, xorshift s1, test_memory_1 s4 IDENTICAL (verdict + every BENCH / RUNT /
# MEMPORT / RAMB18 line), draw wall 400 -> 153, 452 -> 210, 164 -> 80 s (paired); two negative controls DIFFERENT;
# ANNOTATE_DONE with 0 SDF warnings on the split netlists (35k with the uncut SDF).
# Per task: research/tools/glsfast/glsval.sh unchanged (rebuild the route byte for byte, then ONE m50 draw, the flow's,
# K = 10000 + 100 * seed + 1, GATE_RUNTS=1, in the old tree, then twice in the new tree (new1 makes the GLS cache, new2
# reads it); compared: the verdict line and every BENCH* / RUNT* / MEMPORT* / RAMB18 line).
# Pass = 61 / 61 IDENTICAL. Then it lands with glsfast's landing (cells/gls is a memo key of v18's resumes), with no switch.
# PREDICTION: 61 / 61 IDENTICAL; gate wall new2 / old 0.40-0.55 summed (local 0.38-0.49 per draw; glsfast alone was 0.849).
# After the prediction: this body run locally once as task 2 (collatz s1, 2026-12-04 21:37 UTC, a checkout with
# cloud/fixtures/frontend as build/frontend, as the farm's): IDENTICAL / IDENTICAL, walls old 447, new1 123, new2 115 s.
set -uo pipefail
for P in research/data/twoport/gls_rule_portb.patch research/data/padstall/corner_audit_padstall.patch research/data/glsfast/glsfast.patch; do git apply --reverse --check "$P" 2>/dev/null || git apply "$P" || { echo "status=FLOW-FAILED (git apply $P)" > "$OUT/result.txt"; exit 0; }; done
IFS=$'\t' read -r SPEC TCN < <(sed -n "${TASK}p" research/data/glsfast/routes.txt)
[ -n "$SPEC" ] || { echo "status=FLOW-FAILED (no route $TASK)" > "$OUT/result.txt"; exit 0; }
[ "$TCN" = image ] || export TC=$SHARED/research_tc/$TCN
unset NEXTPNR_ASYNC_GRAPH
TC=$TC BD_TOOLCHAIN_LOG=/dev/null cells/verify/toolchain.sh > "$OUT/toolchain.txt" 2>&1 || { echo "status=FLOW-FAILED (toolchain.sh)" > "$OUT/result.txt"; exit 0; }
NTR=$RUNS/newtree; git worktree add -q --detach "$NTR" HEAD > /dev/null 2>&1 || { echo "status=FLOW-FAILED (worktree)" > "$OUT/result.txt"; exit 0; }
( cd "$NTR" && for P in research/data/twoport/gls_rule_portb.patch research/data/padstall/corner_audit_padstall.patch research/data/glsfast/glsfast.patch research/data/gsplit/gsplit.patch research/data/gsplit/runt_scalar.patch; do git apply "$P" || exit 1; done ) \
  || { echo "status=FLOW-FAILED (gsplit.patch / runt_scalar.patch do not apply)" > "$OUT/result.txt"; exit 0; }
echo "gsplitval_61 task $TASK: $SPEC (TC $TCN; nextpnr $(sha256sum "$TC/openxc7/bin/nextpnr-xilinx" | cut -c1-16))" > "$OUT/task.txt"
python3 research/tools/prof/phase_prof.py $$ "$OUT/phases.txt" 2 & PP=$!
export GLS_SPLIT=1   # read only by the new tree's cells/gls/ps/build_ps.sh (gsplit.patch's hook); the old tree has no such hook
research/tools/glsfast/glsval.sh "$SPEC" "$NTR" "$RUNS/gv" > "$OUT/glsval.log" 2>&1
kill $PP 2>/dev/null; wait $PP 2>/dev/null
cp "$RUNS/gv/rows.tsv" "$OUT/rows.tsv" 2>/dev/null
for f in "$RUNS"/gv/run/*/*.verdict "$RUNS"/gv/run/*/*.lines.md5 "$RUNS"/gv/bq/*.rebuild.txt; do [ -f "$f" ] && cp "$f" "$OUT/"; done
echo "status=$(cut -f3,4 "$OUT/rows.tsv" 2>/dev/null | tr '\t' '/' | head -1)" > "$OUT/result.txt"
cat "$OUT/result.txt" >> "$OUT/task.txt"
git worktree remove --force "$NTR" > /dev/null 2>&1
exit 0
