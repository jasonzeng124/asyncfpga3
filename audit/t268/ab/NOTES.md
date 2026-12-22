# T268 ab: working log (times UTC)

10:05 start. research HEAD 40cb99c87a, cluster worktree 3d1c97838c; fetched origin: cluster now 291df02c9d (ffm_ab2
      still 81/85, edn_fir 61-64 RUNNING 4h33 at the last status; if_ab: 17-20, 39, 40 present).
10:08 ffm_ab2 facts:
  - farm commit 8b5a9d81c4 (status.txt), submitted 2026-12-22T05:07:54Z; first result landed 05:29:47Z (cluster commit
    2544169321: tasks 52, 57, 83). ffm_landing_times.txt has every task's first landing (TZ=UTC git log --diff-filter=A).
  - research commits (TZ=UTC): 02d825b848 02:29:44 filed + PREDICTION + rule; fbe22af028 03:04:53 ffm_ab2 refiled;
    c3196c55af 03:41:08 control figure pinned; 982c68c7d2 05:42:14 ab_judge.py (after 16 results); 116c4da501 06:01:16
    judge takes [DIR], arm test "ffm" -> "!= ctl" (no logic change for ffm_ab2).
  - c3196c55af is an ancestor of 8b5a9d81c4 (git merge-base --is-ancestor): the pin was in the farm's checkout, so it
    predates every farm arm result. It postdates one LOCAL arm route (task 53 test_memory_12 s1: 378 vs build 378 / edge 360).
  - PREDICTION table and decision rule text: byte-identical 02d825b848 -> 40cb99c87a (git diff shows only the two added
    paragraphs). tasks.txt, ffm.patch unchanged since 02:29.
  - As committed at 02:29 the denominator was ambiguous: "ratio = arm / control lat_call_sum_ns at ship" (the build field
    name) but "Control: v30's own records (ours_v30.tsv; ours_val.tsv)" and the request's READ line "against ours_v30.tsv /
    ours_val.tsv lat_ship" (the edge rows' figure).
  - tsvs / specs / fixtures / vecs: no diff 8b5a9d81c4..40cb99c87a (only bdc/emit.py = M3 and ab_judge.py). bdc/ and
    research/tools: no change val_build's 00e44cfee -> 8b5a9d81c4 except cells/hw/pulse_width + dyn38c tools; tripcut_a's
    66ac848bb -> 8b5a9d81c4 has emit.py (+261), skew.py, suite_x4.sh changes (the ctl tasks are the check).
  - Export lines (sorted tokens): ffm_ab.sh = tripcut_a's minus BDC_TRIP_FUSE=1 / BD_SKEW_GATE_LAPS_OFF=1 (defaults since
    v30, REMOVED_KNOBS) and the cache var; = vbuild.sh's modulo the cache var. SUITE_CORNERS="slowmax meas" in all.
10:10 ffm_recompute.py (mine) on /tmp/bot/w/cluster/results -> ffm_recompute_out_1010.tsv. Same numbers as ab_judge.py
      on every pinned row (compared with ab_judge_research_out_1010.txt, run only to compare).
  - 64 arm tasks + 17 ctl back, all COMPLETED exit 0, PASS 4/4, EQUIVALENT, rule clean, ffmux-clean. edn_fir 61-64 pending.
  - every arm: lane head "ffm.patch (local only)", emit.py fastfall-line 1, "link fast fall 1", RFAST > 0 on every route of
    the shipped form. Every ctl: lane at 8b5a9d81c, fastfall-line 0, link fast fall 0, RFAST 0.
  - every ctl REPRODUCES its record's sdf and lat_call_sum_ns exactly (15 vs a farm record, share_test_2 / while_loop_3 vs
    the spec's SDF). FASM: the body records no fasm md5 (spec FASM= cannot be compared) -> UNVERIFIED.
  - control records: kernel / seed / form / nvec / fixture md5 (val) all match; edn_fir ctl form "x4" = val_build's "u4"
    (suite_x4.sh's name for the u4 form).
  - NO PINNED CONTROL: share_test_2 s1, s2; while_loop_3 s1-4; AND image_resize s4 (header "local rerun of
    tripsplit3_a/72") -- research's journal names only the first two.
  - Committed v30 build records exist for all of them, each with sdf == the spec's SDF:
    research/data/tripfuse/local_split3/t113_tripsplit3_result.txt (share_test_2 s1 3906),
    research/data/tripfuse/local_split/t114_tripsplit_result.txt (share_test_2 s2 4158, sdf a81ebe28),
    research/data/tripfuse/local_split3/t72_tripsplit3_result.txt (image_resize s4 19284),
    research/data/pred8v29/results_local.txt (while_loop_3 s1-4 792 780 774 774).
    With them: share_test_2 0.9954 1.1039 0.9815 1.0463 -> 4-seed geomean 1.0307 (> 1.03); image_resize 4-seed 1.000;
    while_loop_3 0.992.
  - Sensitivity, edge lat_ship denominator (the 02:29 READ line): 7 kernels above 1.03 (nested_loop 1.051, share_test_2
    1.064, if_convert 1.048, memsum 1.046, countnegative 1.046, iir 1.039, test_memory_12 1.037). The ctl rows show the
    same route's build figure is 1.000-1.054 x its edge lat_ship, so the edge denominator carries a ~3 % bias against
    any rebuilt arm; the pin removes it.
10:12 A4: cyc files. v30 (val_build_sN) round-0 cyc_0.txt; arm (ffm_ab2 45-48) the shipped route's cyc_<it>.txt (it=1 for
      s2 / s4). UMUX3 from the same route's sizes file (arm: sizes_<it>_trim.vh, trimmed route shipped). Table:
      if_loop_3_cycles.txt. Size totals 1112 / 1131 reproduce research's 08:18 numbers (sizes_final vs sizes_0_trim).
10:16 if_ab: farm commit 4205b40357 (submitted 09:07:25Z). Fresh cluster worktree /tmp/bot/t268/ab/cl_3748469022
      (14 of 40 back: 13-20 arm cmpchain / test_loop_free, 33-34, 37-40 ctl). Research worktree at 4205b40357:
      /tmp/bot/t268/ab/rs_4205. bdc/ and kernels/ do not differ 4205b40357..40cb99c87a.
10:18 Dynamatic IS usable here: /tmp/bot/repo/dynamatic -> /home/afpga/dynamatic (clang, opt, dynamatic-opt present).
      regen_fx.sh (mine): copy bdc/ + kernels/ of rs_4205 to scratch, patch(1) ifconv.patch for arm, bdc/frontend.sh
      with FE_UNROLL_N=4 / FE_PRED_K=8 for u4 / p8. 30 runs (5 kernels x 3 forms x arm/base), 5 parallel, ~15 s each.
      All 15 arm outputs = the committed arm fixtures (or = arm x2 where no form is kept); all 15 base outputs = the
      control fixtures (validation for countnegative / xbingcd, cloud/fixtures else, frontend_u4/brhash); arm != base in
      every form. if_fixtures_regen.txt. The 7 cache_if rows' md5s = my regenerated arm md5s; cache_if = cache_val + 7.
10:20 suite_one.sh memo: lookup by md5 of the compile input; a miss -> FLOW-FAILED; the row's last column is printed as
      rw=none(memo@TAG): arm rows TAG ifconv, control rows 5b4c68912 / unroll4. Control md5s are also in cache_if (it
      starts with cache_val), so a control fixture in an arm task would NOT fail: it would show memo@5b4c68912.
      if_ab.sh hard checks (fail): arm x2 file cmp vs build/frontend/K; gen_fx.txt has a line "K x2 md5=<any>
      SAME-as-fixtures_x2" (the md5 is not compared); patch applies + committed; cache_if prefix; ctl: checkout has no
      fe_ifconv. Not failing: u4 / p8 form copies; the lanes' fixture; the memo tag; select counts (recorded only).
10:22 if_check.py (mine) on the 14 landed tasks: every check ok (task.txt fixture md5 + arm forms = regen md5s, lane
      head / fe_ifconv present|absent, lane build/frontend md5, compile select counts = regen counts, netlist selects =
      compile's, rw memo tag = the memo row of the regen md5, PASS / EQUIVALENT / clean / ffmux-clean, COMPLETED 0).
      Pairs: test_loop_free 4/4 = 600/720 = 0.8333 each; cmpchain 2/4 = 1020/1500 = 0.680 each.
      Arms of loop-free kernels: CERET_GATE "ERROR n_ce=3|6: no internal C-element return found" (the gate analyses
      nothing; auto_size only reacts to NEG), ceret_int_ps=-/-; cmpchain arm P=1284000 with eventgraph CHECK FAIL in the
      search (search chose nothing). Not the judged figure; noted.
10:23 B3 timeline: ifconv dir commits 20db35bcaa 04:28 (helper prep, no A/B), de03e52cde 08:31:34 (A/B + PREDICTION +
      pilot result 0.760 + request, all at once), e06ff783c7 09:47 (formal). The "04:59" PREDICTION is first in git at
      08:31:34, after the pilot ended (08:29:02). Evidence for 04:59: pilot/README.md.prediction_0459Z (committed 08:31),
      same md5 as $SHARED/helpers/ifab/keep/README.md.prediction_0459Z whose mtime is 04:59:17Z (pilot start 04:59:40).
      Diff snapshot -> committed README: PREDICTION table and decision rule identical; changed: control design (34 tasks,
      v30 records for countnegative / xbingcd -> 40 tasks, same-checkout ctl for all), + the restatement paragraph, +
      the pilot paragraph. Farm submitted 09:07:25, first if_ab result after that, so prediction < any farm result.
10:27 em_il3.sh: if_loop_3 fixture 798c9b3a, bdc of 8b5a9d81c4 +/- ffm.patch: umux3 FASTFALL(1) only with the patch;
      26 fast-fall lines (= arm built_from's 26). if_loop_3_emission.txt.
10:30 em_if.sh: the 13 if_ab fixtures by bdc v30 (8b5a9d81c4 bdc = ba914fe9e3 bdc), head (4205b40357, M3), v30+ffm:
      every md5 = emission.txt's; head = v30 on all 13; ffm changes countnegative only. if_emission_check.txt.
      Re-ran ffm_recompute.py on the fresh cluster worktree cl_3748469022: identical to the 10:10 output.
10:31 Patch md5s in task.txt = committed files: ffm.patch 491431e6 (all 68 ffm arms), ifconv.patch 6f941c36 (if arms).
      Local task 53 (README: sdf 06a46c3a, 378) != farm task 53 (001d3e38, 396) with no flow-code diff fbe22af028 ->
      8b5a9d81c4: an arm task can route differently locally vs on the farm. AUTO_CKPT memos live in $O (per task RUNS),
      content-keyed: not a cross-task channel. Farm README: each task has its own checkout, /tmp and RUNS.
      if_ab live (origin 368dda2bb1, mat.sh): cmpchain ctl 35/36 landed -> cmpchain 4/4 pairs 0.680. 16/40 back.
      Poller (poll.sh) running; next: edn_fir 61-64, if_ab countnegative / xbingcd / brhash.
12:25 Fresh cluster worktree cl_269f3511fb (re-fetch + re-add). ffm_ab2 82/85: edn_fir s1 (61) PASS/EQ/clean, x2
      435978 vs v30 ship u4 403968 (val_build_s1/72) = 1.079; arm u4 549744 (x4=slower); v30 x2 444576
      (val_build_s1/10) -> x2 form-matched 0.981. v30 edn_fir builds: x2 444576/426288/429744/442992, u4 403968/
      529488/381216/424848 (s1..s4). research judge: "edn_fir 1 seeds geomean 1.079 ABOVE 1.03".
      if_ab: brhash 3/4 pairs 0.443 (ctl s1 29 pending); countnegative arm s1 (1) = local pilot exactly (ed18d4ce,
      129360) -> 0.760; xbingcd arms pending.
12:5x if_ab at cluster 0ccebb94fe (mat.sh): countnegative arm s2 134106 / 167748 = 0.799; xbingcd arm s2 x2 6036 /
      13032 = 0.463, its p8 form BUILD-FAILED (bench clock missed 70.69 MHz, then PNR FAILED 1/1); brhash ctl s2-s4
      u4 6450/6720/6816 vs arms 3012/2916/2928. All landed tasks otherwise pass every if_check check.
      (Mistake of mine: a pkill -f with the pattern typed in the same command killed my own shell once; no effect on data.)
      Worktrees I added (left registered; removing them is not in my allowed git commands): /tmp/bot/t268/ab/
      cl_3748469022, cl_269f3511fb (cluster), rs_4205 (research 4205b40357), rs_8b5a (research 8b5a9d81c4).
12:58 Fetch: cluster e9b4f7f399. ffm_ab2 83/85: edn_fir s4 (64) PASS/EQ/clean, x2 451104 vs v30 ship u4 424848
      (val_build_s4m/93, sdf 560054d1 = spec SDF) = 1.062; arm u4 536064 (x4=slower); form-matched x2 451104/442992 =
      1.018. edn_fir 2 seeds (s1, s4) geomean 1.070. Mixed results dir /tmp/bot/t268/ab/mix_e9b4 (symlinks to
      cl_269f3511fb/results/* + ffm_ab2 materialized by mat.sh) -> ffm_recompute_out_1300.tsv (later replaced by _1305). Research judge (run from
      /tmp/bot/w/research, which shares /tmp/bot/repo/.git refs, read-only git show) -> ab_judge_research_out_1300.txt (replaced by _1305):
      same 1.062 / 1.070 "ABOVE 1.03". if_ab unchanged (34/40; 3, 4, 5, 7, 8, 29 RUNNING).
13:00 if_ab 35/40 (cluster a7b9c342e1, mat.sh -> live/): countnegative arm s3 (3) x2 133080 / ctl 161328 = 0.825,
      21/21 checks ok; countnegative 3/4 geomean 0.794. if_check_out_live.txt refreshed.
13:05 ffm_ab2 84/85 (cluster 09e7f38223): edn_fir s3 (63) PASS/EQ/clean, ships u4 401232 (x2 421812) vs v30 u4 381216
      (val_build_s3/86, sdf cabf2ef7 = spec SDF) = 1.053. edn_fir 3 seeds geomean 1.064. s2 control = v30 x2 426288
      (val_build_s2/27, sdf 24e2a2ea = spec SDF); 4-seed <= 1.03 needs s2 arm <= 397818 (0.933), faster than all 6 arm
      routes so far. ffm_recompute_out_1305.tsv, ab_judge_research_out_1305.txt (same figures). The _1300 files were
      deleted as superseded (identical s4 row).
13:07 if_ab 36/40 (cluster c48b77e958): xbingcd arm s1 (5) x2 5724 / ctl 12756 = 0.449; p8 BUILD-FAILED again (67.65 MHz,
      PNR FAILED 1/1). xbingcd 2/4 geomean 0.456. Pending 4, 7, 8, 29. if_check_out_live.txt refreshed. Stopping here
      to report by 13:30.
