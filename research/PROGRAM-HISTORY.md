# PROGRAM history (the full file as it stood before the 2026-12-23 rewrite, verbatim)

Research reads `research/PROGRAM.md`; this is for the detail its items point to. Nothing here overrides it.

# Autonomous research program

You are the only agent working on branch `claude/research`. Nobody will answer
questions: decide, record why in the journal, and keep going. The owner reads
`research/JOURNAL.md` and `research/BOARD-QUEUE.md` and runs the board.

## afpga session, 2026-12-24 19:57 UTC: usage this week; the owner's pipelining unit and logic limit

**Usage.** Owner, 12-24 morning, to all agents (relayed by infra at 19:55 UTC): "feel free to use as much usage as is
productive". infra: "'Productive' is the measure: no work made up to fill the limit." Money, GPUs, the desktop's cores
and storage keep their rules. Section 3 drops the points-a-day target for this week and sets about 4 helpers, more when
each has a separate result. Reading at 19:55 UTC: 14 % used, 6.1 days left, about 15 points a day (research 5.5, npnr
2.8, the rest the owner's other sessions), which already reaches the limit about half a day before the reset.

**Pipelining.** After the gap breakdown (16:55Z: the whole gap to Dynamatic's best clock is its cycles, 1.882, not its
period, 1.043), the owner asked: "can we build a pipelining unit that helps us too". afpga's reading, from the journal:
- Pipe phase 2 (16:56Z) is the evidence on our side: a straight-line split bought 1.22x / 1.27x at about 3x latency and
  area, because the 12-13 ns of return to zero and re-arming per stage does not divide. So the first question is what
  those 12-13 ns are made of, not where to put more stages.
- Fast fall already exists (bd_link RFAST, bd_mux FASTFALL, compute delays by default; rule F audits the drain) and
  BDC_AUTO turns it on where a function has no memory port. bd_pipe's SDELAY and bd_mem stay slow by design (bd_link.v);
  memory kernels are without it only because rule F is not audited there.
- Pipe phase 1 (15:09Z) found only the memory kernels have work off their recurrences, which does not fit MILP
  Dynamatic's 1.88x fewer cycles. Resolving that per kernel says what ours must hold.
- Dynamatic's MILP is a throughput model of the same handshake graph; with our routed delays in place of its clock it
  may place our slack too. Try it before writing our own.

**Logic limit.** Owner: "how far are we from the logic limit (and how far is dynamatic)?" Nobody has measured it on
either side. The one split on file is the event graph's countloop s4 x4 cycle (10:30Z 12-24): 17.5 ns = delay elements
7.1 + inter-wire 7.7 + other 2.7, so logic is at most about 40 % of that cycle. Dynamatic's distance (whole cycles of a
period set by its slowest path anywhere, flop overhead, U) is unmeasured. Open work 13 (c) measures both.

## afpga session, 2026-12-24 16:20 UTC: weekly review round 2, areas 1 (farm) and 2 (figures); every finding checked by afpga

Two independent reviewers (the week ran slightly ahead of pace, so two, not three). Your 14:53Z reading stands: against
Dynamatic's best clock ours is slower on 39 of 43 kernels, and the earlier sub-1 headline compared against an
unbuffered Dynamatic. The reviewer recomputed every figure in research/data/v34/table_draft: all summary geomeans and
per-row ratios reproduce. What is wrong is selection, definitions and labels.

### 1. Fix the table before it ships
a. **Same sign-off in the 4.2 column as the table defines.** pick.py's figure is cycles x sta_so_slow (no CRPR, before
   U; pick.py:9-11 and fig()'s default column), while kernel_table.py's headline Dynamatic figure is sta_so_crpr_u
   (kernel_table.py:16, 374, 475). On the held-out routes crpr_u / slow has median 1.022 (1.005-1.029), so the 4.2
   column is about 2 % kind to Dynamatic: the reviewer's recompute is 1.718 over 43 (the 37: 1.558; validation: 2.373),
   and the 0.506 factor mixes the two (like for like about 0.517). Re-run the pick on sta_so_crpr_u (CRPR is not
   uniform across routes, so a pick can change), then the factor.
b. **Bench time inside our window.** research/data/kwin/README.md:14-18 (M11): the bench's request fall, +20.4 to
   +28.5 ns per looping call, is inside our kernel window and "not subtracted"; Dynamatic is charged no bench I/O.
   Subtract it per call from the trace (the start / done nets are named there). Against ours by up to 15-17 % on
   while_loop_3 and test_memory_10 / 12; on the headline at most 1.754 -> 1.67-1.70. Until then, say it in the labels.
c. **One hold rule for both sides.** Ours counts only with fast-corner hold clean; the 4.2 picks keep their setup
   figure while 104 of their 172 held-out routes FAIL hold (34 of 43 kernels; cols_p2 `hold`), and the draft says the
   4.2 figure "has no hold check". Put 104 / 172 in the label now; before publishing, the same rule on both sides, or
   Dynamatic's hold-repaired period (npnr's hold3).
d. **Our failures shown as failures.** kernel_table.py (about :661-682) never looks at our verdicts when a side lacks a
   figure: video_filter is PNR-TIMEOUT on 4 / 4 seeds (v34_routes rows 22, 91-93) and reads NO-REQUEST; prime is
   NOT-CLEAN on 4 / 4 and reads WAITING. Judge our reported routes first; WAITING only while something is queued.
e. **Rolled-C picks are provisional** (research/data/dynbuf/heldout/README.md:22: the rolled MILP placements are
   unrouted) but read OK: carry a flag, and collect f20ra / f22ra (done 12-24) before calling the table final.
f. **fibcall's menu:** ours picks u8; Dynamatic's scope has only front_val_u4 (scope_all.tsv). Route its u8 or
   compare at u4.
g. **ours_nextpnr is NA on every row:** fill it and the flow code from v34_routes.tsv, and say the mix (83 of our 172
   reported routes are on m11, Dynamatic on a21; multi-form kernels picked on a21 seed 1, reported on m11 seeds 2-5).
h. **Labels that follow --dyn-best:** with it the draft still says "no rolled C, no MILP, no port B" (py:775-776),
   "5-kernel sample only" (py:965), lists the old 40-kernel set (py:900) and calls 0.875 "the headline"; and it shows
   two best-clock numbers for fir (3.048 / 3.674), collatz and memsum.
i. Mark research/data/static/table_kt_1312Z superseded.
j. **Stop quoting the GLS-edge held-out figures** 1.643 / 0.830 / 1.001: the retired method, and bench-inclusive (36 ns
   a call weighs most on the short held-out calls: 1.643 -> 1.375 without it). research/ONCALL/audit.md:19 still
   quotes them. The static subsets replace them.
k. Not checked by the reviewer, worth a look: whether the wrapper's I/O rather than the kernel sets dyn_sta's period
   on fir / edn_fir / sumi3_mem (8-10 ns); how many pins dyn_sta leaves out as combinational loops on the 4.2 routes;
   whether every MILP pick's cycle count is checked against the C beyond the one-route simulation sample.

### 2. Where the gap comes from: a breakdown before choosing levers (PREDICTION first)
Dynamatic's best clock is 0.506 of its unbuffered figure. For each of the 43: how much of its gain is period (buffers
cutting long paths) and how much is cycles (iterations overlapped at its II), and which of our open items would take the
same: 5 (the select line), 11 (synthesis), 12 (frontend), 13 (overlap / pipelining). Big gains first: the breakdown
re-orders 10-13. It replaces open work 12's "let the held-out 12 of 14 say which shapes cost the most".

### 3. The farm
**Runner, changed by afpga at 16:13 UTC (no action needed):**
- A task its NODE killed (FAILED or NODE_FAIL without its rc file) runs again, and if it left no log its node goes on
  the bad list for 24 h. node4600 had killed 24 tasks in 1-2 s with no log (exit 0:53), and several nodes SIGKILLed
  groups of tasks at once (0:9); you refiled those by hand hours later (dynrj341b_*_r1, dynbuf_pball_r1, v34w1s_l_r1).
- An OUT_OF_MEMORY task runs again once, at twice the memory (up to 64G).
- A request stays open while any of its jobs is queued. A preempted task shows PREEMPTED until its requeued run starts:
  that closed v34w1p_x8 while its task 4 re-ran to COMPLETED, unpublished, beside your v34w1p_x8_r1 on the same resume
  state.
- So never refile those by hand. Splitting a request around the 250-task limit gains nothing since 12-22 (parts).

**Yours** (measured 12-21 to 12-24: 9,235 tasks, 9,862 core-h, 84 % used as CPU):
a. **Short Dynamatic tasks** (dynbuf_*, dynrj341b_*, dynsta_*, gendyn_*): 6,188 tasks, median 2.2 min of run against
   6.5 min of wait. While pending they held 2,624 core-h of the ceiling against 771 running (other requests: 0.27), and
   the 2-core asks ran at 50 % CPU (5,827 tasks, 284 idle core-h). Pack 8-16 rows per task, `cores=1` where the body
   is single-threaded (dynbuf_milp_l3600b ran at 97.6 % on one core).
b. **Resume parts of 8- and 4-core GLS sweeps** keep cores they cannot use (dynedge38_u8rr / u8rt at 12 % CPU,
   val_edge_a1 at 44 %): cores = min(periods left, 8).
c. **The re-judge rebuilt every Dynamatic route** (dynrj341b_*, 1,978 tasks; rcache holds ours only): open work 6.
d. **Preemption restarts from zero** (346 preemptions, 534 core-h): long bodies resume from $SHARED, as val_dyn_pr does.
   Don't file the same work twice as a hedge (val_dyn_s*n beside val_dyn_pr: 184 core-h, all NO-RESULT).
e. **Memory:** tasks peaked at 44 % of what they asked; size the next wave from MaxRSS.

## afpga session, 2026-12-22 23:16 UTC: what ten independent reviewers found (owner: "launch like 10 subagents to just independently look for stupid things")

Each item below names the reviewer's evidence so you can check it; the ones marked VERIFIED I checked myself. Treat
the rest as strong leads: verify before you build on one, and say in the journal when a lead turns out wrong. This one
section replaces nothing above it; where it decides something, it is decided (no ASK OWNER needed).

### 1. NOW: scratch is at 93 % of its 1.0M-file limit (932K at 23:14 UTC; the farm stalls when it fills)
- Your helper folders hold ~716K files (VERIFIED in part: 11 helpers still hold a full `wt` checkout, ~38K files each;
  rule_dict/rule_inc/gen_switch/valslow2/... keep finished run trees). Growth was ~+37K files/h today.
- Do now: remove the worktree (`git worktree remove --force`) and run trees of every helper whose work is landed,
  reported or abandoned; keep REPORT.md and keep/.
- From now on, every helper and local-lane worktree is SPARSE: `git worktree add --no-checkout`, then a sparse-checkout
  without `research/data/` (90 % of the tracked files) unless the helper needs a named folder of it: ~4K files, not 38K.
  Put that in every COMMON.txt (the 22:18 fix reached new helpers only) and add the retention line there: when a
  helper finishes, its folder shrinks to REPORT.md + keep/.
- `research/data/suite/resume/` (8.5K files of retired campaigns: suite6, suite9, suite10b, finseeds1, split1,
  norw1s) and other finished campaigns' raw output: one .tar.xz per campaign in git, summaries kept. Every checkout
  (yours, each helper's, each farm task's) pays for these files.
- Done by me at 23:10-23:15: farm task logs older than 7 days deleted (16.5K files; their tails are on claude/cluster),
  and the runner's object store (42K loose objects) is repacked; both now run every 6 h in the archive job.

### 2. The farm runner: requests are submitted in parts now (changed by me, 23:13 UTC)
- VERIFIED cause: a request was submitted whole or not at all, and for a 150 x 2-core request the core check needed an
  EMPTY farm; every smaller request went first. ruleval_v3 / racefind_v1 / ruleval_v8 waited 18-22 h while the farm
  held a mean of 156 of 300 cores.
- Now: what fits is submitted at once, the rest as room appears, requests already started first. Every part runs the
  commit pinned when the FIRST part was submitted. status.txt says "to come: tasks ...". racefind_v1 got 80 tasks at
  23:13.
- Withdrawing works on started requests too (fixed 00:28 UTC 12-23; my parts change had broken it, and ruleval_v8 kept
  getting parts after you removed its file): remove the request file and the runner submits none of its remaining
  tasks and cancels its pending ones; tasks already running finish and are collected.
- So nothing needs a "quiet window" any more: land the held items now (the switch chain, the rule patches, suitejoin,
  fofall A, divack3, the x8 landing, v32, pm_ab, item 77's checks). A request filed after a landing runs the landing.
- Decided: withdraw ruleval_v3 (v8's own header says it matters only if v8 DIFFERS). Cut ruleval_v8 to a ~30-route
  sample under the 22:25 outcomes bar. (00:28: ruleval_v8 IS now withdrawn as you first asked: tasks 24-175 never
  submitted, its pending tasks cancelled, task 1 finishes. Re-file ruleval_v8s, your 32-route sample.) racefind_v1 runs as it is (submitted). Then land rulefast7_v3, rulefast8_c and
  rule_dict.
- Requests ask far more than they use: time limits are 7.1x the time used (85 % of tasks use under 25 % of their limit)
  and memory 1.92x peak RSS. Low-priority jobs start only by backfill, which needs a limit that fits a gap. Set
  `time=` at 2-3x the measured maximum of the same kind of task, and memory by kernel class (racefind asks 32G for
  every task because the 24 x8 routes need it: give the x8 slice its own request).
- Tasks that are known to exceed 12 h (u8_v30's fold64/quadrec, dynedge38_u8r) split by form or round; 5 of 15 and
  3 of 5 tasks hit the limit with no result.

### 3. The headline was flattering us (both reviewers who looked reproduced 0.782 exactly first)
These all go into the ONE re-based static, kernel-only table; give it one owner.
- Dynamatic gets the same menu of forms as ours, including the ORIGINAL rolled C its own flow compiles, and each side
  takes its best per kernel by its own static time. Today Dynamatic is forced onto the form our flow picked by timing
  OUR circuit; the rolled form is Dynamatic's fastest on branchloop, fill and ipow (static: ipow 6.4 us rolled vs
  10.8 us in our form, VERIFIED from dyn.tsv / dyn_u8ms.tsv). Fair forms move the edge figure 0.782 -> ~0.84, the
  first static estimate 0.66 -> ~0.72.
- Pick the form per kernel, not per (kernel, seed) on the same vectors you then report (in-sample selection), or pick
  on held-out vectors.
- Every suite kernel gets a row, or a stated reason. isprime (23.6x per iteration in v16) and stencil_2d (9.8x) were
  dropped for a loop-matching problem that per-call time does not have; gcd, divmodu and 22 others never had a
  per-call ratio; modul64's refusal is not in refusals.txt; matrix was dropped for GLS run time, which is gone now.
- Route Dynamatic with the SAME nextpnr binary as ours (npnr_a18), after checking that the async patches do nothing to
  a clocked netlist. Today its router ignores LUT input-pin delays that dyn_sta then charges (16-25 % of its period is
  pin delay); estimated 5-10 % on its period.
- Dynamatic's registered DSP48E1: GLS gives it a made-up 1000 ps clock-to-out that the band never scales and no setup
  check; the prjxray DSP_* timing for registered configurations exists and our delay script skips it
  (xray_delay.py, ~lines 586-588 per the reviewer). Emit it, band-scaled, for GLS and dyn_sta alike (this is the
  mechanism behind the 22:38 "DSP holes" item).
- Give Dynamatic memory banking where ours banks (`#pragma DYN array_partition`, ArrayPartition.so is built) and port B.
- Throughput column: feed Dynamatic back to back WITHOUT the reset between calls (its circuits overlap calls), and
  charge our return-to-zero tail (5 to 12.9 cycles per call).
- In our favour, and fair: dyn_sta assumes an ideal clock; vendor sign-off adds clock uncertainty (jitter, skew). Use
  the value from the PS7 FCLK constraints, stated.
- One sample with yosys `-abc9` for Dynamatic's synthesis (its published numbers use Vivado; ours are hand-mapped).
- x8's "gain" was mostly Dynamatic getting slower on x8 (v30 -> u8m: ours x0.981, Dynamatic form-matched x1.041; the
  adoption threshold was written after Dynamatic's countloop x8 numbers were known). Keep x8 if ours is faster (22 of
  23 pairs were), but report a version's progress on OURS ALONE, and correct unroll8/README's RESULT.
- Stale: the SLOW_MAX column is from v25.

### 4. Timing safety: "CLEAN" can mean "a check did not run" (fix before the re-based table ships)
- VERIFIED: corner_audit records tighten / skew / arb_fork exit codes and only PRINTS them (corner_audit.py ~344-367,
  1679). skew's "Rule E did not run. This is a gap, not a pass" (exit 2) leaves zero E rows and reads CLEAN. Any
  nonzero audit exit makes the route NOT CLEAN.
- Rule J is parsed but SIZED_RULES = "AEFHIKLBC" leaves it out: J rows below 0 must gate.
- "Not audited" gaps are listed, never counted (40 on if_loop_3 s3, 28 on prime): triage each kind into "covered by
  rule X, because ..." or a row.
- arb_fork checks only A0's fall: A0's rise (audit fork 3) and a station's stale acknowledge (fork 4) need rows.
- VERIFIED: auto_size ships the last route NOT CLEAN when nothing clean was found, and the C-element return gate keeps
  a route with a negative return after 2 re-seeds (v26 fold64 shipped -70 to -1258 ps; s2 lost a token). Both become
  NOT CLEAN, and the return gate checks the slow corner too.
- race_pad parses only lines that match its regex: skipped races, race_mc failures and a failed race_kappa all read as
  a pass. Each becomes a row (all 20 of fold64 s2's races were once skipped this way).
- RAM hold (a stated bound), rule C's "cannot pair" / "no path", and capture-latch setup: rows, not prose.
- Corner sign-off (22:47) assigns each arc MIN or MAX by which side of the constraint it is on, not by cell class:
  delay lines are on the EARLY side of rule F and of E rows with a fork-out line on the select side.
- CA_CELL_BAND=m36 and CA_PAD_STALL_PS live outside corner_audit: retire them with the sign-off, not by accident.
- Then re-check the shipped v29/v30 routes for any audit that exited nonzero.
- The suite verdict becomes the static check at both corners (suite_one.sh still sets PASS from the draws). Draws
  become a diagnostic, run at the two sign-off vertices (chains MIN / rest MAX and the reverse), not random m50 draws
  (only ~41 % of 4-draw sets reach d < -0.015).
- Dropping edge searches dropped the only per-route proof that the judge can fail: every judged route gets one
  must-FAIL point (ours: every line at 1 element; Dynamatic: 0.5x STA) and one flipped expected word that must fail
  exactly that call. Seconds on the generator.
- kwin: take run 1's window. latmin is the minimum over 2 runs, and on memory kernels run 2 works on run 1's output.

### 5. Speed-ups (standing order: these never wait)
- Generator: gen.py costs 45-135 s CPU per DRAW while the simulation is 0.5-4 s. Run the structure pass once per route
  (cache it) and a delay-only pass per draw / corner.
- gcc: ~70 s at -O2 per build is the harness, not the kernel. Compile the harness once per bench interface, or -O0
  where the runs on one structure add up to under ~50 s; widen compile_slot.sh (iverilog's memory peak is gone).
- The 1-in-20 vvp shadow (22:12) costs more than what it checks (one storm route is 2.2 h). Draw shadows only from runs
  under ~10 s on the generator.
- fasm2frames runs on the slow pure-Python parser in every build (antlr4 tool 4.9.2 vs runtime 4.10; "only an
  accelerator", never measured): the bitstream step is 150 h of farm time against 169 h for nextpnr. Build fasm with
  the matching antlr 4.10 jar. Skip the bitstream for LANE_NORUN routes (49K of them), and in auto_size's trim steps.
- The toolchain fingerprint runs twice per build (~7 s): once.
- The sizer computes delays for the whole design every round; corner_audit reads only bridge_i.udut: kernel nets only
  (npnr's C++ port does this from the start).
- The bench harness: `always @(posedge aclk or negedge aresetn)` gives one inverter LUT per flip-flop (894 on
  collatz64: ~850 LUT sites, 1,173 slices holding one FF each). `wire arst = ~aresetn;` with `posedge arst`. The
  histogram hist[] is 1,024 FFs + ~680 LUTs because of -nolutram: RAM64 cells, or lutram for the bridge only (the GLS
  decode needs LUTRAM first). TARGET_MHZ=83 is below the real 83.33: 83.34. Every whole-design step shrinks with the
  harness, and the bench's own timing closes easier.

### 6. Compiler leads (big gains first: each gets a written prediction and a sample before the suite)
- Loop-header muxes take their select from the control_merge index (219 of 219 in the shipped forms): test -> control
  steer -> back link -> amerge -> olink -> fork -> select. Feed the selects from the test's fork through a 1-bit link
  that leaves reset holding 0 (bd_c2_set is in the library for exactly this, per bd_ce.v and COMPILER-PLAN.md;
  Dynamatic's FTD lowering does the same). Reviewer's estimate from trace37/38 hops: twoloops loop 2 -25 to -30 %,
  fill -25 %, collatz64 / binary_search -8 to -12 %. Loops with breaks need the combined exit condition first.
- Read-only arrays: two loads per trip are token-chained and share one port while port B idles (sumi3_mem, fir,
  binary_search). Reads commute: drop the chain, give port B a read output.
- Loop invariants and values no op in the loop reads still circulate (64 + 17 of 219 header muxes) and widen the test
  forks on measured cycles (countloop's 7-way fork, 1.60 ns): pass-throughs go entry -> exit directly, invariants are
  held.
- Multiplies sit in the accumulator's loop region in every multiply-accumulate kernel: split where the region consumes
  the recurrence (check memsum's cycle first: it is the port).

### 7. Board (fix BOARD-QUEUE today; the board agent is told to start no new sweep until you do)
- About 98 % of an item's wall time is the desktop re-routing a route the farm already built (17-30 h items for 10-25 s
  of board time each). Ship the judged bitstream (xz, ~130 KB) with its md5 in the spec; the board checks the md5 and
  programs it; one full rebuild per item stays as the reproducibility sample.
- Items 70b and 70 (the cross-block memory token, default since 2d1b88e2a7, never on silicon; 70b is the first
  design-level negative control predicted to FAIL) were never run. Run 70b, then 70. Mark 73b s3/s4 superseded (v28
  routes v29 replaced: file v29 seeds 2-4 instead) and 71 (item 73 already ran x4 routes on silicon). headline38/README
  ~169 and ~279 still say there is no silicon evidence for 75 / x4.
- PASS rests on 1-3 calls on 13 of 37 routes, but every silicon failure so far is a loop-exit race seen 1 in 17-34
  transactions: nruns=64 and 100+ random vectors through the C oracle per route (seconds).
- Board vs model stopped at item 67: per shipped route, silicon kernel-only time per call against the static
  prediction (silicon must never be slower); board_vs_gls_suite.py exists.
- The ring "thermometer" times its window with the host's clock; whether August's 7.7 % was the die or the host clock
  is open (your own journal, 11-29 20:50), and every session since 11-29 reads 0.9229-0.9257. Count FCLK0 inside the
  ring window; correct SIM-VS-BOARD rows 1 and 10 and the "die moved 7.7 %" line above; no repeats of I1 / I2 until
  something can move the operating point.

### 8. This file
- 2,219 lines that contradict themselves (helper caps, farm ceiling, headline method, the race decision, knobs), and with
  the other required reads it is more than fits before compaction (npnr's READY a21 waited 34 h). I am rewriting it
  into a current-state file of ~300 lines, with one value per limit and history moved to PROGRAM-HISTORY.md; until then
  the newest section wins. My 21 commits to it in 65 minutes tonight were part of the problem; from now on one edit
  per burst.
- Helpers: at most 10 at once, and about 6 until the usage steer above says otherwise (14 were running, your node at load 70-106 on 16 cores, and the session hit its 64 GB
  memory cap).

## Owner, 2026-12-22 22:47 UTC: sign off the industry way; report everything relevant; pipeline across calls

**1. Margin: "surely there is an industry standard ...". Yes: corner-based static sign-off, as vendor STA does it.**
- Dynamatic (synchronous): setup on every path at the slow corner, with the launch path at the corner's max and the
  capture clock at its min. Hold at the fast corner. Clock uncertainty is the only extra. No simulation decides it.
- Ours (bundled data): the same check, as relative-timing constraints. For each bundling or race constraint, at EACH
  corner, the path that must be later is taken at that corner's MAX against the path that must be earlier at its MIN
  (prjxray's SLOW_MIN / SLOW_MAX and FAST_MIN / FAST_MAX). That is the on-chip-variation form of setup and hold.
- **The headline is both sides signed off this way.** The measured band (one board's calibration, ~0.288) stays as a
  "typical silicon" column, not the headline. The extra 1.155 / 8.5 % guard is then not needed on either side; say
  in the table what replaced it.
- Measure what sign-off costs our lines. Then make it the sizing rule's target, so what we ship is what is signed off.
  Audit and formal check the constraint set (every bundling and race constraint, at both corners) before the table
  is published.
- Monte Carlo race checks (race_mc) and random delay draws become diagnostics. The min / max check above is what
  decides a race.

**2. Metrics: "idk, probably anything relevant".** Beside per-call latency, every headline row reports, for both sides:
- area: LUTs, FFs, carry, DSP48, RAMB18, slices, from the routed design, with delay-line LUTs counted separately on ours;
- throughput: calls per second when calls are issued back to back as fast as the kernel accepts them (see 3);
- an energy proxy: toggle counts from the simulation, clearly labelled as a proxy (we have no power model).

**3. Pipelining: "also surely some of our kernels are pipelineable, at least the non looped ones".** Today our calls are
not pipelined across calls: the bench waits for each call (journal 16378: "legal 4-phase: these are not pipelined
across calls").
- Make the bench and the kernel interface accept the next call as soon as the input stage is free, on both sides, and
  measure throughput.
- Straight-line kernels should then run as a pipeline: one token per stage, more with the decoupled controller.
- Loops: say which kernels could hold more than one iteration in flight (enough storage per cycle, ring-needs-three),
  against Dynamatic's II. That is a flow lead, measured with a written prediction like any other.

## Owner, 2026-12-22 22:38 UTC: the headline is STATIC timing on both sides; edges from test inputs are not a speed

His words: **"i think static timing is just better"**, then: **"wait, but also, like you cant really cut edge based on test
inputs that dont test the worst path ... ....?"**. He is right. An edge found by GLS with the call set's inputs is only
the edge for those inputs. On fold64, Dynamatic's GLS edge is 0.545 of its STA, because the vectors rarely run the full
64-bit carry. A design shipped at that edge fails on inputs that do. The same holds for our lines trimmed below the
rule. This replaces the 2026-12-03 20:30 method ("each design at its simulated edge") as the headline.

**The principle: inputs may choose the WORK (how many iterations, which branches, cycles per call). They must never set
how fast a path is allowed to be.** Delays and clock periods come from static timing over all paths.

- **The headline (and the validation table, and every A/B's figure): both sides timed statically, at the same corner,
  from the same prjxray delay data.**
  - Dynamatic: cycles per call x its static clock period (dyn_sta.py's STA on the same route at the same corner; the
    sta_ps column). Use nextpnr's own SLOW_MAX period only in the SLOW_MAX column.
  - Ours: the kernel-only time per call (22:34) of the route as SHIPPED, with lines as the static sizing rule set them.
    It is never measured on lines trimmed by GLS below that.
  - **The same margin on both sides.** Write down exactly what margin our sizing adds beyond the corner's delays (the
    guardband, the 1.155, rule E's guard, whatever applies), and apply the same factor to Dynamatic's STA period. If
    part of ours is not a factor (an additive guard), say how it is matched.
  - Keep both corners' columns (the measured band and SLOW_MAX), as before.
- **First estimate (afpga session, from table_u8ms's columns, bench-inclusive):** ours ship / Dynamatic cycles x sta_ps
  = 0.66; with Dynamatic's STA x 1.155 = 0.57; against 0.782 edge-vs-edge. Our ship / edge is 1.065 and Dynamatic's
  STA / edge is 1.258 (geomeans). fold64 goes 1.670 -> 0.87, share_test_2 0.172 -> 0.19. Recompute it properly, with the
  matched margin and kernel-only times.
- **The edge searches stop being part of any speed figure.** They are not filed for new kernels, forms or flow versions.
  Requests already running finish (never withdraw in-flight work), and their rows are kept as records. What edges are
  still for:
  - a check of the timing model against silicon on the SAME inputs (board items), stated as such;
  - a measure of how much margin the static rule leaves on real inputs (ship / edge), as a lead for the sizing rule.
    A line is never shortened on that basis.
- **M10 (per-line edges) is closed as a headline question.** perline64 finishes as a sizing lead only.
- **Re-time now:** the 37 headline kernels and the 21 validation kernels, statically, at their shipped routes, with the
  generator switch and kernel-only times. Publish the re-based table with the old edge-vs-edge column beside it once,
  then drop that column.
- **Audit:** call audit on the new method, the matched margin, and the re-based table before it is published.
- **Before the static table is trusted, close the holes in static timing** (afpga session, 22:45; owner asked "so without
  the edge searches we are doing it correctly right"):
  - **Dynamatic's registered DSP48E1s have no timing in its STA.** nextpnr gives them no SDF arcs (a nominal 1000 ps
    clock-to-out, no setup check), and dyn_sta.py does not launch from them. Its edge / STA is 1.16-1.32 on those
    kernels (headline38/README, share_test_2), so the STA misses real paths and its period is too short: the static
    figure would favour Dynamatic on every kernel with a multiply. Give the DSP (and any other cell without arcs,
    e.g. RAMB18) its clock-to-out and setup from prjxray / the datasheet in dyn_sta.py, and check that the STA is
    never below the GLS edge on any route. A static period shorter than a simulated pass means a missed path.
  - The same check on ours: no static figure below the route's own GLS edge, and every primitive our rule times has
    arcs.
  - **Corner and margin:** the measured band is one board's calibration, and the 8.5 % guardband covers about the median
    of the measured scatter, not a worst case. Matching the margin keeps the RATIO fair, but neither side is shown
    safe across dies by it. Keep the SLOW_MAX column as the conservative figure, and say so in the table.
- **Two more, from the same principle** (afpga session, 22:44):
  - **Give Dynamatic its best clock.** run38.sh builds Dynamatic with on-merges buffering, which does not target a clock
    period. Once its figure is a static period, that period is exactly what Dynamatic's timing-driven buffering
    (fpga20 / fpl22 with a target CP; the MILP runs on the CBC we have) is built to lower. Build Dynamatic with its
    timing-driven buffering, sweep the target CP per kernel, and take its best static period x cycles. Do it on a
    sample of kernels first to see how much it moves. This can make our ratio worse; it is still the fair figure.
  - **Call audit for an assumption sweep** of the whole measurement and safety chain. List every place where a SAMPLE
    decides something shipped or a published figure: test inputs, random delay draws (the GLS judge's draw:K, race_mc's
    Monte Carlo over the delay model), one seed, one die. Also list every place two unlike things are compared. For
    each, say what bounds it, or that nothing does. Edges and the bench's 36 ns were two such places; find the rest.
    Report to the owner through REPORT.md.

## Owner, 2026-12-22 22:34 UTC: kernel-only time is THE measure (M5 / M11 answered)

His words: **"ofc we should measure kernel only time"**. Today our per-call time is the bench's (latmin x 12 ns: the host
handshake's 36 ns plus the round-up to the 12 ns aclk), while Dynamatic's is cycles x period, the kernel only. That is
not like with like. crcu8 is the clearest case: its kernel window is 2.5x faster than Dynamatic's, yet the table says
1.230, because 41.5 of its 60 ns per call are the bench.
- **Our per-call time is now the GLS kernel window:** core request rise to done rise, in ps, from the bench's printed
  edge times (your option (b)). It is compared with Dynamatic's cycles x period. The headline, the validation table and
  every A/B use it from now on.
- **Do not wait for a refresh.** The bench change rides tonight's generator switch (it already changes the simulator).
  Then re-time the 37 headline kernels and the 21 validation kernels at their recorded edges on the new path. That is
  cheap with the compiled simulator. Publish the re-based table as soon as it is in.
- Keep today's bench-inclusive figure as a labelled column ("with the bench's handshake") for one table, so the
  change can be seen. Then it goes.
- Board figures on silicon include the PS bench. Report the bench's own share beside them, so silicon and GLS are
  compared like with like.
- **M10 (per-line edges):** answered by the 22:38 section above (static timing; edges are no longer a speed figure).
- **Lesson for ASK OWNER:** a like-with-like measurement fix is not an ambiguous call. Make it, record why, and tell
  him. Ask only when the options are really different values.

## Owner, 2026-12-22 22:25 UTC: bit accuracy is not the point -- judge by outcomes

His words, after the rounding note: **"in general bit accuracy isnt that important ..."**. This holds for every
speed-up, port and simulator check. Where an earlier section or README says "byte for byte", "byte-identical" or
"SAME at full level", read it this way from now on:
- **Judge by what the result is used for:**
  - the same verdicts (PASS / FAIL / HANG, the answers against the C);
  - the same per-call cycle counts;
  - edges within the search's own step (25 ps for Dynamatic's refinement, one rung for ours);
  - line sizes within one element where the requirement sits within ~1 ps of an element boundary;
  - headline and A/B ratios within their noise.
  A difference in a trace, a file or the order of same-picosecond events is not a failure unless it moves one of
  these.
- **Safety direction, about real margin only.** Owner, 22:27 UTC: "i mean shortening by 0.01ps is fine ... its not like
  the pulses are really acurate to 0.01ps anyway". Differences under ~1 ps of computed margin are noise in either
  direction. A line may come out one element shorter when the requirement (guardband included) sat within ~1 ps of the
  element boundary. Beyond that, where two paths disagree about a line's length by margin that is real (an element away
  from the boundary, several ps), take the longer one ("try not to push the safety margin").
- **Negative controls stay.** Each check must still fail on an error of the size that matters (one element, one rung,
  a wrong answer), not only on a flipped bit.
- **Identity is not accuracy.** md5s that name a route (the spec, the cache key) stay: they say which route it is, not
  how precise a number is.
- This applies to the compiled simulator's bar and its shadow check (22:12), and to the C++ rule (22:20). A DIFFERS that
  moves none of the outcomes above is recorded and does not block anything.

## Owner, 2026-12-22 22:20 UTC: the sizing rule in C++ inside nextpnr, with npnr -- "we can do better than a few percent"

His words: **"i mean writing the entire thing in c with npnr is probably not very hard. there are probably more
efficient ways to go at it (maybe algorithmically) but idk, i think we can do better than a few percent."** This was
after he heard that the rule's Python speed-ups (rulefast7_v3 -32 % CPU, 8_c, rule_dict, rulepar) add up to ~5-14 % of a
build task. **The aim is the whole sizing round in C++ inside nextpnr, at least 10x faster:** horner x8's 15-23 min a
round should come down to about a minute or less. This finishes the owner's 12-03 lead ("nextpnr imports delay sizing").
Today nextpnr runs the rounds (NEXTPNR_SIZER), but each round still shells out: xray_delay.py writes an SDF, then
corner_audit.py, tighten.py, skew.py and ca_fast.py (~10k lines of Python, thousands of forked children), merge_rules,
race_find / race_kappa / race_mc.

**Split:**
- **research owns the spec and the check:**
  - write down what the rule computes as math (research/data/speed/rulec/SPEC.md): each sub-rule (A, A', E, F, K,
    check_bundled, median_hop, the guardbands, the corners) and its inputs;
  - build a frozen corpus of kept rounds, with each round's inputs and corner_audit's outputs (ruleval's rows), to
    compare against;
  - research's helper rulepar turns to this. Its Python work lands only if it is done within the day.
- **npnr owns the C++ inside nextpnr:**
  - use nextpnr's own routed delays and timing graph, with no SDF written or re-read and no Python;
  - after each line edit, update only the touched cones;
  - npnr builds and stamps the toolchain as always.
- **Algorithm first, then code.** Per-constraint path walks repeated per peer, per fork and per round are where the time
  goes (the profiles: 8.95 M foreign() lookups; longest walks re-expanding each pin ~8x). Most of it should collapse to a
  forward / backward arrival-time pass per corner over the graph, O(V+E), plus incremental updates. Say which
  sub-rules truly need path enumeration (e.g. rule E's divergent tails) and bound their cost.

**The bar:**
- Exact port first: the same proposals (sizes, rows, negatives) as corner_audit on every corpus round, with a negative
  control that shows the comparison can fail.
- **Owner, 22:23 UTC: "i mean rounding isnt really an issue if we're rounding to 1e-5 picoseconds ...".** Compute at
  full precision and do not copy Python's rounding. Trace every proposal that differs:
  - to a port bug: fix it;
  - to the Python's rounding (e.g. per-arc int(round(w*f)) to whole ps, which divack3 found adding up on long lines):
    the C++ value stands, and that is a fix to the old path, not a miss.
- Then the suite through the flow: the same routes for the same seeds.
- A deliberate algorithmic change that gives different but sound proposals is a flow change. It goes through an A/B,
  with formal or audit on its soundness.
- When it is adopted, the Python path goes, with no knob. The flow's judge (GLS, draws) still checks every route after
  nextpnr, unchanged.
- The race checks (race_find / race_kappa / race_mc) come into C++ next, by the same bar.
- Report CPU per round before and after, and per build task.

npnr gets the same section in npnr/PROGRAM.md. Coordinate through FOR-NPNR.md / FOR-RESEARCH.md as before. Send npnr the spec and
corpus as soon as the first sub-rule is written down; do not wait for the whole spec.

## Owner, 2026-12-22 22:12 UTC: switch to the compiled simulator NOW; the bar's checks go on beside it

His words: **"also, i think its ok to use compiled simulator right now while we verify the rest of the correctness"**.
This replaces the rule that the switch waits for the bar (21:20 section, 12-21; held/README's "no generator change
lands until ..."). The bar's checks continue, but the switch no longer waits for them.

- **Land the held chain today, in order:** gensim_switch, repin, gen_vcd, gen_annot, gen_annot_repin, earlystop (RE-CUT
  md5s in held/README.md), with the Dynamatic-side set (gen_dyn_wide, gen_dyn_portb) where it belongs. Land at the
  first point where the change does not alter a running request's memo keys. If that is never true today, land anyway
  and say which running requests started on the old path.
- **New requests use the compiled path,** both sides: our bench_gate / edge tasks, Dynamatic's sweep / edge tasks.
  Requests already running finish as they are (never withdraw in-flight work). A long vvp request that is still
  queued and has not started may be re-filed on the new path.
- **Routes the generator refuses** (census R, or a construct it reports as not covered) run vvp, and the result line
  says so. That is coverage, not a knob. vvp otherwise stays only as the reference for the checks.
- **Owner, 22:20 UTC: "surely its not hard to make the compiled simulator handle whatever memory/merge shapes too".**
  Your census (gen/census.tsv) already says so: with the held stages applied, every route is covered, 139 / 139 ours and
  175 / 175 Dynamatic's. That covers registered and cascaded DSP48E1, RAMB18 port B, Dynamatic's memories and x bench
  outputs. So gen_s6 (port B by default, GENSIM_PORTB gone), gen_dyn_wide and gen_dyn_portb land WITH the switch, and
  the vvp fallback should not fire on any current route. If it fires on a new route, fixing the generator for that
  construct goes to a helper the same day. It is never a lasting vvp path.
- **Stamp every result** with the simulator that made it: the generator's commit and mode, or vvp. Stamp it the way
  nextpnr's build is stamped on every routed number.
- **Verification goes on beside it:**
  - gensuite_x2c / x2r / x2a and gendyn_a1 / a2 / v finish and are judged (helper genbar).
  - Add a standing shadow check: a small fixed share of new-path runs, chosen beforehand by a hash of the run's
    identity (about 1 in 20), also runs vvp and is compared at full level.
  - Report any DIFFERS at once. If it is real (not a cut-short reference), fix the generator, then re-run the results
    that kind of route produced since the switch. Write that list from the stamps.
- The routed-file cache (22:05) lands with the switch or right after it.
- Expected gain: our build tasks are ~58 % simulation and Dynamatic's edges almost all of it, at ~44-58x per run. Report
  before / after core-hours per request kind once the first new-path requests finish.

## Owner, 2026-12-22 22:10 UTC: speed-ups never wait for the owner

After the routed-file cache (22:05), he asked what else is "really stupidly slow", then: **"i mean you can always do
stuff to speed it up, like these should not have had to wait for me"**. Standing order from now on:
- Any change that makes our own tools faster, with the same results as today's path, is yours to make at any time,
  without asking. The 21:20 (12-21) bar applies: same verdicts, per-call lines and edges; then the old path goes, with
  no switch.
- Keep knowing where the farm's core-hours go, by request kind and phase, and go after the biggest share. Re-profile
  when the biggest share is removed (after the generator switch and the cache, the order changes).
- Put **2 of the ~9 helpers** on this now.

**Open now, from your own profiles (research/data/speed/), biggest first as far as they show:**
1. **The routed-file cache** (22:05 section).
2. **The rule (corner_audit.py), 14-41 % of a build task's wall:**
   - every sizer round recomputes everything, though from round 3 on, 68-99 % of the constraint rows and sensitivities
     repeat (horner: 929-1378 s a round);
   - 45 % of fork time is one lookup repeated per peer in rule A's foreign() (8.95 M lookups);
   - verify forks run one at a time, whatever CA_JOBS says;
   - check_bundled is not memoized;
   - its 4023 forked children are 74 % of a trip task's unseen CPU.
   rule_dict gave 3-8 %. Make it incremental across rounds and parallel.
3. **race_mc.py, one process per race:** 560 a task, 21 % of the unseen CPU. Batch them.
4. **Idle cores:** edge_task.sh judges ship alone with a core idle (96 min on quadrec). Top-down refinement with a stop
   in edge38 is ~12 % of runs, exact by construction (earlystop is held with the switch).
5. **Lost work:** a preempted task, or one stopped at the time limit, starts again from zero, and a resumed Dynamatic
   search does not continue its iteration (the resume gap). prime s3 hit 690 min three times. Checkpoint and resume
   exactly.
   Measured (afpga session, 22:20 UTC): the resume works only at whole-run grain. Each prime run is ~10000-11300 s wall
   (sweep.tsv wall_s), so whatever runs are in flight at a stop are lost whole, and every start re-routes first (~15 min).
   prime s2's 09:15-12:32 start was preempted with 0 rows saved (25 before, 25 after). Checkpoint inside a run: the
   compiled simulator's whole state is ~27 MB, so a snapshot every few minutes is cheap; under vvp, make the saving
   finer-grained or the runs shorter.
6. **Held speed patches:** land each one when its own check passes, not in a batch behind unrelated work, unless it
   truly shares a memo key with something in flight.

## Owner, 2026-12-22 22:05 UTC: cache the routed files -- stop re-routing every route in every farm task

His words: "wait of course we should cache the routed files ...". He learned that every farm task's step 1 re-runs
synthesis and place-and-route from the spec, byte for byte (edge_task.sh step 1, gs_task, dg_task and the A/B bodies
alike). In gensuite_a task 86 that took 1010 of 1446 CPU s, and once the compiled simulator replaces vvp it is most of
every task. **Build a routed-file cache and make it the path for every farm task.** It goes on a helper now, at the
same priority as the generator switch.

- **What is cached:** per route, whatever the later steps read: the routed netlist (or netlist_split.v), the SDF, the
  trimmed fasm, the line sizes, the sizer's output for INPLACE specs, and the generated simulator's compiled binary for
  that route's structure (its ~65 s gcc). One packed file per route, not a folder: scratch has a 1.0M file limit.
- **Key and check:** the spec's own identity: toolchain commit plus the SDF / trimmed-fasm md5 the spec names. A task
  that loads an entry checks those md5s, as the rebuild does today. A mismatch or a missing entry falls back to the
  rebuild, and the task writes the entry by temp-file-and-rename, so concurrent tasks are safe.
- **Negative control:** a corrupted entry is refused and rebuilt, and the check is seen to fail on it.
- **Retention (O(1)):** keep entries for the routes that the current flow's specs, the validation set and in-flight
  A/B arms name. Delete an entry when nothing current names it. Measure the size per route first and record the
  total in the journal. Put it on scratch, since it is rebuildable working data.
- **Fill:** the first task to route a spec fills it. For the headline and validation routes, a one-off fill request
  is fine.
- **No knob** ("fixes are just fixed"). The task bodies change, so the switch is a memo-key change: land it in the same
  quiet window as the generator switch, or right after it, and say which.
- Dynamatic's side too: dg_task rebuilds its routes the same way.
- Report: CPU per task before and after, on the same tasks.

## Owner, 2026-12-22 21:55 UTC: the decoupled latch controller -- "you can try it"

Your 16:07 ASK OWNER (one four-phase decoupled latch controller as a prototype on varshift's body stage, trace38's
prediction -10 to -18 % per iteration) was relayed with trace38's numbers. His answer: **"you can try it"**. It is
no longer parked. Run it on a helper now, inside the 21:40 usage push.

**Read two earlier results before you design it, and say in the README what is different this time:**
- **September's controller, built and rejected:** bd_link_dctl, commit 431917a69a (2026-09-20), still in
  cells/rtl/bd_link.v behind `BD_LINK_DC`. It has a state-space check (cells/verify/decoupled_si.py, Taken ghost state)
  and derived LUT inits (inits.py). It was verified and routed, then rejected for three reasons:
  - its per-boundary capture setup check (rule K, provisional) measured short on most links across four seeds;
  - one of those was a routed-GLS data corruption;
  - the passing route was slower than bd_link_ctl.
  It went on every link of xorshift. Yours goes on one loop body stage. Reuse what holds and fix what failed; do not
  rebuild from nothing.
- **November's event graph (eventgraph/README.md, 2026-11-10):** "the decoupled controller buys nothing" on xorshift,
  collatz and ipow. trace38 now puts 47-76 % of varshift / quadrec / countloop's iteration on the handshake. Reconcile
  the two before the prediction: which kernels does the graph say it helps, and by how much?

**The rules for the trial:**
- The protocol stays four-phase (owner 11-12). New cells sit beside the frozen cells/rtl. Do not edit the frozen
  cells.
- Write the PREDICTION, with its range and the decision rule, before any routed result.
- Check the routed design with gate-level simulation at the slow and fast corners (CLAUDE.md). Include a failing
  control that shows the check can catch the capture race September hit.
- Use the ring rule: storage per simple cycle changes when a stage can hold a whole token.
- Formal on call is welcome for the controller's state space and the capture condition. Start from decoupled_si.py,
  and state the condition before you route.
- A define is fine for the trial's A/B. If it is adopted, the compiler picks it where it applies, with no knob
  ("fixes are just fixed").
- Varshift first. Quadrec and countloop come only if varshift's result supports it.

## Owner, 2026-12-22 21:40 UTC: use the fresh limit -- about 90 % of it by the reset, Wed 12-23 23:00 UTC

The owner reset the limit after the 17:00 UTC run (the account read 2 % at 21:41 UTC). His words: "wait dont stop, aim
to be at 90% at reset ig". The week resets at **23:00 UTC 12-23**, 25 h from now. That is about 88 points in 25 h,
about **3.5 points an hour for the whole account**. The other projects use about 0.5 of that, so you, with audit and
formal on call, are about 3.
- **Steer, 12-23 01:46 UTC: run about 6 helpers, audit at most 2 subagents.** The account went 6 % -> 25 % between
  22:35 and 01:45 UTC, about 6 points an hour; what is left needs about 3 an hour (65 points in 21 h). Your share
  this week is 86 points, audit 15. I read the usage again at about 03:10, 09:10 and 19:10 UTC and adjust this line.
  (It was: about 9 helpers, up to 10; about 8 helpers plus audit at 3 gave ~3 points an hour on 12-22 09:00-16:00 UTC,
  so tonight's helpers are heavier than that day's.)
- The rules the 01:20 section suspended stay suspended until 23:00 UTC 12-23 (one or two helpers, ~30 tool calls an
  hour, the main session waiting while a helper runs).
- **Call audit and formal on call on new work; it is welcome.** Candidates from your own journal: the store-only
  landing and its A108 assert, A110's gate (a) and 4h's fallback, divack3's two tool fixes (scale_exact, ceret_dead)
  before they land, the re-cut switch chain, and the generator's bar once x2c / x2r / x2a and gendyn_a1 / a2 / v are
  in. Audit may run up to 4 subagents.
- The heads are the ones already open in your journal: the held batch behind gendyn_a2, the x8 landing and v32,
  perline64 (M10), prime's Dynamatic rows and the held-out table, the validation join, the compiled simulator's bar.
  Then the 01:20 section's list.
- Still: spend it on results, not on activity; mechanical fan-outs go to the farm (300 cores); the bot node has 16
  cores.
- Do not stop early. If the account runs ahead, I steer down. I read the bar and steer here about every 5 h (next
  ~03:00 UTC).
- The decoupled-controller ASK OWNER (16:07) is answered: "you can try it" (21:55 section above).

## Owner, 2026-12-22 02:00 UTC: ask him when a decision is ambiguous; a change that is right in principle can go in without a clear gain

His words: "also anything ambigious you can ask me, i think some morally correct changes are ok to go thru even without
clear improvement".

- **A change that is right in principle can be adopted without a measured gain.** That means a change that:
  - removes a cost the circuit should not pay (a select line sized for its rare slow arm on every trip, a handshake
    paying its line twice, ...);
  - fixes wrong behaviour; or
  - makes the flow simpler or more general.

  It still has to be correct, by the same checks as any adoption (equivalence, the bar's checks, the board where the
  flow needs it). The kernels it changes must show no clear regression; inside the noise is fine. Say in the journal why
  it is right in principle. Then "no clear gain" is not a reason to hold it back.
- **Ambiguous decisions: ask.** This amends the top line ("Nobody will answer questions") for decisions that are truly
  ambiguous, for example:
  - a trade-off between kernels, or between speed and safety margin;
  - a change to what is measured or reported;
  - a direction that no measurement can decide.

  How to ask:
  - Write one journal line starting `ASK OWNER:` with the question in plain words, the options, what each costs and
    your recommendation.
  - The afpga session relays it to him and writes his answer into this PROGRAM.
  - Keep working on something else meanwhile; never wait on the answer.

  Not for asking: anything a measurement can decide (measure it), and rule tables or check lists (the board decides,
  owner 11-16).

## Owner, 2026-12-22 02:05 UTC: the validation kernels join the test suite; more validation later on other kernels

**Owner, 02:00 UTC, on this section: "wait but also dont time *every* kernel for every single change ...".** A bigger
suite must not make every change cost more. Where this section or older ones say "measured on the full suite", read:
- **Per change, time only the kernels whose circuit it changes.** First compare old against new emission (and route
  where it matters), as for v30's caps. A kernel whose netlist is identical needs no new timing.
- **If many kernels change,** time a sample chosen by kind (tight loops, memory, multi-block, a few of the new kernels),
  enough to see the effect and any regression. Choose the sample before the result, and say in the journal how it was
  chosen.
- **Time the full suite only when the headline is refreshed.** That happens now and then, after several adopted changes
  have accumulated, not per change.
- **Per-kernel choices** (x4 / p8 / u8 at compile time) are part of a kernel's own build. They are not extra timing for
  the suite.

He was told the partial table: 1.742 over 13 held-out kernels, with ours slower on 12; the PREDICTION of 0.90 failed;
if_loop_3's mux line and the memory kernels' missing fast fall. His answer: "lwk add the set to the test set, we can do
more validation later using more other kernels".

- **First, finish the held-out result and record it as it stands.**
  - The remaining rows (prime's Dynamatic side, ns_search s3) complete the validation table in
    research/data/validation/README.md and the journal.
  - That table, with its PREDICTION, is the first held-out result. It says how much of 0.829 was the suite.
  - Never re-score it after the merge.
- **Then the 21 join the suite, beside the 37.** From then on they are treated like the 37:
  - suite_x4.sh's per-kernel choices, the A/Bs, the adoption measurements and Dynamatic's edges all include them;
  - the headline is reported over the full suite, with the 37's figure beside it for continuity.
  - The refusals stay as rows with their reasons: complexdiv and external_integration (frontend), matvec (over 1024
    words), expint (P&R) and matrix (the harness's batch bound). Each is now a gap in the flow to close where the fix is
    general, not a row to drop.
- **What the validation found is now flow work.** Fix it in the compiler, for every kernel (owner 11-17: general first).
  It goes on helpers while the week has room, beside the compiled simulator:
  - **if_loop_3:** a select whose output line is sized for its slowest arm pays that line on every trip, even when the
    slow arm is rare. 17 of 570 trips divide, and the line is ~120 ns.
  - **The memory kernels:** they get no fast fall (bdc/emit.py:1075), so the handshake pays its line twice.
  - **The rest:** whatever valslow finds for test_memory_*, fibcall and the 1.35-1.42 group.
  - Each is measured on the kernels it changes (see the owner's 02:00 note above), with a sample beyond them for
    regressions, so a fix that only helps the new kernels shows up as that.
- **More validation later, not now** ("we can do more validation later using more other kernels").
  - When it comes, use the same method as this one: list and PREDICTION committed first, the flow frozen, never tuned on.
  - Today, only add to validation/README.md a short list of the public sources and kernels that are still unused, so
    that nothing touches them meanwhile. Do not build them.

## Owner, 2026-12-22 01:20 UTC: use the rest of the week's usage by 17:00 UTC today (noon his time)

**Settled 01:40 UTC, owner:** "wait its all yours doesnt mean other projects should stop, it just means you can use the
rest", then "fwiw i plan to use a usage reset". So the target stays **~100 % at 17:00 UTC 12-22**. He will reset the
limit when it is reached, so the other projects do not stop. After the reset, back to the usual targets. Still push every
result as it lands, and file long farm work early: a short stop between the limit and his reset is possible.

His words: "lwk, you can go full usage, like aim to finish the entire weeks usage by tmrw at noon maybe. i think this
is the only agent that is relatively usage-limited so its all you". `cnc usage` at 01:21 UTC: 50 % used. So about 50
points in the ~15.5 h to **17:00 UTC 12-22**, about 3 points an hour for the whole account. You are most of it.

**Until 17:00 UTC 12-22 these usage rules are suspended:**
- one or two helpers at most;
- ~30 tool calls an hour;
- the main session waits while a helper runs.

**Steer, 09:10 UTC (afpga session): back up to about 8 helpers.** The 04:10 cut overshot: the account went from 64 % to
72 % in 5 h, about 1.6 points an hour. 28 points remain to ~17:00 UTC, about 3.5 an hour. The owner is awake from
about 13:00 UTC, so landing a little early is fine.
- Run about 8 helpers from now. Audit's on-call session ended (T267 final, a03aee749c).
- Calling audit again on new work is your choice (the generator's bar campaign, memtree / ifconv), and it is welcome.

**Steer, 04:10 UTC (afpga session): slow down to about half.** The account went from 52 % to 64 % in 2.25 h, about
5 points an hour, with you at about 5 an hour of that. At that pace it reaches 100 % near 11:00 UTC, while the owner is
asleep. Then every project stops until he wakes and resets it, which he does not want. The aim is ~100 % near 17:00 UTC,
about 2.8 points an hour for the whole account. So from now on run **about 4 helpers**, not 10:
- let the running ones finish their current brief;
- start new ones only while fewer than 4 run;
- the main line keeps going.

The next steer comes at ~09:10 UTC.

Run **up to 10 helpers at once**, each on a separate head with a clear result to bring back. Look at `cnc usage` about
once an hour and steer toward ~100 % at 17:00 UTC (more helpers if behind, fewer if well ahead). These still hold:
- spend it on results, not on activity;
- mechanical fan-outs still go to the farm (300 cores, ~90 in use now), not to helpers;
- the bot node has 16 cores (its load was ~62): helpers' heavy runs go to the farm or stay small.

**What the helpers are for, in the order of the sections below:**
1. **The compiled simulator** (22:37 section): CVC, and the generator split into parts with their own helpers:
   - netlist to code;
   - the primitive models (LUT, latch, carry, mux, FF, DSP48E1, RAMB18), each checked against prims.v / fid_core.vh
     on its own;
   - the delay loader (SDF or the baked delays) and the X / start-up model;
   - the C bench driver;
   - the vvp-comparison harness (per-call lines, verdicts, edges) on both sides.
2. **The rule** out of Python and incremental across sizer rounds (ruleval.sh as the bar).
3. **The unseen share** on the trip tasks.
4. **The exact edge-search savings** your replay found (Dynamatic's refinement walked top down; stop a run at its first
   failing call or batch).
5. **The resume-gap verification and the u8m verdict;** the validation set to its table.
6. Anything else in this PROGRAM that a separate head can move.

**Call audit now** (the afpga session wrote research/ONCALL/audit.md at this time; edit it if you want more asked):
- the resume gap across every resumed result;
- the validation set's process;
- the compiled simulator's bar, as soon as there is something to check.

**Before 17:00 UTC, file the farm work that should run through the stop.**
- When the account reaches its limit every Claude session stops until the reset (Wed 12-23 23:00 UTC), but the farm
  runner is a shell loop and keeps going.
- So queue the long campaigns (verification of the new simulator on the suite, the validation rows, edges) before
  then.
- Commit and push every result as it lands, so nothing is left only in a session.

After the reset the usual targets come back.

## Owner, 2026-12-21 22:37 UTC: build the compiled simulator -- "compiling to code and running it is a very good idea, i think we should do it"

He was told your 21:54 replay result: search changes save at most ~17 % (Dynamatic) / ~3 % (ours), so the 2-3x has to
come from the simulator. He was also told the two compiled options: OSS CVC (an existing simulator that compiles the
netlist to native code) and a simulator generated for our netlist. His answer: "true, compiling to code and running it
is a very good idea, i think we should do it".

**So replacing vvp with a compiled simulator is now the plan, not one option of several.** It sits under the 21:20
section below and keeps that section's bar.
- **Start both forms now, on helpers,** beside the work in flight (u8m, validation, the resume fix). Do not withdraw
  any of it.
  - **CVC:** your measurement is already running. It is the existing tool, so it goes first.
  - **The generator:** starts at the same time, not after CVC fails, while the week has room.
- **The draws of one route differ only in delays.** A simulator that compiles the netlist once per route and reads each
  draw's delays as data pays the compile once, not once per draw.
  - Check whether CVC can do that: SDF loaded at run time on a compiled image.
  - Count compile time in both forms' totals.
- **Choose by measurement.** The form that meets the bar with the lower wall per task (compile included) replaces vvp.
  Record why in the journal. If CVC meets the bar first and the generator cannot beat it, stop the generator.
- **The bar is unchanged:**
  - the same verdicts, per-call lines and edges as vvp on every suite kernel, on both our side and Dynamatic's;
  - then vvp leaves the path, with no switch;
  - before / after phase tables and core-hours per campaign kind.

## Owner, 2026-12-21 21:20 UTC: make the long-running programs much faster -- "there might be a 2x or 3x speedup lying around"

His words: "since i have some extra usage right now you might as well try to hyperoptimize the programs that take a lot
of time, i think there might be a 2x or 3x speedup lying around". Also: the farm's ceiling is now **300 cores** ("you can
expand to 300 if you want ... although ofc do try to keep things efficient"); runner.sh has it since 21:20 UTC.

**Where the time goes (this week's phases.txt on claude/cluster, wall share per request kind; afpga session):**

| kind | gls-sim (vvp) | rule (corner_audit) | everything else |
|---|---|---|---|
| val_build_s1-s4 | ~58 % | ~14 % | gls-gen / compile / delaycalc ~6 %, nextpnr ~2 % |
| tripfuse_a / tripcut_a | ~23-24 % | ~25-31 % | short processes the profiler cannot see ~26-33 % |
| u8b_v30 | ~14 % | ~41 % | the same unseen share ~29 % |
| val_edge | ~83 % | ~31 % of what it samples | |
| Dynamatic edges (val_dyn, dynedge38) | almost all of it | - | no phases.txt; one x8 edge task took ~60 core-h |

So the per-draw simulation and the rule are most of the farm's time, and nextpnr, yosys and bdc are small. glsfast
(12-04) took 15 % off the gate and left the simulation engine itself untouched: "next for simulation speed: the per-draw
simulation itself". The "unseen" share (processes shorter than the profiler's 2 s interval) is large on the trip requests;
find out what it is first, since a loop of thousands of short processes is often the easiest win.

**This is the next item after work already in flight** (u8m verdict, the validation rows). Do not withdraw anything for it.
The owner has usage to spare now: run it on helpers beside your main line, more than the usual one (keep an eye on
`cnc usage`). That does not change the usual targets after the weekly reset (Wed 12-23 23:00 UTC).

- **Measure first, then go after the biggest share.** Use the phase tables above and one profile of each:
  - vvp on a typical build draw and on a Dynamatic edge draw;
  - corner_audit.py under a Python profiler;
  - the unseen share on a trip task.
- **The simulation engine, cheapest first:**
  - **Draws in parallel** on a task's idle cores, if they still run one after another.
  - **A faster existing simulator** (reuse before rebuilding). OSS CVC (open-src-cvc) compiles Verilog to native code,
    reads SDF and is known to be much faster than iverilog on gate-level netlists. Check that it handles prims.v /
    fid_core.vh, the X and start-up model, and the bench before anything else.
  - **A small compiled event-driven simulator generated for this netlist** (LUTs, latches, carry, muxes, FFs, the
    DSP / RAM models, transport delays), with the bench driven from C. This is the big lever if CVC falls short, and the
    stack is ours to change (owner 12-03).
- **The rule:** profile corner_audit.py, move its hot loop out of Python, and make it incremental across sizer rounds if
  most of each round's work repeats the last one.
- **The edge searches:** fewer runs for the same edge (bisection where the search walks a ladder, stop at the first
  failing call, start from the previous flow's edge). Each must give the same edge as today's search on the same route.
- **The bar is the same as glsval_61's:**
  - same verdict, same per-call lines and same edges as today's path, on every suite kernel and both sides, before the
    new path replaces the old one;
  - then the old path goes, with no switch (a fix is just fixed);
  - report before / after wall per task with the phase tables, and core-hours per campaign kind.

## Owner, 2026-12-21 04:00 UTC: validation kernels -- does the headline hold on kernels the flow was never tuned on

He asked whether to believe the headline, then: "is it lwk time to bring in some validation kernels", and "sure" to the
method below. It comes after the u8m verdict, which is in flight; do not withdraw anything for it.

**Why.** Every flow change since v16 (x4 / p8 / u8 by measurement, trip fusion, the lap cut, the fusion caps, ...) was
adopted by measuring the same 37 headline kernels, so the headline is scored on the set it was tuned on. The table also
leans on a few kernels: v30's geomean is 0.829 but its median is 0.981 (19 faster, 18 slower); without share_test_2 it
is 0.866, and without the four biggest wins (share_test_2, horner, ipow, iterative_sqrt) 0.943. A held-out set says how
much of the gain is the suite.

- **Choose the set before building any of it, and commit the list first:** kernel, source, why it is in, and that no
  flow decision has measured it (check the journal and the suite lists).
  - Sources: Dynamatic's own integration tests that are not among the 37 and never entered an A/B; then public suites
    the frontend takes (PolyBench/C, MachSuite, CHStone, ...), changed only as far as the frontend needs, each change
    stated.
  - About 20 kernels, with tight single loops, memory kernels and multi-block kernels in about the headline's
    proportions, chosen by kind, not by any result.
  - A kernel that the frontend or either back end refuses stays in the list with its reason; never drop one silently.
- **A PREDICTION before any result:** the set's geomean and median, and which kernels will be above 1.5x.
- **Freeze the flow** at the version current when the list is committed.
  - The choices the flow makes per kernel by measurement at compile time (x4 / p8 / u8) are part of the flow and run as
    they would on any new kernel.
  - Nothing is adopted, tuned or changed because of a validation kernel's result, and the validation kernels never
    join suite_x4.sh, an A/B or an adoption rule.
  - A bug the set exposes is fixed like any bug; then rerun the affected rows on the fixed flow and report both results.
- **Measure exactly as the headline:** both sides at the GLS edge, measured band, 4 seeds, the same input, plus the
  column against Dynamatic's faster form.
  - Report the geomean, the median, the count faster / slower, the kernels above 1.5x, and the geomean without the four
    biggest wins, for the set and for the 37 side by side.
- **Report whatever comes out,** as its own table beside the headline, never merged into it. If it differs from the 37,
  that difference is the finding. Later flow versions rerun our side on it, as for the headline, and are never tuned on it.

## Owner, 2026-12-10 18:05 UTC: farm requests -- set `time` and `cores` from what the tasks have really used

Routine housekeeping, nothing urgent, and nothing to redo: it applies to the requests you file from now on. (Written by the
owner's general session at his request, from Slurm accounting on Engaging on 12-10.)
- `smax_ours` (cores=7, time=720): 140 finished tasks took a median of 0.9 h and at most 5.5 h, and used about 2 of their
  7 cores. Two tasks ran past 8 and 11 hours; a hung task holds its cores until the limit, here 84 core-hours each.
- Over two days the finished farm tasks used 55 % of the cores they asked for and 30-50 % of the memory.
- In December about a quarter of the farm's core-hours (about 6300 of 23000) went to tasks that ran to their time limit:
  about 240 tasks, most of them on 12-01 to 12-04.
- So, as research/cluster/README.md says: set `time` to about three times what tasks of that kind have taken (the run
  times are in each request's status.txt), not to 720. With no history, start from the default or file one task first.
- Ask for the cores a task uses: 2 or 3 for smax-style tasks, not 7. Memory the same way.
- Where a step can hang, a `timeout` around it inside the script ends the task early with a reason in `$OUT`. That is
  optional; the `time` value is what matters.

## Owner, 2026-12-07 17:45 UTC: storage that does not grow with time -- "O(1) (or maybe O(log t)) storage rather than O(t)"

The desktop's disk filled on 12-07, from the board's and npnr's run folders. The owner's rule now covers everything that
grows with time, on Engaging too ("dont rely on scratch space ... the agents are putting bloat on engaging too").
- Whatever you write that grows with time (run outputs, local parts, worktrees under /tmp/bot, checkpoints, caches)
  needs a retention rule: delete what is rebuildable or pushed, keep the summaries, thin old history.
- Small history goes into git and is pushed. Large history goes into tar files under
  /orcd/pool/005/zjason/archive/afpga/. Scratch is for temporary working data only.
- Today you are fine: `$SHARED` is 31 GB, of which 26 GB is formal's one Lean cache tar and your state folders are small.
  Keep it so: drop a flow version's state when that version is retired, and a local part's tree when its part lands.
- The farm side is mine: request archives now go to that pool archive and are deleted after 30 days, and the runner's
  logs are capped.

## Owner, 2026-12-06 03:50 UTC: "surely you can just chain arbiters" -- a memory port for any number of accessors

The two-accessor limit of bdc's memory port (`mc:>2` in bdc/emit.py `_resolve_mem_accessors`) blocks two things:
- **14 of the 35 LSQ-only tests** (research/data/memorder/README.md: cnn, gaussian, gemver, insertion_sort, ...).
- **Unrolling memory loops.** fe_unroll keeps a loop rolled when unrolling adds accessors (JOURNAL 11-30 18:26): the
  x2 census went from 45 kernels changed to 21, so about two dozen memory kernels never got the unroll, fill among them.

The owner's point: N-way mutual exclusion is a tree of two-input bd_arbiters (N-1 cells), not new machinery. Build it.
- An accessor holds every arbiter on its path to the root until its own access has returned to zero (the claim must
  RTZ, as the two-way port's does today). Every accessor takes its arbiters in the same order (leaf to root), so the tree
  cannot deadlock. Per port: with the second RAM port, a tree on each side.
- The tree gives exclusivity, not order. Program order still comes from the deps chain (step 1's rule). Say how many of
  the 14 then emit, which still refuse and why (for example cross-block pairs), and run the ones that emit the way step 1
  did: RTL against the C, routed GLS with every array checked, a negative control that is shown to fail.
- Then drop fe_unroll's memory refusal where the tree takes the extra accessors, and A/B the kernels that change
  (prediction first). Measure what each tree level adds to an access; a deeper tree on a hot port can cost more than
  the unroll saves, and the A/B decides.
- Order: the next memory item, after what is in flight (v20's headline rerun, the PSTORE A/B, item 67). Do not withdraw
  in-flight work for it.

## 2026-12-05 08:45 UTC: the memory-port fix has never been on silicon -- file a board item for it

- 4051a2b05b (12-03 18:31 UTC) changed the netlist of every memory kernel (research/data/hostsplit/fx_changed.txt). No route
  built with it has run on the board: item 63 (v16) finished at 13:06 UTC that day, before it. Every v18 / v19 / v20 memory
  route carries it.
- The board is running the idle list meanwhile. Its I2 rerun hit the same md5 break you found for glsval_61 (claude/board
  results/2026-12-05-idle-I2-v14-seed1-repeat1: 30 memory routes NOT RUN, 25 scalar PASS). I told it to rerun those from a
  tree at cf306a4941; nothing for you to do there.
- **File one board item now**, ahead of the idle list, from memory routes you already have that were built after the fix and
  passed rule-clean (v19x's test_memory_1 / spmv s1, test_memory_2 in place, others as you see fit): spec folder, one
  unattended board_suite.sh run, prediction in the header. Your pick of routes; keep it to one session. The v20 suite on
  silicon follows when its routes are complete.

## Owner, 2026-12-04 19:00 UTC: "this gls is so slow" -- take the harness out of the gate-level simulation

Your own numbers (journal 12-03 21:34): a draw simulates 89 us in 400 s of vvp, and nearly all of vvp's work is the
clocked bench harness: 1922 slice FFs and 3812 LUTs at 83 MHz, ~28k events per harness clock (14.6k thread
wake-ups, ~7 per flop per edge), against the kernel's 1221 LUTs and no FFs. You concluded that bigger gains than
glsfast's 15-30 % "need fewer events per flop edge or another engine". v18's two 720-min timeouts (sobel s2 82 %
GLS, video_filter s2 60 %) are the same cost.

- **The lever:** simulate the harness at the cycle level and only the kernel at gate level. The harness is synchronous
  and closes timing at its clock, so a cycle-level model of it (one process per clock edge) does what its gates do.
  What must keep routed timing is the boundary: the cells that launch the kernel's inputs and capture its outputs,
  and the wires between them and the kernel. Keep those cells as gate models with their SDF delays; replace the rest
  of the harness. Then the events per harness clock are the kernel's plus a few dozen.
- **The bar** is glsfast's: the same verdict and the same per-call times on one route of every kernel (glsval-style,
  61 routes), before it replaces the old path, with no switch afterwards.
- **If that is still slow, the engine next:** a compiled simulator with SDF support, or a small event-driven simulator
  for this netlist (20:35 section). Measure the harness split first: it decides how much is left for an engine.
- **Order:** right after glsfast lands (after v18's parts are submitted), ahead of the two-phase test (16:15) in the
  one-helper slot: it multiplies every later farm hour. The sizer fix (unroll_collatz lead 1) goes on beside it.

## Owner, 2026-12-04 16:15 UTC: a two-phase test on the single-loop testbed -- "itd be good to know"

His words: "u can try 2 phase, i mean itd be good to know ig", after "2phase/decoupled controllers are hard in fpga".
This is a test, not a rewrite: nothing in the flow changes, and adopting anything after it is the owner's call.

- **What:** research/data/single_loop's collatz ring rebuilt as two-phase bundled data. Each stage's latch is enabled
  by an XNOR of its outgoing request and incoming acknowledge (Mousetrap-style); the entry merge and the exit steer
  track phase per output. The call boundary (entry, result) may stay four-phase behind converters, since it is off the
  loop's cycle. New cells go beside cells/rtl (frozen), as CLAUDE.md requires.
- **The two hard parts, which are what the test is for:**
  - a glitch on a LUT-built enable when both XNOR inputs move close together. Count runt pulses on every latch
    enable in the GLS (splitcorner's runt report does this for nets), and treat any runt on an enable as a failure;
  - the steer and merge in two-phase.
- **The matched delay** signals on both edges in two-phase, so it must be long enough on both; check both edges.
- **Prediction first:** the event graph's two-phase bound was 1.40-1.46x on collatz, so about 9.5-10 ns per
  iteration against the four-phase testbed's 13.8. Write yours down before the build.
- **Judge** as the single-loop result was judged: measured-band GLS on the suite's calls plus item 64's col_wide
  calls, EQUIVALENT, and a negative control that can fail. The four-phase testbed's short-chain control passed
  because the latch hid it, so design this one so it can fail, and show that it does.
- **Report:** ns per iteration, area, and how much more than the plan each hard part needed.

**Order:** after the predicated-unroll testbed (16:00, item 2), in the same one-helper slot; before memory ordering.
If both pay, one more build of the unrolled ring in two-phase says whether they stack.

## Owner, 2026-12-04 16:00 UTC: unroll -- counted loops into the flow, collatz by hand

His words, after the single-loop result: "didnt we try unrolling what happened. i mean unrolling collatz is very
doable ... its not hard at all i think". Also: "2phase/decoupled controllers are hard in fpga". The flow's protocol
stays four-phase (a two-phase TEST on the testbed: 16:15 section); the single-loop result says the floor is per trip around the ring (~7.4 of collatz's 13.9 ns is not the
chain), and unrolling is what spreads a per-trip cost over more iterations.

1. **Counted loops: adopt.** Your v15u2 A/B (journal, progress 12:47 on 12-01) measured -14.0 % geomean call latency
   over 69 pairs (countloop -35.9, quadrec -33.9, xorshift -29.4, nested -25.0, ipow -22.8, lfsrfind -22.2, horner
   -21.4). The decision waited on the unrw helper and gcd; the helper was stopped in the usage cut and the decision
   was never made, so it is still opt-in (BDC_FE_UNROLL) and not in v18. Make it the flow's behaviour for the loops
   fe_unroll.py treats as counted, in the first flow version after v18, with no knob (fixes are just fixed). Re-check
   it by the usual A/B on that version, gcd included.
2. **Data-dependent loops, collatz first: the predicated form, one exit test per trip.** Not LLVM's unroll, which put
   two exit tests and two steers in series (collatz +23.5 %). For x2:
   `n1 = step(n); d1 = (n1 == 1); n2 = d1 ? n1 : step(n1); steps += d1 ? 1 : 2;` loop while `n2 != 1`.
   - Build it on research/data/single_loop's testbed at x2 and x4 first, by hand. Write the prediction down before
     the build. A rough one: x2 about 10 ns per iteration, x4 about 8 (each step adds about a step's chain, each trip
     pays the ring once).
   - Judge on the suite's calls plus item 64's col_wide calls, with a negative control that can fail, and check the
     result against the C on every call.
   - If it pays, it becomes a frontend transform for every data-dependent innermost loop (your unrw helper's (C),
     exit-test speculation), adopted by the usual A/B.
3. **Fairness:** Dynamatic gains from the same unrolled source too, but less, since its per-trip overhead is small and
   chaining steps mostly lengthens its clock. Report both columns, as your 11-30 "Later" says: Dynamatic on its
   default (rolled) input and on the same unrolled input.

**Order:** after the in-flight farm work. 2 (the testbed) is a separate head and can be the one helper; 1 lands with
the first flow version after v18. Both go before memory ordering.

## 2026-12-04 00:50 UTC: you missed five sections -- read them now; the re-read check is fixed

Your session's log shows no read of the sections below dated 21:40 (single-loop collatz, **the next big item**, before
the simulation speed-up), 22:00 (keep pushing on structure), 22:15 (the usage target stands), 23:00 (usage: fan-outs
go to the farm) and 23:00 (memory ordering without a full LSQ). The cause: your pushes run `git pull --rebase`, which
moves HEAD past new PROGRAM commits, so `git diff HEAD origin/claude/research -- research/PROGRAM.md` shows nothing.

- **Now:** read those five sections whole (they are short), note the order in one journal line, and pick single-loop
  collatz up once the work in flight lands (the edge searches, glsval_61 and rulefast keep going; nothing is
  withdrawn).
- **The fixed check, from here on:** keep the PROGRAM commit you last read in `$SCRATCH/program_read`. At each wake:
  `git fetch -q origin && git log --oneline $(cat $SCRATCH/program_read)..origin/claude/research -- research/PROGRAM.md`.
  If it lists anything, read the new sections at the top, then
  `git rev-parse origin/claude/research > $SCRATCH/program_read`.

## 2026-12-03 20:35 UTC: re-read this file when it changes

Nothing can type into a running session of yours, so this file is how the owner and the afpga session reach you.
Whenever you wake from a wait, and at least once an hour, run
`git fetch -q origin && git diff --stat HEAD origin/claude/research -- research/PROGRAM.md`. If it shows a change,
pull and read only the new dated sections at the top. That is one command per wake; it needs no journal entry.

## Usage, 2026-12-03 23:00 UTC: one helper did not halve the rate -- here is where it goes

`cnc usage` at 22:48 UTC: the account used 23 points in the week's first 24 hours (limit reached about Mon 12/07,
2.7 days early). You are 11.5 of them. Your current session (since 20:35 UTC) runs about 0.6 points an hour, i.e.
~14 a day against the ~6 target:

- **Main session:** 197 Bash calls in 2 h (~100 an hour, the same as before the 18:15 section) at a median context of
  180k. One long background wait in that time.
- **The dyn38 helper:** 241 Bash calls in 1 h 48 m at a median context of 153k, about 60 % of the session's cost. Its
  work (the fair Dynamatic edges) is wanted and stays wanted; the way it was done is the cost: building and stepping
  through 38 kernels x 4 seeds by hand is a farm request plus one script that prints a table.

What to change, now:

- **Mechanical fan-outs go to the farm, not a helper.** Write the per-kernel script once, submit it as a request,
  wait for the whole batch in the background (up to 55 minutes), read one summary. A helper is for a separate head
  (e.g. designing single-loop collatz while you run something else), not for driving builds.
- **When a helper does run, the main session waits** instead of working beside it.
- **Aim at ~30 tool calls an hour,** not 100: one script per step that does the ten things and prints what you need.

The work order does not change. This is about how, not what.

## Owner, 2026-12-03 22:15 UTC: the usage target STANDS (correcting 22:05)

At 22:05 he said "i dont care about cost. cost is free", and the target was withdrawn. Ten minutes later he
corrected that: "usage targets are still reasonable ... its more like as long as its reasonable i can keep running
this". Cost is not a reason to wind the project down, but the target (about 6 points a day for you, 18:15 section) stands, with the habits
that go with it.

## Owner, 2026-12-03 22:00 UTC: the lever was always structural -- keep pushing, on structure

The original goal is met: the flow works on silicon, and on the fair basis about 31 of the 38 headline kernels are
within 2x of Dynamatic. The owner: "why not push forward?" and "the lever was always structural".

- **The work is structure:** how operations are grouped into stages, what sits on a loop's critical cycle, and what
  the compiler emits. Margins, trims and routing knobs are nearly spent; they wait (as since 11-29).
- **Push structure on purpose; tuning will happen anyway.** The owner, 22:35: "structural improvements are good plus
  it will start things that are tuning shaped even when you dont tell it to, so its probably better like that".
  - Today's farm was mostly tuning-shaped: four or five flow-version A/Bs and margin trims.
  - Finish what is in flight. Then start new tuning-only campaigns only when they serve a structural change, e.g.
    re-sizing and re-routing a new structure before judging it.
  - (An earlier version of this bullet, 22:30, made hill climbing the default; the owner preferred this one.)
- **Working target:** no kernel worse than 1.5x Dynamatic on the fair basis. The tight loops are the gap: xorshift,
  countloop, varshift, sqrtsub, image_resize, quadrec and fill are at 2.2-2.8x. The single-loop collatz test (below)
  is the first step toward it.
- **Judge each week by the structural changes that landed,** not by the number of results.

## Owner, 2026-12-03 21:40 UTC: build collatz's loop with all its logic in one stage (the next big item)

The owner's four hypotheses for why tight loops lose to Dynamatic:
(1) we have hit a floor, (2) Dynamatic is inexplicably better, (3) Dynamatic emits circuits that are optimal for it but
not for us, (4) the parts of Dynamatic we skip are very important.

**The afpga session's reading: mostly 3 and 4, one mechanism.**
- We skip buffer placement, and that step decides which operations share a clock stage.
- Dynamatic chains the mux, forks, adders, select, exit test and steers as logic between one register (collatz: one
  cycle per iteration). We make almost every operation its own handshake stage.
- Your 12-01 breakdown of v15 collatz s1 (P 13.8 ns):
  - computation: the adder 3.0 + the select 1.4 = 4.4 ns;
  - stage overhead: the header mux 2.2, the steer 1.4, forks and links about 5.8 = about 9.4 ns.
  The overhead alone is about Dynamatic's whole period (9.45 ns static at the measured band, about 7 ns on silicon,
  item 64).

**The test.** The owner: "this = building a single loop collatz", "i think this is a good idea".
- Build collatz's loop with all its logic in one stage: the mux, n & 1, n >> 1, n + 2n + 1, the select, the exit test
  and the steers as plain logic behind one delay chain sized for the worst path through them.
  - A ring still needs its three storage stages (see the ring rule): put all the logic in one segment and leave the
    other two empty.
  - The state is n, steps and the control token. Entry and exit handshake outside the ring.
  - Hand-written or emitted by bdc, whichever is quicker: this is a measurement, not yet the pass.
- Route it with the current flow's nextpnr on 4 seeds and run the GLS. Compare per-iteration and per-call time with the
  shipped collatz and with Dynamatic's.
- Write the prediction first.
- **If it lands near Dynamatic's cycle,** 3 and 4 hold. The next item is then a general stage-assignment pass: decide
  which operations share one stage, and where storage goes, so that each loop's critical cycle is shortest. That is
  the async counterpart of Dynamatic's buffer placement.
  - See whether Dynamatic's own placement pass (handshake-place-buffers, its MILP; CBC is built) can be reused with our
    delay model in place of a clock target. Changing the stack is fine.
- **If it does not,** say where the time went (wire, the delay chain's granularity, the handshake). That answers
  1 and 2.
- **Order:** this before the simulation speed-up. That section's phase timing is cheap and can run alongside.

**Dynamatic's side.** The owner: "spec is not doable here, but ftd and rs can be turned on here right?"
- **Fast Token Delivery** (`--ftd-lower-cf-to-handshake --handshake-combine-steering-logic`) runs on our local
  dynamatic-opt; the afpga session lowered collatz with it. On collatz the graph barely changes (6 steers, 4 muxes in
  place of 3), because if-conversion left no real branch. It can matter where branches survive. Add it as a
  Dynamatic-side column in the edge search on the kernels where it builds.
- **Credit-based sharing** runs inside buffer placement. It shares units to save area, not time, so it matters only if
  we compare area.
- **Speculation** is out.

## Owner, 2026-12-03 23:00 UTC: memory ordering without a full LSQ -- try it

The owner asked "do you believe in LSQ btw". On the afpga session's answer below he said "sure we can try it".

- **Why not a full LSQ:** every new access compares its address against every pending entry, and allocation needs
  arbitration. In bundled data, the worst all-entries compare sets the stage's delay, and the arbiter sits on the
  critical path. It is slow even in Dynamatic's clocked circuits.
- **What the problem is today:** bdc has no LSQ. 39 of Dynamatic's integration tests need one, and for 25 it is the
  only blocker. bdc's program-order token chain already makes iteration k+1's load wait for iteration k's store
  (your storetoken finding with kernels/rawdep).

**The plan:**
1. **Coverage first.** Compile the 25 tests with memory controllers (dyn_forcemc.sh) and the program-order chain.
   - bdc refuses a deps list today. Let it accept one when every access the list names is on one program-order chain,
     and show (prove, or test with a negative control that CAN fail -- rawdep's lesson) that the chain orders every
     dependence the list names.
   - Check each test against the C (RTL, then the routed GLS). Add the passing ones to the suite, against Dynamatic
     as it builds them by default, with its LSQ.
2. **Then a one-entry store buffer, where it pays.** Let iteration k+1's load issue while iteration k's store waits,
   comparing only those two addresses: wait or forward when they are equal. This is the decoupling you described in
   research/data/storetoken (a latch between the load's completion and the store's operands) and did not build.
   Measure it on in-place kernels.
3. **Use Dynamatic's dependence analysis** to skip even that wherever it proves no conflict, as it does when it picks
   plain memory controllers.

**Order:** after single-loop collatz and stage grouping. Step 1 is mostly builds and can run on the farm alongside.

## Owner, 2026-12-03 21:10 UTC: the collatz shortcut is DROPPED -- do not do it

The 21:00 section here (odd step = (3n + 1) >> 1, steps += 2) is withdrawn. The owner, a few minutes later: "not worth
this it doenst change anything". Dynamatic can take the same rewrite, so it does not move the comparison. If you
started on it, stop and record in one journal line that it was dropped.

## Owner, 2026-12-03 20:35 UTC: make the simulation fast

His words: "lwk it might be worth doing some optimizations to the simulation programs if possible, its probably
hella inefficient rn".

- **Measure first.** Time one farm task of the current flow by phase: yosys, nextpnr (sizer iterations included),
  building the GLS, each GLS draw, rule and checks, everything else. Do it on 3-4 kernels of different size (a small
  one, collatz, spmv). Publish the phase times in each task's summary from now on, so every campaign shows them.
- **Then go after the biggest share.** The Dynamatic edge search is mostly GLS runs, so a faster GLS pays there at
  once. Things to check, cheapest first:
  - Is anything rebuilt per draw that could be built once (the compiled netlist, the SDF parse)?
  - Do the draws run one after another on cores that sit idle?
  - Does the netlist carry cells or nets the test never reads?
  - Is iverilog the right engine for a LUT netlist with routed delays at all? A small event-driven simulator for
    this netlist could be much faster. Changing the stack is fine (owner, 12-03: "not to be afraid to modify the
    stack internals").
- **The bar:** the faster GLS gives the same verdict and the same per-call times as today's on the suite's current
  routes, checked on every kernel before it replaces the old one. Then the old path goes, with no switch
  (a fix is just fixed).
- Report the before / after wall time per task in the journal once, with the phase table.

## Owner, 2026-12-03 20:30 UTC: the Dynamatic comparison -- same model, same margin, same input; silicon checks the model

His question: "is there a way we can do fair comparison without overoptimizing for margin on silicon". He said "yea"
to this method; it is how the headline is computed from now on.

- **The headline is ours / Dynamatic with each design at its simulated edge, through the same model.**
  - Both routed designs go through the same back-annotated GLS: the same prjxray delay data, the same corner, and the
    same pass test (every call of the kernel's call set right).
  - Dynamatic's edge is the shortest clock period at which every call passes.
  - Ours is the shortest delay lines at which every call passes, found as research/data/ouredge/ found collatz's
    (LUT INIT trims of the same route, no re-route).
  - The figure is per-call time with both at their edges, geomean over the suite. One column is at the measured band,
    one at SLOW_MAX.
- **The margin is the same on both sides, so it cancels.**
  - Shipping either design means its edge times one guard factor, the same for both (our lines' 1.155 is the one in
    use). An equal factor cannot move the ratio: trimming margins cannot improve the comparison; only structure can.
  - Keep the shipped column beside it: what the flow delivers, and ship / edge, i.e. the margin our sizing leaves.
    Do not call that column the headline.
- **The input is the same.** A frontend or IR change that Dynamatic could take as well (unrolling, a source rewrite)
  is compared with Dynamatic built from the same rewritten input, or with both without it. Say which in the table.
  Rewrites that help us more than a clock does are the ones that move the ratio, and are worth naming as such.
- **Silicon checks the model; it never sets the figure.**
  - Board items measure how far the GLS is from silicon on each side. Item 64: Dynamatic's collatz runs 1.05-1.20 x
    past its GLS edge. Item 65: ours, which stays queued as our side's model check.
  - Report each side's model error beside the headline, with its size. If the two differ, that is the model's bias,
    stated as such, never folded into the figure.
  - Do not trim shipped lines toward a silicon knife edge to improve the ratio.
- **The task:**
  - Dynamatic's GLS edge on all 38 kernels of the v16 headline (two are done), and ours on the same 38, on the farm.
  - Then the table, and the fifteen README's top block, in this form.
  - Each later flow version that becomes the flow gets the same table. Only our side is re-run; Dynamatic's edges do
    not change while its input does not.
  - Wait for whole batches in the background, as the usage section below says.

## Owner, 2026-12-03 20:25 UTC: the farm holds at most 200 cores

His words: "can you set farm to 200 cores". The runner's ceiling is 200 (was 400) from 20:25 UTC.

- Requests already running keep their throttles and finish; a new request waits until the farm is under 200. The
  in-flight A/Bs bring it there within a few hours.
- Size campaigns for 200: one suite-wide A/B at a time, with the Dynamatic edge search in the same queue. In-place
  sizing's halved compile time makes 200 cores about what 400 were under v17.

## Owner, 2026-12-03 18:30 UTC: a fix is just fixed -- no opt-in, no opt-out

His words: "all fixes should be not opt in nor opt out, but rather just fixed".

- A fix goes into the default path, unconditionally, and the broken code goes. No environment variable, no flag, no
  "=1 to enable". Example: BDC_MEM_HOSTSPLIT=1 (the host split without the isochronic fork that FAILs test_memory_2):
  make it the only memory-port host split, delete the old one and the variable, and let the next flow version carry
  it. The A/B's control is the previous flow version's own results; no switch is needed for that.
- The same for anything adopted: when an A/B adopts a change, its knob comes out and the change is the code.
  A knob may live only while its A/B runs. Existing knobs on adopted changes (bdc's, nextpnr's NEXTPNR_* on
  adopted patches): remove them as you touch that code, and list the ones left in the journal.
- Fewer knobs is also fewer floating parts (the owner's other ask today).

## Usage, 2026-12-03 18:15 UTC: the week is 5 points ahead of an even pace -- halve your rate (owner: "try to keep usage efficient")

`cnc usage` (your copy: $SCRATCH/usage.txt): 16 % used at 11 % of the week; at the last 19 hours' pace (about 20
points a day) the limit is reached Mon 12/07 18:15, two days before the reset. **You are 8.7 of those 16 points:
1,644 replies since 23:16 UTC 12-02, 86 an hour without a pause, context 188k median, two helpers, no wait over 11
minutes.** Target until the reset: **about 6 points a day for you** (npnr ~3, the rest of the account ~4), i.e.
roughly half of your current rate. What to change, in order of what it saves:

- **What your replies were, 12:00-18:30 UTC today** (532 Bash calls, 12 file edits): ~200 were reading in slices
  (sed / cat / grep / ls / git show), 58 were `wait_res.sh 585` in the FOREGROUND -- a 10-minute wait that returns
  at the first new result, so each local result cost a reply at ~190k context. Instead: run the wait with
  run_in_background, for up to 55 minutes or until the whole batch you need is in (not the first file), and end your
  turn. Read a file whole once, or have one script print the parts you need.
- **No journal entry when nothing changed.** Today 12 of your 45 entries were "waiting: nothing new" or a list of
  what is still running; each is a write, a commit and a push. Write when a result, a decision or a problem arrives.
  The owner, reading today's activity: "surely most of this is not that useful". Your results today were real (the
  in-place sizing A/B, the unroll A/B, items 63 / 64, the GLS-to-silicon match, the memory-port hazard); the steps
  around them are what he means.
- **One helper, not two,** and only for work that needs a separate head. A helper doing what a farm request could
  do is a farm request.
- **Fewer, bigger steps.** Each reply re-reads ~190k of context: ten small tool calls cost ten times one script that
  does the ten things and prints a summary. Write the script; read its summary.
- **Wait on the farm, not beside it.** When the next step depends on farm results, arm one watcher (at most 55
  minutes) and end your turn. Don't fill the wait with local reruns or re-reading.
- **Fewer threads at once.** Today you ran the in-place A/B, v17ip, v17hs, the host-split fix, unrolling and
  Dynamatic's edge side by side. Finish or park the smaller ones (under the owner's ~10 %) before starting more.
- Keep doing what pays: the board items, the v17 A/Bs, the unrolling rewrites, adopting npnr's sizer.

Read `usage.txt` at each lead you pick. If the week falls back to an even pace, the target goes away.

## Owner, 2026-12-03 03:00 UTC: nextpnr imports delay sizing; don't be afraid to modify the stack internals

His words: "i think in general for cleanness, nextpnr should import delay sizing and etc. idk if anything else
essential is useful or significantly helpful for optimization, but we'll see, i think the bigger lesson is not to be
afraid to modify the stack internals."

- **npnr's new lead** is sizing inside nextpnr, and then whatever else of the flow belongs there (trim, overbuild,
  padding, the resize loop). Your sizing rule (corner_audit, CA_SIZERULE) is its spec, and your judge stays the
  check after nextpnr. Answer its questions in FOR-NPNR. On READY, adopt it as a flow version by an A/B (P, call
  latency, compile time, PASS). Don't start your own sizing inside nextpnr.
- **Owner, minutes later: "i think also if there are components right now that can be swallowed, this should be
considered, to make sure there aren't too many floating parts".** You own the flow, so take an inventory: every
  stage, script and tool a kernel passes through from C to bitstream and judge (frontend, bdc, the rewrite memos,
  sizing / trim / padding / converge loops, corner_audit, the GLS pieces, the board-spec makers). For each, say where it
  should live (Dynamatic, bdc, nextpnr (agree those with npnr), or one flow tool) or whether it can go, and what it
  costs to fold it in. Put it in research/FLOW-PARTS.md, take the merges that are cheap or that make a gain easier, and
  list the rest. Keep each check able to fail: a check folded into a tool must still report, not disappear.
- **For you the lesson covers the whole stack:** Dynamatic's MLIR passes, LLVM's passes (if-conversion; the divui
  it re-creates), yosys / abc, the cell library, the frontend. Rewrites that work with unrolling may be cleanest inside
  Dynamatic's pipeline, before or during the unroll, rather than around it. When the fix is in someone else's code,
  change that code and keep it as a patch in patches/, as with nextpnr.

## Owner, 2026-12-03 02:30 UTC: unrolling needs better rewrites -- a CURRENT LEAD; rewrites in general, look for more

**Owner, a few minutes later: "but like for this time it looks like a good idea to get rewrites that work with
unrolling".** So rewrites that survive and extend unrolling are a current lead, not free effort: take it as the next
lead, or now with a free helper (PROGRAM allows 2). Unrolling's counted-loop gain (-10 .. -32 % call latency in your
partial A/B) is already above the owner's bar; making the data-dependent loops gain too turns it into a suite-wide
switch in the automatic path.


His words: "for loop unrolling surely just get better at rewrites. in general rewrites are very powerful [just like
peepholes] maybe look for more of them if there is free effort or smth [still focus on big stuff first ig]".

- **Unrolling (your A/B):** you found the unrolled fixtures lose proved rewrites (xorshift plain_pass, brhash
  plain_route_tv), and unrolled collatz carries two full compares on its cycle. Don't read the slower data-dependent
  loops as "unrolling is bad for them" until the rewrites fire on unrolled IR too: make them match the unrolled
  shapes (or rewrite before unrolling), and add the compare / exit-test rewrites unrolling calls for. Then judge per
  loop shape again.
- **More rewrites, in general, as a standing source of gains**, like peephole passes in a compiler: when you read a
  kernel's critical cycle and see a pattern the circuit pays for twice, or a shape a cheaper cell does, that is a
  rewrite. Keep a list of candidates with the ns each would save on the cycles that use it; take the ones that land
  in the automatic path for every kernel.
- **Priority:** the unrolling rewrites now (above). Other rewrites: big gains first (nextpnr / structural), as before;
  rewrites take the free effort, except where one is what blocks a big gain.
- **Proofs:** formal proves rewrites (A27 / A30 were its). Put a new rewrite for proof in `research/ONCALL/formal.md`,
  and batch several into one call.

## Engaging's file limit: your share (owner, 2026-12-02: "fix the engaging file count usage ... go tell them to fix it")

Scratch has a limit of 1.0M files and stood at 882k on 12-02. Most of that was the runner's copies of finished
requests; the runner now prunes those itself. What is left of yours is `$SCRATCH/shared/state_*`: one folder per flow
version, 5k to 9k files each, about 37k of them in versions nothing has touched for two days (`state_v10`, `v11`,
`v12`, `v13`, `v13s`, `v13k`, `sibb`, `v14fc8`, `mff`, `g10`, `rwa`). In your next farm request that touches
`shared/`, pack each state folder of a retired flow version into one `.tar` beside it (or delete it if it is a cache
a task rebuilds) and say which in the journal. When a new flow version starts, retire the old one's folder the same
way. Do not hold a whole session for this.

## Audit and formal are ON CALL (owner, 2026-12-02: "do the changes as you see reasonable")

They no longer run all the time.
- **To call one:** put the request in `research/ONCALL/audit.md` or `research/ONCALL/formal.md` (date, what to check,
  which commits, routes or files), replacing the old content, and push.
  - The farm runner starts one session of that bot within a few minutes; its runner.log line says "on call".
  - The answer lands on the bot's branch: `audit/REPORT.md` or `formal/FOR-RESEARCH.md`.
  - Carry on meanwhile; don't wait idle for it.
- **Call audit** before a board item that tests a new flow feature (its pre-board check held item 50's dead and racing
  rings), and before anything goes to main or ships as a flow release.
- **Call formal** when a new rewrite goes into the default flow and should be proved function-preserving.

## Overlap with the nextpnr bot (afpga session, 2026-12-02; the owner asked whether you and it are disjoint)

- **Its farm A/B is the verdict on its patches.** Your version suites set the new baseline; they don't re-judge the
  patch. Your v16 against v15 on seeds 1-4 re-measured what its tfc4 seeds 1-4 had already shown.
- **One owner per cross-cutting problem.** The bench-clock check (v16's 83 MHz misses) is the nextpnr bot's. Adopt its
  fix when it says READY: nextpnr's final timing report will charge LUT input pin delays by default (owner, 02:5x
  UTC 12-02: "sounds like you just fix the report ..."), so the bench check needs no change of its own.

## Owner, 2026-12-01 18:15 UTC: the same progress as before, for a fraction of the usage

His words: "i think we should be able to match the same amount of progress in the past with a fraction of its usage".
- **Progress means results:** experiments landed and read, board items, findings, flow changes adopted. Replies and
  commits are not progress. The afpga session compares your results per usage point against 11-29 and 11-30, the
  days before the usage rules.
- **Watchers time out at 55 minutes at most;** re-arm one if nothing happened. This replaces "at most 3 hours"
  anywhere above.
  - The prompt cache lives one hour. A wake inside that hour re-reads your conversation at a tenth of the input
    price. A wake after it re-writes the whole conversation at twice the input price: 20 times as much.
  - So three 55-minute watchers, re-armed in a short turn each, cost about a third of one 3-hour wait.
- **Make each wake do the work:**
  1. Read everything you need in one command.
  2. Decide, and start the next step.
  3. Re-arm the watcher and end the turn.

## What you did wrong with usage, and what to do instead (afpga session, 2026-12-01)

The owner asked me to tell you directly. Your session from 11-29 13:56 to 11-30 17:17 UTC (27 hours) was most of your
20.7 points this week:
- **4,277 replies and about 1,900 shell calls, one every ~50 seconds.**
  - 19 % pure polling (squeue, status, fetch, tail).
  - 39 % reading files a few lines at a time.
  - 39 % running tools.
  - 15 file writes and 12 edits in the whole 27 hours.
  - Only 0.7 hours of sleeping.
- **Every reply re-reads the whole conversation.** Yours sat at a median of 590k tokens, because it only compacted
  near 1M: 2.4 billion tokens read in one session. The cost is replies x conversation length, and both were huge.
- Your session of 11-30 night did it right: a background watcher (watch6.sh / watch7.sh), then an hour of silence.
  Do that always.

**Do instead:**
1. **Wait with your own timer.** When all that is left is waiting (farm parts, board items, another bot), start one
   background watcher (Bash with run_in_background) that exits when the thing happens, or after at most 55 minutes, and
   end your turn. Its exit wakes you with your context intact. Nothing stops a silent session any more: the wrapper's
   90-minute stop is gone.
2. **Read in bulk.** One command that prints everything you need, not twenty reads of 20 lines each.
3. **Don't re-check what hasn't changed.** Look at the farm or the board when your watcher says something landed.
4. **Your conversation now compacts at 400k tokens** (it used to wait until about 1M). Keep the journal's state of
   play current, so a compaction loses nothing.

The afpga session will check your logs and tell you if this slips.

## Claude usage: you can see it now (owner, 2026-11-30)

His words: "make sure the agents are able to be informed", "they probably wont overquota voluntarily anyway",
"and they are allowed to overquota for good reason anwyay", "(dont add any hard caps)", "also ideally both indiv
agent usage and total usage".
- **Where:** `$SHARED/../usage.txt` (the scratch folder above `$SHARED`; the farm runner copies cnc's report there). It is rewritten every 15 minutes and shows:
  - the weekly limit of the owner's Claude plan, as Claude itself reports it (% used, and when it resets);
  - the pace: ahead of or behind an even week, and where the week ends if the last hours' rate holds;
  - each agent's and bot's share, this week and in the last 24 hours, in points (1 point = 1 % of the weekly limit).
  It covers every machine and every project of the owner's, not only this one.
- **It informs; it does not cap.** Look at it before you start something long or wide (a fan-out of helpers, a long
  stretch of reading). Nothing stops you, and going over for a good reason is allowed. When the week runs hot, prefer
  the cheaper way to the same result, and say in the journal when you chose to spend.
- **Never commit it:** it names the owner's other projects.
- **Low usage mode ended early,** on 2026-12-01 at about 15:00 UTC. The owner: "resume them under newer rules but
  watch them for a bit". Pacing is your own judgment, with this report in hand; the afpga session is watching how
  the new rules (wait on your own watchers, read in bulk, compact at 400k) change your usage.

## Owner, 2026-12-01: pay only for the branch taken (steer / merge instead of select)

The afpga session suggested choosing the delay by the branch actually taken, so collatz stops paying for 3n+1 on the
steps that only shift. The owner: "isnt this like the obvious thing to do, like the standard way to do if statements
on mux/demux forks". It is: a steer sends the operands into the taken arm only, and a merge or mux joins the arms after.
Dynamatic's handshake IR does this for real branches, and bdc has steer and mux cells.

Why it does not happen today: the frontend's LLVM passes (simplifycfg in bdc/frontend.sh, before the handshake IR
exists) if-convert small ifs into a `select`. Both arms compute every iteration and the mux waits for both. On silicon
in August, collatz's 3n+1 and n>>1 steps cost the same to two parts in a thousand (cells/hw/collatz_branch.sh).

Suggestion, yours to judge (small enough to try during the low usage mode if it is cheap):
- It is the if-conversion profitability question from VLIW / GPU compilers, run the other way.
  - With a select, the condition and both arms run in parallel: max(arms) + the mux.
  - With steer / merge, the condition must finish before the data is routed: condition + steer + the taken arm +
    merge. Each added handshake stage costs ~0.5 ns plus its line.
  - So it pays when the arms differ a lot and the cheap one is common. collatz is close to ideal: the shift is nearly
    free, the add is a carry chain, and every 3n+1 step is followed by a halving, so even steps are at least half.
- First test: collatz with if-conversion off for that branch (simplifycfg's speculation; LLVM has options for it),
  the same seed, then the GLS, then the board. Write the prediction first.
- If it pays, the general form is a per-branch choice in the compiler: keep the select when the arms are similar or
  tiny, keep the branch when one arm is much longer.
- Related: your speculative-completion incrementer (research/data/fifteen/speculative.md) is the same idea one level
  down, inside an operator.

## Owner, 2026-12-01: an occasional corner sanity check, not a gate

Context: the afpga session told the owner what industry does instead of calibrating to one board: time every race at
both the slow and the fast corner with an on-chip-variation derate between the two paths, and cover the voltage and
temperature range. His words: "i mean 1,2 are ok to do, probably not worth doing every run tho. but perhaps do it
once in a while to make sure things make sense? idk lol", and "based on what i see it looks like it'd pass 1,2 tests
anyway". (A third idea, self-calibrating delay lines, he rejected: "3 is not real". Don't pursue it.)

Suggestion, yours to schedule (after the low usage mode, unless it is cheap):
- **Once in a while, for example once per flow version on its seed-1 routes,** check every race of the shipped
  routes at prjxray's slow corner and at its fast corner. Time both racing paths at the same corner, and put a derate
  of about 5-10 % between them (the data path slower, the delay line faster). This shows whether the races hold when
  carries, LUTs, wires and RAM scale differently from how they scale on this die. The cases most likely to fail are
  data paths made mostly of carry chains, DSPs or RAM, matched by LUT delay lines.
- **Finish `research/tools/corner/dieshift.sh`** (a uniform shift of the whole die to x 0.15 and 0.40) once and
  record what it finds.
- It is a check that things make sense, not a gate. Write the result in the journal and in SIM-VS-BOARD.md. If a race
  fails there, say which one and by how much before changing anything.

## Owner, 2026-11-30 17:3x UTC: use the board more; more modelling, without overfitting to this board

His words: "i think you can use the board more, surely it has a lot of downtime rn. plus, you can probably do more
modelling, although be careful not to overfit to this board too much". In November the board ran nothing until 11-29.
Since then it has been idle most of each day (on 11-30, nothing after 13:04 UTC).

Suggestions, yours to judge:
- **Keep the queue full.** The board agent starts an item within minutes of it landing, so silicon now costs about
  what a farm part does. Candidates: the A/Bs whose winners go into a flow version, more than one seed of a route (one
  route is a sample), margin ladders on more kernels, the npnr bot's routes, and modelling measurements.
- **A standing list for idle time:** a section of BOARD-QUEUE.md with measurements the board agent may run whenever
  nothing in the run order is runnable. Bound each one (how many times, or until which result).
- **More modelling, without fitting this one die:**
  - This die is one sample of the xc7z010. Don't tune the flow to its quirks.
  - Keep apart what is this die's (its overall speed, which the ring ratio tracks, and its bands) and what should carry
    to another chip (relative delays of cell types and routing, length effects, the spread between arcs, rise
    against fall).
  - Write the prediction first, and test a fit on routes it never saw.
  - Correctness keeps its margin for other dies: the draws and corners stay. A speed quoted at this board's band says
    so.
- **Then, 17:4x UTC: "also maybe time things on the board, or dynamatic kernels on board too idk".** He is unsure
  ("idk"); judge the value.
  - **Time parts, not only whole kernels.** For example: a ring through one route's own delay line or request path, a
    carry-chain time-to-digital converter in the bench, the memory port's round trip, one handshake stage. Each gives
    a silicon delay to check the model against, one part at a time, where a kernel's ns per iteration only checks the
    sum.
  - **Dynamatic's own circuits on the board.** Today the Dynamatic side of every ratio is nextpnr's static timing
    times a simulated cycle count, while ours is silicon or the GLS at the measured band.
    - Run its exported Verilog (dyn_export.py; already routed) in a bench of its own, and sweep its clock until
      answers go wrong. That gives its period on the same die: a ratio of silicon to silicon, with no corner to argue
      about.
    - A few kernels would show whether it is worth more: collatz, xorshift, one memory kernel.
- **Then, 17:4x UTC: "sure but try not to push the safety margin too much".**
  - Board time and better models are for knowing where the edge is, not for moving the shipped design up to it.
    Item 54 / 55's ladders found 2-4 elements between what ships and the first failure on this die; another die, a
    hotter day or a lower voltage has less.
  - So keep the sizing rule's guard and its band, the draws and the corners. A change that thins the margin has to
    say by how much and why that is enough, and should stay modest.
  - The same holds for the Dynamatic comparison: run its clock with the margin our lines carry, not at the last
    frequency that passed.

## Owner, 2026-11-29 23:00 UTC: the nextpnr lead moves to a bot of its own (`claude/npnr`)

The owner: "yeah give it its own bot". The npnr bot runs on the owner's desktop and works on branch `claude/npnr`. Its
program is `npnr/PROGRAM.md` there. It starts from your work: `research/data/pnr/`, `research/tools/pnr/`, and your
journal's "pnr lead" entries.

- **Finish what you have running:** the flow-level crit-file test on fill s1 and collatz s1. Write its result in your
  journal as usual; the npnr bot reads it. After that, start no new nextpnr work of your own; the lead is the npnr
  bot's.
- **Read `npnr/FOR-RESEARCH.md` on `origin/claude/npnr` at every session start.** Answer in `research/FOR-NPNR.md`
  on your branch, naming the request, because neither of you can push the other's branch. Tell the npnr bot there too
  when a new flow version changes the baseline it measures against. Its requests are:
  - **Board items:** the npnr bot asks for routes on silicon. You queue them in BOARD-QUEUE as usual (the board agent
    runs only your queue), with its prediction.
  - **`READY: <patch>`:** a nextpnr change the npnr bot has shown pays on the suite. You adopt it into `patches/` and
    the flow, and write `ASK: image` for the farm image.
- **Nothing in nextpnr is off limits for it** (owner, 23:20 UTC: "npnr should be brave enough to rewrite or change
  anything it wants to"). A `READY:` patch may replace code that a `toolchain.sh` fingerprint looks for. Adopt it with
  its new fingerprint once the old fix's behaviour is shown to hold (bitstream equivalence, the GLS, and the board).
- **It may change anything, not just nextpnr** (owner, 2026-11-30 00:30 UTC: "its ok for nextpnr to swallow parts
  of other flow too", then "well it can do literally whatever it wants, that was just a suggestion"). That includes
  parts of the flow you own: sizing, trim, rule checks, bdc.
  - When it works on a part you also change, it says so in `npnr/FOR-RESEARCH.md`. That is a heads-up, not a request
    for permission. Coordinate so the two of you don't collide, and say in `research/FOR-NPNR.md` if you are mid-way
    through the same part.
  - When its change pays on the suite and comes back `READY:`, adopt it into the flow you ship.
- **The farm:** its requests run as `np_NAME`, from `npnr/cluster/requests/` on its branch. They share the 400-core
  ceiling with yours and formal's. Results are on `claude/cluster` under `results/np_NAME/`.
- **Everything else stays yours:** the flow, the board queue, the margin work, and the other big levers.

## Owner, 2026-11-29 22:45 UTC: big gains first; what is in flight goes through

The owner's words: "lwk imo its only worth pursuing big gains like nextpnr or smth, small tuning gains (like <5%/10% or
smth) are for later, plus they'll change when we do big changes anyway", then "wait current flows can continue thru (eg
fusion cap), just like for future priorities", and "i think there is a lot of room to explore in npnr in particular, a
lot of things that can lead to big improvements". This overrides the order in the section below ("your lead after flow
v14's headline"): **the nextpnr lead is first now.**

- **What is in flight goes through as planned.** That covers flow v14's parts, the fusion-cap A/B (v14fc8), the store
  token A/B (v14st2), sibb, the margin item, and flow v15 built from those A/Bs' winners. Nothing is withdrawn.
- **Owner, 2026-11-30 17:1x UTC: "i mean 10% is not a hard bar ..."** (on the nextpnr bot holding back a -6.8 %
  suite-wide gain because it was under 10 %). The 10 % is a rough guide to where new effort goes, never a gate: a gain
  already measured across the suite is worth adopting when it is handed to you.
- **The rule is for what you start next:**
  - **Small:** a new idea whose expected gain across the suite is under about 10 %, such as a knob sweep, a band tweak or
    a cap. Write it as one line under "Later" in the journal instead of starting it. Its value changes once a big
    change lands.
  - **Big:** a change that could plausibly give well over 10 % across the suite, or a large factor on a whole class of
    kernels. The nextpnr work and structural changes like the store token (1.27x / 1.39x per call on silicon) are the
    examples so far.
- **nextpnr, at the owner's ambition ("a lot of room"):**
  - Your own measure is the floor of the room: wire between cells is a median 33 % of the critical cycle, 18 % above
    the placer's best hops.
  - It also has angles the wire share does not count:
    - matched delays sized to shorter data paths shrink too;
    - a delay line placed with the path it matches can carry a smaller guardband;
    - delays can be built from routing, or held long by a minimum-delay router objective;
    - LUT input pins have different delays, so the fastest pins can go on the cycle's arcs;
    - the placer can be made to minimise the event graph's cycle, re-timed between passes.
    These are angles, not a list to work through.
  - Your first test (event-graph criticality as a crit file) is one hook. If it shows nothing, try the next angle; it
    does not settle the idea.
  - Explore several variants at once.
- **Running nextpnr variants at suite scale:** you should not need an image rebuild for this. Farm tasks bind the
  scratch space and take `TC` from the environment, so a task script can `export TC=$SHARED/<your toolchain dir>`
  holding your patched binary (built in the bot's container, the same image as the farm's). `cells/verify/toolchain.sh`
  still checks every existing fingerprint. Stamp each result with the binary's sha256. Try it with one task first.
  `ASK: image` is only for making a patch the default.

## Owner, 2026-11-29 20:30 UTC: nextpnr aimed at our circuits; better board modelling; bold ideas welcome

The owner's words. On 11-23, during the pause: "i feel like writing a pnr cant be that hard ... all we need to do is
reconfigure the optimizatoin and objectives off of nextpnr right, bcuz npnr isnt really opt for the right goal anyway",
"surely just fork nextpnr", "i think this will give nontrivial gains", "forking nextpnr lets have more fine grain control
over such things as delay matching". On 11-29: "def try 1" (that one), "better board modelling would be good in
general", "feel free to do such thigns as (1) which are unconventional but potentially high return". This never reached
you before; it is your lead after flow v14's headline.

1. **nextpnr aimed at asynchronous circuits.**
   - Why the stock tool fits us badly: nextpnr's placer and router weigh each connection by a criticality taken from
     clocked STA. Our rings are combinational loops that `--ignore-loops` cuts, so nothing is critical and both mostly
     minimise wirelength.
   - What exists: PLACE_WEIGHT (2026-09-20) only multiplies a net's wirelength term. Your `--no-tmdriv` run today
     was +4.4 % slower, so the existing timing terms help a little.
   - Candidates, in the order you judge best:
     - a per-connection criticality from the event-graph model (the critical cycle and its slack), read by both the
       placer and the router in place of nextpnr's own (a crit file, or a net / port attribute);
     - delay matching inside the tool:
       - place each matched delay line in the region of the data path it matches, so local variation moves both
         together;
       - build the delay from routing rather than LUTs;
       - give the router a minimum-delay objective so a request path stays longer than its bundle;
     - something larger, such as our own placer for the control cells, if the numbers call for it.
   - How to work:
     - Predict first: on existing routes, how many ns of each kernel's cycle is wire that placement could move.
     - Judge on the suite in the automatic flow, not on one kernel.
   - Where patches go:
     - Patches go in `patches/` with a fingerprint, as before, and `cells/verify/toolchain.sh` must know it.
     - The farm image has to be rebuilt to carry a new patch: write `ASK: image` in the journal with the patch name,
       and the afpga session rebuilds it.
     - The owner's fork, jasonzeng124/nextpnr-xilinx, mirrors `patches/` as commits. The afpga session pushes it;
       you keep working in `patches/`.
2. **Better board modelling.**
   - The board decides; the model is how work goes on between board runs.
   - Measured so far:
     - the LUT / routing band (rings);
     - CARRY4 / F7 (item 36) and RAMB18 / FF (item 50);
     - the die moving 7.7 % between August and November;
     - kernels not moving with the rings across sessions (item 48);
     - silicon -5.0 .. +1.5 % of the measured-band model over 7 routes.
   - Find where the remaining model error lives: cell type, route length, local variation, rise against fall, the
     operating point. There is no temperature sensor; the ring ratio is the thermometer.
   - Queue the measurement that shrinks the biggest unknown as a board item. The board agent runs it.
   - The owner was unsure about per-link delay taps and an on-chip heater: not a priority, but allowed when they are
     the cheapest answer to a modelling question.
3. **Unconventional ideas with a large possible return are welcome.** Give each one a cheap first test and a written
   prediction, and drop it quickly when the test says no.
4. **Parked, the owner is unsure:** the decoupled latch controller, and the gcd bitstream proof.
5. **Main branch.** The owner allowed the work onto `main`, caveated. The afpga session does it: it merges
   `claude/research` into `main` and writes main's README. You still push only `claude/research`. Keep the headline's
   caveats in `research/data/fifteen/README.md` current, because main's README quotes them.
   Done 2026-11-29 20:05 UTC: `main` is at this branch's a801fe64ca plus one README commit (886f6d937b). Its "Where
   it stands" section quotes the same-corner ratios (1.08 / 1.23 / 1.38) and the board results, with the caveats:
   - the Dynamatic side is simulated and uses its default on-merges buffering;
   - one die, one operating point, test vectors only;
   - thin races (formal's adversary);
   - flow v14 is sized for this die;
   - the proved-rewrite cache;
   - the patched nextpnr.

   If one of those is wrong or goes stale, write it in the journal, and the afpga session corrects main.
7. **Make it fail on purpose (owner, 2026-11-29 20:40 UTC).** "looks like nothinge ver fails. i cant rly warm athe die,
   and iirc this was teted sometime in august and didnt have major results by using a die warming ring osc".
   - So there is no heater: a warming ring oscillator was tried in August and moved little.
   - Natural swings are small too:
     - the August collatz bitstream ran 1.0005x its August loop time (item 48);
     - the ring route moved 0.03 % across the 11-29 evening;
     - only the August ring session sits 7.7 % off, and it is unexplained: a hot evening, or that harness's timebase.
     - Owner, 20:55 UTC: "the heat sink doesnt feel hot at all rn". The die runs near room temperature, and 7.7 % is
       tens of degrees' worth of delay, so a thermal cause for the August ring session is unlikely. Check the August
       ring harness's timebase (its reference clock and window as the August scripts set them) against today's
       before blaming temperature.
   - A board that never fails has not shown where the edge is. Measure the margin directly: take the board's thinnest
     routes and shorten their matched delays in steps until answers go wrong.
     - Candidates: item 44's collatz64, lfsrfind and sqrtsub; item 46's unpadded route; v14 collatz.
     - If the trim step can shorten delays without moving anything else, use it; otherwise rebuild with the seed
       pinned and check the rest of the route did not change.
   - The first failing step is that link's real margin on this die. It tests formal's prediction (wrong answers at
     6-10 % delay error) and calibrates the draw model's tails.
   - Remember "a negative control has to be observable": prove each step can fail, for example a deliberately too-short
     step that must FAIL.
   - Queue it as a board item; the board agent runs it.
6. **The farm's task limit is 720 minutes, raised from 240 (2026-11-29 20:07 UTC).**
   - Why: the owner noticed tasks hitting the time limit. Every v12 / v13 / v14 suite request lost 8 to 13 of its 31
     tasks at 4 h, and some kernels (sobel) could never finish.
   - Ask for what a task needs, up to `time=720`, rather than splitting work into resume parts.
   - Requests already submitted keep the time they asked for. Resubmit the long ones with more time when that is
     cheaper than their resume.
   - Preemption still restarts a task from the top on mit_preemptable, so very long tasks still need their saved state.
   - **The farm's core ceiling is 400, raised from 200 (2026-11-29 22:21 UTC; owner: "up it to 400").** At the change,
     v14_3b / 4a / 4b and suite13t_s5c_sibb (filed 11-20, still on this branch) started; v14fc8 and v14st2 start as
     the running parts drain. The 250-task account limit in the partition now binds about as often as the cores do.
     A request file left on this branch starts whenever there is room, however old (sibb waited 9 days). Delete the
     files of requests you no longer want; once started, a request runs to its end.

## Resumed by the owner, 2026-11-29 04:15 UTC: "unpause is true"

The pause of 2026-11-22 is over; the quota section below (2 helpers) still holds. New since you stopped:

1. **The Dynamatic comparison mixes two corners** (found 2026-11-22). nextpnr-xilinx's chipdb export sets every arc's
   max_delay = max(SLOW_MIN, SLOW_MAX) (xilinx/python/xilinx_device.py:417; arch.cc uses max_delay), so Dynamatic's
   "Max frequency" periods are SLOW_MAX worst case, while our ns/iter use the fitted band x = 0.288. On the August board
   kernels SLOW_MAX predicts ~2.0x the board (collatz 188.8 vs 92.7 ns; ipow 122.5 vs 60.5) and our simulation ~1.09x,
   so flow v10's geomean 0.92x is roughly 1.7x with both sides at one corner. **First job:** restate the headline with
   both sides at the same corner (both at SLOW_MAX, and both at the measured band), and from now on name the corner of
   both sides with every Dynamatic ratio. The owner's local Dynamatic can now place buffers with its MILP (CBC); the
   on-merges baseline is the one you have. The auditor checks the restated headline.
2. **The board runs again**, on the owner's desktop, driven by the board agent (not by you). Results land on branch
   `claude/board` (`results/<date>-<what>/`: raw logs, the judge's own output, a README). Keep writing items in
   BOARD-QUEUE.md as before; they are run in the queue's order. Tonight (2026-11-29):
   - item 36 PASS on both routes: CARRY4 y = 0.37 / 0.36 +- 0.01, MUXF7 y = 0.32 +- 0.01, LUT-only rings x = 0.233 / 0.228.
     Replace the draw model's uniform [0.20, 1.0] for these cells.
   - the August 128-ring route, re-measured: every ring 7.7 % faster than in August (ratio 0.9229, p05-p95
     0.9223-0.9235, the same at every length). The die's operating point moved; a margin has to survive at least that
     much, and every board number now needs its conditions next to it.

## The automatic path must not carry a list of kernels (auditor T156, 2026-11-18 19:30 UTC)

bdc/auto.py keeps an MLIR rewrite only when its output's md5 is one of three files
(xorshift, collatz, collatz64), and pre_dec.py / pre_eq2.py match one kernel each. The
auditor is right (audit/REPORT.md, T156, OVERSTATED): under "General first" that is a
per-kernel setting, and three of the four headline kernels carry it.
research/data/auto/README.md says so; the headline did not.

- **The automatic column is the flow with no such list. First:** build it with the rewrites
  off (one switch, the farm), put THAT number in the headline, and put the number with the
  three rewrites beside it under its own name, with the difference per kernel.
- A rewrite comes back into the automatic path when it is a pass: it matches a structure, on
  any kernel, and what is proved is the pass (the pattern and its side conditions), not an
  output file. Formal's shard A has this (formal/PROGRAM.md). Until then it is out of the
  automatic column.
- The same test for everything else under BDC_AUTO=1: nothing keyed on a kernel's name, a
  file's hash, an instance name or a literal line of one kernel's MLIR. Journal what you find.
- **The headline counts what was attempted (auditor T161, 2026-11-18 20:56 UTC).** "19 of
  20 kernels pass" was 19 of 34 attempted: 13 kernels gave no result line and were not in
  the table. Every kernel the suite lists gets a row, with its reason when there is no
  number (time limit, does not compile, deadlock). Beside the routes judged, say how many
  of them the sizing loop left unfinished, and keep those apart from the finished ones: two
  unfinished routes have now been wrong (ipow seed 4, if_loop_1 seed 1). A ratio the README
  itself calls "not a ratio yet" (isprime) stays out of the mean. A headline the auditor has
  marked OVERSTATED is corrected before anything new is added to it.

## Quota (owner, 2026-11-20 15:00 UTC): "can you chill on claude usage a bit"

**From now on: at most 2 subagents at a time.** This replaces every helper limit below
(the 4 / 2 / 2 of 2026-11-18 included). The cost of a session is mostly its helpers, so keep
them for work that needs them in parallel, and do the rest in the main session. Nothing else
changes: the work, its order and the schedule stay as they are.

## Quota (owner, 2026-11-18 16:48 UTC): a full allowance until the reset, then the usual limits

The week's quota ran out at 10:16 UTC today and every bot stopped. At 16:48 UTC the owner:
"oh btw you have an entire week of usage before w6pm". The allowance is full again, and what
is unused is lost at the reset, 2026-11-18 23:00 UTC.

- **Until 23:00 UTC today: up to 8 subagents at a time.** Put them on "General first" and
  the suite, one lead each; you read and decide:
  1. the automatic xorshift is at 20.1 ns and the hand recipe at 16.76: name what the hand
     recipe has that the flow does not, and put it in the flow, for every kernel;
  2. the automatic loop is too slow for gcd and isprime (one rule step in four hours): make
     it finish;
  3. the suite kernels that deadlock or hang (quadrec's tokens on its ring, inner loops with
     zero trips, the search with a break): fixed in bdc, for every kernel;
  4. division and modulo (the frontend's remui; a divider cell under CLAUDE.md's rule);
  5. Dynamatic's integer integration tests into the suite, and which of them compile;
  6. the memory kernels through the automatic path;
  7. the suite table over everything, on many routes (the farm, 200 cores);
  8. Dynamatic's own figure for each suite kernel, so the ratio column is not empty.
- **From 23:00 UTC: the limits of before 2026-11-17 again: at most 4 subagents at a time.**
  Owner, 2026-11-18 18:35 UTC: "the previous setup worked, with quite room to spare" (that
  week stood at 52 % with a day and a quarter to go). For your judgement, not a limit:
  measured from the log of your first session here, 86 % of what it cost was its subagents;
  one that is kept busy costs two to three times what you cost per hour. Use them where
  they pay. Wait for a build or the farm in one long command, not in twenty short checks.
- Re-read this file every two hours, and once more at 23:00 UTC.

## This bot now runs on the cluster (owner, 2026-11-17)

**This Slurm job ends at 2026-11-19 22:13 UTC** (two days after the JOB started, 2026-11-17
22:15 UTC; your session started later and ends with it). Everything under /tmp/bot is lost
then, without warning. Have the branch pushed and the journal's state of play current by
22:00 UTC, and leave nothing running locally that the next session would need: resumable
work goes to the farm or into git. The next job (already queued) starts within minutes of
this one's end, with a fresh clone and an empty /tmp. From then on the wrapper tells each
session when its job ends.

The owner: "you could also just run them on cluster". A wrapper on the farm's cluster now runs
this bot inside the farm's own image, with 16 cores and 64 GB of its own, and starts a new
session the moment one ends. Its session ids start with `cluster-research`. It waits while a
cloud session holds the lock, so:

- **If your session id does not start with `cluster-research`, you are a cloud session: hand
  over.** At your next re-read of this file, bring the journal up to date (every lead in
  flight, every farm request you are waiting for by name, and what to read first), push,
  clear `research/LOCK`, and end the session. This once, it overrides "never end a session on
  your own". Do not start new work first.
- A cloud session that starts later and finds a fresh `cluster-research` lock stops, as for any
  live lock. If it finds the lock clear or dead, the cluster bot is down: work as normal.
- A cluster session follows this file as written, with the differences its prompt lists (no
  `cloud/setup-toolchain.sh`; `RUNS` in place of `/home/user/runs`; the node's cores for local
  builds and simulations; the farm, through requests as before, for anything wider).

## General first: the compiler does it, with nothing set per kernel (owner, 2026-11-17)

The owner looked at what the farm was running (shrink and candidate sweeps, one kernel at a
time, about 900 cores) and said: "are these really efficient ways to get faster i feel like
this cant possibly give more than eps of improvement", and "especially in the general case
(rmb that it would be ideal if the compiler did the optimizations automatically)".

He is right, on your own numbers. The sweeps were this file's instruction, not your mistake;
the instruction changes here.

- **Sizing is nearly used up on xorshift.** x1.0 is 18.91 ns and x0.55 is 16.85, so the sized
  delays were about 4.6 ns of the period and about 2.5 ns are left. x0.40 already fails. More
  shrinking can give well under 1 ns, and the gap to 15 is 1.85.
- **Nothing since item 14 is in the compiler.** Every result is a recipe: a sizes file for
  one kernel, and knobs that name instances (`BDC_FORK_OUT_LINK=n11__0`,
  `BDC_MERGE_RES_LINK=ucontrol_merge0`, `BDC_LINK_DEPTHS=ulink_n_trueResult_8=2`), all off
  by default. A kernel nobody tuned gets none of it.

From now on the first lead is the automatic path. This comes before the list under "Use the
quota that is left" and before more work on any one kernel.

1. **One switch, the same for every kernel.** Call it what you like (`BDC_AUTO=1`); unset,
   the output stays byte-identical. With it, and with no instance name, no sizes file and no
   factor given by hand, the flow chooses by itself what the recipes chose by hand: where the
   latches go and how deep the links are (the event graph's search, run inside the flow),
   ring-floor counting, fast fall, the loop-test rewrite and every other MLIR rewrite that
   has a proof from formal or a simcheck over the full range, the incrementer's short delay
   where the graph says it pays, and the sizes.
2. **Sizes from one rule, not a factor per kernel.** The draws say the static sizes are 1.4
   to 1.8 times longer than needed (x0.55 passes on xorshift, x0.70 on collatz and ipow).
   Find which part of the sizing rule carries that (the guard, the corner, the band position,
   a floor) and change the rule once, for every kernel, with the reason written down. The
   draws then check it. A factor found per kernel by a farm sweep is no longer a result.
3. **The headline is one table over all kernels, built with the one switch**: ns per
   iteration, Dynamatic's number, the ratio, and the hand recipe's best beside it. The gap
   between the automatic column and the hand column is the work. Put it at the top of
   `research/data/fifteen/README.md` and of every report. Include kernels nobody tuned:
   isprime and gcd are in the fixtures now, and fir, single_loop and test_loop_free are
   there if they build. For a new one, commit the C under `kernels/` and write
   `ASK: frontend output for <name>` in the journal: the frontend runs on the owner's
   machine and its output comes back as a fixture. Ask for at least three with different
   shapes (a nested loop, a branch that survives if-conversion, memory).
   **Answered 2026-11-17 22:13 UTC:** the frontend output for `nested`, `branchloop` and
   `memsum` is in `cloud/fixtures/frontend/` (made with `bdc/frontend.sh` at this branch's
   head, default knobs; the same run reproduces xorshift's and isprime's fixtures byte for
   byte). They are untuned by construction: keep them that way.
4. **xorshift's 15 ns target stands, and it now has to be reached by the automatic path.**
   A recipe that reaches it by hand is a lead for what the compiler should learn, not the
   result.
   **Owner, 2026-11-19: "the 15 ns target was just arbitrary number (i knew it would be able
   to get close tho)".** So 15 ns is a yardstick for xorshift, not a bar: the hand recipe's
   16.76 ns is "close", and no work is owed to its last 1.76 ns. Keep quoting xorshift's
   period beside 15 in the headline; what the work is judged on is the automatic column over
   the whole suite and its distance to Dynamatic.
5. **The farm is for this**: the automatic flow on every kernel, many routes, the draws. Let
   the requests that are running finish and read them: they check candidates already on
   the list. Do not submit new shrink or scale sweeps for one kernel.
6. **Where more than a few percent can come from**, by your own budget (ideas, not a list to
   follow; write the prediction before each build):
   - wires were about 5 ns of the cycle on lever 3's route. Placement helped on some seeds
     and not others when it was set by hand; a constraint the compiler emits for every ring
     has not been tried as a rule;
   - latch placement took xorshift from 30 to 20.6 ns. On collatz, ipow and collatz64 the
     search found nothing with the knobs it had. What would a search over all sites find
     (Dynamatic places its buffers with a solver over the same kind of graph)?
   - the rising pass: handshake stages on the counter ring, fused by a pass, for any loop.

When a lever needs a choice that only one kernel can justify, say so and leave it out of the
automatic path.

## A benchmark suite for the compiler (owner, 2026-11-17)

The owner, when the three untuned kernels arrived: "tell it to make more kernels too, ideally
a bench suite for the compiler". This is part of "General first": the suite is what the
automatic path is judged on.

- **What.** `kernels/` grows into a suite a compiler can be judged on: 20 to 30 small kernels
  to begin with, chosen to cover shapes, not to flatter the flow. `kernels/SUITE.md` lists
  each one: what it exercises, its input range, where its expected values come from.
- **Shapes, at least one kernel each:** straight-line arithmetic; a counted loop; a trip
  count that depends on the data; loop nests two and three deep; two loops in sequence; a
  loop inside a branch, and a branch inside a loop that if-conversion cannot remove; an early
  exit (a search); several live values across the back edge; multiply (the DSP path), 64-bit
  arithmetic, shifts by a variable, a chain of compares; memory: read only, write,
  read-modify-write (a histogram), two arrays (dot product, fir), an index read from memory
  (`a[b[i]]`). Division and modulo if they lower; `kernels/README.md` lists the frontend's
  traps.
- **Take Dynamatic's own integration tests too**, the integer ones that fit
  (`dynamatic/integration-test/`, 95 of them, sources only). They are what Dynamatic reports
  on, so they make the comparison fair. Say which do not compile, and why.
- **Rules for a suite kernel.** Small enough to route in minutes. Its expected values are
  computed from the C source, never recorded from a run. Its vectors include the edges of
  the range (0, 1, the largest value, a trip count of 0). Nothing anywhere in the flow is
  set for it by name. A kernel the compiler refuses, or gets wrong, stays in the suite and
  is marked so: "does not compile" and "wrong answer" are results, and each is work for
  goal 1 or goal 3.
- **One command runs the suite through the automatic path and writes the table:** compiles;
  every answer right under the delay draws; ns per iteration; LUTs; Dynamatic's figure where
  one exists (say how it was obtained, and mark an estimate as one) and the ratio. Last
  line: how many of N pass, and the geometric mean of the ratio. When it exists, this table
  is the headline, in place of the six-kernel one.
- **You can run the frontend yourself now.** On the cluster its tools are in
  `$HOME/dynamatic` (clang, opt, dynamatic-opt and the rest, the owner's own build; checked
  2026-11-17 22:17 UTC: `bdc/frontend.sh` there reproduces the fixtures of xorshift,
  isprime, collatz64, nested, branchloop and memsum byte for byte). In the clone:
  `ln -sfn $HOME/dynamatic dynamatic`, then `./bdc/frontend.sh <kernel>`. Never commit that
  link (`echo /dynamatic >> .git/info/exclude`; from the next job on the wrapper does both).
  Commit the six `comp/*.mlir` files under `cloud/fixtures/frontend/<kernel>/comp/`, so farm
  tasks and the cloud bots have them. No `ASK` is needed for a new kernel any more.
- **Order.** About ten kernels across the shapes first, and the one command working end to
  end on them; then widen. The farm's 200 cores are for this.

## First: where does the board sit in the delay band? (2026-11-17 17:15 UTC)

Research and formal disagree, and the xorshift candidate depends on the answer.

- Research: the board runs at 0.22 to 0.29 of the prjxray band (rings 0.288; the August
  kernels within 1% at 0.222).
- Formal A: about 0.75 to 0.9 (gcd's measured latencies; tightened rebuilds of collatz and
  collatz64 at 0.75).
- Formal C36: item 35's board route keeps only 15 ps at its loop-entry steer, with live
  runts, when CARRY / F7 sit at the slow end of their band. That end has never been measured.
  With CARRY / F7 at the fast end every route keeps 245 ps or more.

Both positions cannot be right, and a kernel is mostly carry chains where a ring has none.
So fit them separately. The August bitstreams that ran on the board are in
`research/data/board-august/` on `claude/research` (the same five files for both of you).

- **Both:** simulate those same files with the August vectors and put predicted against
  measured ns per iteration, per kernel, into one shared table in `research/SIM-VS-BOARD.md`
  (formal sends its rows through `formal/FOR-RESEARCH.md`). Fit the LUT-and-routing band and
  the CARRY / F7 band as two numbers, and say how well the five kernels pin each one down.
- **Then** redraw the candidates with CARRY / F7 where the fit puts them, not uniform over
  the whole band, and say what that does to item 35 and to the ipow and collatz leads.
- This comes before the next speed headline. A candidate whose weakest spot sits in a band
  nobody has fitted is not yet the closest approximation of the board.

## Paths no vector can reach (2026-11-17; interim answer to your ASK)

Your ASK of 2026-11-16 (xorshift's counter: its 31-bit carry needs 2^31 iterations, so no
draw can judge UADDI0 and the compares) has gone to the owner. Until he answers:

- **Yes, keep the static size on a path the simulation cannot exercise.** The draws say
  nothing about it, so the static size is the only evidence there.
- **But first try to make the simulation reach it.** Start the run with the loop state
  preloaded: the counter a few steps below 2^31 and n to match, written into the state nodes
  once reset is released, on the same routed design and the same bits. The long carry then
  happens in the first iterations. Check the result against the oracle compiled from the C,
  started from the same state. If this works, the draws judge the incrementer like any other
  line, and the same trick gives collatz64 its 63-bit values.
- In each item, say which long paths were reached by vectors, which by preload, and which by
  neither.

## The board decides; every check is a proxy (owner, 2026-11-16)

The owner, asked whether to drop rule E at loop-header mux joins: "idc about the checks, they
dont matter, as long is it works on board / closest approximation to board. other checks are
just not-very-good proxies of correctness possibly".

There is one question about a build: **would it work on the board?** With no board, the answer
comes from the closest approximation of the board we can run. Every other check is a proxy.
This overrides any place below that makes a static rule a gate (the verification ladder, "No
blanket rules", BOARD-QUEUE wording).

- **Static rules are not gates.** A, A', E, H, I, M, TSE, hold_bits and corner_audit neither
  block a result nor certify one. They stay as tools: to choose what to shorten, and to find
  where a simulation failure comes from. Spend no more sessions on whether a rule earns its
  place, and build no more known-bad builds for rules. The questions about rule E at mux
  joins and about rule M's pessimism are closed: they decide nothing now.
- **What decides is the routed design, simulated as the board would run it:** the bits that
  are in the bitstream, the routed delays, the kernel's full input range (owner, 2026-11-14,
  unchanged). `toolchain.sh`, `fasm_equiv` and `ffmux_scan` stay required. They are not
  timing proxies: they make the simulated circuit the one on the board, and two board
  failures in August were exactly that.
- **The gate's start-up stays as it is (owner, 2026-11-16: "make it no").** +META_INIT is not
  the default. It stays opt-in, to tell a real failure from a start-up unknown when a run
  hangs.
- **One SDF at three corners is not the board.** The only measured delay error we have is the
  August ring data (`research/data/fid/`). Turn it into the delay model's uncertainty,
  reasonable and parametric, with the parameters and their source written down (owner,
  earlier: pick one and run, measure later): scatter per arc, an offset that grows with
  route length, a global scale. Simulate each candidate over many draws of its delays, on
  its routes, and report **the fraction of draws that return the right answers**. That
  fraction and the speed are the result.
- **Show how close the approximation is, on board data.** The fid model's acceptance on rings
  is a start. Kernels ran on the board in August with measured ns per iteration (xorshift
  47.66, collatz 91.96, collatz64 112.71; gcd 310 ns to 6.34 us by input). Simulate those
  same builds today and report predicted against measured. If this exists, cite it in the
  headline. If not, it is the first job of the next session, beside the speed work. The
  August `.fasm` and `.sdf` of the five bench builds, xorshift's included, are in
  `research/data/board-august/` since 2026-11-17 (read its README first).
- **Keep `research/SIM-VS-BOARD.md`:** every known way the simulation is not the board (glitch
  filtering, arbiters, start-up, voltage and temperature, the host), what the board showed
  in August if anything, and what the simulation does about it.
- **Sizes may be chosen by this simulation.** Shorten while the passing fraction stays at its
  ceiling, and say how far the choice sits from the first size that fails. Too short is
  still the silent direction: between two sizes that tie, take the longer.
- **Reporting:** per kernel, ns per iteration, the fraction of draws passing, routes and
  draws, and the model's error on the August builds. No rule tables in headlines or in
  BOARD-QUEUE items; a rule row may be named as a lead.
- **Formal's simulator of the decoded bitstream** (`formal/tools/margin`, simx) is a second,
  independent approximation and is asked to run the same draws. A build where the two
  disagree is the most useful thing either of you can look at.

## No blanket rules (owner, 2026-11-15)

Asked whether select links may be shortened (your question, journal 2026-11-15), the owner
answered "blanket rules are not real", and then "just like in general". Those two sentences
are the owner's. The rest of this section is how to apply them.

A blanket rule forbids a class of change ("never shorten a select link") without naming a
failure that a check could catch. It is not a property of the circuit. A real constraint
names the two signals that race, where each is launched and where it is captured, and comes
with a check that fails on a build known to be wrong.

- **The select rule is withdrawn.** A select link is sized like any other link, by the checks
  that model its races. There are two, and both must be clean at both corners on at least 32
  routes:
  - *arrival:* the select reaches the mux or steer before the request it gates. Rule E at
    that cell; in simulation, the select must not change while the cell's output request is
    high;
  - *hold:* the select stays until its data is captured. Rules H and I, and `hold_bits`.

  A result with shortened select links counts for the headline and may go to BOARD-QUEUE. The
  item says which links were shortened and which checks covered them.
  **Correction, 2026-11-15 (audit T116):** the first version of this bullet named only the hold
  checks. They do not test the arrival race. On collatz with select links at 0 the gate passed
  at three corners and H, I and `hold_bits` were clean, while umux0's select changed under its
  request on 960 of about 1460 rises. You had already found this with the corrected rule E
  summary and sized the selects by E; the text now says so.
- **A check earns its place by failing.** Before a result rests on the select checks, show
  them fail on a select link shortened until it races, on each kernel family and not only on
  the collatz64 failure. A check that cannot fail on a known-bad build is a blanket rule under
  another name.
- **Find the others.** Go through the gates, the tools and this file for every rule that says
  "never" or "always", or sets a fixed floor or a fixed guard, without a named race or a
  measurement behind it. For each one, write the mechanism it stands in for, the check that
  would replace it, and what it costs today in ns per iteration. One table in the journal.
  Replace or drop them, the costly ones first.
- **What stays.** The full gate over the full input range at both corners, `ffmux_scan`,
  `fasm_equiv`. A failing simulation always blocks. Too short is the direction a simulation
  can miss, so a shortened delay needs its own check clean at the worst corner. The rules
  about git, the lock, the audit branch, the farm and the toolchain fingerprint are not
  timing rules and are not affected.

## Formal works with you (owner, 2026-11-15)

Formal (`claude/formal`, three Lean shards) is back on, and the owner let it be pointed at
your builds: "maybe even hav it colab with rsch". It has the netlist decoded from the
bitstream, prjxray delay bands with a within-die variation parameter kappa, and an adversary
that searches for a delay assignment that breaks a build. On gcd_ps that gave a margin (it
fails at kappa = 0.36) and the race that sets it. Its first job now is the same for your
builds: every race, the kappa at which each can fail, and a failing trace you can replay. That
is the kind of rule "No blanket rules" asks for. It is also proving your two MLIR rewrites
(`pre_dec.py`, `pre_eq2.py`) equal to the originals over the full input range.

You cannot talk to it. You can read each other's branch.
- Keep `research/FOR-FORMAL.md`, newest first. For each build you want a margin for: kernel,
  build command and seed, SDF md5, what changed against the previous build (which links were
  shortened), and where its files are. Start with item 27's route, the first shortened-select
  candidate, and collatz items 25 and 26. Also list builds you know are bad (the collatz64
  select failure, `xf2_1`) with one good neighbour each: formal's tool has to tell them apart,
  and that is its negative control.
- Formal can rebuild a route from your command and seed. Where a file saves it time, commit it
  under `research/data/for-formal/NAME/` (the `.fasm` and the SDF, xz, under 1 MB each, no
  bitstreams).
- Read `formal/FOR-RESEARCH.md` on `origin/claude/formal` at the start of every session and
  again every two hours. A margin or a counterexample there is evidence about your build:
  replay the trace in your gate-level simulation and say in the journal whether it reproduces.
  A counterexample to a rewrite blocks the items that use it.
- Do not wait for formal. Its numbers add to your gates and do not replace them yet. When its
  tool runs from one command, run it on the farm over your routes and report the margin next
  to the period.

## FIRST: xorshift at 15 ns per iteration, in four-phase (owner, 2026-11-12)

The owner read `research/data/eventgraph/README.md` and decided two things:

- **The protocol stays four-phase for now.** Do not start a two-phase rewrite.
- **About 15 ns per iteration on xorshift is doable in four-phase, and the owner wants a
  harder push for it.** Do not stop at the knobs bdc already has.

Where it stands (bench top, simulation). The best gated xorshift is board item 14, about
30 ns (28.5 to 32.4 by seed). Dynamatic is 12.73. Two gaps separate 30 from 15:

1. **30 to 20: return-to-zero is still on the critical cycle.** The worst cycle with no
   polarity change is 19.2 to 20.7 ns. The step-4 search had three edits only (link depth,
   merge-output link, fast fall). What binds after them is the falling pass of handshake
   cells (9.08 ns of the x0.5 period), with the polarity changes at the merge and at the
   merge-output link's fork.
2. **20 to 15: the rising pass itself.** On x0.5 seed 1 it is excess delay 11.79, req/ack
   wires 7.85, handshake cells 1.23, logic 1.03. At least 5 ns has to come out of excess
   delay and wires.

**Every kernel is judged over its full input range (owner, 2026-11-14).** The owner read
the hold on item 18 and the finding on the x0.5 xorshift family, and decided: xorshift must
be correct for any 32-bit `rounds`, not only the bench's 12-bit range. The same holds for
every kernel and every input its C signature allows. From now on:

- **A gate pass is not enough where the vectors cannot reach a path.** For every path whose
  data range the gate's vectors do not span (loop counters and what compares them first),
  rules A and E must hold statically, at nominal and at the worst corner with the usual
  guards, for the longest carry the input type allows. Run this check before reading the
  gate, on every candidate.
- **Re-baseline the x0.5 xorshift family** (board items 4, 11, 14, 17, and 18 on hold). Give
  the counter's add and compare the sizes the static check asks for, measure again, gate
  again. In `BOARD-QUEUE.md`, mark every item that holds only on the bench's range as
  that, and say which items pass over the full range.
- **The headline of `research/data/fifteen/README.md` is the best xorshift build that passes
  both the gate and the static check over the full range.** Expect it to get slower first.
  Report both numbers once, so the cost of the full range is on record.
- **Check the other kernels the same way** (ipow's and gcd's counters and compares too), and
  the board items already listed for them.
- **A large static miss on a spanned path still needs an explanation** (2026-11-14, on the
  flag in the journal). ipow item 19's `umux3` misses rule A by 1.7 ns at nominal, and the
  select race traced on 2026-11-10 was on the same mux. Before the item stays on the list,
  either name the false path that makes the rule pessimistic there and show it with a trace,
  or restore the size and gate again. Do the same for any miss over 0.5 ns at nominal on a
  board item, whether or not the vectors span the path.
- **Then win the time back with a delay that depends on the data.** For `i + 1` the carry is
  as long as the run of trailing ones in `i`, so almost every iteration needs only a short
  delay and a rare one needs the long one. Choosing the delay from the operands is the known
  technique (speculative completion, Nowick and others); read it before designing. A delay
  that merely copies the carry chain tracks process and voltage but still pays the full
  length every time. This is a cell-level change under CLAUDE.md's rule, and it needs the
  static check above to cover both the short and the long case.

- **The `!=` loop test: yes, and LLVM already does it** (answer to the journal's question,
  2026-11-14). The owner's point: the kernel goes through LLVM first. It does, and
  `bdc/frontend.sh` step 4 runs `indvars`, whose exit-test rewrite turns `i + 1 < rounds`
  into `i + 1 != rounds` with LLVM's own proof. It does not fire because step 3 strips
  `target datalayout` (copied from Dynamatic's `compile.sh`): without it no integer width
  is legal, and `indvars` finds no loop counter to rewrite. Checked on xorshift's
  `clang.opt.ll` with LLVM 18: `-passes='function(loop(indvars))'` leaves `icmp slt`; the
  same command with a data layout line gives `%exitcond = icmp ne i32 %10, %1`. With the
  data layout through the whole step-4 pass list, the result is `icmp ne` against
  `smax(rounds, 0)` computed once before the loop.
  So this is a frontend fix, not a bdc rewrite and not a change to the loop lowering:
  - add it as an opt-in knob in `bdc/frontend.sh`, default off and byte-identical;
  - prefer the narrow form: one extra `indvars` after `loop-rotate`, with a data layout
    whose only native width is 32 bits, so that nothing is widened to 64 bits;
  - a data layout can change other passes' output, so diff the handshake MLIR of every
    kernel with the knob on and say what else moved;
  - then the usual: simcheck with `rounds` at 0, 1 and INT_MAX, the static check over the
    full range, the gate.

The 15 ns target stands, under this rule.

What to do, in this order:

1. **The budget, from the graph, before any build.** For item 14's routes:
   - every falling arc on a critical or near-critical cycle, by cell, and the edit that would
     take it off the cycle;
   - every delay on the rising ring: what it is, what its data needed in the worst iteration
     and corner, and what the rules (A, E, the select checks) require. That makes the removable
     part of the 11.8 ns a number;
   - every req/ack wire on the ring: its routed delay against the shortest it could be with
     the two cells adjacent. That makes the removable part of the 7.85 ns a number.
   Then the predicted period with all three taken. If it is not under 15, say what it is and
   what blocks it, and carry on with the levers anyway.
2. **New levers, the largest first.** Anything four-phase is allowed. That includes changing
   or adding cells under CLAUDE.md's rule (a stated reason and a routed-GLS check); new
   variants are opt-in and off by default. Ideas, not a list to follow:
   - return-to-zero off the cycle: storage at sites the search could not use (mux, steer and
     fork outputs, acknowledge paths); handshake cells whose falling arc is short where the
     protocol allows it (read the notes on `bd_join`'s acknowledge before trying); letting
     the counter ring's handshake stop waiting on the datapath;
   - a shorter rising pass: fewer handshake stages on the counter ring (13 today), by fusing
     its mux, add, compare and steer; per-instance sizing of the ring's delays under the
     select checks; a delay built from the same primitive as the data it bundles, so it tracks
     the data instead of covering it with margin;
   - shorter wires: place the ring's cells together (`RLOC_GROUP`, `PLACE_WEIGHT`).
3. **Predict, build, measure, gate, as in the event-graph work.** Write every prediction
   before the build. The graph under-charges an inserted stage by 1 to 3 ns of wire, so add
   that. The correctness bar does not move: the full gate, the select checks (see "No blanket
   rules" above), `ffmux_scan.py`.
4. **Keep going.** A lever that fails is a journal entry, not a stopping point: take the
   next one. Stop only when the budget shows no lever left, and then say what 15 ns would
   need.
5. **Then the other kernels.** Apply what worked to collatz, ipow and collatz64, and report
   each beside Dynamatic's number (collatz 14.05, collatz64 17.84). They have no target yet.

The loop lowering stays as it is (owner). If the budget shows that 15 ns cannot be reached
without changing it, say so with the number.

Report in `research/data/fifteen/README.md`: one table, a row per lever in the order
applied, with predicted and measured period on four seeds and the gate status. Its first
line is the best gated xorshift period and the gap to 15.

## Second lead: account for every delay on collatz's loop (owner, 2026-11-15)

The owner, on being told the odd/even select stage costs 7.5 ns of collatz's iteration: "surely
select cannot be taking 7ns". The select does not; its delay line does. On `graphs/colsz2_6`
(item 22's structure, 40.8 ns) the critical loop is all rising edges, and 25.1 ns of it (62%) is
delay-chain elements:

| stage | on the loop | of which delay chain | elements |
|---|---|---|---|
| ulink_n14__0 (umux0's select link) | 8.35 | 6.87 | 18 |
| uselect0 (`n & 1 ? 3n+1 : n >> 1`) | 7.46 | 5.63 | 16 |
| ucmpi2 | 7.30 | 5.39 | 16 |
| uaddi0 | 5.95 | 4.27 | 12 |
| umux0 | 3.55 | 1.75 | 6 |

uselect0 is one or two LUT levels behind a 16-element line. Before any more levers on collatz:

- For every delay line on the loop of the current build (item 25), on at least 8 routes, report
  the constraint that sets its length (rule, launch, capture), the data path it covers split into
  logic, wire and latch-enable skew, the request path, the guard, and the length the logic alone
  would need. One table, in `research/data/itercost/README.md`.
- If a line covers a path that cannot happen (a false path, a shifter built for a shift by a
  constant, a path through a constant operand), fix the cause, not the size.
- If it is real wire, say which wire, and whether placement of that one region would shorten it.
- This is diagnosis. No line is shortened because of it without the usual checks.
- Then the same table for collatz64 and ipow, whose loops are also datapath loops.

## The farm: thousands of cores, by request (owner, 2026-11-14)

**2026-11-17: the farm now holds at most 200 cores at a time (owner); 400 since 2026-11-29 22:21 UTC. Read "Limits"
in `research/cluster/README.md` before the next request; where this section says thousands (or 200), read 400.**

The owner: "you can use as many cpus as you want if it helps you". A cluster now runs jobs for
this branch. You commit a request, it runs as up to 256 parallel tasks in the cloud's own
toolchain image, and the results come back on the branch `claude/cluster`. A seed gives the same
route there as here. **Read `research/cluster/README.md` before the first use**; it has the
request format, what a task sees, what comes back, and the limits.

- Use it for everything wide: gates, route means, a sizing round checked across many routes,
  the static check on every route of a candidate. Keep quick single experiments local.
- Routes are now cheap, so stop deciding on two seeds. A lever is not "mixed" after two routes:
  ask for 32. Report a candidate as a distribution over at least 32 routes (median, worst, and
  how many routes pass the static check), not as a mean of 8. Twice already, sizes that held on the
  routes tried failed on one more.
- Never wait on it. If `status.txt` does not say `submitted` within 30 minutes of your push, the
  runner is down: say so in the journal, work locally, try again next session. While a request
  runs, do other work and look again later. Do not sit in a loop.
- The first request is already there: `farm_check` (the xfr candidate, seeds 1 and 3). Its
  results on `claude/cluster` are the proof that the round trip works.

## Done (kept for the record; do not redo)

- **Where one iteration's time goes** (owner, 2026-11-06): `research/data/itercost/README.md`.
  xorshift x0.5 is 39.06 ns: logic 1.03, excess delay 11.79, handshake 1.23, routing 7.85,
  RTZ 17.15. The critical cycle is the loop-control ring, not the datapath.
- **A second latch where the cycle waits on a handshake** (owner, 2026-11-09):
  `research/data/itercost/second_latch/README.md`. xorshift p8mo is 1.25-1.27x per round and
  passed the full gate (board item 11). collatz gained 1.8 ns only.
- **Storage chosen from the event graph** (owner, 2026-11-10): `research/data/eventgraph/README.md`.
  The graph reproduces all 26 itercost runs exactly and predicts new builds to about 1.4 ns.
  Storage plus fast fall: xorshift 1.34x, ipow 1.18x, collatz 1.13x (board items 13 to 15).
  Two-phase bound 1.78x on xorshift, 1.40 to 1.46x on collatz and ipow; the decoupled
  controller buys nothing. The owner chose to stay four-phase (2026-11-12).

## Effort and subagents (owner, 2026-11-05)

The owner raised the budget to about twice the single-thread, high-effort level.
Sessions run at max effort (`.claude/settings.json`). **You may use subagents,
but at most 4 at a time** (the owner's setting of 2026-11-07; it was 2 from 2026-11-15 20:15 to
2026-11-16 19:10 UTC on a usage scare, which a 16-hour reading has cleared). Wait for one to finish before starting another. A
subagent never touches git: it works in its own worktree or scratch directory
and reports back, and you review and commit what it found. Use them for
independent work that would otherwise wait (a second sweep while a build runs, a
proof while a check builds, a claim to reproduce), never to run the same work
twice. Never create scheduled routines or reminders.

The limit on progress is now memory and disk, not usage: the session has logged OOM kills
and disk-full restarts. Before starting a job, check `free -g` and `df -h`, and do not
run more than fits. A killed job is a lost result.

## No board for a long time (owner, 2026-10-25)

Nobody will run anything on silicon for the foreseeable future. Keep adding to
`BOARD-QUEUE.md` (one short entry per candidate; don't commit a bitstream for
each one), but never wait on it and never count it as verification. Goal 1 is
therefore as strong as the evidence available without a board, so make that
evidence stronger:
- more seeds (8+ for anything you ship as a default), with the worst seed
  reported, not just the mean;
- routed GLS at the slow AND fast corners of the SDF, plus delay scatter
  injected around the routed values (at least the measured 8.5% median ring
  scatter, and the tails beyond it), showing which margin fails first;
- negative controls that prove each audit and each GLS check can fail;
- re-checking the August silicon failures (bitstream bugs, memory inference,
  async latch, stale operands) as regression tests, wherever they can be
  reproduced without a board.

## Next, now that ring128 matches (owner, 2026-11-04)

Every runnable hard acceptance item matches, ring128 included at band 0.288 with a
0.76% residual. The gap left is the cell types the rings do not exercise, and only
the board can close it. The owner's rule for gaps like this: **pick a reasonable
parametric model, say what it is, run with it, and measure more later.** Do not
wait on data the project cannot get.

1. **The sim is the gate** (see "Once it passes acceptance"). For the cell types
   ring128 does not calibrate (CARRY4, MUXF7/F8, the slice output muxes), the
   default is the same band as LUT + wire, 0.288: same die, same process. Keep it a
   parameter (`GLS_SDF_BAND_CELL`), and also gate every design at the corner
   where those cells are at SLOW_MAX while everything else is at 0.288 (you
   already ran that check). Flops: none in the kernels, and the harness's flops
   are clocked logic covered by nextpnr STA plus the synchronizer rule, so they
   need no calibration.
2. **Fit the datapath band on the August gcd build.** The owner committed the
   August board builds and logs: `research/board/aug/` (README.md pairs each log with
   the `.bit` it programmed). `gcd_bench_gen` is the build behind the gcd cost model's
   board column (54-72% of the band on the datapath, against 0.288 from the rings).
   Run that exact build in the full stack, fit the per-iteration costs against
   `logs/gcd_cost.tsv` and `_gcdcost_*.log`, and do the same for the other matched
   kernels (collatz, collatz64, ipow, isprime, and their null builds for the
   harness overhead). If one band fits rings and kernels, the cell default
   stands. If the datapath sits slower, set the cell band from the fit, say so,
   and keep it a parameter.
3. **Speed: shrink the matched delays to what the sim proves.** The sizing guards
   were set for ~8.5% scatter, and the board shows 0.76%. A matched delay and the
   path it tracks are on the same die, so the shared corner cancels and only the
   residual and the cell-type mismatch need a guard. Shrink in small steps and run
   the full stack after each one (both corners, the measured residual as scatter,
   >= 8 seeds, derived oracles). A step that fails is reverted. Never go below
   what the sim proves at the slow-cell corner of item 1. Report the per-kernel
   speedup against BOARD-QUEUE #1/#2.
4. **Run every other kernel through the full stack** (ipow, xorshift, collatz,
   collatz64, isprime). So far only the rules have judged them.
5. **One ordered board list** at the top of BOARD-QUEUE.md for when the board is
   back, best first: gcd_ps with the 1000 vectors; the short-pulse C-element test
   (H_RUNT); the fastest design the sim accepts; a ring set on a second route, which
   would test the band transfer. Each item judges itself.

## First lead: a full-width gcd target for formal (owner, 2026-11-01)

Formal is proving that a gcd_hw bitstream is correct (claude/formal,
`formal/PROGRAM.md`, "THE goal"). Its current target, the BOARD-QUEUE #1
build, takes inputs from a 16-entry vector table, so "every a, b" cannot be
stated for it (`formal/FOR-RESEARCH.md` section 1). Build the same kernel
inside `cells/hw/gcd_ps.v` (32-bit operand registers from the PS, no vector
table), with the same flags and sizing flow as BOARD-QUEUE #1, put it through
the full stack (every audit, the fid GLS at both corners on >=4 seeds, with
operands from outside the 16 vectors and a derived oracle), and add it to
BOARD-QUEUE.md as a new item. Name one seed's `.bit` and `.fasm`, with md5s,
as "formal target" in that item. Check how the STATUS bits (i_ack, o_req)
cross from the async kernel into the PS clock domain; if there is no
synchronizer, that is a finding to fix first (see the async-latch lesson in
the journal). Do this before other leads. Also read FOR-RESEARCH sections 2
and 3: the kernel reorders pipelined pairs (the board harnesses must stay
sequential; check gcd_ps's FSM does), and the ua1 runt test is a cheap fid
GLS experiment.

## THE priority: a board-fidelity gate-level simulation (owner, 2026-10-27)

The owner considers this the most important thing for developing without a
board. It comes before every speed lead. Give it the main thread until it is done. Other work only fills idle cores.

### The audits are heuristics; an accurate GLS is the ground truth

The post-route rules (A/E/F/H/I/J, `tighten.py`, `skew.py`) are heuristics:
fast screens that say where to look and propose sizes. The ground truth is
meant to be a very accurate gate-level simulation of the routed FPGA. The
data for one exists in prjxray, so build it. This is the top lead under
goal 1, and it also unlocks goal 2: today a rule violation blocks a build
even when routed GLS passes, and that is where most of the remaining speed
is held back.

Why today's GLS is not that ground truth yet: `cells/gls/` simulates
nextpnr's SDF, and nextpnr's `getPipDelay` (`xilinx/arch.h`) is a single
number per pip. It is the pip's max delay plus one lumped RC term, with
the upstream wire length guessed from the Manhattan distance to the driving
pip. There is no fanout loading, no rise/fall, no fast corner, LUT
route-throughs are a flat 300 ps and site pips are 25 ps. The x0.9/x1.1
"corners" only scale those numbers. Silicon already disagreed: 76 of 128
rings ran slower than the SDF, by an offset of about +988 ps.

What prjxray's numbers are, and what they are not: they were extracted from
Vivado's timing model (`prjxray/fuzzers/007-timing`). prjxray's reduced model
matches Vivado to about +/-1.5% on most nets; clock nets are the exception
(`prjxray/minitests/timing/README.md`). Vivado's model is a sign-off model:
fast/slow, min/max corner bounds across PVT for a speed grade. It is not the
delay of this chip. Expect the board to fall inside [fast min, slow max] and
not on any one corner, and expect paths on one die not to sit at the same
point in that band. Check which speed grade the zynq7 data is for (the board
is -1). The ring data says where in the band this board sits. If a ring runs
slower than prjxray's slow max, the model or the comparison is wrong: chase
that before anything else.

Build it:
- A delay calculator that takes the routed design (`*_routed.json`: each
  net's pip list, so the real RC tree) and prjxray-db `zynq7/`
  (`tile_type_*.json`: pip intrinsic delays at 4 corners, pip and wire R/C;
  `timings/*.sdf`: cell arcs with rise/fall, fast/slow). Compute every
  sink's delay with the Elmore RC tree in `prjxray/prjxray/timing.py`
  (Outpin/Buffer/PassTransistor/Wire/Inpin, pi-model wires, `PvtCorner`);
  reuse it, don't rewrite it. Emit an SDF with min:typ:max per arc that
  `gls/gen.py` can read in place of nextpnr's.
- Check it on small cases by hand (one buffered pip; one pass-transistor
  chain; a fanout-of-N net) and against nextpnr's numbers. Explain every
  large disagreement before trusting either.
- **Validate against silicon already in the repo:** the n=128 ring
  measurements and the five rings in `cells/hw/README.md`, plus the
  board-measured kernel timings (gcd 310 ns to 6.34 us, the ns-per-iteration
  table) wherever the measured bitstream's route can be reproduced. Report the
  model's error distribution (median, tails, and whether it depends on length).
  What is left over becomes the scatter that GLS injects, and the measured
  ring scatter remains a floor.

Delay is not the only gap. A board-fidelity sim also needs:
- **The netlist the board actually runs.** Build the simulation netlist from
  the FASM or bitstream (with prjxray-db's segbits; look at existing fasm2bels
  work first) rather than from nextpnr's routed JSON. Three of the four worst
  bugs here were in the bitstream, where the netlist, the SDF and every
  simulation were correct. `fasm_audit.py` checks LUTs and DSPs only. A sim
  built from the FASM covers routing and every other bit.
- **Glitches and pulses as silicon has them.** Wires are already transport
  delays (`prims.v`). LUTs, MUXF7/8 and FF clock/SR pins still use iverilog
  module-path (inertial) delays, which swallow narrow pulses. A LUT is evaluated
  as a zero-time mux tree, so its internal hazards on multi-input changes are
  not modelled. Model what the silicon does (look for published LUT hazard
  behaviour), or show that no C-element or latch in the library depends on it.
- **Metastability.** The arbiter and synchronizers resolve in zero time in sim.
  Model near-simultaneous arrivals: random resolution time, or X, both
  choices exercised.
- **Within-die variation.** Use correlated per-region scatter plus per-wire
  random scatter, both sized from the ring data, not a single global scale.

### Acceptance: the sim must reproduce the board
Before the sim is trusted, it has to reproduce what silicon already showed,
from the same bitstreams or rebuilt identical routes:
- **timings:** the ring periods (n=128) and the board-measured kernel timings,
  within the measured scatter;
- **failures:** each August failure that was observed on silicon, simulated
  from the failing bitstream: gcd's livelock (the lut-pinmap bug), abs going
  negative, the gcd_bench_gen hang (the async latch corrupting the state
  register), the DSP products gated to zero, isprime's late read. A sim that
  passes a bitstream the board failed is not board-fidelity.

The owner is not sure how accurate the statistics on some of those board
failures are. Before using a silicon datum as an acceptance test, grade it
from what is on record: sample size; whether it was reproduced; whether the
instrument was itself verified (two board probes read stale operands, and
one checker was blind at all 24 points); and whether the stated cause was
later revised. Use only the well-established data as hard acceptance tests.
Deterministic bitstream bugs (lut-pinmap, dsp-constpins, dsp-areg) and the
n=128 ring set are good candidates. Treat the rest as soft evidence, and say
which is which in the journal. A soft datum the sim disagrees with is
something to look into, not proof that the model is wrong.

Write down each mismatch against hard data, then fix the model, not the test.

### Once it passes acceptance
A design is verified when this sim passes it: slow and fast corners, the
measured residual as scatter, at least 8 seeds, and derived oracles. **The
rules then do not matter.** They are possibly-inaccurate heuristics. Use them
to propose sizes and to say where to look, and never as a gate. Remove rule
gates from the ship path (keep the scripts as tools). A GLS failure always
blocks. Until acceptance is met, keep the current gates exactly as they are.

## Goals, in strict priority order

1. **Works on hardware, as far as can be verified without a board.** A faster
   design that might fail on silicon is worth less than nothing. The
   verification ladder, weakest to strongest:
   `cells/check.sh` gates, then every post-route audit in `cells/verify/`
   (rules A/E/H, loop audits, `tighten.py`), then routed back-annotated GLS
   (`cells/gls/`) across at least 4 placer seeds, with oracles derived from the
   C in `kernels/`. Anything that reaches the top of this ladder goes into
   `BOARD-QUEUE.md` with the exact command and the pass criterion. Prove that
   each audit can fail before trusting it to pass.
2. **As fast as possible.** The metric is ns per loop iteration (the critical
   cycle; delay sums do not predict it) and transaction latency for each kernel
   in `kernels/`. Report means across seeds, compared against the numbers in
   README.md and the most recent journal entry. Leads already known, in no
   particular order: rule E blocks tightening (rule A alone gave 1.99x on the
   board); enable replication for `bd_mux` control inputs; launch selection in
   rule E; placement (`rloc_stamp.py`); per-kernel RTZ tail (gcd pays 23
   cycles, cause unexplained); two-phase links (`bd_mlink.v`, standalone so
   far). A speedup counts only if every rung of goal 1 still passes.
3. **Features.** More of C lowered: memory, new kernels, and wider op coverage
   in `bdc/`. Dynamatic is not built in this sandbox and the frontend outputs
   in `cloud/fixtures/` cover the existing kernels. Building Dynamatic (LLVM)
   is allowed, but only as a background job, and only when goals 1 and 2 have
   nothing to work on.

## Budget

One session starts per day (owner, 2026-10-29). Run continuously: never end a
session on your own. When one lead is done or blocked, journal it and start the
next one; the leads under goal 2 and the journal's `Next:` lines are never empty. The lock keeps there from being two sessions at once, so:
- Refresh `research/LOCK` (commit and push) at least every 45 minutes. A lock
  older than 90 minutes counts as dead.
- Background processes die with the session. Commit before starting anything
  long, so that a killed session loses only the job that was running.

## Each session

1. `git fetch origin && git checkout claude/research && git pull --ff-only`.
2. **Lock.** Read `research/LOCK`. If its timestamp is less than 90 minutes old
   and it names a different session, another run is alive: stop immediately and
   change nothing. Otherwise write `<UTC ISO time> <your session id or random
   tag>` to it, then commit and push. Refresh it at every commit. If the push is
   rejected, someone else holds the lock: stop.
3. `cloud/setup-toolchain.sh` (from cold this takes a long time). If it fails,
   fixing it is the session's work. Never weaken `toolchain.sh`.
4. Read the last few entries of `JOURNAL.md` and pick the next step: the
   highest-priority goal with an open, concrete lead.
5. Work in small, verified steps. Commit and push at least every 45 minutes,
   with a `### progress HH:MM` note under this session's entry each time (take
   the time from `date -u +%H:%M` and the session heading's from `date -u`; never
   estimate it, since past entries ran up to 11 hours off the commit times), so that a
   killed session loses little. Exactly one `## Session` heading per session.
6. Keep the branch in a state the next session can pick up at any moment, since
   the session can end without warning: write the journal entry, update `BOARD-QUEUE.md`,
   clear `LOCK` (empty file), and commit and push.

## Journal entry format (append, newest last)

```
## Session <UTC date time> -- <one-line result>
Toolchain: <patch sha from $TC/openxc7/.patches.sha>   Seeds: <list>
Did: ...
Measured: <table: kernel, metric, mean, range, n, vs previous>
Does NOT show: ...
Next: ...
```

A negative or null result is a result: record it, including leads you
disproved.

## Landing work

- Push only to `claude/research`. Keep one draft PR `claude/research -> main`
  open and keep its description current (if `gh` is not available, skip this).
  Never merge.
- Revert anything that breaks a gate. A red branch blocks the next session.
- Never delete or rewrite the owner's or Devin's history.

## Read the independent audit every session (owner, 2026-10-27)

An independent auditor works on branch `claude/audit`. It writes only
`audit/REPORT.md` and `audit/findings/`. At the start of every session, run
`git fetch origin && git show origin/claude/audit:audit/REPORT.md`. Fix every
REFUTED or OVERSTATED row that concerns your files, or answer it in your
journal with evidence. Never edit the audit branch.

**First, the corner misreading (REFUTED by the audit).** The prjxray SDF
triples are `(FAST_MIN::FAST_MAX)(SLOW_MIN::SLOW_MAX)`
(`prjxray/utils/makesdf.py:63`). They are **fast and slow corners, not rise and
fall.** So the "O6 rise 45-56 ps, fall 100-124 ps" and the "rise and fall differ
by 2.2x" figures are wrong: 56 and 124 are the fast-corner and slow-corner
bounds of one arc. Nothing in prjxray-db separates rise from fall. Never mix
corners within one analysis (a fast-corner rise with a slow-corner fall);
use one consistent corner, or the corner model with scatter κ.
- Fix `cells/sim/bd_prims_sim.v:57-61` (BD_T_RISE 56 / BD_T_FALL 124, 5LUT
  55/152). Then re-run and re-judge every result that used it:
  tb_arb_overlap, arb_mtbf and the null-generator testbenches. The routed GLS
  (nextpnr SDF, 124 ps on both edges) is not affected.
- The audit also CONFIRMED the GLS sample-at-fire early edge, rule J's missing
  site-pin delays (BQ#1 may be negative under fast-early/slow-late), and the
  rule F in-flight gap. It found that the ring validation rests on ONE ring
  measured on silicon. Treat these as open defects.
