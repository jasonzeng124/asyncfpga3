# Board item 62's 171 routes (flow v14 seeds 2-4) against their measured-band GLS, per call (2026-12-03 12:00 UTC)

Farm request mb_v14s234 (research/tools/corner/measband.sh: each route rebuilt to its spec's sdf and trimmed fasm, then
margin_gate.sh at `meas`: LUT / routing / chains 0.2305, CARRY4 0.365, F7 0.32, FF 0.40, RAMB18 0.30, no scatter,
the board's vectors and oracle) against claude/board results/2026-12-01-item62-v14-seeds-2-4 (171 / 171 PASS on silicon).
168 routes judged (one task of three sumi3_mem routes ran out of time); all 168 PASS at the band.
**Board / GLS, summed per-call cycles over the same calls: median 0.981, quartiles 0.972 / 0.995, range 0.946-1.011;
the board faster on 136 of 168.** Across a kernel's 3 seeds the ratio moves by 0.012 at the median (56 kernels; under
0.015 on 33). Prediction (journal 2026-12-02 00:03, before the run): board 1-4 % faster at the median -- holds;
spread under 1.5 points for most kernels -- 33 of 56, narrowly.
Files: gls_rows.tsv (the farm's rows), board_sums.tsv (sum of BENCHRES cycles= per board.log), cmp.py -> cmp.txt.
What it does not show: one session's operating point (item 62's ring ratio is in its README); flows other than v14.
