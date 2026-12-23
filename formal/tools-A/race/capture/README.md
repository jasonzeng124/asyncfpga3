# capture: rule I (link captures) in Lean on every pair of a route (shard A; A65's sweep, A80, A95)

Copied 2026-11-30 from the working copies the sweeps ran (they reference /tmp/a-work paths; adjust before reuse):
- `pairs.py MDIR`: every (stage controller, upstream controller) pair of a decoded route, one per line (tab).
- `run1.sh ROUTE MDIR IDX C U`: `lean_closerace.py` (identical to tools-A/race/lean_closerace.py) on one pair,
  `--top 1` (the tightest latch bit), one Lean file `ROUTE/cIDX.lean`; a line in results.txt.
- `merge.py ROUTE OUT NS DESC BASE`: one Lean file per route from its pairs' files (shared gates once).
- `item53c.sh`: A95's run (17 routes, 987 pairs; quadrec's 121 were later merged in four parts, the whole file
  was OOM-killed at 31.5 GB; divmodu's file needs `set_option maxRecDepth 20000`).
