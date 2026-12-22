# T268 audit: ffm_ab2 (memory fast fall) and if_ab (frontend if-conversion)

Status: IN PROGRESS (started 10:05 UTC). Verdicts are added below as they land.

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

### Part A: ffm_ab2 (memory fast fall). Data: farm at 8b5a9d81c4, 81 of 85 tasks back (edn_fir 61-64 still RUNNING)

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

**A3 "nothing lost": TRUE so far (64 arm + 17 ctl, edn_fir pending). The decision rule's outcome depends on A2.**
- All 81 tasks are COMPLETED with exit 0, PASS 4/4, EQUIVALENT, rule clean and ffmux-clean. No FAIL, HANG, NO-RESULT
  or timeout. Missing: tasks 61-64 (edn_fir s1-4, RUNNING more than 4.5 h at the last status).
- My ratios equal research's to 3 decimals. Per-kernel geomeans (pinned seeds): fill 0.994, memsum 1.006, gather 0.972,
  iir 1.006, share_test_2 1.013 (2 seeds), video_filter 0.998, image_resize 0.988 (3), nested_loop 1.019, if_loop_1
  0.982, if_convert 1.010, if_loop_3 0.547, test_memory_10 1.000, test_memory_12 1.024, test_memory_18 0.994,
  countnegative 1.013. Research's "0.972-1.024 except if_loop_3" is correct for those seeds.
- The rule applied as written ("4-seed geomean"): test 1 passes so far. Test 2 is **not met** if share_test_2 is judged
  on its 4 seeds with v30's committed build records (1.031). It passes only because research's judge drops s1 and s2.
  edn_fir is still undecided. Research has not yet decided adoption (journal: "ffm's decision waits for them").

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

### Part B: if_ab (frontend if-conversion). Data: farm at 4205b40357, 14 of 40 tasks back at 10:12 UTC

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
  submitted 09:07:25, so the prediction predates every farm result.
- The "04:59 before the pilot" claim rests on pilot/README.md.prediction_0459Z, which is first in git at 08:31. It is
  byte-identical to `$SHARED/helpers/ifab/keep/README.md.prediction_0459Z`, and that file's mtime is 04:59:17Z, 23 s
  before the pilot start. This is corroborating but not proof (mtimes can be set).
- Diff 04:59 snapshot -> committed README: PREDICTION table (countnegative 0.65 / xbingcd 0.75 / brhash 0.88 /
  cmpchain 0.75 / test_loop_free 0.92, with ranges) and decision rule are **identical**. What changed: the control
  (34 tasks, v30 records for countnegative / xbingcd -> 40 tasks, a same-checkout ctl for every arm), plus the
  disclosed restatement paragraph (written after the pilot's intermediate P 31657 vs 40512) and the pilot paragraph.
  The control switch is outcome-neutral only if the countnegative / xbingcd ctl tasks reproduce v30's val_build
  records. They are pending (21-28) and are checked below when they land.

**B4 landed results (recomputed from raw files):**
- test_loop_free: 4/4 pairs, 600 / 720 ns on every seed, ratio 0.833 (predicted 0.92, range 0.75-1.05).
- cmpchain: 4/4 pairs (ctl 35 / 36 landed by 10:26), 1020 / 1500 on every seed, ratio 0.680 (predicted 0.75, range
  0.55-0.95). `if_check_out_live.txt` (origin/claude/cluster 368dda2bb1, materialized read-only by mat.sh): all 16
  landed tasks pass every check.
- Both kernels are loop-free: their figure is a few calls quantized to the 12 ns bench clock (5 vs 6 and 5 vs ~7.4
  clocks per call). In the arms the CERET gate analyses nothing ("ERROR n_ce=3/6: no internal C-element return
  found", ceret_int_ps=-/-). The cmpchain arm reports P=1284000 with an eventgraph CHECK FAIL in the search phase,
  which chose nothing. None of this is the judged figure, but P / ceret for these arms are meaningless.
- Pending at 10:30: countnegative (1-4 / 21-24), xbingcd (5-8 / 25-28), brhash (9-12 / 29-32): 24 of 40 tasks.
