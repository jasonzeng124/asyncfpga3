#!/bin/bash
#CLUSTER array=1-2 cores=2 mem=32G time=720
# PART c of dumpval_61_r1 (2026-12-06, research): part a's tasks 10 and 11 again (divmods s1, divmodu s1, the two routes the
# whole-netlist fallback was made for). On the farm both ended FAILED after 2 s with an empty log, before any line of the
# body ran (status.txt: exit '-'); the other 59 routes gave 118 / 118 rows IDENTICAL / SAME (+WHOLE on 2) / EXACT.
# Nothing the body reads changed since part a's commit 291c1c0281 (cells/gls, research/tools/eventgraph, research/tools/gsplit,
# research/data/gsplit, research/data/glsfast: no commit), and dumpsplit2.patch applies at this HEAD (git apply --check).
# The body is part a's, unchanged but for the offset (part a's own local check was task 11 = divmodu s1, passed).
# (part a: the whole needed 61 x 2 = 122 free cores to start; dumpval_61_r1.sh itself is now a no-op.) Part a's header:
# dumpval_61_r1 (2026-12-06): dumpval_61 again with the two fixes for its 5 failing rows (research/data/gsplit/README.md
# sections 7-8).  dumpval_61 (61 / 61 tasks): 117 / 122 rows passed all three checks; wall 0.270 of the whole-netlist dump.
# Failures: (1) cmpchain s1 min: a 9 ps hold violation inside the clocked harness (sync_o_reql[1]'s D, THD 262 ps) that the
# cycle-level interior cannot reproduce -- one call one bench cycle longer in the split.  Fix: gsplit.py checks the
# interior's own setup / hold statically on the baked delays and keeps each failing flop and its D / CE / SR comb cone at
# gate level (class "timing"; split.txt lists them).  (2) divmods / divmodu s1 (4 rows): the per-call period (1284000 ps =
# 107 bench clocks) lets harness nets be graph nodes and the graph reads harness interior nets the split does not carry
# (eventgraph.py crashed).  Fix: fullstack_dump.sh / fullstack_bands.sh write whole_dump.sh and dump_split.flag; on a split
# dump eventgraph.py holds its output back and, if the period is a multiple of the bench clock or the graph reads a net an
# interior cell drives, runs whole_dump.sh (the pre-split dump, the same run) and starts again.  The split dump is
# compared (dump_cmp.py) before eventgraph.py runs, so DUMP is still the split's; EVENTGRAPH ends in +WHOLE where the
# redump ran.
# Old arm (this checkout): HEAD (flow v21's dump: the whole netlist).  New arm (a worktree): HEAD +
# research/data/gsplit/dumpsplit2.patch (dumpsplit.patch + both fixes) -- exactly what lands.
# Routes, per-task steps, comparisons: as dumpval_61 (research/tools/gsplit/dumpval.sh; its eventgraph step now after
# dump_cmp), plus each column's split.txt timing lines and whole.log.
# Pass = 61 / 61 routes with both columns BENCHRES IDENTICAL, EVENTGRAPH SAME (+WHOLE allowed), DUMP EXACT.  Then lutvar +
# dumpsplit2 land as a flow version (cells/gls and research/tools/eventgraph are memo keys of flows in flight), no switch.
# Local check before filing (this body, task 11 = divmodu s1, at a scratch commit = flow v20 + lutvar + dumpsplit2.patch +
# this dumpval.sh, the lutvar apply then in the body; lutvar is flow v21's code now): band and min IDENTICAL(20) /
# SAME+WHOLE / EXACT, 270 -> 244 and 238 -> 241 s; whole.log names the period.  Also local (dumpval.sh, the same new
# tree): cmpchain s1 band / min SAME / EXACT (min: 1 flop fails hold, 5 cells kept), divmods s1 band / min SAME+WHOLE /
# EXACT, binary_search s1 and fill s1 band / min SAME / EXACT without a redump (binary_search min: 1 flop, 4 cells kept).
# PREDICTION: 122 / 122 rows pass; +WHOLE on the 4 divmods / divmodu rows and no other (their periods are the only bench
# clock multiples among dumpval_61's 122); the timing check moves cells on cmpchain min and on at most a few other rows,
# all at the min column; wall new / old summed 0.27-0.32 (dumpval_61 0.270; the redumps add ~4 x 500 s).
set -uo pipefail
TASK=$((TASK + 9))   # part c: the original request's tasks 10 and 11
IFS=$'\t' read -r SPEC TCN < <(sed -n "${TASK}p" research/data/glsfast/routes_v18s1.txt)
[ -n "$SPEC" ] || { echo "status=FLOW-FAILED (no route $TASK)" > "$OUT/result.txt"; exit 0; }
[ "$TCN" = image ] || export TC=$SHARED/research_tc/$TCN
unset NEXTPNR_ASYNC_GRAPH
TC=$TC BD_TOOLCHAIN_LOG=/dev/null cells/verify/toolchain.sh > "$OUT/toolchain.txt" 2>&1 || { echo "status=FLOW-FAILED (toolchain.sh)" > "$OUT/result.txt"; exit 0; }
NTR=$RUNS/newtree; git worktree add -q --detach "$NTR" HEAD > /dev/null 2>&1 || { echo "status=FLOW-FAILED (worktree)" > "$OUT/result.txt"; exit 0; }
( cd "$NTR" && git apply research/data/gsplit/dumpsplit2.patch ) \
  || { echo "status=FLOW-FAILED (a patch does not apply)" > "$OUT/result.txt"; exit 0; }
echo "dumpval_61_r1 task $TASK: $SPEC (TC $TCN; nextpnr $(sha256sum "$TC/openxc7/bin/nextpnr-xilinx" | cut -c1-16))" > "$OUT/task.txt"
python3 research/tools/prof/phase_prof.py $$ "$OUT/phases.txt" 2 & PP=$!
research/tools/gsplit/dumpval.sh "$SPEC" "$NTR" "$RUNS/dv" > "$OUT/dumpval.log" 2>&1
kill $PP 2>/dev/null; wait $PP 2>/dev/null
cp "$RUNS/dv/rows.tsv" "$OUT/rows.tsv" 2>/dev/null
for f in "$RUNS"/dv/run/*/dump_cmp.txt; do [ -f "$f" ] && cp "$f" "$OUT/$(basename "$(dirname "$f")").dump_cmp.txt"; done
for f in "$RUNS"/dv/run/*/*/eventgraph.log; do [ -f "$f" ] && cp "$f" "$OUT/$(basename "$(dirname "$(dirname "$f")")").$(basename "$(dirname "$f")").eventgraph.log"; done
cp "$RUNS"/dv/bq/*.rebuild.txt "$OUT/" 2>/dev/null
for d in "$RUNS"/dv/run/*/new; do c=$(basename "$(dirname "$d")")
  grep -h 'interior timing\|  TIMING ' "$d/netlist_split.v.split.txt" > "$OUT/$c.timing.txt" 2>/dev/null
  [ -f "$d/whole.log" ] && cp "$d/whole.log" "$OUT/$c.whole.log"; done
st=$(awk -F'\t' '{print $3 ":" $4 "/" $5 "/" $6}' "$OUT/rows.tsv" 2>/dev/null | tr '\n' ' ')
echo "status=${st:-NO-ROWS}" > "$OUT/result.txt"
cat "$OUT/result.txt" >> "$OUT/task.txt"
git worktree remove --force "$NTR" > /dev/null 2>&1
exit 0
