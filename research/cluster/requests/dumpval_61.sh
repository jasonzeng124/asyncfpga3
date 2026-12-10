#!/bin/bash
#CLUSTER array=1-61 cores=2 mem=32G time=720
# dumpval_61 (2026-12-05): the event-graph dump on gsplit's netlist, against today's whole-netlist dump, one route per
# kernel, before it lands with lutvar as the next flow version (research/data/gsplit/README.md section 7).
# Why: phase_prof on flow v20's tasks names the dump's vvp (run.vvp: research/tools/eventgraph/fullstack_dump.sh compiles
# and runs the WHOLE baked netlist, harness included) as ~80 % of gls-sim (iterative_sqrt s1: 892 s, the draws' run_baked.vvp 184 s); the draws
# already run the harness at the cycle level (gsplit, flow v19). Locally on 4 routes (xorshift, fill, spmv, gcd s1, flow v20):
# BENCHRES identical, eventgraph's P / nodes / arcs and its nodes.tsv / arcs.tsv identical, every kernel net and every net a
# gate-level cell drives identical value change for value change (dump_cmp.py; negative control: one dropped kernel event
# -> DIFFERENT); the dump's compile + vvp 0.27-0.51 of the whole netlist's (0.35 summed).
# This body end to end locally (a1154751d3, fill s1 rebuilt by board_rebuild.sh on npnr_a18): band IDENTICAL(5) / SAME /
# EXACT, 238 -> 67 s; min IDENTICAL(5) / SAME / EXACT, 206 -> 67 s (P 17689 / 12530 ps).
# Old arm (this checkout): HEAD as it is (flow v20's dump). New arm (a worktree): HEAD + research/data/glsfast/lutvar.patch +
# research/data/gsplit/dumpsplit.patch -- exactly what lands, so this also checks lutvar's PS_NO_RUN dump path, which
# lutval_61 did not (spmv s1 only).
# Routes: research/data/glsfast/routes_v18s1.txt (flow v18's seed-1 in-place routes of all 61 kernels, specs
# research/data/suite/board/v18s1, FASM filled; lutval_61_r1 rebuilt all 61 to their sdf on npnr_a18).
# Per task: research/tools/gsplit/dumpval.sh: rebuild byte for byte, then fullstack_dump.sh old and new one after the other
# at the flow's band column and at DUMP_FIELD=min (eval_task.sh's hold / tmin dumps), the suite's vector file; compared:
# every BENCHRES line, eventgraph.py's result (log, check.txt, nodes.tsv, arcs.tsv), dump_cmp.py's verdict.
# Pass = 61 / 61 routes with both columns BENCHRES IDENTICAL, EVENTGRAPH SAME, DUMP EXACT. Then lutvar + dumpsplit land as
# the next flow version (cells/gls and research/tools/eventgraph are memo keys of flows in flight), with no switch.
# PREDICTION: 122 / 122 rows pass; dump wall (fullstack_dump.sh + eventgraph.py) new / old summed 0.30-0.55 (fill 0.28 / 0.33
# locally; the old arm also compiles run_baked.vvp unrun, which lutvar's PS_NO_RUN drops; gcd-like kernels, large against
# the harness, gain least).
set -uo pipefail
IFS=$'\t' read -r SPEC TCN < <(sed -n "${TASK}p" research/data/glsfast/routes_v18s1.txt)
[ -n "$SPEC" ] || { echo "status=FLOW-FAILED (no route $TASK)" > "$OUT/result.txt"; exit 0; }
[ "$TCN" = image ] || export TC=$SHARED/research_tc/$TCN
unset NEXTPNR_ASYNC_GRAPH
TC=$TC BD_TOOLCHAIN_LOG=/dev/null cells/verify/toolchain.sh > "$OUT/toolchain.txt" 2>&1 || { echo "status=FLOW-FAILED (toolchain.sh)" > "$OUT/result.txt"; exit 0; }
NTR=$RUNS/newtree; git worktree add -q --detach "$NTR" HEAD > /dev/null 2>&1 || { echo "status=FLOW-FAILED (worktree)" > "$OUT/result.txt"; exit 0; }
( cd "$NTR" && git apply research/data/glsfast/lutvar.patch && git apply research/data/gsplit/dumpsplit.patch ) \
  || { echo "status=FLOW-FAILED (a patch does not apply)" > "$OUT/result.txt"; exit 0; }
echo "dumpval_61 task $TASK: $SPEC (TC $TCN; nextpnr $(sha256sum "$TC/openxc7/bin/nextpnr-xilinx" | cut -c1-16))" > "$OUT/task.txt"
python3 research/tools/prof/phase_prof.py $$ "$OUT/phases.txt" 2 & PP=$!
research/tools/gsplit/dumpval.sh "$SPEC" "$NTR" "$RUNS/dv" > "$OUT/dumpval.log" 2>&1
kill $PP 2>/dev/null; wait $PP 2>/dev/null
cp "$RUNS/dv/rows.tsv" "$OUT/rows.tsv" 2>/dev/null
for f in "$RUNS"/dv/run/*/dump_cmp.txt; do [ -f "$f" ] && cp "$f" "$OUT/$(basename "$(dirname "$f")").dump_cmp.txt"; done
for f in "$RUNS"/dv/run/*/*/eventgraph.log; do [ -f "$f" ] && cp "$f" "$OUT/$(basename "$(dirname "$(dirname "$f")")").$(basename "$(dirname "$f")").eventgraph.log"; done
cp "$RUNS"/dv/bq/*.rebuild.txt "$OUT/" 2>/dev/null
st=$(awk -F'\t' '{print $3 ":" $4 "/" $5 "/" $6}' "$OUT/rows.tsv" 2>/dev/null | tr '\n' ' ')
echo "status=${st:-NO-ROWS}" > "$OUT/result.txt"
cat "$OUT/result.txt" >> "$OUT/task.txt"
git worktree remove --force "$NTR" > /dev/null 2>&1
exit 0
