# fofall helper: BDC_FORK_OUT_FASTFALL on in the flow (report due 16:00 UTC)

Started 11:44 UTC. Worktree /orcd/scratch/orcd/012/zjason/afpga/shared/helpers/fofall/wt (detached at f3c7be6ebc). TMPDIR=/tmp/bot/tmp/fofall. Deliverables: /orcd/scratch/orcd/012/zjason/afpga/shared/helpers/fofall/keep/.

## STATE (15:52 UTC) -- supersedes the 12:22 block below (kept as the log)
- DONE: fofall.patch v2 (keep/; knob DEFAULTED ON under BDC_AUTO: BDC_FORK_OUT_FASTFALL follows BDC_LINK_FASTFALL unless
  set; =0 gives pre-fofall text, so old specs rebuild by adding BDC_FORK_OUT_FASTFALL=0 to ENV); bdc tests HEAD 114 /
  patched 117 pass; census (keep/census.md: 66 inputs change at HEAD, 116 at HEAD+ffm; RFAST on every folink and
  nothing else); runaway analysis + v30 scan; A/B prepared NOT filed (424 tasks, keep/requests_NOT_FILED/, judge with
  negative control); PREDICTIONs written before results (keep/README.md.prediction_*).
- PILOTS MEASURED (one seed, local, flow per-kernel step via fofall_ab.sh; nextpnr 8eb763d9512916cd):
  collatz64 s2 x2: PASS 4/4 EQUIVALENT clean, lat 30114 vs v30 29760 (1.012), P 1.010.
  collatz64 s2 p8 (shipped form): route P 42235 vs 42364 (0.997), EQUIVALENT; bench draws 1-2 PASS 18/18, 3-4 running.
  fibcall s1 x2: PASS 4/4 EQUIVALENT clean, lat 2742 vs 3012 (0.910), P 13830 vs 16084 (0.860). u4 running.
  Runaway: none (every _RLINK 2, _FOLINK 1-4, round 1 adds 3-25). Rule F: no violation; every folink row >= 1100 ps
  after tighten's guard; 1-element folinks have no row.
- RUNNING: t19 pilot.sh PID 2543514 (p8 draws 3-4, ~16:30); fibcall wrapper PID 2989851 (CPUs 24,25: u4 form, then
  post.sh 153); queue4.sh PID 2990536 (after t19: post.sh 19, twoloops 113 pinned CPU 23 -> 23-25 when fibcall ends,
  post.sh 113, then pilots/report.txt). Expected end of all ~19:00-20:00 UTC.
- NEXT (successor / research agent): when pilots/report.txt exists, fill README "Pilot results" PENDING cells and the
  u4 / x4 rule F rows (pilots/tN/runs_text/fcheck_*.txt), copy README to keep/. Then rm -rf $WD/wt; git -C
  /tmp/bot/repo worktree prune (one line) -- NOT before queue4 ends (pilot.sh uses $WD/wt).

## STATE (12:22 UTC; dated lines below are later)
- done: fofall.patch v2 (keep/; + tests; bdc suite HEAD 114 pass / patched 117 pass, 2 skipped each); census
  (keep/census.md); v30 runaway scan (keep/maxline_v30.tsv); request drafts (keep/requests_NOT_FILED/, 4 parts, 424
  tasks); judge (keep/fof_judge.py; negative control keep/judge_negctl.txt); README with PREDICTIONs (12:01 pilots,
  12:07 A/B) written before any result; MANIFEST.txt. Local commits in $WD/wt: 71044aeb28, 8d815f2738 (not pushed).
- running (see the 14:11 SCHEDULE line below): t19 collatz64 s2 pilot (pilot.sh PID 2543514; OUT $WD/pilots/t19);
  fibcall 153 (wrapper 2989851, CPUs 24,25) and queue4.sh 2990536 (then twoloops 113); queue2 / queue3 killed 14:11.
  Early look at t19's x2 it-0 route: RFAST on all 3 folinks; rule F 8 lines audited, worst +1387 ps; rule E 18 gates,
  0 violated, folink-launched rows at steers +461..+636 ps guarded, no mux row involves a folink.
- next: when each pilot ends: keep/scripts/pilot_report.py $WD/pilots, results into README / REPORT.
- if I am stopped: the queue keeps running pilots; a successor runs pilot_report.py and fills README "Pilot results".
- 12:46 t19 collatz64 s2, x2 form (fof): PASS 4/4, EQUIVALENT, rule clean, P 26699, lat_call_sum_ns 30114, sdf
  3d553f24 -- vs v30's x2 (tripcut_a/14: P 26439, 30114 vs 29760) 1.012 / P 1.010: level (one seed). In-place sizer
  round 1 added 3 (removed 219); rlink 2, folinks 3/1/1: no runaway on x2. p8 form running.
- 12:57 t19 p8 form: it-0 route running (nextpnr since 12:46, ~1.2 cores); estimate 1764 -> start 515 elements. README runaway wording fixed (twoloops folinks 2-5 elements).
- 13:04 t19 p8 form, it-0 route: in-place sizer round 1 added 25 removed 355 (3 rounds, 515 -> 187 elements, final clean);
  rlink 2, folinks n180 3 / n181 1 / n184 4: no runaway on p8 either. CERET_GATE ok; clean as sized in place, so no it 1.
- 13:34 t19 p8: it 0 clean as sized in place; final p8_collatz64_2_0 579bccb6 P 42235 (v30 p8 42364: 0.997) EQUIVALENT
  ffmux-clean; polarity search chose none. Bench / shipped-form step running. queue3.sh PID 2631883 waits for the
  queue (2582571) and then writes pilots/report.txt (pilot_report.py). Rule F preview on the x2 lanes (fcheck, both
  bands): n96_folink (3 links) margin >= 1404 ps (tighten guard 1254), n100_folink (2) >= 2096 / 1946; all positive.
- 14:11 SCHEDULE CHANGED: t19's p8 bench draws run one at a time (~35 min each under the node's load), using 1 core, so
  fibcall (153) started now beside it, pinned with taskset to CPUs 24,25 (wrapper PID 2989851: pilot.sh 153 then
  post.sh 153). queue2 / queue3 killed (PIDs 2582571, 2631883). queue4.sh PID 2990536 (log
  /tmp/bot/tmp/fofall/queue4.log): after t19 exits, post.sh 19, then twoloops (113) pinned to CPU 23 while fibcall runs,
  widened to 23-25 when fibcall is gone, post.sh 113, then pilots/report.txt (pilot_report.py). Max 3 cores throughout.
- 14:50 t19 p8 bench draws: 2 of 4 done (each ~35 min at ~1 core under the node's load; DRAW_JOBS=1): t19 should end ~15:50.
  t153 fibcall s1 x2: it 0 clean as sized in place (6 lines changed, links 247 -> 239), untrimmed su_fibcall_1_0 53da998e
  P 13980 EQUIVALENT ffmux-clean; trimming. CPU (instantaneous, /proc deltas, keep/scripts/mycpu_now.sh): t19 0.5-1.1,
  fibcall 0.6-0.7 (pinned 24,25), total <= 3. twoloops waits for t19 (queue4), so it will end after 16:00.
- 15:30 fibcall s1 x2 (fof): PASS 4/4, EQUIVALENT, rule clean, sdf 53da998e, P 13830 vs v30 x2 16084 (0.860),
  lat_call_sum_ns 2742 vs 3012 (0.910); rlink 2, folinks 1-3, round 1 added 24; rule F 23 lines, worst 1250 ps (the
  n59__0 folink). u4 form running. README "Pilot results" / "Rule F on the pilots" drafted (PENDING rows marked).
