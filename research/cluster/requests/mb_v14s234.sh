#!/bin/bash
#CLUSTER array=1-57 cores=2 mem=12G time=300
# mb_v14s234 (2026-12-02): the board's measured-band GLS of flow v14 seeds 2-4, the 171 routes BOARD-QUEUE item 62 ran on silicon (171 / 171 PASS, claude/board a7f8ee7158), for per-call time against silicon
# (research/tools/suite/board_lat_cmp.py). Each task takes 3 specs and runs research/tools/corner/measband.sh on them:
# board_rebuild.sh to the spec's sdf and trimmed fasm (else REBUILD-FAILED, no run), then margin_gate.sh at `meas` (LUT /
# routing / chains 0.2305, CARRY4 0.365, F7 0.32, FF 0.40, RAMB18 0.30; no scatter: item 59's point) with bench_gate.sh's
# 1.2 ms batch limit; vectors and oracle as board_suite.sh. Rows (K SEED verdict line, with the per-call latencies) to
# OUT/rows.tsv. Moved here from a local run (2 workers, ~20 min per route on this node: ~30 h for item 62's 171).
# The four seeds of one kernel on silicon against its four GLS runs say how much of the model's error is the route and
# how much the kernel (prediction in research/JOURNAL.md 2026-12-02 00:03: board 1-4 % faster than this GLS at the
# median, per-kernel spread across seeds under 1.5 points for most kernels).
set -uo pipefail
# the image toolchain (flow v14 ran on it)
mapfile -t SP < <(ls research/data/suite/board/v14s234/*.spec | sort)
L=$RUNS/list.txt; : > "$L"
for i in 0 1 2; do j=$(( 3 * (TASK - 1) + i )); [ "$j" -lt "${#SP[@]}" ] && echo "${SP[$j]}" >> "$L"; done
RB_LOCKDIR=$RUNS/rb_locks research/tools/corner/measband.sh "$L" $TASK "$RUNS/mb" > "$OUT/measband.log" 2>&1
cat "$RUNS/mb"/rows_*.tsv > "$OUT/rows.tsv" 2>/dev/null
exit 0
