# Board item 63's routes (flow v16, all four seeds) against their measured-band GLS, per call (2026-12-03 13:20, final 15:00 UTC)

Farm request mb_v16 (research/tools/corner/measband.sh, as mb_v14s234: each route rebuilt to its spec's sdf and trimmed
fasm with the a13 nextpnr that routed it, the two flow-v16 task patches applied (port B in the GLS), then margin_gate.sh
at `meas`: LUT / routing / chains 0.2305, CARRY4 0.365, F7 0.32, FF 0.40, RAMB18 0.30, no scatter, the board's
vectors and oracle) against claude/board f65ec1ec60, results/2026-12-02-item63-v16-all-seeds (219 / 219 PASS on
silicon, ring 0.9241-0.9247 through the session).
**mb_v16 judged 207 of the 219 routes, all PASS at the band (tasks 16-19 -- fill, fir, fold64, gather, 12 routes --
ran out of their 300 min). Board / GLS, summed per-call cycles over the same calls: median 0.990, quartiles 0.981 /
1.000, range 0.930-1.015; the board faster on 146 of 207.** (At 13:20, with 201 routes: the same median, 140 of 201.) Per seed: medians 0.989 / 0.992 / 0.985 / 0.989. A kernel's seeds agree to 0.013 at the median (53 kernels;
under 0.015 on 30). On the 141 (kernel, seed) pairs also in mb_v14s234, the medians are 0.990 (v16) and 0.983 (v14).
Extremes: unused_arg s3 0.930, lfsrfind s3 0.954, iterative_division s4 0.955; quadrec s2 / test_memory_1 s4 1.015.
Prediction (journal 2026-12-02 00:03, before the run): the board 1-4 % faster at the median -- held, at the edge
(1.0 %); a kernel's spread across seeds under 1.5 points for most kernels -- 30 of 53, narrowly.
Files: gls_rows.tsv (the farm's rows.tsv, concatenated; six routes built on a retry seed, 102 / 104, are named by
their spec seed, 2 / 4, as the board names them), board_sums.tsv (sum of BENCHRES cycles= per board.log),
cmp.txt = research/data/corner/measband_v14s234/cmp.py on this directory.
What it does not show: one session's operating point; the 12 routes of the four timed-out tasks.
