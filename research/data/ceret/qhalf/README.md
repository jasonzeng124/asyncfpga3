# ceret q half: the C-element return gate reads both halves of a bd_c2n_split pair (1c5cefb765; audit T261 Q4)

ce_return.q_half(): the split pair's q half (X$LUT6, O6 = q, read by every latch enable) is timed as its own entry --
the same pins and arrivals as the hold half X$LUT5, its own pin -> O6 arcs (loop_q = loop - IOPATH(h -> O5) + IOPATH(h ->
O6), return_q = arrival(p) + IOPATH(p -> O6)). Audit T261 found the hold-half reading alone left 2 shipped v27 / v28
routes 1 / 3 ps below the gate on their q half. test_ce_return_lag.py: 3 q-half tests (error on the old ce_return).

**Rerun of the 2 affected tasks (local, ceretq_body.sh = fold_v28a.sh's body + a q_half code check, worktree wt_q4 at
1c5cefb765, nextpnr npnr_a18 8eb763d9512916cd; t*_task.txt), against suite_v27's rows (t*_suite_v27_result.txt):**

| task | the gate (t*_gate.txt) | result | lat_call_sum_ns v27 -> q half | sdf |
|---|---|---|---|---|
| 83 iterative_sqrt s3 | it 0 seed 3 NEG -1 (the v27 route) -> seed 1003 ok +27 | PASS 4/4 rule-clean EQUIVALENT | 4392 -> 4368 (-0.5 %) | 66b49026 -> 427ea2f6 |
| 90 loop_path s2 | it 1 seed 2 NEG -3 (the v27 route) -> seed 1002 ok +156 | PASS 4/4 rule-clean EQUIVALENT | 5184 -> 5070 (-2.2 %) | eea8088e -> 804a3b05 |

PREDICTION.txt (written before the runs): (1) both re-placed, shipped route ok -- held; (2) both PASS 4/4 rule-clean
EQUIVALENT -- held; (3) lat_call_sum_ns within +-10 % -- held (-0.5 %, -2.2 %: a re-place is another route).

The v28 specs research/data/suite/board/v28/iterative_sqrt_s3.spec and loop_path_s2.spec now name these routes (seeds 1003,
1002). No seed-1 route changes (item 73's routes all >= +169 guarded on both halves where checked; the audit's farm scan
puts no seed-1 build within 12 ps). What it does not show: the other 150 tasks rerun under the q half (only builds within
~6 ps of the gate can flip: 3 in suite_v27 + fold_v28a, 2 of them shipped -- these); silicon.
