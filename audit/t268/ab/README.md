# T268 audit: ffm_ab2 (memory fast fall) and if_ab (frontend if-conversion)

Status: verdicts final as of 13:09 UTC (started 10:05). Farm still running at hand-off: ffm_ab2 edn_fir s2 (62); if_ab 4, 7, 8, 29. Later results will need the same scripts rerun (ffm_recompute.py, if_check.py).

## Bottom line (updated 13:09 UTC)
- ffm_ab2: like-with-like holds (17/17 ctl rebuild the record's sdf and lat; FASM UNVERIFIED, not recorded). The
  pin predates every farm result. "Nothing lost" is true (84/85 back). if_loop_3 0.547 is the predicted mechanism:
  the umux3 chain on the critical cycle is 2.000x the line on v30 and 1.00x on the arm, on all 4 seeds.
  **The decision rule as written is NOT met:** (a) research's judge drops the 7 arm rows whose spec names no farm
  task. With v30's committed build records, share_test_2's 4-seed geomean is 1.031 > 1.03 (s2 = 1.104, never
  reported). (b) edn_fir s1 / s3 / s4 = 1.079 / 1.053 / 1.062 (3-seed
  geomean 1.064; research's judge also says ABOVE 1.03). Only s2 is pending, and it would need <= 0.933 to bring the
  4-seed geomean to 1.03. image_resize s4 is also dropped, which the journal does
  not say.
- if_ab: no wrong fixture in any landed task (records + memo tags + select counts). The arm fixtures are
  byte-identical to my own regeneration with HEAD's frontend + ifconv.patch, and the frontend runs here. The
  prediction is first in git at 08:31, after the pilot finished but before any farm result. The 04:59 snapshot
  (mtime-corroborated) has the same table and rule; only the control design changed, and that change is
  outcome-neutral (all 8 countnegative / xbingcd ctl reproduce v30's records). Landed: test_loop_free 0.833 (4/4),
  cmpchain 0.680 (4/4), brhash 0.443 (3/4; predicted 0.88, a big favourable miss), countnegative 0.794 (3/4),
  xbingcd 0.456 (2/4; its new arm-only p8 form BUILD-FAILED on both seeds, x2 shipped). Nothing lost so far; 4 of
  40 pending (countnegative arm s4, xbingcd arms s3/s4, brhash ctl s1). On the landed tasks both parts of the if_ab rule
  hold, but only 2 of 5 kernels have all 4 seeds.

## Plan

Treat every research claim as false until reproduced. For ffm_ab2 (Part A): read
research/data/ffmem (README, ab_judge.py, tasks.txt, ffm.patch) and the request
script, then use my own script (not ab_judge.py) on the raw per-task farm files in
results/ffm_ab2 and the v30 records named in each spec header. Checks: like-with-like
(kernel/seed/form/corner/bench, md5s, the latency figure), ctl byte-for-byte rebuild,
when the pinning was committed vs when results landed (git log -p and cluster-branch
landing times), what happens to kernels with no control, "nothing lost" (every task
PASS/EQUIV/rule-clean), ratios and per-kernel geomeans, and the decision rule applied as
written before results. For if_loop_3 I recount the critical-cycle elements myself from
cyc_0.txt and compare with the PREDICTION as committed. For if_ab (Part B): read the
request/task body to see how an arm picks its fixture and whether a wrong fixture fails
the task; check every landed record; regenerate the arm fixtures if the Dynamatic frontend
runs here (otherwise review the MLIR diffs by hand and mark byte equality UNVERIFIED);
reconstruct the commit timeline of the prediction vs pilot output and farm results;
recompute the landed if_ab results and list what is pending. Working log: NOTES.md;
scripts and small result files next to this README.

## Verdicts

### Part A: ffm_ab2 (memory fast fall). Data: farm at 8b5a9d81c4, 84 of 85 tasks back at 13:05 (edn_fir s2, task 62, still RUNNING)

Own script: `ffm_recompute.py` (raw files only) -> `ffm_recompute_out_1010.tsv`. Research's judge was run only for
comparison (`ab_judge_research_out_1010.txt`): it gives the same number on every row that has a pinned control.

**A1 like with like: TRUE for the 58 arm tasks that have a pinned control; the pin predates every farm result.**
- Each spec header's named farm task is the same kernel and seed (task.txt) with the same form (all x2, edn_fir u4),
  nvec, and fixture md5 (validation: task.txt of both sides; headline: the same cloud/fixtures file). The record's sdf
  equals the spec's `SDF=`. The export lines match, including SUITE_CORNERS="slowmax meas". The only differences are the
  memo cache path and the two knobs v30 made default (REMOVED_KNOBS). The judged figure is `lat_call_sum_ns` from the
  build result line on both sides. The headline fixtures (cloud/fixtures/frontend/K, 10 kernels) and bench vectors
  have the same md5 at tripcut_a's 66ac848bb, tripsplit3_a's 88301d149, the local reruns' 06a3b8a508 / 02f3a8efcb,
  and the farm's 8b5a9d81c4. The set of forms is the same too: x2 only, plus while_loop_3 p8. The arm's u4 / p8
  forms either lost (test_memory_12 x4 "slower") or shipped as in v30 (while_loop_3 p8, with x2 PASS / clean too).
- All 17 ctl tasks rebuild their record exactly: same sdf and same lat_call_sum_ns. For 15 that is the farm record;
  share_test_2 and while_loop_3 are checked against the spec `SDF=`. FASM is UNVERIFIED: the body never records a fasm
  md5, so the spec's `FASM=` has nothing to compare with.
- Every arm's built_from.txt shows the lane at the local "ffm.patch (local only)" commit, emit.py's fast-fall line, "link
  fast fall 1", and RFAST > 0 on every route of the shipped form. Every ctl shows 0 / 0 / 0.
- Timing (UTC, `ffm_landing_times.txt`, NOTES.md): PREDICTION and rule committed 02:29:44 (02d825b848), unchanged to
  HEAD. Pin committed 03:41:08 (c3196c55af), which is an ancestor of the farm's commit 8b5a9d81c4 (submitted 05:07:54).
  The first farm result landed 05:29:47. So the pin came after one LOCAL arm route (task 53, disclosed) but before any
  farm result. ab_judge.py came at 05:42 after 16 results; it implements the pin as written.
- The pin decided the outcome. At 02:29 the denominator was ambiguous: "lat_call_sum_ns" in the PREDICTION, but
  "v30's own records (ours_v30.tsv / ours_val.tsv)" and the request's READ line "against ... lat_ship". With the edge
  rows' lat_ship as denominator, 7 kernels are above 1.03: nested_loop 1.051, share_test_2 1.064, if_convert 1.048,
  memsum 1.046, countnegative 1.046, iir 1.039, test_memory_12 1.037. The pinned reading is still the like-with-like one:
  on the 17 ctl tasks the same route's build figure is 1.000-1.054 x its edge lat_ship, so lat_ship is biased by
  about 3 % against any rebuilt arm.
- Minor: the pin's worked example, local task 53 (test_memory_12 s1 arm: sdf 06a46c3a, 378, ratio 1.00), is not
  what the farm built. Farm task 53 shipped sdf 001d3e38 at 396 (1.048), with the same flow code (no diff in bdc /
  cells/verify / suite / auto / fifteen / ffm_ab.sh / fixtures between fbe22af028 and 8b5a9d81c4). So local and farm
  runs of an arm task can route differently. By contrast, the ctl local task 69 and every farm ctl reproduce.

**A2 kernels with no control figure: the judge drops them from both tests, and this hides a rule failure.**
- ab_judge.py leaves an arm row without a pinned control out of the ratio and also out of test 1 (its "lost" check
  needs a control). The rows are still printed. Rows with no pinned control: share_test_2 s1 and s2, while_loop_3
  s1-4, **and image_resize s4** (header "local rerun of tripsplit3_a/72"). Research's journal (08:17) names only the
  first two. Test 2 then uses "the seeds back" (share_test_2 on 2 seeds, image_resize on 3), but the README's rule says
  "4-seed geomean".
- v30's build results for all of these are committed, and each has sdf equal to its spec's SDF:
  tripfuse/local_split3/t113 (share_test_2 s1, 3906; the farm ctl rebuilds 3906 too), tripfuse/local_split/t114
  (share_test_2 s2, 4158), tripfuse/local_split3/t72 (image_resize s4, 19284), pred8v29/results_local.txt
  (while_loop_3 792 / 780 / 774 / 774).
- Using them: **share_test_2 = 0.995, 1.104, 0.982, 1.046, so the 4-seed geomean is 1.031, ABOVE 1.03**. Seed 2's arm
  is 4590 vs 4158 (P 28356 vs 25136). That is the worst ratio in the A/B, and no research text mentions it.
  image_resize over 4 seeds is 1.000; while_loop_3 is 0.992.
- Caveat on s2's control: the spec says BDC_TRIP_SPLIT=3 and "local rerun of tripsplit3_a/114" (that farm task has
  only log.txt). The committed record it matches by sdf (a81ebe28) says "tripcut_a task 114 + BDC_TRIP_SPLIT=1" at
  02f3a8efcb. It is the build figure of the route v30 ships for s2 (its edge row lat_ship is 4032, a build/edge ratio
  of 1.031, in line with the ctl rows), but no farm ctl rebuilds s2 at v30 code. Measured against the edge row instead,
  s2 is 4590 / 4032 = 1.138, still the worst seed.
- All 7 dropped rows are PASS / EQUIVALENT / clean, so nothing was lost there.

**A3 "nothing lost": TRUE so far (67 arm + 17 ctl at 13:05; edn_fir s2 pending). Test 2 now FAILS on edn_fir s1 (1.079,
1 seed) in research's own judge too, and on share_test_2 over 4 seeds (A2).**
- UPDATE 12:25 (cluster 269f3511fb, `ffm_recompute_out_1225.tsv`, `ab_judge_research_out_1225.txt`): **edn_fir s1
  (task 61): PASS / EQUIVALENT / clean. It ships x2 at 435978 against v30's shipped u4 403968 (val_build_s1/72): ratio
  1.079.** The arm's own u4 came in at 549744 (1.361 of v30's u4 65a3f6df) and lost to its x2. Form-matched: x2
  435978 / 444576 (val_build_s1/10) = 0.981, u4 1.361. Predicted 0.99 (0.95-1.02), so s1 is outside the range.
  Research's ab_judge.py marks it "ABOVE 1.03" (1 seed). For edn_fir's 4-seed geomean to stay at or below 1.03,
  s2-s4 must average at most 1.014. v30's own edn_fir u4 routes scatter widely (381216-529488), so this is open.
  Tasks 62-64 have been RUNNING 6 h 53 min (limit 12 h).
- UPDATE 12:58 (cluster e9b4f7f399; files superseded by the 13:05 ones below, same s4 row; research's judge, compare
  only, gave the same figure): **edn_fir s4 (task 64): PASS / EQUIVALENT / clean, ships x2 at
  451104 against v30's shipped u4 424848 (val_build_s4m/93, sdf 560054d1 = spec SDF): ratio 1.062.** The arm's u4
  again lost (536064, x4=slower). Form-matched x2: 451104 / 442992 = 1.018. edn_fir is now 2 of 4 seeds, geomean
  **1.070** (1.062-1.079), ABOVE 1.03 in research's judge too. For the 4-seed geomean to reach 1.03, s2 and s3 must
  both come in near 0.991 or better. On both seeds that landed, the ffm arm's u4 lost to its x2 and the x2 was slower
  than v30's u4. Tasks 62 and 63 are still RUNNING.
- UPDATE 13:05 (cluster 09e7f38223, `ffm_recompute_out_1305.tsv`; research's judge, compare only:
  `ab_judge_research_out_1305.txt`, same figures): **edn_fir s3 (task 63): PASS / EQUIVALENT / clean, ships u4 (x4)
  at 401232 against v30's shipped u4 381216 (val_build_s3/86, sdf cabf2ef7 = spec SDF): ratio 1.053** (its x2:
  421812). edn_fir is now 3 of 4 seeds, geomean **1.064** (1.053-1.079). Only s2 (task 62) is missing. Its control is
  v30's x2 426288 (val_build_s2/27, sdf 24e2a2ea = spec SDF). For the 4-seed geomean to be at most 1.03, the s2 arm
  must be at most 397818 ns (ratio 0.933). That is faster than all 6 edn_fir arm routes so far (401232-549744).
  So test 2 is very likely to fail on edn_fir whatever s2 does, but it is not yet settled.
- All 84 landed tasks are COMPLETED with exit 0, PASS 4/4, EQUIVALENT, rule clean and ffmux-clean. No FAIL, HANG,
  NO-RESULT or timeout. Missing at 13:05 (cluster 09e7f38223): task 62 (edn_fir s2). The status file still shows 63 RUNNING,
  but its result dir is complete (status lags).
- My ratios equal research's to 3 decimals. Per-kernel geomeans (pinned seeds): fill 0.994, memsum 1.006, gather 0.972,
  iir 1.006, share_test_2 1.013 (2 seeds), video_filter 0.998, image_resize 0.988 (3), nested_loop 1.019, if_loop_1
  0.982, if_convert 1.010, if_loop_3 0.547, test_memory_10 1.000, test_memory_12 1.024, test_memory_18 0.994,
  countnegative 1.013. Research's "0.972-1.024 except if_loop_3" is correct for those seeds.
- The rule applied as written ("4-seed geomean"): test 1 passes so far. Test 2 is **not met** if share_test_2 is judged
  on its 4 seeds with v30's committed build records (1.031). It passes only because research's judge drops s1 and s2.
  edn_fir s1 / s3 / s4 are 1.079 / 1.053 / 1.062 (geomean 1.064, see UPDATEs above); s2 is pending and would need <= 0.933. Research has not yet decided adoption (journal:
  "ffm's decision waits for them"). The v31 re-timing campaign is prepared "to file at ffm's adoption" (b2e6fd8e26).

**A4 if_loop_3 0.55: TRUE. The predicted mechanism is visible in the farm's own cycle reports on all 4 seeds.**
- PREDICTION as committed 02:29 (unchanged since): 0.55 (0.45-0.70), "mux3's 120 ns line crossed once instead of twice".
  Measured: 0.553 / 0.557 / 0.492 / 0.591, geomean 0.547. All 4 seeds are inside the range.
- Recount (`if_loop_3_cycles.txt`, from each shipped route's cyc file + sizes file): on v30 the umux3 chain on the
  critical cycle is exactly 2.000 x UMUX3 (882/441, 880/440, 944/472, 846/423 elements). On the arm it is 1.00 x UMUX3
  (453/452, 422/421, 426/425, 412/412). The line itself barely changed (441 -> 452 on s1). The P drop on s1
  (244378 -> 131234 ps) is all in umux3's chain (234020 -> 119669 ps), at ~265 ps per element on both sides. This
  matches research's 08:18 figures (882 vs 453; size totals 1112 vs 1131).
- I emitted if_loop_3's fixture (798c9b3a) with the farm commit's bdc, with and without ffm.patch (`em_il3.sh` ->
  `if_loop_3_emission.txt`). With the patch, umux3 is `bd_mux #(.FASTFALL(1))`, there are 26 RFAST/FASTFALL(1) lines
  (the arm's built_from.txt also says 26) and "link fast fall 1". Without it, umux3 has no FASTFALL and the count is 0.
  So the change does reach mux3's line.
- Limit: the cyc files are the flow's own cycle report. No routed netlist or SDF is saved, so I could not re-derive
  the cycle independently of the flow's timing graph.
- Hit/miss reporting: test_memory_* was predicted 0.92 (0.80-1.01) and measured 1.000 / 1.024 / 0.994. Research
  calls it "a miss", which is honest (test_memory_12 is even above the range). The 37's "hit" (0.99, 0.97-1.02) holds
  for the seeds the judge kept. It fails for share_test_2 on 4 seeds (1.031). The 08:17 entry first misnamed the
  change ("BDC_MEM_FASTFALL on the port's return") and called the gain unexplained. 08:18 corrected that to the
  predicted mechanism, and the cycle reports support the correction.

### Part B: if_ab (frontend if-conversion). Data: farm at 4205b40357, 14 of 40 tasks back at 10:12 UTC, 36 of 40 at 13:07

**B1 wrong-fixture risk: no wrong fixture was used in any landed task. The body would not *fail* on a swapped fixture,
but it records enough to catch one afterwards.**
- How an arm picks its fixture: by path, not by env var or name lookup. ffm_ab-style private worktree `$RUNS/wt_if`
  at HEAD, ifconv.patch applied. The control's form dirs `cloud/fixtures/frontend{,_u4,_p8}/K` are deleted and
  replaced with `research/data/ifconv/fixtures_{x2,u4,p8}/K` (only the forms that exist), everything is committed
  locally, and `build/frontend` is rebuilt from it. suite_x4.sh and the lanes (lane2.sh copies `$R/build/frontend`)
  read only that worktree.
- Checks that FAIL the task: build/frontend/K must `cmp` equal to the committed arm x2 file; gen_fx.txt must have a
  "K x2 md5=... SAME-as-fixtures_x2" line (the md5 there is **not** compared with the file); the patch must apply and
  be committed; cache_if.tsv must start with cache_val.tsv. A ctl task fails if the checkout already has fe_ifconv.
- What does not fail: the u4 / p8 copies, the lanes' fixture, and the memo. suite_one.sh looks the memo up by the
  md5 of the compile input; a miss stops the flow, but the control md5s are also in cache_if.tsv, so a control
  fixture inside an arm would just print `rw=none(memo@5b4c68912)` and carry on. Nothing pins the committed arm
  fixtures by md5. That makes B2's byte check the real guard.
- The 14 landed records (`if_check.py` -> `if_check_out_1030.txt`, 15-17 checks per task, all ok): task.txt fixture
  md5 and "arm forms" equal my regenerated md5s. The lane head is the local ifconv commit with fe_ifconv.py present
  (arm) or 4205b4035 with it absent (ctl). The lane's build/frontend md5 is right. Compile select counts equal the
  fixture's (cmpchain 6 vs 2, test_loop_free 2 vs 1). Every netlist has the same selects. Every form's memo tag is
  that fixture's memo row (`memo@ifconv` for arms, `memo@5b4c68912` for ctl). All are PASS 4/4, EQUIVALENT, clean,
  ffmux-clean, COMPLETED 0. Every task.txt says "bdc fast fall v30": ffm is not in this checkout, so arm and ctl
  build the same bdc.

**B2 arm fixtures = HEAD's frontend + ifconv.patch: TRUE, byte for byte (VERIFIED; the frontend runs here).**
- Dynamatic is usable on this node (`/tmp/bot/repo/dynamatic`). My own `regen_fx.sh` copies bdc/ and kernels/ from a
  clean worktree at 4205b40357 (bdc/ and kernels/ do not differ from HEAD 40cb99c87a), applies ifconv.patch with
  patch(1), and runs bdc/frontend.sh per form. All 30 outputs (5 kernels x x2 / u4 / p8 x arm / base) match
  (`if_fixtures_regen.txt`):
  - every arm output equals the committed arm fixture (fixtures_x2/K, fixtures_u4/brhash, fixtures_p8/xbingcd), or
    the arm x2 where no form is kept;
  - every base output equals the control's committed fixture;
  - arm differs from base in every form.
  The 7 "ifconv" memo rows carry exactly the 7 regenerated arm md5s.
- The design's emission claim (emission.txt: HEAD with M3 = v30 on all 13 fixtures, and ffm changes only
  countnegative) holds by my own emission (`em_if.sh` -> `if_emission_check.txt`). All 13 kernel.v md5s match
  emission.txt.
- Limit: same Dynamatic build as research's. That the base side reproduces the controls is the only evidence the
  toolchain is unchanged.

**B3 prediction timing: committed before any FARM result. Not provably before the pilot in git. The restatement
changed the control design but no predicted number and not the rule.**
- git (UTC): ifconv dir 20db35bcaa 04:28 (helper prep, no A/B). Then **de03e52cde 08:31:34 adds the A/B, PREDICTION,
  decision rule, request and the finished pilot (0.760) in one commit**. The pilot ran 04:59:40 -> 08:29:02. Farm
  submitted 09:07:25; the first if_ab result landed 10:00:52 (cluster 3d1c97838c). So the prediction predates every
  farm result.
- The "04:59 before the pilot" claim rests on pilot/README.md.prediction_0459Z, which is first in git at 08:31. It is
  byte-identical to `$SHARED/helpers/ifab/keep/README.md.prediction_0459Z`, and that file's mtime is 04:59:17Z, 23 s
  before the pilot start. This is corroborating but not proof (mtimes can be set).
- Diff 04:59 snapshot -> committed README: PREDICTION table (countnegative 0.65 / xbingcd 0.75 / brhash 0.88 /
  cmpchain 0.75 / test_loop_free 0.92, with ranges) and decision rule are **identical**. What changed: the control
  (34 tasks, v30 records for countnegative / xbingcd -> 40 tasks, a same-checkout ctl for every arm), plus the
  disclosed restatement paragraph (written after the pilot's intermediate P 31657 vs 40512) and the pilot paragraph.
  The control switch is outcome-neutral only if the countnegative / xbingcd ctl tasks reproduce v30's val_build
  records. **xbingcd: yes.** ctl 25-28 rebuild v30's sdf (a1167e7f / 3bb42ba3 / 3c8ba845 / 67d91418) and lat (12756 /
  13032 / 12462 / 12828) exactly. **countnegative: yes**, ctl 21-24 rebuild val_build's sdf (c8d6cb40 / 049d199c /
  68b8d947 / cafe499d) and lat (170244 / 167748 / 161328 / 166038) exactly. **So switching the control after the
  pilot's intermediate output changed nothing:** at this checkout the same-checkout ctl IS v30's record for all 8.

**B4 landed results (recomputed from raw files):**
- test_loop_free: 4/4 pairs, 600 / 720 ns on every seed, ratio 0.833 (predicted 0.92, range 0.75-1.05).
- cmpchain: 4/4 pairs (ctl 35 / 36 landed by 10:26), 1020 / 1500 on every seed, ratio 0.680 (predicted 0.75, range
  0.55-0.95). `if_check_out_live.txt` (origin/claude/cluster 368dda2bb1, materialized read-only by mat.sh): all 16
  landed tasks pass every check.
- Both kernels are loop-free: their figure is a few calls quantized to the 12 ns bench clock (5 vs 6 and 5 vs ~7.4
  clocks per call). In the arms the CERET gate analyses nothing ("ERROR n_ce=3/6: no internal C-element return
  found", ceret_int_ps=-/-). The cmpchain arm reports P=1284000 with an eventgraph CHECK FAIL in the search phase,
  which chose nothing. None of this is the judged figure, but P / ceret for these arms are meaningless.
- xbingcd ctl 25-28 landed by 10:43, brhash ctl 31 (s3) by 11:32. All are PASS / EQUIVALENT / clean and every check
  is ok. brhash ctl s3 ships its u4 form (6720 vs x2 8076, memo@unroll4).
- Note on built_from.txt: its "lane build/frontend md5" is the LAST form the lane built (brhash ctl: the u4 fixture
  13b6a97b). The per-form evidence is the compile / netlist select counts plus each form's memo tag. if_check.py
  checks all three.
- countnegative ctl 21-24 and brhash ctl 30-32 landed by 11:43 (the status file still says RUNNING for some of
  them, because it lags the result dirs). All are PASS / EQUIVALENT / clean, and every fixture check is ok. brhash
  ctl ships u4 on s2-s4 (6450 / 6720 / 6816).
- brhash arms 9, 11, 12 landed by 11:53. Each ships u4 (2850 / 2916 / 2928; their x2 is 3780 / 3936 / 3864),
  PASS / EQUIVALENT / clean, memo@ifconv, with 3 (x2) / 5 (u4) selects in compile and netlist. Pairs back: s3
  2916 / 6720 = **0.434**, s4 2928 / 6816 = **0.430**. The prediction was 0.88 (0.72-1.05), so this is far below the
  range, a miss in the favourable direction: the named unequal-arms risk did not show. The arm's x2 alone already
  beats the ctl's best form (u4 6450-6816). Arm and ctl share the bench (nvec 10, the same exp.txt md5).
- brhash arm s2 (10) landed by 12:04: 3012 / 6450 = 0.467. brhash is now 3 of 4 pairs, geomean **0.443** (0.430-0.467);
  ctl s1 (29) is pending.
- countnegative arm s1 (1) landed by 12:14. The farm route equals the local pilot byte for byte (sdf ed18d4ce,
  129360, x2, PASS / EQUIVALENT / clean, 4 selects): 129360 / 170244 = **0.760** (predicted 0.65, range 0.45-0.85).
- At 12:25 (cluster 269f3511fb, `if_check_out_live.txt`), all 32 landed tasks pass every check. Nothing is lost so
  far.
- By 12:52 (cluster 0ccebb94fe): **countnegative arm s2 (2)**: x2 134106 / 167748 = 0.799, so countnegative is
  2/4 pairs, geomean 0.779. **xbingcd arm s2 (6)**: ships x2 at 6036 / 13032 = **0.463** (predicted 0.75, range
  0.55-0.95, so below the range). Its new p8 form (K = 8, 37 selects, start 2234 elements) **BUILD-FAILED**: "seed 2
  missed the bench clock (TIMING FAILED: 70.69 MHz)", then "PNR FAILED on attempt 1/1". The shipped x2 is PASS /
  EQUIVALENT / clean with memo@ifconv and 17 selects, so by the rule nothing is lost. But one arm-only form failed
  to build, which "every task PASS" summaries would hide. (if_check flags it because p8 has no memo tag.)
- Pending at 12:52: countnegative arms s3, s4 (3, 4), xbingcd arms s1, s3, s4 (5, 7, 8), brhash ctl s1 (29): 6 of 40.
- By 13:00 (cluster a7b9c342e1, `if_check_out_live.txt`): **countnegative arm s3 (3)**: x2 133080 / 161328 =
  **0.825**, PASS / EQUIVALENT / clean, 21/21 checks ok. countnegative is 3/4 pairs, geomean **0.794** (0.760-0.825;
  predicted 0.65, range 0.45-0.85: inside the range, above the point). Pending: 4, 5, 7, 8, 29 (5 of 40).
- By 13:07 (cluster c48b77e958): **xbingcd arm s1 (5)**: ships x2 at 5724 / 12756 = **0.449**, PASS / EQUIVALENT /
  clean, memo@ifconv. Its p8 form **BUILD-FAILED again** ("seed 1 missed the bench clock (TIMING FAILED: 67.65 MHz)",
  then "PNR FAILED on attempt 1/1"). So the new xbingcd p8 fixture, which the rule says is to be added on adoption,
  has failed to build on both seeds that landed. xbingcd is 2/4 pairs, geomean **0.456** (predicted 0.75, range
  0.55-0.95: below the range). The only if_check failures are that p8 memo tag and the lagging status file
  (RUNNING). Pending: 4, 7, 8, 29 (4 of 40).
- if_ab decision rule as written (README 08:31, "fixed now"): (1) no (kernel, seed) loses PASS / EQUIVALENT / clean
  against its control, (2) no kernel's 4-seed geomean above 1.03. On the 36 landed tasks: (1) holds for every shipped
  result (the xbingcd s1 / s2 p8 failures are an arm-only form that did not ship), (2) holds by a wide margin (all landed
  ratios 0.430-0.833). Only test_loop_free and cmpchain have all 4 seeds, so the rule cannot be applied in full yet.
