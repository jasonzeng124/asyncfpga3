# v18: P and call latency per seed, and what best-of-N placement could buy (2026-12-05)

- **Source:** every v18 result.txt on claude/cluster (parts 1a-4b plus their _r1 resumes; a resume replaces its part's
  line). The 244 paths are in `result_paths.txt`.
- **Script:** `seedscat.py`. Run it from the repo with a directory holding the path list as `v18res.txt`. It keeps PASS
  lines only, and kernels with at least 3 PASS seeds. The table is in `scatter.txt`.
- **The question:** how much would nextpnr gain by placing N times in one run and keeping the best? The bound below is
  an oracle: it picks the seed whose final P (or call latency) is best, after the whole flow. A real chooser picks on
  nextpnr's own estimate before sizing, so it gets less.

| Metric | Kernels | Best of 4 vs mean: median | Mean | Max | geomean(min / mean) |
|---|---|---|---|---|---|
| P | 44 | 3.0 % | 4.0 % | 14.2 % (quadrec) | 0.960 |
| lat_call_sum_ns | 61 | 2.7 % | 3.3 % | 11.9 % (quadrec) | 0.966 |

- **Verdict:** small. At most about 4 % on the suite, for N placements' worth of nextpnr time (nextpnr alone is about 3 %
  of a v18 task, but each placement's sizing rounds are the rule's time). One line under Later.
- **Not a flow problem:** digitdiv and digitsum give the same P, P_slowmax and P_meas on every seed. They are the same
  circuit: digitsum's `%` is rewritten by the frontend (BDC_FE_UREM=1) as v - (v / b) * b, which is digitdiv's
  source.
- divmods / divmodu: P = 1,284,000 on every seed (P_slowmax 1,614,000). A seed changes nothing in it.
