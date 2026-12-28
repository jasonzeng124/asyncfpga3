# Flow v26's suite: 38 headline kernels x seeds 1-4 (suite_v26 tasks 1-72, suite_v26b 73-152, suite_v26br task 124)

Flow v26 = v25 + bdc's literal links + the C-element return gate (auto_size.sh build()) + the runt monitor's .ucap.
exclusion; research/tools/suite/suite_x4.sh K S 4 4; nextpnr npnr_a18 8eb763d9512916cd. Final 2026-12-11 (suite_v26b done
05:48 UTC). Table: v26_cmp.txt (research/tools/suite/v26_cmp.py; reads the farm's out dirs or, once the farm has removed
them, origin/claude/cluster results/NAME). v25_suite_rows.tsv: v25's own suite lines, each matched to its spec by sdf.

| prediction (suite_v26.sh header, written before filing) | result |
|---|---|
| (1) >= 148 / 152 PASS 4/4 rule-clean EQUIVALENT | **152 / 152** (task 124 after a node failure, suite_v26br) |
| (2) x4 on countloop / xorshift / twoloops / quadrec in >= 14 / 16; <= 2 x4 elsewhere | 16 / 16; 0 elsewhere |
| (3) gate refusals 5-35 % of fresh builds; final route NEG on <= 3 tasks | 60 / 312 (19 %); **5 tasks: missed** (fold64 s1-s4, lfsrfind s4) |
| (4) call sum per kernel vs v25's lat_ship: geomean 0.97-1.02 | **1.031: missed** (unchanged 1.028, changed 1.038) |
| (4') like for like, vs v25's own suite lines (added after (4) was written) | 1.003 over 38; unchanged 0.999 (0.987-1.007), changed 1.013 (0.941-1.060) |

(4) and (4') differ because lat_ship is ouredge's GLS of each rebuilt v25 spec at the measured band, a different
measurement from the suite line's lat_call_sum_ns (journal 2026-12-10 13:5x); (4') is the comparison that holds the
measurement fixed. 58 of the 152 routes are v25's byte for byte (same sdf).

What it does not show: anything on silicon (BOARD-QUEUE item 72: v26's 22 changed seed-1 routes); our GLS edge (ouredge38_v26*).
The 5 NEG routes are correct on the suite bench; fold64 s2 loses a token under forced back-pressure (research/tools/bp/README.md;
research/data/ceret/split/README.md for a cell-level fix that was tried and parked).
