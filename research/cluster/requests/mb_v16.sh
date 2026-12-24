#!/bin/bash
#CLUSTER array=1-73 cores=2 mem=12G time=300
# mb_v16 (2026-12-02): the board's measured-band GLS of flow v16's 219 judged routes (all four seeds; research/data/suite/board/v16, bqfill_v16), queued for the board as item 63, for per-call time against silicon
# (research/tools/suite/board_lat_cmp.py). Each task takes 3 specs and runs research/tools/corner/measband.sh on them:
# board_rebuild.sh to the spec's sdf and trimmed fasm (else REBUILD-FAILED, no run), then margin_gate.sh at `meas` (LUT /
# routing / chains 0.2305, CARRY4 0.365, F7 0.32, FF 0.40, RAMB18 0.30; no scatter: item 59's point) with bench_gate.sh's
# 1.2 ms batch limit; vectors and oracle as board_suite.sh. Rows (K SEED verdict line, with the per-call latencies) to
# OUT/rows.tsv. Moved here from a local run (2 workers, ~20 min per route on this node: ~30 h for item 62's 171).
# The four seeds of one kernel on silicon against its four GLS runs say how much of the model's error is the route and
# how much the kernel. 2026-12-03 01:46: the two task patches are applied first, as in v16's own tasks (two-port routes
# need port B in the GLS; fasm2net refuses a RAMB18 with port B on without it). (prediction in research/JOURNAL.md 2026-12-02 00:03: board 1-4 % faster than this GLS at the
# median, per-kernel spread across seeds under 1.5 points for most kernels).
set -uo pipefail
for P in research/data/twoport/gls_rule_portb.patch research/data/padstall/corner_audit_padstall.patch; do git apply --reverse --check "$P" 2>/dev/null || git apply "$P" || { echo "git apply $P failed" > "$OUT/rows.tsv"; exit 0; }; done   # as flow v16's own tasks: port B in the GLS (two-port routes), unset-inert otherwise
export TC=$SHARED/research_tc/npnr_a13; unset NEXTPNR_ASYNC_GRAPH   # the binary that routed flow v16 (its specs carry the five NEXTPNR_* knobs)
mapfile -t SP < <(ls research/data/suite/board/v16/*.spec | sort)
L=$RUNS/list.txt; : > "$L"
for i in 0 1 2; do j=$(( 3 * (TASK - 1) + i )); [ "$j" -lt "${#SP[@]}" ] && echo "${SP[$j]}" >> "$L"; done
RB_LOCKDIR=$RUNS/rb_locks research/tools/corner/measband.sh "$L" $TASK "$RUNS/mb" > "$OUT/measband.log" 2>&1
cat "$RUNS/mb"/rows_*.tsv > "$OUT/rows.tsv" 2>/dev/null
exit 0
