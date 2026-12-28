# The headline of 2026-12-01 20:20 UTC: flow v14 complete; v15 and v16 partial; both sides at one corner

Made from the farm's result lines on origin/claude/cluster at 16b06e49eb, no re-timing
campaign (flows v13 on record P at the flow column, P_slowmax and P_meas in each result line: results_to_rows.py).

- `v1X_table.md`: research/tools/suite/suite_table.py over every part and resume of flow v1X (results/suite13t_s5a_v1X_*,
  sorted, so a resume supersedes its part).
- `v1X_rows.tsv` / `v1X_rows_dropped.txt`: research/tools/corner/results_to_rows.py over the same (kept: PASS, rule-clean,
  numeric P and both corner fields; every other route with its reason).
- `v1X_corner.md`: research/tools/corner/corner_table.py --ours v1X_rows.tsv --dyn research/data/corner/data/dyn/*.tsv.
- `common_v10_v14_v15_v16.txt`: the kernels with a ratio in all four flows (v10 from research/data/corner/README.md's
  regenerate command); the four-flow comparison is corner_table.py with --kernels set to these.

| flow | kernels | both at our flow column | both at the measured band | both at SLOW_MAX |
|---|---|---|---|---|
| v14, complete | 38 | 0.980 | 1.114 | 1.252 |
| v10 (research/data/corner) | 38 | 1.079 | 1.228 | 1.382 |
| **same 34 kernels:** v10 | 34 | 1.136 | 1.293 | 1.455 |
| v14 | 34 | 1.012 | 1.151 | 1.292 |
| v15 (partial) | 34 | 0.897 | 1.021 | 1.145 |
| v16 (partial) | 34 | 0.802 | 0.912 | 1.005 |

Partial: v15's and v16's 720-min kernels are in resume parts; v16's seeds 3 / 4 are not all in. Out of the 34 for that
reason (in v14's 38): digitdiv, digitsum, iterative_division, stencil_2d, video_filter.

**Flow v16 nearly complete (2026-12-03 11:34 UTC; origin/claude/cluster at efde14516b): every part and resume in but
sobel s2 / s4 and video_filter s4 (resumed again).** `v16final_table.md` (suite_table.py over all v16 parts and resumes),
`v16final_rows.tsv` / `_dropped.txt` (results_to_rows.py: 168 routes kept of 241; 71 with P = NA, 2 BUILD-FAILED),
`v16final_corner_namefix.md` (corner_table.py `--dyn research/data/corner/data/dyn_namefix/*.tsv`). 61 of 61 kernels
attempted pass; sobel has no result yet.

| ours / Dynamatic (corrected column), the SAME 38 kernels | both at our flow column | both at the measured band | both at SLOW_MAX |
|---|---|---|---|
| v14 (complete) | 0.992 (37 circuits: 1.019) | 1.160 (1.191) | 1.236 (1.267) |
| **v16 (nearly complete)** | **0.784 (0.804)** | **0.916 (0.941)** | **0.961 (0.985)** |

Dynamatic is timed at its static period here. In our routed GLS its collatz runs right down to 0.80 x that period
(research/data/dynsil/, research/data/dynsil/board/; board item 64 measures it on silicon).

**Corrected 2026-12-03 05:14 UTC: Dynamatic's column re-timed with cell names read right** (research/data/corner/data/
dyn_namefix/README.md: xray_delay.py had kept nextpnr's unscaled delays on Dynamatic's backslash-named compare and
multiplier cells, on 48 of 62 kernels). `v1X_corner_namefix.md` = corner_table.py with `--dyn
research/data/corner/data/dyn_namefix/*.tsv`; the tables above stand as published (they reproduce byte for byte).

| flow, same 34 kernels | both at our flow column | both at the measured band | both at SLOW_MAX |
|---|---|---|---|
| v10 | 1.150 | 1.349 | 1.436 |
| v14 | 1.025 | 1.201 | 1.276 |
| v15 (partial) | 0.909 | 1.065 | 1.130 |
| v16 (partial) | 0.812 | **0.951** | **0.993** |
| v14, complete, 38 kernels | 0.992 | 1.160 | 1.236 |
