# sc_v28s1w: flow v28's 38 seed-1 routes (BOARD-QUEUE item 73's) at the slow point, judged on the whole netlist

research/cluster/requests/sc_v28s1w.sh, filed at 6e807b0958, nextpnr npnr_a18 8eb763d9512916cd. splitcorner.sh since
30210adbe8: a point at x >= 0.5 takes whole_rejudge.sh's verdict on the WHOLE netlist at a 24 ns bench clock, gsplit's
12 ns verdict kept beside it. Slow point only (x 1.0 / lines 0.854). rows.tsv: the farm's rows in task order.
Why: audit T261 Q5 -- at x 1.0 gsplit's clocked harness misses its own 12 ns setup; its three slow-point FAILs were the
harness's, so its slow PASSes in sc_v28s1 were unverified as whole-netlist results.

**Result: 38 / 38 PASS on the whole netlist, EQUIVALENT, runts 0 / 0 / 0 and x 0 on every route.**

| prediction (header, written before filing) | result |
|---|---|
| (1) 38 / 38 rebuilt at their spec's sdf and trimmed fasm | 38 / 38 (board_rebuild.sh checked every FASM: 0 mismatches) |
| (2) the slow point PASSES on the whole netlist on 38 / 38 | 38 / 38, share_test_1 s1 included |
| (3) runts 0 on all 38 | 0 / 0 / 0 and x 0 on all 38 |
| (4) gsplit's verdict beside it = sc_v28s1's slow verdict | identical verdict and cycle count on all 38 (37 PASS, share_test_1 FAIL hold_fallback) |
| (5) every task inside 720 min, perhaps not video_filter | all inside: the longest fir s1 3.1 h, video_filter 1.9 h |

So the one gsplit slow FAIL of sc_v28s1 is the harness's, and its 37 slow PASSes hold on the whole netlist. Cycles at
24 ns are about half gsplit's at 12 ns on every route (the same simulated time: the kernel's latency is the clock's
independent of the bench clock, as the audit measured on share_test_1 to the ps).

What it does not show: within-die scatter (the 10 % derate stands in for it); the fast point on the whole netlist
(gsplit meets its clock there); seeds 2-4; silicon (item 73).
