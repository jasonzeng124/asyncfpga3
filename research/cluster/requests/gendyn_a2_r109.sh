#!/bin/bash
#CLUSTER array=109 cores=2 mem=16G time=60
# FILED by research 2026-12-23 00:24 UTC at the SWITCHED head (chain 1-7 landed, ea374ddf62): it runs the LANDED generator against the stored vvp reference, i.e. the bar on the generator that now ships. Checked here: bash -n, the route row and the reference resolve at HEAD; not start-tested locally (one task, ran on the farm before).
# gendyn_a2_r109 (DRAFT by helper genbar 2026-12-23, NOT FILED): a rerun of gendyn_a2 task 109 ONLY -- countloop s2 x4
# (part a row 109 of research/data/speed/gen/suite/dyn/routes_dyn.tsv). gendyn_a2's task 109 FAILED at 22:56Z after 4 min 29 s
# with NO exit code and no result.txt (results/gendyn_a2/109: task.txt, toolchain.txt, log.txt that ends after the job's first
# line, dg.log 0 bytes: the farm's preemption pattern); the other 75 tasks of gendyn_a2 completed (73 SAME, 2 NO-CHECK
# share_test_2 reference-result-line-only, as predicted). Body below = gendyn_a2.sh's (= gendyn_a.sh's), byte for byte from
# `set -uo pipefail` (checked: between gendyn_a2's checkout a19d13f47e and ef576123a6 nothing under research/data/speed/gen
# or research/tools/dyn38 changed; cells/verify/toolchain.sh gained 14 lines of checks; gendyn_a2.sh itself is identical).
# PART=a and the route lookup by TASK are unchanged: array=109 -> row 109. Results land in results/gendyn_a2_r109/109/.
# time 60: ~3x gendyn_a2's longest completed task (812 s = 13.5 min -> 41), rounded up because the request's local check ran 23 routes, this one
# among them, in 66-2036 s each at DG_J=1-2. mem 16G as gendyn_a2.
# PREDICTION: SAME (the request's own local check: 109 countloop s2 x4 SAME, every row / edge / flip / vvp 2/2 / trace).
set -uo pipefail
PART=a; NAME=gendyn_$PART
read -r N PT K S F < <(grep -v '^#' research/data/speed/gen/suite/dyn/routes_dyn.tsv | awk -F'\t' -v p="$PART" -v t="$TASK" '$2 == p && $1 == t {print $1, $2, $3, $4, $5}')
[ -n "${K:-}" ] || { echo "status=NO-CHECK reason=no-route-$TASK-in-part-$PART" > "$OUT/result.txt"; exit 0; }
[ -f research/data/speed/gen/suite/dyn/dg_task.sh ] || { echo "status=NO-CHECK reason=dg_task.sh-not-in-this-checkout" > "$OUT/result.txt"; exit 0; }
cells/verify/toolchain.sh > "$OUT/toolchain.txt" 2>&1 || { echo "status=NO-CHECK reason=toolchain.sh-FAILED kernel=$K seed=$S" > "$OUT/result.txt"; exit 0; }
echo "$NAME task $TASK: $K s$S $F (nextpnr $(sha256sum "${TC:-$HOME/dev2/lib/fpgatoolchain}/openxc7/bin/nextpnr-xilinx" | cut -c1-16); $(gcc --version | head -1))" > "$OUT/task.txt"
python3 research/tools/prof/phase_prof.py $$ "$OUT/phases.txt" 2 & PP=$!
DG_J=${JOBS:-2} research/data/speed/gen/suite/dyn/dg_task.sh "$PART" "$TASK" "$RUNS/dg" > "$OUT/dg.log" 2>&1
kill $PP 2>/dev/null; wait $PP 2>/dev/null
E=$RUNS/dg
cp "$E/result.txt" "$OUT/result.txt" 2>/dev/null || echo "status=NO-CHECK reason=dg_task.sh-left-no-result kernel=$K seed=$S" > "$OUT/result.txt"
for f in rows.tsv rows_sum.txt notes.txt cost.tsv log.txt vvp_cmp.txt edge_sim.txt route.txt sta.txt gls_provenance.txt refonly.txt; do [ -f "$E/$f" ] && cp "$E/$f" "$OUT/"; done
for f in edge.txt flip.judge sweep/sweep_sorted.tsv; do [ -f "$E/edge/$f" ] && cp "$E/edge/$f" "$OUT/gen_$(basename "$f")"; done
[ -f "$E/trace/cmp.txt" ] && cp "$E/trace/cmp.txt" "$OUT/trace_cmp.txt"
tail -5 "$E/build.log" "$E/gls.log" "$E/edge.log" > "$OUT/tails.txt" 2>/dev/null
# the runs that differ: both logs and judges (at most 4 rows, 400 kB each)
if grep -q 'status=DIFFERS' "$OUT/result.txt"; then
  mkdir -p "$OUT/diff"
  awk -F'\t' '$3 == "DIFF" {print $1 "_m" $2}' "$E/rows.tsv" | head -4 | while read -r n; do
    for d in edge/sweep extra; do [ -f "$E/$d/p$n.log" ] && head -c 400000 "$E/$d/p$n.log" > "$OUT/diff/gen_p$n.log" && cp "$E/$d/p$n.judge" "$OUT/diff/gen_p$n.judge"; done
  done
  for f in "$E"/vv/vvp/*.log "$E"/vv/vvp/*.judge "$E"/vv/gen/*.log "$E"/vv/gen/*.judge; do [ -f "$f" ] && head -c 400000 "$f" > "$OUT/diff/$(basename "$(dirname "$f")")_$(basename "$f")"; done
fi
cat "$OUT/result.txt" >> "$OUT/task.txt"
exit 0
