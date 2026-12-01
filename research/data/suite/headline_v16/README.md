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
