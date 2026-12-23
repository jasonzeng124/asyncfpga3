# racehole: npnr's three holes (race discovery, AUTO_RACE_Z unset, hold coverage), part 2 of v34.1 -> v34.1b (helper racehole, final 19:06Z 12-23)

The helper's harness forbade a REPORT.md; this README is the main session's copy of its final message. MANIFEST.txt
lists every file with its md5. old_990f/ (superseded, misses the second trim bypass) is not copied.

## Deliverable
- v34p1/racehole_v34p1.patch (md5 6634ab17), or the three item patches (disjoint files): race_find.py,
  auto/auto_size.sh, inplace/size_step.sh, static/rejudge_rule.sh, static/hold_fast.py. Not tighten.py / corner_audit.py.
- Base c100d8aad5 (rule code 38b998c0e8d1) -> 095a98f12935 with the patch. Main: applies at 91232b3831.
- tests/*.sh: all three FAIL at c100d8aad5, PASS patched; each NEG caught on both trees (runs/tests_c100d8aad5/).
- PREDICTION.txt written 15:26:34Z, before the census and the tests.

## 1. Races dropped at discovery: real in the code, 0 dropped in the census
- A latch-fed steer whose request pin is not found got no race and no row. Rule E still catches it (tighten.py:1765
  select_consumers finds every bd_steer by structure; skew.py checks it at 0.90 / 1.10; an orphan becomes a G gate,
  corner_audit.py:750-755): the hole loses only the z >= 4.5 statistical check. Fix: an unfound pin becomes a "skipped"
  line, which race_pad turns into an R! row.
- Census (npnr_a18 8eb763d9512916cd): 131 routes = 126 of 244 table specs, 55 of 65 (kernel, form) groups; 2394
  latch-fed steer pins, 2394 races found, 0 dropped, 0 verdict changes. The census tool is race_find's own discovery
  loop verbatim; same race count as the farm's race_find on 124 / 124 routes with a farm race.txt; 9 rebuilt here, SDF
  md5 = spec. Not sampled: digitsum, gather, horner x4, if_convert, if_loop_1, image_resize, iterative_sqrt x4,
  share_test_1, test_memory_10, video_filter.

## 2. AUTO_RACE_Z unset: silently skipped (size_step.sh, 5 sites in auto_size.sh, rejudge_rule.sh); fixed
- Also fixed: a race_pad.py crash inside auto_size.sh passed silently; both trim bypasses (AUTO_OVERBUILD,
  AUTO_SEARCH_OVERBUILD) could clear R! rows.
- binary_search s1 (cache hit, sdf 46615871, fasm 6f7a4c07, npnr_a18): at 990f17e0a7 HEAD unset -> CLEAN with
  race=not-set; patched -> NOT-CLEAN with one R! row; patched with it set -> CLEAN as before.
- Census: 292 / 292 table rows and all 1563 INPLACE specs set AUTO_RACE_Z=4.5; all 244 judged farm results ran
  race_pad: 0 verdict changes. ke_rule.sh / ke_iter.sh (edge rungs) and November requests run without it by design.
  AUTO_RACE_KAPPA unset also skips silently; documented opt-in, not patched.

## 3. Hold coverage (hold_fast.py judges Dynamatic only; our routes have no flop hold check)
- LUT-RAM / SRL write pins: no check in the code; 0 such pins on our 120 cached routes and on Dynamatic's (-nosrl -nolutram).
- SR 100 ps is upstream nextpnr-xilinx's default; prjxray-db gives RECOVERY 0.279..0.404 ns, REMOVAL -0.305..-0.232 ns:
  the hold check is pessimistic by >= 332 ps (no silent pass; SR never fails hold on 269 farm routes); dyn_sta's setup
  side is optimistic by up to ~304 ps (2 routes with SR setup 404 ps: no period move).
- No capture clock: 0 on 269 farm routes. 66 Dynamatic routes rebuilt (33 kernels, npnr_a21 e5015ac1c00ecc25; fasm =
  farm on 66 / 66; 58 of the 69 farm-PASS routes): all 15,431 unreached endpoints are fed by the PS7 (3,078) or
  constants (12,353); patched verdict and slack = farm on 66 / 66, 0 UNCHECKED. Fix: these gaps give UNCHECKED, not
  PASS; PS7-fed endpoints do not gate by default (PS7_GATES define for an A/B arm would make every route UNCHECKED).

## Open, for a decision (not fixed)
- 43 % of steer pins (3072 of 7072 on 244 routes) take their condition from a fused compare, not a latch. race_find
  never models them; only rule E covers them. Guarded rule E margins: min 0 ps, 1st percentile 14 ps (latch-fed: min
  200 ps). Their z-score is not modelled.
- At 8b684347642 + ftap_late, shipped binary_search s1 is NOT-CLEAN (14 rows: A 11, B 2, I 1; worst -246 ps): one
  route, from the v34 rule, not from these patches.
- Four rebuilds filled $SHARED/rcache (vector_rescale, nested_loop, if_loop_2, fir), as board_rebuild.sh always does.
