# selab1a_l (the selline A/B, part A): result (main, 2026-12-24 ~21:10Z)

Arm: research/data/v34sel (selline v4: one delay per select input, each sized for its own path; rule code fd59c327dfeb /
51ceeaf175d1, npnr_a21 e5015ac1c00ecc25, Python sizer). Control: the v34 refresh's rows of the same lines (v34.1b, rule code
9e84d69e6af3, a21). Part A = 7 kernels x2 seeds 1-4 (selab1a_rows.txt = the 28 lines of tasks_v34.txt the request ran).
Results: origin/claude/cluster c. 21:03Z (selab1a_l done; task 28 = video_filter x2 s4 TIMEOUT at the 720-min cap, no
result). Part B (several-form kernels) was never filed.

**Collect bug fixed first.** compare_sel.py required verdict_smax / verdict_meas == "PASS", but v34_build.sh writes
PASS_<n>/<n>: the first run read all 27 arm and 27 control routes as neither CLEAN nor EQUIVALENT (CLEAN 0 / 27 on both
sides, every arm route "not EQUIVALENT"). Fixed in both copies (research/data/v34sel/ and research/data/selline/ab/): a
verdict passes if it is PASS or PASS_<n>/<n> with n equal (stricter than collect_v34.py's prefix test; all 568 PASS verdicts
in these results are n/n). test_compare_sel.sh gains 2 cases (real-format LAND; a partial PASS_6/7 -> not EQUIVALENT): 10 / 10
ok; the old compare_sel.py FAILS the real-format case (NO-LAND "not EQUIVALENT on 12 routes").

**Decision (compare_sel.py, rule fixed before any result): INCOMPLETE** by the tool (video_filter x2 s4 has no arm result),
**NO-LAND whatever that row gives**: two clauses fail on rows that do not involve it -- if_loop_3 kwin ratio 0.637 > 0.5, and
the geomean without if_loop_3 1.117 > 1.03 (digitdiv). The missing row can only move the geomean, not the if_loop_3 clause.
CLEAN arm 21 / 27 (77.8 %), control 20 / 27 (74.1 %); every arm route EQUIVALENT; k_lut ratio median 1.020.

| kernel x2 | seeds | arm / control kwin_smax (4-seed means) | arm range ms | control range ms | k_lut |
|---|---|---|---|---|---|
| binary_search | 4 | 0.994 | 25.3-26.7 | 25.2-27.2 | 1.018 |
| digitdiv | 4 | **1.739** | 39.7-**155.0** | 38.8-41.3 | 1.215 |
| gather | 4 | 1.024 | 11.4-14.9 | 12.3-14.3 | 1.013 |
| if_loop_3 | 4 | **0.637** | 49.7-56.9 | 50.3-**115.6** | 1.105 |
| memsum | 4 | 1.019 | 3.59-3.94 | 3.55-4.02 | 1.022 |
| prime | 4 | 0.963 | 528-604 | 547-645 | 0.990 |
| video_filter | 3 of 4 | (incomplete) | | | |

**What the rows say** (per seed, result.txt dline_lut / auto/lines_0_slow.txt):
- if_loop_3: the CONTROL is bimodal: s1 / s2 114.5 / 115.6 ms (the 1293-element-class padding; v34c at v34.1c reproduces
  114.5 / 115.6 / 51.6 / 50.3 exactly), s3 / s4 51.6 / 50.3 ms. The arm runs all four at 49.7-56.9 ms: per-input select lines
  remove the slow mode (s1 / s2 2.0-2.2x faster; polf found s1's kwin set by UMUX3, rule A'm, the select line) but are not
  faster on the seeds without it (s3 0.96x, s4 1.05x). The predicted <= 0.5 assumed every seed gains.
- digitdiv: the arm's s3 is 155.0 ms against the control's 39.5 (3.9x): its divider's ack line BD_SZ_..._ULINK_N24__2_UACK =
  1422 elements (766 ns), "bound by F bridge_i.udut.udivui0.udly", kernel delay-line LUTs 3817 against 546. That is the
  pathology helper v341c diagnosed (rule F's polarity-blind t_back padding a FASTRISE ack line beside a divider; polf's
  polarity-aware t_back cut if_loop_3's N30_UACK 1293 -> 26 elements; not landed, formal Q-POLF open). The other three arm
  seeds are 39.7-42.5 ms (control 38.8-41.3).
- Without digitdiv the other 4 non-if_loop_3 kernel-forms' geomean is 1.000 (0.994, 1.024, 1.019, 0.963).
So the A/B's cost is one seed hitting rule F's t_back padding, not the select line; its gain is the select line removing
if_loop_3's slow mode. **Next (not done):** re-run the arm with polf's t_back (after Q-POLF) on digitdiv s3 and if_loop_3
s1-4 (+ the control with polf) -- the predicted outcome is LAND; the decision rule stays as written.
Not shown: video_filter s4, part B, FAST-corner kernel windows, silicon.
