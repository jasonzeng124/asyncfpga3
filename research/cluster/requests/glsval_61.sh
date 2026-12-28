#!/bin/bash
#CLUSTER array=1-61 cores=2 mem=32G time=720
# glsval_61 (FILED 2026-12-03 22:09 UTC): the faster GLS against today's, one route per kernel, before it replaces the old one
# (owner, PROGRAM 2026-12-03 20:35 "make the simulation fast": "the faster GLS gives the same verdict and the same per-call
# times as today's on the suite's current routes, checked on every kernel before it replaces the old one").
# The change (research/data/glsfast/glsfast.patch, on HEAD + the flow's two task patches; README there):
#   * a LUT builds only the output it drives (gen.py names it, OUSE), and its mux tree is continuous ?: assigns;
#   * the slice FF model's per-edge work without task calls (a task call is a forked thread in vvp), the cheap terms of
#     its runt tests first -- the same statements, in the same order;
#   * what is the same for every draw of a route is made once per route (cells/gls/ps/gls_cache.sh: the prjxray SDF,
#     the netlist decoded from the bits and its equivalence verdict, keyed by the md5 of their inputs, tools and
#     environment); gate.vvp is compiled only by the callers that run it.
# Dry run of this file (task 8, countloop s1, 2026-12-03 22:26 UTC): IDENTICAL / IDENTICAL, draw 319 -> 286 -> 226 s.
# Local check (3 routes: collatz s1, xorshift s1, test_memory_1 s4, one m50 draw each, old and new twice): verdict lines
# and every BENCH / RUNT / MEMPORT / RAMB18 line identical; draw wall 555 -> 431, 626 -> 448, 228 -> 177 s with the cache.
# Each task: route i of research/data/glsfast/routes.txt (one per kernel: flow v16's lowest-seed board spec; brhash,
# nested, video_filter from v14s234, whose v16 routes have no spec; sobel has no route in any flow), rebuilt byte for
# byte (board_rebuild.sh), then research/tools/glsfast/glsval.sh: one m50 draw in this tree, then twice in a second
# worktree with the patch (cache miss, cache hit). Row: K seed same1 same2 t_old t_new1 t_new2 verdict.
# PREDICTION, written before filing: 61 / 61 IDENTICAL on both new runs (the edits are exact by construction: no event
# changes time, the samplers absorb the zero-time ordering); the draw's wall time -15 .. -30 % with the cache, more on
# kernels with short simulations (the per-route rebuild is a bigger share there).
set -uo pipefail
for P in research/data/twoport/gls_rule_portb.patch research/data/padstall/corner_audit_padstall.patch; do git apply --reverse --check "$P" 2>/dev/null || git apply "$P" || { echo "status=FLOW-FAILED (git apply $P)" > "$OUT/result.txt"; exit 0; }; done
IFS=$'\t' read -r SPEC TCN < <(sed -n "${TASK}p" research/data/glsfast/routes.txt)
[ -n "$SPEC" ] || { echo "status=FLOW-FAILED (no route $TASK)" > "$OUT/result.txt"; exit 0; }
[ "$TCN" = image ] || export TC=$SHARED/research_tc/$TCN
unset NEXTPNR_ASYNC_GRAPH
TC=$TC BD_TOOLCHAIN_LOG=/dev/null cells/verify/toolchain.sh > "$OUT/toolchain.txt" 2>&1 || { echo "status=FLOW-FAILED (toolchain.sh)" > "$OUT/result.txt"; exit 0; }
NTR=$RUNS/newtree; git worktree add -q --detach "$NTR" HEAD > /dev/null 2>&1 || { echo "status=FLOW-FAILED (worktree)" > "$OUT/result.txt"; exit 0; }
( cd "$NTR" && for P in research/data/twoport/gls_rule_portb.patch research/data/padstall/corner_audit_padstall.patch research/data/glsfast/glsfast.patch; do git apply "$P" || exit 1; done ) \
  || { echo "status=FLOW-FAILED (glsfast.patch does not apply)" > "$OUT/result.txt"; exit 0; }
echo "glsval_61 task $TASK: $SPEC (TC $TCN; nextpnr $(sha256sum "$TC/openxc7/bin/nextpnr-xilinx" | cut -c1-16))" > "$OUT/task.txt"
python3 research/tools/prof/phase_prof.py $$ "$OUT/phases.txt" 2 & PP=$!
research/tools/glsfast/glsval.sh "$SPEC" "$NTR" "$RUNS/gv" > "$OUT/glsval.log" 2>&1
kill $PP 2>/dev/null; wait $PP 2>/dev/null
cp "$RUNS/gv/rows.tsv" "$OUT/rows.tsv" 2>/dev/null
for f in "$RUNS"/gv/run/*/*.verdict "$RUNS"/gv/run/*/*.lines.md5 "$RUNS"/gv/bq/*.rebuild.txt; do [ -f "$f" ] && cp "$f" "$OUT/"; done
echo "status=$(cut -f3,4 "$OUT/rows.tsv" 2>/dev/null | tr '\t' '/' | head -1)" > "$OUT/result.txt"
cat "$OUT/result.txt" >> "$OUT/task.txt"
git worktree remove --force "$NTR" > /dev/null 2>&1
exit 0
