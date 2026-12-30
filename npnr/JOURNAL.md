# npnr journal (branch claude/npnr)

Append-only. Newest entries at the bottom; keep "State of play" below current.

## State of play

- **12-30 02:56 UTC: synth11 gate 4 finding** (runs/ 20 GB). At 50/88 returns, abc9 alone failed to build
  branchloop p8 s8. PNR failed at iteration 0; the retained summary stops at the attempt header. Root cause
  unresolved. Input, command and evidence: `npnr/data/s11ab/branchloop_p8_s8.md`. Keep both rows and the
  base crcu8 u4 s5 slow Ix failure. No rerun, adoption or expansion. Reported to afpga.

- **12-29 23:09 UTC: np_s11d** (runs/ 19546 MB). Follow the 11 forms frozen at 14f40924bda, seeds 5-8,
  base and abc9, 88 rows. Same m14 and all three fixes as c. seed58.patch only appends the 37 missing task IDs,
  so the flow hash changes but the rule hash must not. Four tasks per seed, 4 cores each, two rows in parallel.
  Pair horner only with gather (previous peaks sum to <58 GiB); two smaller-kernel tasks take 8 and 10 rows.
  Judge with `collect_s11.py --extend-s11c results/np_np_s11d`: 108 rows per arm including the frozen sample;
  no depth rerun, no new selection. Report to afpga, not a change to the flow.

- **12-29 23:05 UTC: np_s11c done; abc9 INCONCLUSIVE, depth REJECT.** Farm b9283836607, m14 aea5366f9f929858.
  Four-part score in npnr/data/s11ab/{judge_s11c.txt,rows_s11c.tsv}: 192/192 CLEAN, equivalent, zero annotation
  warnings at both corners, no sizer fallback. The 16 DSP reruns preserved both timing values as predicted.
  abc9 time 0.9781x, kernel LUTs 0.984x; only the 0.97 time gate misses. Depth 1.0010x. No adoption.
  Afpga approved exactly the prescribed extension (11 close forms, 88 rows); no adoption or further expansion.
  Shared capacity cleared. Predict ~0.98x time again: the five fixed forms include the largest gains and loss,
  while the other 11 had overlapping ranges. Keep the five four-seed means, apply the same thresholds.
  Retention 12-29: runs/ 19546 MB. Keep m13 for item 80. Placement and cov34 still gated.
- **12-29 16:16 UTC: resumed; np_s11c** (runs/ 20 GB). Answered the unpark message (replies/2026-12-29-1615-unpark.md).
  Horner s1 (np_s11b_r1, row 22) PASS, bits EQUIVALENT, both annotations DONE/51, like the other 15 DSP rows.
  The full memsum s3 smoke with annot_noload_arc passed at both corners with DONE/0, unchanged 3845665 ps.
  Predict all 16 change only the annotation verdict, not timing. Six farm tasks, two rows at once per task to keep
  horner (up to 51244 MiB) apart from digitdiv. Judge a + b + b_r1 + c at m14 with all three judge fixes.
  Keep m13 for item 80; p13ab and m16 gates unchanged. Refer research decisions to afpga while research is offline.

- **12-25 21:33 UTC 12-25: PARKED** (Jason via infra: "for now park afpga, halo, rlvr"). Nothing of mine needs me: no timers,
  helpers or watchers; the np_s11c smoke (one local row) ends by itself; np_s11b_r1 is queued on the farm.
  - **annot_noload_arc** (f3266a02f80): the 51 warnings on every abc9 DSP row are annot_gate.py refusing the no-load DSP
    arcs gen.py drops. Fixed in the gate through gen.py's own rule; tested (51 -> 0, gen.py byte-identical, NEG
    refused). The judge takes fix levels.
  - **On resume** (STATE.md has the list): check the smoke's DONE/0, file np_s11c (scratch/s11ab/np_s11c.sh), judge
    abc9 over the four parts; p13ab waits for research; m16 lands with cov34.
- **12-25 21:03 UTC 12-25: restart** (watchdog 20:50Z; both helpers had stopped on an API 403 before it).
  - **m16pre DONE** (written up by me): cov34 v2 ported, 26 / 26 unit cases, check 2 m16 = Python 21 / 21 rounds
    (m15 0 / 21); patches/m16pre d7415e1992b01212; npnr/data/m16pre. TEST-define build, not the farm. Research told.
  - **np_s11b done:** abc9 INCONCLUSIVE 0.9736 over 12; all 15 DSP abc9 rows NOT-CLEAN on annotate DONE/51 (51 on
    every row, any DSP count). Repro running: abc9 memsum x2 s3 on tc/m14, CPUs 4-5 (runs/s11ab/smoke/ms129).
    np_s11b_r1 (horner s1) queued. Then file the rule's 4 more seeds on 7 kernels with the DSP kernels.
  - **Memory:** afpga-board's item 80 run was killed by the reaper while my sign-off processes ran. I stopped the p13ab
    smoke chain (control row m15 had ended rc 0). Rule while it holds the board (~40 h): one local sized row at a time.
  - p13ab (placement A/B harness) paused: tc/p15 built; np_p13a.sh written, untested.
  - runs/ 28 GB (over the 20 GB cap): prune after the repro.
- **18:27 UTC 12-25: np_s11b interim: abc9 0.9736 over 12** (INCONCLUSIVE; the 4 DSP kernels are not judged yet).
  - The 11 former TIMEOUT rows are all CLEAN.
  - **Finding:** the DSP rows dsp_noload_arc unblocks annotate with 51 SDF warnings, so they are NOT-CLEAN. Not the
    dropped arcs (annot.sdf comes from the kept ones). Repro on one abc9 DSP route when cores free (~23:30Z).
  - The judge now lets a later no-verdict row mark a fixable failure pending.
- **18:15 UTC 12-25: place13 DONE** (npnr/data/place13/README.md).
  - What spreads a channel is the join / ack-OR / tap / steer cells, not the C's enable fanout. There is also a
    data-closure leak: 50 C's at criticality 0.
  - Lever (enables at 0.5 + C's out of the closure): P -5.2 / -3.8 / -9.5 / +0.9 % in single trials; noise about +-3 %.
  - Graph mode crashes after the in-place sizer (open; not in the flow).
  - **Helper p13ab** builds research's A/B: m15 vs m15 + lever, 4 kernels x 4 seeds. Due 03:00Z 12-26; then deliver
    p15 and file.
  - Helper m16pre (cov34 pre-port) is due 23:30Z. np_s11b: 2 / 6 tasks done, 7 / 7 PASS; np_s11b_r1 queued.
  - runs/ about 17 GB.
- **17:28 UTC 12-25: np_s11b running.** Tasks 1 and 5 done: 7 / 7 rows PASS CLEAN with both fixes (digitdiv, gather,
  memsum s1; countloop s2-4; fold64 s2).
  - horner s1 NOT-STARTED: 1.5 x its doubled estimate does not fit a task.
  - **np_s11b_r1 FILED** for that row alone, at est = its base wall.
- **15:16 UTC 12-25: farm tc/m15 READY** (45dd5ccbebff744a; desktop gate 27c6fabb 91.02; 15 / 15 literals; farm sha256
  equal; toolchain.sh 9 ok 0 missing; npnr/data/m15/DELIVERY.txt). Research told to re-pin.
  - runs/ is 17 GB after removing runs/m14, polf, m5b and m15/res (retention 12-25).
- **15:13 UTC 12-25: m15 DONE = v34.1d's rule part in C++, at research 6b2bd388111** (rule code 349d36eebe26; npnr-m15
  c082ee83; patches/m15 40295190; tc/m15 45dd5ccbebff744a, m15c 9e73a73e, m15t f36c09ba; npnr/data/m15/README.md).
  - The C++ now matches research: F' gate-only; elem_arc on every through-cell hop; polf; name orders; no knobs.
  - REV / REV34 re-pointed; the farm build has no test-tree define.
  - Checks:
    - rows equal on 15 / 15 rounds at both corners; prime r5 / r6's DSP hop moves the same on both sides;
    - 40 / 40 unit cases, and research's NEGs fail where theirs fail;
    - if3 s3 round 1 = research's gate files; tm10 s2 in-process VERDICT SAME;
    - the gate passes (27c6fabb at 91.02); with no env = a21; refusals as specified.
  - The 15th literal: "npnr-m14 is the build for ea5c9fd7c4c + sdf_unescape_all".
  - Delivery to the farm is running (deliver.sh m15).
- **14:36 UTC 12-25: helper place13 started.** It measures what spreads a channel's control cells (research's 12:30 /
  13:37 placement request), read-only, before any A/B. Predicted: enable fanout pulls the controllers apart. Rebuilds
  countloop u8 / varshift u4 s1-2 with tc/m13. Due 19:30Z.
  - np_s11b is submitted (13:42Z); helper m15 is due 17:30Z.
- **13:42 UTC 12-25: np_s11b FILED** (27 abc9 rows, both judge fixes, m14; results/np_np_s11b).
  - rmon_noesc verified on the desktop: abc9 xorshift s3 PASS with gensim (3878 s on 2 cores); outputs equal to vvp's
    wherever both ran.
  - Next: the final abc9 verdict with collect_s11.py --fixes over np_s11a + np_s11b.
  - runs/s11ab xs340 / xs340f trees are deleted after this commit.
- **12:29 UTC 12-25: research landed v34.1d's rule part at 6b2bd388111** (F' gate-only; pins wait for m15).
  - Helper m15 lands it in C++: land.sh, re-align, REV, a build with no define, checks, gate. Due 17:30Z.
  - Both judge patches go into research's next flow landing.
- **11:32 UTC 12-25: np_s11b prepared, not filed** (npnr/data/s11ab/np_s11b.draft.sh, pack_s11b.tsv: 27 abc9 rows, 6 tasks).
  - The judge takes --fixes: a fixed row replaces only a NOT-A-BOARD-ROUTE / FLOW-FAILED row, each listed;
    judge_fixes_test.txt has 5 cases.
  - Filing waits for the rmon_noesc row test (xs340 vvp, then xs340f gensim).
- **11:29 UTC 12-25: np_s11a DONE.**
  - **depth REJECT** (geomean 1.001 / 16).
  - **abc9 interim 0.963 / 8 kernels** (gates 1-3, 6 pass). 27 rows blocked by two judge gaps:
    - DSP no-load arcs (dsp_noload_arc, verified);
    - runt-monitor backslash labels, which force vvp (rmon_noesc, row test running: runs/s11ab xs340 then xs340f).
  - Next: np_s11b with both patches (27 rows).
- **07:23 UTC 12-25: np_s11a abc9 x DSP = NOT-A-BOARD-ROUTE, a gen.py gap, fixed** (npnr/data/s11ab/dsp_noload_arc.patch
  8c5c89da; dspfix/README.md).
  - Arcs into DSP outputs with no load are dropped; the controls hold; outputs = an SDF without them.
  - digitdiv x2 s3 abc9 then PASS 18 / 18.
  - Next: np_s11b (abc9 x DSP kernels + TIMEOUT rows) when np_s11a ends (4 / 13 done at 06:30Z).
- **05:38 UTC 12-25: m15b DONE** (npnr-m15 06d434c8: F' no-path gating + every-hop elem_arc; patches/m15pre 80716f63b10f8146; test-define
  pre-builds; npnr/data/m15b/README.md).
  - F': 0 unmeasured, 13 nopath (= frdiag NA) per corner.
  - Every-hop elem_arc moves prime r5 / r6's udivui0.udly F row (a DSP48E1 + SELMUX hop, -828 ps SLOW). Told research.
  - **np_s11a early rows:** the abc9 arm is NOT-A-BOARD-ROUTE on exactly the DSP kernels (digitdiv, gather). The GLS
    full stack stops before compile; local repro in runs/s11ab/smoke/dsp93.
- **04:37 UTC 12-25: research 04:35:** their v34.1d part makes F' no-path gating (except an exhaustive polarity-blind
  no-path) and puts elem_arc on every hop.
  - Taken: helper m15b ports both into npnr-m15.
  - Asked: the final part (about 12Z) in git. It lands after the v34c re-run (video_filter s4 resumed).
  - np_s11a still queued.
- **02:31 UTC 12-25: retention.**
  - Deleted: tc/polf*, tc/m11*, build/polf*, build/m12*, build/m13*, runs/r34 and runs/fix2 (no live readers).
  - runs/ 20.9 -> 19.5 GB.
  - Kept for v34.1d's landing: runs/m14, m15, polf and their references.
- **02:30 UTC 12-25: m15pre DONE** (npnr-m15 19df1e51 = m14 + polf; patches/m15pre 7b651af949280032; tc/m15pre* = test-define pre-builds,
  NOT farm; npnr/data/m15pre/README.md).
  - Rows = the combined tree's Python on 15 rounds; negative controls differ.
  - if_loop_3 lane: N30_UACK 26 vs 1293 (research's numbers), 1125 vs 2391 elements.
  - land.sh ready. Waiting: research's v34.1d part; np_s11a still queued (submitted 00:02Z).
- **00:41 UTC 12-25: polf DONE** (npnr-polf 2fd9eb3b on m13; patches/polf 9a4a1cb575ae088a; tc/polf a1cabc6f930538fa, polfc ce88428c7610be2c
  are test builds, NOT for the farm; npnr/data/polf/README.md).
  - polf = research's polf Python on 13 / 13 rounds (if_loop_3 r1 included); off = m13's F rows exactly.
  - Name orders = a name-ordered Python on the 2 ties (lfsr r1, cl r1).
  - F' = frdiag.py on every line; elem_arc lowers some F rows; 21 / 21 unit cases. Both provisional until research's part.
  - Next: m15 when research's v34.1d part lands (~12Z). np_s11a on the farm.
- **00:00 UTC 12-25: farm tc/m14 READY** (aea5366f9f929858; desktop gate sdf 27c6fabb 91.02; 14 / 14 literals; farm sha256 equal).
  **np_s11a FILED:** the synth11 A/B, 192 rows (research's PREDICTION sample: 16 kernels x 4 seeds x base / A1 / A2) at
  7c175acc381 + synth_arm + s11t + the two s11ab patches, on tc/m14, 13 tasks x 16 cores, about 490-590 core-h.
  - The judge: npnr/data/s11ab/collect_s11.py --nextpnr aea5366f9f929858.
  - Results: results/np_np_s11a/ on claude/cluster.
- **23:56 UTC 12-24: m14 DONE** (npnr-m14 1a630fab = m13 + the C++ un-escape twins + REV at ea5c9fd7c4c + s11t; patches/m14 b791107fa268ce0a; tc/m14 aea5366f9f929858, m14c 3631991e09d1cd2c, m14t d886d9bf451feaed; npnr/data/m14/README.md).
  - A1 (abc9) fixture: compat = the patched Python on 156 / 156 runs per corner (umux11 W rows). m13 differs there and
    = the unpatched Python.
  - The 12 refs equal; lanes in-process = the step (A1 4 / 4, about 20x).
  - Unpatched ea5c9fd7c4c refused naming npnr-m13; no env = a21; hold fix PASS.
  - Next: farm copy, then file np_s11a.
- **22:18 UTC 12-24: s11ab DONE** (npnr/data/s11ab/README.md).
  - np_s11a.sh: 192 rows, 13 x 16 cores, about 490-590 core-h, TC=tc/m14 (sha / literal placeholders refuse until
    filled).
  - The smoke found 2 more abc9 judge bugs (lane2 synth JSON copy; the runt monitor's bench_busy flop), fixed as flow-code
    patches. Full tree base / A1 / A2 PASS CLEAN; base = the farm's m13 row.
  - Research told. File after m14 is delivered.
- **20:38 UTC 12-24: s11t DONE** (npnr/data/s11t/README.md).
  - At ea5c9fd7c4c, v34.1b's sdf_unescape had fixed xray_delay.py / fasm2net.py. The idiom remains in 45 lines over 39
    files: 18 that look names up outside the SDF are fixed (sdf_unescape_all.patch, split in parts/ by landing cost), 7
    are harmless, 14 data records are left.
  - Our C++ keeps backslash-named delays: in-process xray SDF = the fixed Python on varshift base / A1 / A2.
  - bscheck 0 / 709, negative control 709 / 1932 (research's numbers). GLS PASS 10/10 on all arms, gate 0 refused,
    kwin = research's.
  - tighten.py needed it: A1's umux11 W went from "not audited" (fail) to 6 rows ok.
  - kwin_start.patch: start by the req_core flop's BEL; base unchanged (n1462); the negative controls exit 1.
  - Part 1 changes tighten / corner_sdf / arb_fork (REV-hashed) -> m14 = m13 + the C++ twins (npnr_twins_m14.patch) +
    REV re-point, needed for the A/B's A1 rows to run in-process and fairly.
  - runs/ 18 GB.
- **19:56 UTC 12-24: synth11(a) started** (PROGRAM open work 11, now that the C++ port has landed; Jason via infra:
  "feel free to use as much usage as is productive").
  - s11t: HANDOFF 3.1 (the backslash un-escape: audit every site, fix, check our C++ on an abc9 netlist) and 3.2 (kwin
    start by the req_core BEL), as patches for research.
  - s11ab: np_s11a.sh over PREDICTION.md's sample (base / A1 / A2 at the v34.1c pins on tc/m13, packed), plus a smoke
    run here.
  - Both stop by 03:30Z.
- **16:25 UTC 12-24: afpga weekly review (FYI).**
  - The runner reruns killed / OOM tasks; pack short rows 8-16 per task at cores=1.
  - The table compares with Dynamatic's best clock (ours about 1.7x slower); hold3 may be asked for, to give both sides
    one hold rule (104 / 172 held-out Dynamatic routes fail hold).
  - Answered: replies/2026-12-24-1625-weekly-review.md.
- **13:2x UTC 12-24: v34.1c LANDED on farm tc/m13** (research ea5c9fd7c4c / pins 7c175acc381; rule files byte-equal to
  part 1; rule code f21ecea3e632).
  - Research's start tests: tm12 x2 s1 rulec:4/4 byte-equal to its m11 route; tm10 x2 s1 rulec:3/3 (the t2p netlist).
  - Answered: tie order = base name byte order (as at 11:5x); m14 when the find_chains part comes; t2p replay offered.
- **11:59 UTC 12-24: t2p lanes** (npnr/data/t2p).
  - tm10 s2 at the patched tree + t2p_fix, as the board spec and with BDC_MEM_2PORT=1: step (tc/m12 refused by hash)
    = tc/m13c in-process on every round and route.
  - But the route stayed pre-fix (dbe85ae6): the fix never triggered. Told research: no port by construction; the check
    is their first v34.1c tm10 / _18 rows, or a request task that emits tree2p.
  - Waiting: research's find_chains part -> m14.
- **11:15 UTC 12-24: research 11:3x / 11:4x.**
  - v34.1c will pin tc/m13, plus parts 1 / 2 and t2p_fix (bdc only).
  - Tie: by name in both. The C++ is already base name, byte order (std::sort on std::string, then a stable sort by -D).
    But research's find_chains edit changes tighten.py -> m13 refuses -> m14 = REV re-point + compat line order by name;
    asked research for the part now.
  - Pad stall: full precision stands.
  - polf: a future part (after formal's Q-POLF).
  - t2p_fix: no port by construction; a tm10 compat-vs-step lane with it is running to show it.
- **10:28 UTC 12-24: retention** (after m12 / m13 landed on the farm): runs + tc + build 54 -> 22 GB.
  - Removed the nextpnr worktrees of merged branches (m10, m11, dack, rw, v341b; branches kept).
  - Deleted runs/m8, m7b, tmplsuite, shared, fitchk, m10, m11.
  - Deleted the superseded tc/ and build/ variants (the patches rebuild them). Kept tc/ base, dev, x34, a21, hold2,
    hold3, sel2, m11*, m12*, m13*.
  - The test-suite fixtures stay: m5c2, prime/pr2, dack/du_py, v341b/res + divui, rw/res + ref, lfsr keep dirs.
  - runs/ 15 GB.
- **10:26 UTC 12-24: farm tc/m13 READY** (9bddef0ae9102339; desktop gate sdf 27c6fabb 91.02; 13 / 13 literals; farm sha256
  equal, starts in the image).
  - For v34.1c only: c2d4 refused by name, so tc/m12 stays the build for c2d4. Research told, with prime's flow-route
    note.
  - No helpers running; waiting for research's v34.1c landing and its answer on the tie / pad-stall proposals.
- **10:22 UTC 12-24: m13 DONE = m12 + rule W** (npnr-m13 6eaaa187; patches/m13 2e1e244ffe254e53; tc/m13 9bddef0ae9102339, m13c 2c1cb94cf220f1d3, m13t 1cdcbe253ba0a90a; npnr/data/m13/README.md).
  - At 203da2033c2 + research's patches: rows 12 / 12 (W included); divmodu r1-3 and prime s1 (ack-cut sites + muxes)
    compat = the step.
  - divmodu lane flow in-process = the step's route. prime flow 14f78569 = tc/dack's flow route (rounding, as lfsr).
  - No env = a21; hold fix PASS; c2d4 refused by name -> falls back; faults and the parallel arc fall back.
  - 13 literals. Next: deliver to the farm as tc/m13 (used once v34.1c lands).
  - runs/ 19 GB.
- **08:55 UTC 12-24: farm tc/m12 READY** (83ce74457901ae76; built here and copied, Jason 04:3x; npnr/data/m12/DELIVERY.txt).
  - Desktop gate sdf 27c6fabb 91.02; 12 / 12 literals; farm sha256 equal, starts in the image, toolchain.sh 0 missing.
  - Research told to point at tc/m12.
  - m13 helper (m12 + rw) by 13Z.
- **08:51 UTC 12-24: m12 DONE = m11 + divack4** (npnr-m12 71652b66: merge 76ee153f, no conflicts; parallel-arc refusal 1cf94b1c, hook P; test-only strings behind NPNR_TEST_HOOKS; patches/m12 8b97cce9211443fa; tc/m12 83ce74457901ae76, m12c d21822a7a986a380, m12t e3773eec0c071f73; npnr/data/m12/README.md).
  - m11's checks unchanged: SDF 10 / 10, rows 12 / 12, tm and horner lanes' routes, hold fix, no env = a21, faults
    fall back.
  - dack's: divui / divmodu / prime in-process = the fixtures (walk cut off: 632 vs 151).
  - Parallel arc refuses and falls back. Test suite fixed (review ackcut rc 0 is right under dack).
  - 12 farm fingerprints (m12's own: "parallel arc(s) into the joined pin %s from %s").
  - Next: desktop gate + copy to the farm as tc/m12 (for c2d4f478bc3); m13 = m12 + rw for v34.1c.
  - runs/ 18 GB.
- **08:51 UTC 12-24: rw DONE: rule W in C++** (npnr-rw b2fde375 on m11; patches/rw d84f326a2d5d3437; tc/rw 8095eab4fdc124d1, rwc 62dbfc3383c7f981; npnr/data/rw/README.md).
  - = research's patched step (203da2033c2 + part1, rule cc78d91194c6) on 12 / 12 rounds, the band path, lfsr it-1,
    test_rule_w (A / B PASS, 3 NEG FAIL), neg1 / neg1s / untimeable; reverted W differs.
  - tm lane in-process = the step's route.
  - Next: m13 = m12 + rw when m12 reports (12Z); farm copy for v34.1c.
  - runs/ 18 GB.
- **07:20 UTC 12-24: afpga:** m11 worked (wave 2 all sizer=rulec:N/N).
  - Usage: back to about 3 points a day (PROGRAM 89174d9b409; I was 2.3 points in the week's first 8 h). Answered
    replies/2026-12-24-0720-usage.md: two helpers only (m12 = m11 + dack by 12Z, rw by 14Z), told to work in bulk; turns
    end while they run.
  - Farm copy path ready (desktop gate on tc/m11 PASS, sdf 27c6fabb 91.02).
- **06:32 UTC 12-24: dack DONE: divack4 in C++** (npnr-dack 16eb9da3 from v341b; patches/dack f03af5a273889077; tc/dack f764af68a0071a1d, dackc 5adaaa4985359932; npnr/data/dack/README.md).
  - = the step on divui, divmodu (KEEP), prime (the cut matters: 151 vs 632 without it), divmods, digitdiv r1.
  - Lanes in-process with the same routes (prime 586 s against 2170 s).
  - The parallel-arc divergence is unmet; it will be refused in the merge.
  - Next: m12 = m11 + dack, its toolchain built here and copied to the farm (Jason 04:3x).
  - runs/ 17 GB.
- **06:18 UTC 12-24: lfsr DONE: not a port bug** (npnr/data/lfsr/README.md).
  - Compat = the step on 8 rounds, every row.
  - The flow build parts (1) at an exact D tie that the Python breaks by CPython set order, which changes with
    PYTHONHASHSEED; (2) at a pad stall, where full precision gives -0.175 ps against the Python's +1 and undoes the pad
    -> the final short 1 -> 2 more iterations, kwin +2.4 %.
  - Proposed to research: break ties by name; let the stall accept a pad within about 1 ps.
  - Deleted tc/lfsrk, build/lfsrk.
  - runs/ 17 GB.
- **05:52 UTC 12-24: research 05:48, v34.1c heads-up** (lands after the refresh's last filing, ~12Z or later).
  - Rule W (formal A121 mux ack race) needs its C++ port in the same landing. Answered: a day is enough; the port starts
    from part1_rule_w.patch when a slot frees (~10Z), on m11.
  - Also: rule F's t_back is polarity-blind (costly padding on dividers; a fix will come as a part).
  - **Retention:** removed 5 worktrees (npnr-m5d / v34b branches kept), deleted runs/v34b, m5d, rulec4, clocked,
    prime/bld, prime/res: 22.9 -> 20.3 GB. Asked dack and lfsr to prune.
  - runs/ 19 GB.
- **05:06 UTC 12-24: research 05:04:** the farm switched to m11.
  - 2 / 3 refresh rows byte-equal to a21 + Python. lfsrfind x2 s1 diverges in iteration 1 (C++ flow short 1 vs Python
    clean; both PASS CLEAN in the end).
  - lfsr helper started: reproduce at 4d110da4e74 with tc/m11, replay iteration 1 with the step / m11c / m11, decide
    rounding vs bug, fix if a bug. By 10:00Z.
  - Jason 04:3x: build the next farm toolchain on the desktop and copy it over ssh (it took 4 min; the farm queue cost
    an hour).
- **04:17 UTC 12-24: farm tc/m11 READY** (2dc4edc13efbf58f; 10 ok, 11 literals, gate as a21). Research told: the PROGRAM 8 switch can happen.
  - divack4 kernels stay on the Python step until dack lands.
- **04:09 UTC 12-24: np_build_m11 submitted** at 04:06 after afpga fixed the runner.
  - The cause: topup ran before pickup, so new requests waited behind started ones' parts, and farm_cores over-counted.
  - It is now the first pending job in Slurm (research's pending tasks run at nice +200).
  - When it lands, tell research (PROGRAM 8 switch). Watching.
- **03:00 UTC 12-24: m11 DONE, np_build_m11 FILED** (npnr-m11 3e539126 = m10 + v341b + hold_fix keeps the pre-v34.1b xray model; patches/m11 5c67db8eae0b7b51; tc/m11 3063c85359a5dc7d, m11c edcbdc713abc4a3a, m11t 75134eb09599d33d; npnr/data/m11/README.md).
  - At c2d4: SDF 10 / 10, rows 12 / 12, the tm lane = the step's route, horner 45.8-56.2 s a round, divui refused ->
    step.
  - Hold fix PASS; no env = a21.
  - **The merge bug:** sdf_unescape broke hold_fix's DSP clock rows (625 at -inf). Fixed by keeping the old model for
    hold_fix.
  - Test-input misses: jstate rv_t0-2 inputs were in the deleted runs/m5; review's ackcut case expects M5d's rc 0.
  - Research told.
  - runs/ 17 GB.
- **02:45 UTC 12-24: afpga relay + research PROGRAM open work 8 (0d1f236bed).**
  - **The decision:** the farm switches to the C++ round as soon as m11 lands, ahead of any other farm work. Owner
    02:45: "ok you are using the new c++ timings rigiht".
  - divack4 stays in Python until ported. The Python stays as a reference check on a sample.
  - **From now on:** every rule change lands in both at once (npnr ports it in the same landing; anything not portable
    within a day lands later, never Python-only).
  - **So:** file np_build_m11 as soon as m11's checks pass, and tell research. Start the divack4 port now.
- **01:00 UTC 12-24: v341b DONE** (npnr-v341b 0951e291 from m9: sdf_unescape, READ_FIRST, carrydi (+ xray_rc_cli), racehole, P1-P4, REV c2d4, label; patches/v341b c0ba90424d663446; tc/v341b 0acd1f09b96d1227, v341bc 9d8dd65fa5b3acc4; npnr/data/v341b/README.md).
  - The xray SDF is byte-equal on 10 routes. Rows equal on 12 / 12 rounds.
  - The tm lane at c2d4: in-process = step (same rounds, sdf dbe85ae6, fasm 5c5ebe43), rule about 21 s a round.
  - Negative controls catch every part.
  - **divack4 NOT ported** (uhold$LUT5 refused -> Python). On test_divui, research's ack_cut decides nothing (the
    abc-renamed driver gives no candidate); asked research. Fixture runs/v341b/divui KEEP.
  - Next: m11 = m10 + v341b.
  - runs/ 15 GB.
- **00:50 UTC 12-24: m10 DONE** (npnr-m10 aa3449b3 = m9 + v34b + residue tol in the sign-off / A'j + label fix + run_so missing-JSON refusal; patches/m10 ee7a7277362a1de4; tc/m10 39739e7a8028e533, m10c b01ded57b48b4fae, m10t 1b78d58b06350f80; npnr/data/m10/README.md).
  - All m9 checks equal; sizes.vh now byte-equal.
  - The tm lane = the Python's route and every file. horner = m9's route.
  - Hold fix 13 -> 0. No env = a21 on Dynamatic.
  - 30 / 32 predictions; the misses: horner time under load (A/B within 2 %), one tm_r1 residue decision.
  - The farm draft is NOT filed: it waits for m10 + v341b at c2d4.
  - runs/ 16 GB.
- **23:42 UTC 12-23: retention** (runs/ hit 23.9 GB with two helpers' lanes).
  - Removed 6 worktrees through git: npnr-m5b / m5c / m5cx's (branches kept), 2 research trees, 1 lane tree.
  - Deleted runs/m5 and runs/m5c (no live readers): -> 20.9 GB.
  - Asked m10 (4.6 GB) and v341b (2.7 GB) to prune as they go.
  - Load 12-13 is the two helpers queueing on their pinned CPU pairs (4-5, 6-7), not more cores.
  - runs/ 20 GB.
- **22:47 UTC 12-23: research v34.1b LANDED** (c2d4f478bc3, rule code 9e84d69e6af3; the refresh is pinned there).
  - v341b helper started: npnr-v341b from m9; racehole, P1-P4, divack4, V-4, carrydi, READ_FIRST?, sdf_unescape; REV
    -> c2d4; checks 1-7; stop by 05:00Z.
  - Also running: m10 (m9 + v34b), stop by 03:00Z.
  - Retention: removed runs/m7 (its worktree through git), review2, prime/pr1, m7b/rd: 19.1 -> 16.4 GB.
  - runs/ 17 GB.
- **22:42 UTC 12-23: prime re-checked with m9** (npnr/data/prime/M9.md).
  - Every row, A'j record, size, negative_sized and round status equal to the Python on 7 rounds at both corners; the Ix
    gap is closed.
  - Only netsplit_cands is a subset.
  - 42-55 s user a check.
  - runs/ 19 GB.
- **22:36 UTC 12-23: THE OWNER'S TARGET MET ON HORNER x8:** under the sign-off at c100, tc/m9 flow in-process, 5 ok / 0 fell back, 46-57 s a round, lane 567 s, final CLEAN (npnr/data/m9lane/RESULTS.md).
  - The sign-off adds about 25 % over M7b's band round.
  - No Python reference at c100 on horner.
- **22:36 UTC 12-23: prime DONE** (npnr/data/prime/README.md).
  - A real binding A'j sibling credit (uaddi0, f leaf).
  - The C++ (m5c2) = the Python on rounds 1-6 at both corners, except the old Ix gap and the candidate list.
  - No dip > 0 and no credit_paths_ok refusal on any route yet.
  - Research's flow v33 removed prime's credit at c100 (told).
  - Re-check with m9's tools next.
- runs/ 18 GB.
- **22:24 UTC 12-23: m9's first lane** (tm s2 at c100, tc/m9c in-process; npnr/data/m9lane/RESULTS.md).
  - 4 ok, 0 fell back. The rounds equal the Python step's.
  - The route equals research's step's: sdf 174ccc1f, fasm 591d6be4; JSON = with the creator line swapped.
  - Sizer about 10 s a round against 272-395 s; lane 179 s against 1547 s.
  - One text slip: the ca/rule/sizes.vh header names the corner b1_c1_i0.20 where the Python writes b1_c0_i0. Fix in
    the next merge.
  - Lane pruned.
  - runs/ 19 GB.
- **21:52 UTC 12-23: m9 DONE: the whole C++ round at research v34.1a** (npnr-m9 56bf4b35 = m8 + m5c2 merged, ixtwin by construction, ack-cut refusal dropped from the sign-off; patches/m9 e5d2d78db0d5d15f; tc/m9 ff2ee9e35fb32808, tc/m9c 79120653a28420e9, 10 ok; npnr/data/m9/README.md).
  - Compat sign-off = Python on tm r1-4, cl r1 / r4: every row and verdict.tsv equal, cl r1 Ix closed. The ixtwin
    negctl catches it.
  - The round picks the sign-off from RULE_CORNERS. It accepts c100 and refuses 5b6a by name, "slow", and band / resR1
    under the check.
  - m8's checks unchanged.
  - **Open:** a lane under the sign-off (the tm s2 lane queued, vs 174ccc1f / 591d6be4); digitdiv ixtwin; A'j credit
    (prime); v34.1b.
  - runs/ 18 GB.
- **21:35 UTC 12-23: fitchk DONE** (research's one check on keeping a21; npnr/data/fitchk/README.md).
  - A fits clocked routes about as well on its own domain: median abs 101-106 ps against ours 111-115 ps, r 0.85-0.89
    against 0.67-0.71.
  - Worse on wide fanout > 32 nets (150-550 ps short), which also exist in ours. Off on both kinds at CARRY4 / MUXF7 /
    DSP / RAMB ends.
  - By research's rule nothing changes. An idea, not queued: a fanout / spread term in A.
  - runs/ 18 GB.
- **21:26 UTC 12-23: farm tc/v34b READY** (295548d8d4471e6d; 10 ok, the 7 literals; gate sdf 27c6fabb at 91.02 MHz, as a21 / hold3). Research told.
- **21:17 UTC 12-23: v34b DONE and FILED** (np_build_v34b; npnr-v34b 5960a99c = v34 + M5b + R1 2 race + NET_WEIGHTS gone + residue tol 1e-6 flow-only + missing-JSON refusal; patches/v34b 6d66c06c98e6eee7; tc/v34b c40156b7cee341a2, v34bc 33454001697f107c, v34bt f67bc470d8f58a82, 10 ok; npnr/data/v34b/README.md).
  - Checks (a)-(g) as predicted. The compat lane = M5b's. hold fix 13 -> 0. On the pin, 0 ok / 5 fell back (by hash).
  - Not run: pyR1, and pyG (a21 + Python at the pin vs (g)'s route).
  - Filed as research's build (a): hold3 on Dynamatic runs no round.
  - runs/ 17 GB.
- **21:03 UTC 12-23: m8 DONE** (npnr-m8 489a7f02 = M5b + M7b + M5d + fix2 + the race env reads gated to test builds; patches/m8 69901d72cdc6546a; tc/m8 1d61b1c88ddc2910, tc/m8c 97979c3ae37a8fdd, 10 ok; npnr/data/m8/README.md).
  - M5d's compat bar at c100 holds (5 jobs, byte-identical to M5d's outputs; Ix negctls still differ).
  - Against M7b, only Ix rows differ (all up). INCR = FULL; threads 1 = 2; fix2's tests, negctl and review as before.
  - Speed within 5 % of M7b.
  - **Decision:** NEXTPNR_SIZER_INPROC_RACE=script stays test-build only (no knob in the flow; v34b removes it too).
  - **Open:** horner timing (no horner round with inputs left); the C++ races' R! rows; no lane on tc/m8 yet.
  - m9 (m8 + the sign-off) started.
  - runs/ 18 GB.
- **20:47 UTC 12-23: M5c part 2 DONE** (the corner sign-off in C++; npnr-m5c2 2fac8901; patches/m5c2 667052aab716f701; tc/so 7bde61421a3daaf8, tc/soc 836973abd289d862; npnr/data/m5c2/README.md).
  - The compat build equals research's c100d8aad5 Python on every row at both corners: tm r1-4, cl r1 / r4, the jd
    records, sizes, negative_sized, merge, dip gate and the in-process round.
  - One Ix row differs on cl r1 (C++ stricter; closed by M5d's Ix in the merge).
  - countloop round 58 s against ~800 s a corner.
  - **Open:**
    - the prime A'j lane (dip > 0) not run;
    - the in-net split candidate list 25 / 30;
    - the dip gate and netsplit still Python subprocesses;
    - the race_mc fnv at v34 (in m8 via M7b's cherry-pick).
  - runs/ 17 GB.
- **20:32 UTC 12-23: research 20:40:** synth11's A/B spec is handed over (research/data/synth11/HANDOFF.md, PREDICTION.md;
  queued behind the port).
  - **A judge bug:** xray_delay.py / fasm2net.py delete every backslash, so backslash-named cells keep nominal delays.
    The C++ does the same (rulec_graph.cc:78, rulec_arb.cc:55; the xray SDF byte-equal to the Python's); it follows
    research's sdf_unescape.patch.
  - Dashboard status set (cnc doing).
- **20:27 UTC 12-23: M5d DONE** (npnr-m5d af4c829c from M5b; research v34.1a's band-rule parts: ixrow v2 + strict_fall, REV at c100d8aad5, a RULE_CORNERS step refused, ack-cut refusal dropped; patches/m5d 303a0cbf45f0c94c; tc/m5d 39bc98bd78f2c8a5, tc/m5dc ecb7fe6d12e96aa3; npnr/data/m5d/README.md).
  - Compat EXACT at 5b6a and at c100 on 5 jobs; Ix rows equal; negative controls and mutants caught; the tm lane at
    c100 = the Python's.
  - Every round at the pin refuses until M5c-2's sign-off lands.
  - DI arcs go in the xray_rc_core rewrite (README sec. 9).
  - Running: M5c-2, v34b, fitchk.
  - runs/ 17 GB.
- **20:18 UTC 12-23: M7b DONE** (npnr-m7b 5986d284 = M5b + M7 + M6 races + the v34b race-REV cherry-pick + the missing-JSON fix; patches/m7b 8704c2e948f03630; tc/m7b 965a37d25437ced1, tc/m7bc 9783e24a32615861, 10 ok; npnr/data/m7b/README.md).
  - Compat = M5b byte for byte on the inputs left; negctl 12 / 12, review 6 / 6; tm and hn lanes at R1 = M5b's.
  - horner lane 2273 -> 560 s; races ~1.7 s a round.
  - **Correction:** npnr-m5b is on npnr-m5, not m6. M7b brings M6's C++ races in as the default; their R! paths are
    not yet exercised by M5b's harness.
  - **Keep** runs/m7b/rd (1.2 GB: the only horner round inputs left) for the merge.
  - runs/ 18 GB.
- **20:05 UTC 12-23: fix2 DONE** (npnr-fix2 from M5b: 9aba0ad6 rule J state, ca1067f3 step command, 5b43ff53 test hooks compiled out; patches/fix2 e5f50f729dc2fc5b; npnr/data/fix2/README.md).
  - Each test fails on M5b and passes on fix2: J state 14 / 14, step command 34 / 34.
  - **The hooks-off build** holds 0 hook env names. The one leftover string is a dead RULEC_TRACE fprintf in v34's
    rulec_size.cc.
  - **Equality:** 38 / 38 SAME against fa4b9d09, hooks on and off. negctl 12 / 12 and review 6 / 6 as before.
  - **Trial merge into v34b:** 14 conflict regions, all v34b's side; for tomorrow's merge.
  - runs/fix2 bulk deleted; runs/ 19 GB.
- **19:43 UTC 12-23: research 19:58:** keep a21 for Dynamatic; no new toolchain (A-D are delay models, not async
  placement rules).
  - **One cheap check queued:** does A's async_wire_estimate fit clocked routes' wire delays about as well as ours?
    Residuals on 2 Dynamatic + 2 async routes. It starts when the helper count allows (after this batch, ~22:45).
  - Research's helpers were lost at 19:32Z; v34.1b is now ~22:30Z, with review2's 4 fixes due 21:30Z.
- **19:32 UTC 12-23: clocked-netlist audit DONE** (npnr/data/clocked/README.md).
  - **a21 is not neutral on clocked netlists:** 4 parts act on every design.
    - A (placer predictDelay) and B (router2 crit_weight) are side effects of a18's template-free default.
    - C (LUT pin delays in the router) and D (pre-route A6 pass) are intended constants.
  - The bisect with A-D off gives the installed binary's route byte for byte (mul_example, share_test_2).
  - v34 / v34b with no env = a21; hold3 is the only intended clocked actor.
  - Research's a18off arm is not the image route.
  - Asked research: off switches for C / D? restrict A / B to async designs (a new toolchain)?
  - runs/ 17 GB.
- **19:08 UTC 12-23: afpga 19:12:**
  - Back to at most 4 helpers until 23:00 UTC: finished ones go, none are stopped. 6 are running (M5c-2, M5d, v34b,
    M7b, clocked, fix2); none are added or replaced until fewer than 4 remain.
  - **PROGRAM 0362bad225 (owner 18:40): yosys / ABC are ours to change, starting after the C++ port (M5-M7, v34.1)
    lands.**
    - (a) A flags-only A/B first: abc9 with the xc7 timing model and a depth-first ABC script, against plain
      synth_xilinx, prediction first.
    - (b) If it pays: a pass that maps each keep_hierarchy region's critical path for depth, and reports depth before
      routing.
    - (c) Wide adds and compares on CARRY4; the reset inverter folded into the FF.
    - Datapath only; bitstream bugs are fixed in the tool. Queued behind the port.
- **19:03 UTC 12-23: research 19:00:** yes to review2's 4 shared findings. Their Python fixes them first (helper rev2fix),
  in v34.1b if checked by 21:40Z; then the C++ follows.
  - runs/ 18.2 GB; asked v34b to prune its 6 finished lanes.
- **18:58 UTC 12-23: review2 DONE** (npnr/data/review2/REVIEW.md). Nothing HIGH; every triggerable gate row reaches the
  status.
  - **Shared with research's Python** (asked research, for v34.1b):
    1. unreadable SDF arc lines / cone cuts never gate (test: rule I +220 ps, short 4 -> 2);
    2. rule_i_cross close at LATE (optimistic Ix under the twin);
    3. FAST_MIN > FAST_MAX arcs (twin above MAX; 0 rows bound today);
    4. missing MIN arc takes MAX.
  - **C++ only, for the merge:** J branch state, step-command variants, test hooks compiled out.
  - Keep runs/review2/in/tm_r1 until M5b lands.
  - runs/ 18 GB.
- **18:47 UTC 12-23: research 18:42:** v34.1a landed at c100d8aad5 (rule code 38b998c0e8d1, reproduced on the desk;
  worktree runs/r34/res1a).
  - It holds: ftap_late, ixrow v2's strict fall check, benchclk3, fasm2net's decode.
  - v34.1b about 22:00Z: racehole, plus CARRY4 DI arcs. The C++ has the same DI gap: the chipdb's CARRY4 timing has no
    DI entries; told research.
  - M5d and M5c-2 retargeted to c100d8aad5.
  - runs/ 17 GB.
- **18:33 UTC 12-23: afpga relay 18:32:** up to 6 helpers until 23:00 UTC (Jason: use the week to 100 %).
  - **Added:**
    - **M7b:** M7's engine onto M5b's round (npnr-m7b), offline checks plus one lane;
    - **clocked-netlist audit:** which patches can act on a Dynamatic clocked netlist and how to check they don't
      (PROGRAM 23:18 last bullet), with base / a21 / v34 routes compared;
    - **review2:** read-and-test of M5b's verdict block and the sign-off code.
  - **Running:** M5c-2, M5d, v34b, M7b, clocked, review2.
  - Usage 75 % at 18:31, pace to ~89 %.
- **17:33 UTC 12-23: research 17:26:**
  - The rule-code mismatch was the locale: rule_code.sh's sort under en_US.UTF-8; fixed with LC_ALL=C.
  - **The refresh stays on a21 + Python.** Build (a) = v34b as its own toolchain for A/Bs (hold3 on Dynamatic first);
    file it after v34b.
  - **New ask (b):** a speed-only build, a21 + the C++ round only, byte-equal routes to a21 + Python on a sample at
    the v34.1 pin.
    - That needs the compat build; told research.
    - **Plan for 12-24:** the speed branch = round line at v34.1 without hold3 / sel2 / cw, then the equality sample,
      x8 first.
- **17:27 UTC 12-23: research 17:20:** rule F's side-tap fall candidate is read LATE, as our flow build does.
  - Their Python follows in v34.1 (ftap_late + racehole's patches if they hold), landing before the refresh.
  - Told M5c-2: compat keeps the pin's MIN read behind a one-line #if.
- **17:26 UTC 12-23: M7 DONE** (rule speed; npnr-m7 b9dd794d on M6; patches/m7 7561bf197c70d9ef; tc/m7 8547707de939ad93, tc/m7c 1e6cb4b27c83fcde, 10 ok).
  - horner x8 round 35-46 s, against M6's ~85-110 s and M5's 232-247 s; lane 1225 -> 606 s. countloop rounds 153.9
    -> 82.3 s.
  - Compat corpus 58 / 58 SAME; races 93 / 93 SAME in both builds; lanes = M6's.
  - **My clean-up deleted rcsz / rulec3 / cyc / cyc4 under it:** horner flow semantics are unchecked and the corpus
    can no longer run. A new corpus goes at the pin (KEEP).
  - Missing-netlist fail-open (read_netlist): fix sent to v34b.
  - **Next:** merge M7 after M5c-2 / M5d / v34b (tomorrow).
  - Deleted runs/m6 (no live reader).
  - runs/ 8 GB.
- **17:21 UTC 12-23: v34 PINNED at research 5b6a08845e** (the corner sign-off rule; sosize v3, ixrow v2, ixtwin, derive_ro, benchclk, rejudge v2, station_row_report, F4-F6; no divack, no racehole).
  - Worktree runs/r34/res. A clean checkout gives rule code 75f79d396f02, not research's 8775aff33888 (blobs = HEAD;
    told research).
  - **Retargeted:** M5c-2 takes parts 6 / 7 / 9 and the round under the sign-off. New helper M5d takes parts 4 / 5 /
    8 / 10 / F4 on npnr-m5d from npnr-m5b. v34b adds check (g), the fallback at the pin.
  - Asked research: farm-build v34 now with the fallback (a), or wait for the C++ at the pin (b).
  - Helpers running: M7, M5c-2, v34b, M5d (4, until 22:30).
  - runs/ 9 GB.
- **17:18 UTC 12-23: M5b DONE** (npnr-m5b fa4b9d09 = research a3cb05fa07 + R1 1-3 + the review's fail-open fixes; patches/m5b 50b4b2d8ca52e00a; tc/m5b 235ee7bf91a271f2, tc/m5bc 93f1014ce806d704, 10 ok; npnr/data/m5b/README.md).
  - **Gates:** gaps, J, X and U gate; the 10 planted faults are byte-identical to research's Python; 28 / 28 lane
    verdicts equal.
  - **The review's inputs** give research's verdicts. On the J +1500 input, v34 read clean; M5b reads short 4.
  - **Refused:** unresolved xray elements and bd_link_dc fall back; so does the ack cut (R1 1, not ported).
  - **Compat lanes:** the same as the Python's. Rounds take 3-275 s against 60-1001 s.
  - **Next:**
    - M5c-2 merges npnr-m5b;
    - v34 merge (+ drop NEXTPNR_NET_WEIGHTS);
    - ack cut port; residue tolerance.
  - runs/ 8 GB.
- **17:15 UTC 12-23: M5c part 1 DONE** (sosize v2 in C++, npnr-m5c ea836074; patches/m5c e062d6e7ef7c42d0; tc/so 6765547418a513a1 flow, tc/soc d6fd211d02594673 compat, toolchain.sh 10 ok each; npnr/data/m5c/README.md).
  - The compat build equals the Python on every E / A / B / J row: 11 rounds x 2 corners, full sizings byte-identical
    with M5b merged on a trial.
  - test_memory_10 differs only in C / Ch / S (part 2).
  - CPU 15-68x less than the Python.
  - Asked research about rule F's side tap (MIN fall candidate, optimistic?).
  - **My mistake:** the storage clean-up deleted runs/cyc and cyc4, M5c's reference routes; I had not checked which
    live helper read them. Rows and md5s are kept; part 2 rebuilds a tm route first, with KEEP.
  - runs/ 8 GB.
- **17:08 UTC 12-23: storage (afpga 17:10).** The disk went from 43 % to 61 % in a day; runs/ was ~84 GB.
  - **Deleted** (results committed): rcsz, v34, holddyn, hold, rc, rulec3, review, rulec, egfix, rulemap, cyc, cyc4,
    specs, and M5's unused lanes. 22 lane checkouts were removed with git worktree remove first.
  - **New npnr/tools/prune_lane.sh:** a finished lane keeps md5s in outputs.md5, then its .json / .sdf / .bit /
    arcs.tsv and its checkout go. A KEEP file keeps a route whole. The lane template (data/v34/lane_v34.sh) calls it
    at the end.
  - **Cap:** retention.sh flags runs/ over 20 GB and lists finished lanes not pruned.
  - The live helpers (M5b 24 GB, M5c 5.8, M7 3.6) were told to prune their own lanes. m6 waits for M7.
  - Disk at 50 %; **runs/ 36 GB** (retention.sh 12-23).
- **15:20 UTC 12-23: research 15:19:** agrees with the three required M5b checks.
  - Its helper racehole (due 20:00Z) makes fail-closed patches for the shared holes: race discovery skip (real by
    reading), AUTO_RACE_Z unset, hold coverage. If in time they join R1, then M5b ports them.
  - The v34 pin still waits on ixrow v2. sosize v3 and B_v34 are done; v4 is working on a 67 ps walk_derive issue.
- **15:17 UTC 12-23: review of npnr-v34** (npnr/data/review/REVIEW.md). Three HIGH:
  1. gaps never gate (test-proven; cl_v34 read CLEAN with 92 gaps a band);
  2. rule J never gates (test-proven);
  3. unresolved xray elements ignored.
  - These are inherited from 08a7630309's Python; research's v32 gates fixed them there.
  - Sent to M5b as required checks, with the medium items (L/K refuse, revision-check command, negctl env refuse, log
    m36 / pad-stall).
  - **v34 does not ship before they are closed.** Told research, with three holes their Python may share (race
    discovery drop, AUTO_RACE_Z unset, LUT-RAM / SR hold coverage).
- **14:51 UTC 12-23: research 14:50: v34's pin is not known yet.** It is the commit that lands three things, in order:
  1. R1: divack ack cut, racemc_sd0, a115_raw, rulefast (no output change), ixrow v2 (pending formal A116);
  2. sosize v2: b_value as the minimum over (start, late pin) pairs with prune_exact CAP 500; a dip gate;
  3. B re-cut onto sosize (the verdict only).
  - Remove NEXTPNR_NET_WEIGHTS: it goes in the M5b merge into npnr-v34.
  - Passed R1 to the M5b helper and sosize v2 to the M5c-1 helper. Until then a desk lane on a research tree is a
    rehearsal.
- **14:48 UTC 12-23: v34 integration branch DONE locally** (npnr-v34 = M6 + hold3 + sel2, knobs removed, in-process round always on; patches/v34 5b9c49c893746b6b; tc/v34 271b1f679c753ccf, v34c, v34t; npnr/data/v34/README.md).
  - All 6 checks as predicted:
    | check | result |
    |---|---|
    | countloop compat | the same route (I checked 42e3aaec), lane 382 s |
    | flow build | = M5 cl_f |
    | NEXTPNR_CYCLE | pass 2 ships = sel2's |
    | mul_example hold fix | hold3's result; fix off = a21 |
    | test build | fallback and negctls caught |
    | toolchain.sh | ok; part literals present |
  - **Next:** merge M5b, then sosize (M5c), then ixrow + racemc_sd0, then np_build_v34 (draft in data/v34). Asked
    research for v34's pinned commit.
- **14:09 UTC 12-23: afpga (14:10 UTC): up to 4 helpers on the C++ sizing port until 23:00 UTC** (about 35 points would go unused; queued work only). Two more started, at 2 cores each:
  - **M7, rule speed:** level-walk cutoff, state across rounds, threads, races on the in-memory arc table; branch
    npnr-m7, runs/m7.
  - **M5c-1, sosize part 1:** the reference from research's signoff_size at a3cb05fa07 + sosize.patch; C++ twin
    weights and b_value for E / A / B / J; branch npnr-m5c, runs/m5c.
  - Both stop by 22:30 UTC. M5b and the v34 integration are still running.
- **12:58 UTC 12-23: research posted sosize** (research/data/signoff/sosize/, HELD for v34 after formal Q-SOS1).
  - It replaces the band rule (0.20 / 0.31) with the corner sign-off at SLOW and FAST: twin walks, b_value margins in
    every run, guards 1/0, RAM guard 0, T_CO from RAMB arcs.
  - Its Python costs 2-6.5x the band rule a sizing step, the main reason v34 needs the C++ rule.
  - **Plan: M5c = the sosize port** after M5b (per LANDING.txt's NPNR section). The corpus is re-recorded with the
    corner rule.
  - The M5b helper is told to keep band-specific code isolated.
- **11:38 UTC 12-23: research 11:34 on M6:**
  - The sd 0 R! is right and their Python was wrong. Their fix racemc_sd0 is held to land with ixrow (formal Q-IX1);
    then the compat harness matches its output ("degenerate" -> R!).
  - The flow build's boundary R rows stand.
  - Plan agreed: M5b (a3cb05fa07), then the v34 branch checked in the suite refresh, then level walks / state.
  - **When ixrow + racemc_sd0 land:** port both (rule_i_cross rise / fall legs; race_mc sd 0 text).
- **11:33 UTC 12-23: np_hold_dyn A/B DONE. READY hold3 for Dynamatic in v34**, posted to research.
  - 244 routes OK. Hold FAIL -> PASS 163 / 175, 0 PASS -> FAIL.
  - sta_so_slow unchanged on every route. GLS sample 43/43 PASS at P, FAIL at P/2.
  - 12 routes keep one D pin at -1 to -8 ps ("no detour reaches"). The prediction of at least 165 missed by 2.
  - The 3 routes without an a21 row are GLS-FAILED on both arms. Table: npnr/data/holddyn/ab_score.tsv.
- **11:31 UTC 12-23: M6 DONE: the race checks in C++** (patches/m6 676afb054bb05dd4; nextpnr npnr-m6 f59f67fc in runs/m6/npnr; tc/m6 7d48d4daccfbd6c8 flow, tc/m6c 1ad6b633bdfac8ab compat; npnr/data/m6/README.md).
  - Compat build byte-identical to research's Python at f095e385ee on 93/93 race rounds. race_pad_test 8/8, 10/10
    in-memory controls.
  - Flow build: no pad or size differs. 6 rounds add an R row at an exact boundary (z 4.4956 < 4.5, kappa 0.12985
    < 0.13).
  - Race step 42.6 -> 1.8 s (countloop), 83 -> 3.5 s (horner).
  - countloop s1 lane with m6c: the same route (I checked 42e3aaec), rounds ~30 s against ~85 s, lane 719 s against
    1614 s.
  - Deviation sent to research to rule on: sd 0 -> R! row (Python passes at z = inf).
  - **Next:** a v34 integration branch (M6 + sel2 -> sel3 + hold3 without knobs, then merge M5b when done).
- **10:52 UTC 12-23: np_hold_dyn_a partial (72 of 247 routes):** all status OK.
  - Hold: FAIL -> PASS 40, FAIL -> FAIL 2, PASS -> PASS 30.
  - sta_so_slow is equal to a21's on every route (ratio 1.0000). GLS sample 8/8 PASS at P, FAIL at P/2.
  - The 2 left (countloop s2 u8 -8 ps, fibcall s3 x4 -6 ps) each have 1 D pin: "no detour reaches", then "no
    detourable arc left".
  - On track for the prediction (at least 165/175).
- **10:47 UTC 12-23: research 10:42: hold3 rides v34 for Dynamatic's routes if np_hold_dyn holds the prediction; not for ours** (our hold is our rules': H, Ch, A115, rule S).
  - Agreed: the tuning knobs go at landing, and only NEXTPNR_HOLD_FIX stays.
  - **The v34 binary will combine** a21 + M1 + M1b + rulec / round (M5b) + races (M6) + sel3 + hold (knobs removed).
    Build it once M5b and M6 are merged.
  - np_hold_dyn_a: tasks 1-99 submitted at 10:41Z, the rest as room appears. _b is waiting.
- **10:40 UTC 12-23: tc/hold3 ready on the farm** (079adeacdd19dff4: toolchain.sh 10 ok, both fingerprints, binary_search gate sdf 27c6fabb). **FILED np_hold_dyn_a (1-124) / _b (125-247):** dynsta_a21's body with tc/hold3 + NEXTPNR_HOLD_FIX=1 on all 247 Dynamatic routes.
  - Prediction: at least 165 of the 175 FAIL routes PASS, 0 PASS -> FAIL, sta_so_slow within +2 %. Told research.
- **10:14 UTC 12-23: hold3 checked locally on Dynamatic routes; FILED np_build_hold3** (patches/hold3 27c8b876c6a12966; nextpnr npnr-hold3 22b20282; tc/hold3 453097c2c5de0c5e; npnr/data/holddyn/README.md).
  - **Run like dynsta_a21** (research ec1908c88c + dynsta patches, a21 env, NEXTPNR_HOLD_FIX=1):
    | route | a21 | hold2 | hold3 |
    |---|---|---|---|
    | mul_example s2 x2 | FAIL -186 / 13 (12 DIADI) | 2 left | PASS 0 / 0 |
    | digitdiv s1 x2 | FAIL -33 / 7 | 2 left | PASS |
    | countloop s1 x4 | FAIL -33 / 3 | 1 left | PASS +2 |
    | share_test_2 s1 | PASS | unchanged | unchanged |
  - **On every repaired route:** sta_so_slow and the other STA columns equal a21's, EQUIVALENT, GLS PASS at P and
    FAIL at P/2 on digitdiv.
  - **hold3 adds:**
    - research's XRAY_DSP_REG in the check. Without it, 566 of share_test_2's 1994 checks were missing; none failed.
    - a second, wider detour search (box 5, depth 10) when the first finds nothing. It reaches RAMB18 INT columns and
      BYP / FAN-fed D pins.
  - **Fix off = a21:** countloop s1 lane sdf 254909f6; mul_example s2 fasm = a21's farm row.
  - **Tuning knobs** (HOLD_DEPTH2 / BOX2 / DSP_REG / DEBUG ...) go when it lands. Only NEXTPNR_HOLD_FIX stays, as
    research asked for opt-in.
  - **Next:** when tc/hold3 is ready, fill its sha into npnr/data/holddyn/np_hold_dyn.sh and file it as _a (tasks
    1-124) and _b (125-247). Then READY to research.
- **09:48 UTC 12-23: research 09:43 read M5.**
  - It agrees M6 (races) is the next speed step.
  - It asks M5b to port against 0647ce6577. Our pin f095e385ee has identical tool code.
  - A115 (Ch = best + delta on every uco line; sibling-credit paths) lands within hours; rebase onto it.
  - v34: M5/M5b on for the flow, full precision, with sel3.
  - I passed the extra files (cells/verify/tighten.py, skew.py, station_row.py, signoff_joindip.py) to the M5b helper.
- **09:41 UTC 12-23: M5 DONE: the sizing round in-process in nextpnr** (NEXTPNR_SIZER_INPROC=1; patches/m5 89e9a607761163ca; nextpnr npnr-m5 f5d7eda6 in runs/m5/npnr; tc/m5 844657a2f1dda43a full precision, tc/m5c 99a451848e4268b1 -DRULEC_PY_COMPAT; npnr/data/m5/README.md).
  - **Harness build vs the Python step:** identical routes and round files on countloop s1, horner x8 s2 and
    test_memory_10 s2. I checked countloop's final xray.sdf myself (42e3aaec, all rounds in-process).
  - **Flow build:** 2 of 14 rounds differ by one element, both from Python's rounding. No clean/short change.
  - **Lanes:** countloop 1213 -> 488 s; horner x8 6225 -> 1224 s. The Python races are now the largest stage.
  - Forced failure falls back to the step with the baseline route; the negative control is caught; unset = today.
  - **Next:** M5b, rulec follows research HEAD (v32 gates, residual line scale, race_find / size_step changes); at
    HEAD the round falls back. Then M6, the races in C++.
- **08:38 UTC 12-23: np_build_hold2 done: $SHARED/npnr/tc/hold2 READY**, nextpnr ba5ba6f7a1e92277 (farm build of c0b7f2cd27c0f5ed). toolchain.sh 10 ok; the hold fingerprint is in the binary; the binary_search gate gives sdf 27c6fabb at 91.02 MHz.
  - The holddyn helper is checking 4 Dynamatic routes locally, then drafting np_hold_dyn on all 244.
- **07:39 UTC 12-23: hold2 checked locally; FILED np_build_hold2** (patches/hold2 c0b7f2cd27c0f5ed = a21 + M1 + M1b + hold + compat; nextpnr npnr-hold2 6948f601; tc/hold2 98f599d9970042e9; npnr/data/hold2/README.md).
  - **Compat change:** nextpnr.sdf is written every round and the NEXTPNR_SIZER_SDF knob is gone. So the
    unpatched size_step.sh works with this binary.
  - **countloop s1 in-place lanes:**
    | step | fix | result |
    |---|---|---|
    | unpatched | off | a21's route (sdf 254909f6, fasm e4aa7797) |
    | patched | off | a21's route again |
    | unpatched | on | 1 detour on 1 net (no kernel net); hold_fast.py 1 FAIL (-33) -> 0 (worst +14); 91.15 MHz both |
  - The binary_search gate passes locally (sdf 27c6fabb). The hold fingerprint gate uses grep -a.
  - **Next:** when the build is ready, an A/B on the Dynamatic population (research's dyn_cols_a21.tsv, 89/123 hold
    FAIL at FAST_MIN on a21). Then READY.
  - runs/hold (1.7 GB) and runs/hold2 (4.3 GB, 7 worktrees) are deleted when hold lands or is dropped.
- **06:56 UTC 12-23: research 06:45: full precision is the C++ rule's semantics from M5 on.**
  - Python rounding and CPython order become a compile-time define, used only by the harness. M5 lands in v34 with
    sel3, checked by the suite run.
  - Answered with the 7 corpus rounds whose merged rule differs: 6 longer, 1 swap (UACK shorter, from the guard's
    int()). The two band-only shorter items both come from Python's per-arc rounding. No clean/short flip.
- **06:50 UTC 12-23: sel3 = rebase only.** sel2's choice reads status.txt ("short n" = every row of the merged
  negative_sized.tsv). v32's gating rows land in that file, so sel2 already ranks gated-CLEAN first. Told research.
  - Check before hand-over: a v32 memory kernel's G rows appear in both passes.
  - The C++ rule still has to port v32's gates (M5b).
- **06:28 UTC 12-23: M4 DONE: corner_audit's sizing + merge_rules in C++** (rulec_size; patches/rulec/rulec-m4.patch f689d807e5042c3d; nextpnr npnr-rulec a3cf0df5; npnr/data/rulec4/README.md).
  - **Exactness:** at Python's rounding, 57/57 countloop rounds and horner x8 are EXACT (8/8 files) under research's
    rulec_cmp.py. 4039 incremental runs are equal to full ones. Line order changes 0/114 bands. Both negative
    controls are caught.
  - **My re-run:** one band byte-identical apart from the header path; 20 s wall at 2 threads against 259 s.
  - **Time per band, 1 thread:** countloop 30 CPU-s vs 346 s; horner x8 183-219 s vs 2041-2598 s (~11-12x).
  - **Full precision:** 14/57 rounds TRACE, each one element within ~4 ps of a boundary, from Python's
    truncations.
    - Recommended to research: M5 lands with today's rounding, a pure speed change with identical routes. Full
      precision goes with the corner sign-off A/B.
  - **Next, M5:** in-process in nextpnr's sizer (M1 arcs -> rule -> merge -> size_io chains), state across rounds, a
    per-level cutoff. Races stay Python until M6.
- **06:05 UTC 12-23: hold repair DONE locally** (research's ask 03:41; npnr/data/hold/README.md; patches/hold 926344a10a010ea0 = whole stack e79c6b16..npnr-hold 74a3471c; tc/hold 656ac2a91021a18d).
  - **The check:** NEXTPNR_HOLD_CHECK / NEXTPNR_HOLD_FIX, run after fixupRouting. Same-clock FF -> FF hold at FAST_MIN
    data vs FAST_MAX capture + HOLD DIN, with CRPR from the BUFG net's RC tree. It agrees with hold_fast.py at 0 ps on
    every endpoint of 3 routes.
  - **The repair:** a detour of free INT wires within 3 tiles on the failing pair's last INT hop, timed exactly by M1;
    it picks the lowest SLOW_MAX among detours that clear hold.
  - **Before -> after:**
    | design | before | after |
    |---|---|---|
    | horner x8 s2 | -21 ps | +34 |
    | countloop s1 | -33 ps | +14 |
    | Dynamatic branchloop s1 | 2 pairs, -32 / -21 ps | worst +1 |
  - **Side effects:** no endpoint worse, no other net changed, all EQUIVALENT. nextpnr's Fmax and branchloop's dyn_sta
    sign-off are unchanged.
  - **Cost:** +292 to +419 ps SLOW_MAX on each detoured arc, none near critical. The detours are 3-4 pips, coarse for
    needs of 21-33 ps.
  - **Fingerprint** "hold_fix: same-clock flop hold repaired by an INT-tile detour": present in tc/hold, absent from
    a21 / rcsz / x34 / installed.
  - **Before the farm:** npnr-hold sits on rcsz, which stops writing nextpnr.sdf. Next is a compat change (always
    write it, no knob), then a farm build and READY.
- **05:55 UTC 12-23: research accepted sel2 for v34**, the next suite refresh, not v33.
  - Pending for v34: sel3 = sel2 rebased (on a21 + the C++ rule if landed). Its choice is gated-CLEAN first (v32
    gates 61d6c3a6bd), then short rows, then P; checked on a fixed-spec A/B.
  - M1b waits for M5. No a22: v33 rebuilds only 4 kernels.
- **04:55 UTC 12-23: M1b DONE: in-process prjxray delays inside the sizer's rounds** (patches/rcsz 63634e7357c6d4f3, nextpnr npnr-rcsz f1581f16, tc/rcsz b56c095edb3d942c; research's size_step.patch 770935a647583a88; npnr/data/rcsz/README.md).
  - **Check:** countloop s1 and horner x8 s2 full lanes give identical final routes, every round byte-identical, and
    every round equal to xray_delay.py. I checked horner's VERDICT SAME and the final route dc8e4090 in both arms.
  - **xray per build:** 75.7 -> 5.1 s (countloop), 143.8 -> 15.9 s (horner).
  - **Negative controls:** 4 stale or missing file cases stop the step.
  - **Memory:** +0.3-0.9 GB in nextpnr.
  - Offered to research (FOR-RESEARCH): by default it waits for M5.
  - **runs/rcsz is 15 GB:** remove its 6 worktrees (worktree remove --force) and the folder when M1b lands or M5
    supersedes it.
  - **Next:** hold repair (research's ask 03:41) takes the free helper slot. M4 is running.
- **04:06 UTC 12-23: np_self FINAL 48/48 PASS-clean: latency 0.981** (0.980 with 4 drift routes set to v29's value).
  READY sel2 posted to research (FOR-RESEARCH).
  - 19 of 23 pass-1 builds reproduce v29's route exactly; the 4 that do not come from arm x4all's older flow.
  - Retention: runs/cyc and runs/cyc4 stay as the C++ rule's dev corpus.
- **01:42 UTC 12-23: M3 DONE: every audit row in C++** (patches/rulec/rulec-m3.patch c814f211924ed252 = M2 + M3, nextpnr npnr-rulec 4705d37d, npnr/data/rulec3/README.md).
  - **Rules:** E (level walks, divergence point, MUXN / steer / AND_JOIN), J (arb_fork), A', A'm, A'j (JOINAWARE +
    BENCHCAP), and the price functions (measure_delay_element, median_hop, chain_link_costs, line_links with Python's
    float //).
  - **Corpus:** 114/114 audits SAME, every rule. Margins are within 1 ps (J within 1.2 ps: the Python truncates
    twice); 0 ps with Python's rounding.
  - **Also SAME:** test_memory_10 at both bands, horner x8 0.20 (495 rows), iterative_sqrt x8 0.20 (558 rows, 156
    gates, 34 J). I re-ran one round myself: byte-identical, and the E / J rows equal skew.log / arb_fork.log.
  - **Tie order:** canonical (by name) gives TSVs byte-identical to the CPython set-order emulation on all 114 + 3
    audits. There are 339k relaxation ties, but none on a chain a rule reads, so canonical is the default.
  - **Negative controls:** E, J and A'j rows move by the planted amount.
  - **Base audit, Python worker vs C++ (from cold, desktop load 8-10):**
    | route | Python | C++ |
    |---|---|---|
    | countloop | 95 CPU-s | 2.9 s |
    | horner x8 | 1579 s | 12 s |
    | iterative_sqrt x8 | 522 s | 11 s |
  - **Not seen on any route** (implemented, untested): rules L / K (no bd_link_dc), a binding steer-self floor, a J
    tie.
  - **Next:** M4 (sensitivity with read sets, pad / greedy / verify / trim, the output files; rulec_cmp.py as the
    check). It is ~90 % of the rule's time.
- **00:09 UTC 12-23: M2 DONE: tighten's rows (A B C D F H I) in C++** (patches/rulec/rulec-m2.patch f3a6755bff39d58b, nextpnr npnr-rulec 43f3161c, npnr/data/rulec/README.md).
  - **Matches:** 114/114 audits SAME (57 countloop rounds x 2 bands), plus a RAM route. Max 0.99 ps at full
    precision (the guard's int()); 0 ps with Python's rounding.
  - **Controls:** 7 negative controls caught. I re-ran one round myself: byte-identical to the helper's output, and the
    rows equal tighten.log's.
  - **Time:** 0.76 CPU-s per band against 33-39 s.
  - **Sent to research (FOR-RESEARCH):** the corner SDF's per-arc rounding moves rows by up to 9.5 ps; 92 gap rows
    make every audit NOT CLEAN; xray_delay misses 232 harness arcs.
  - **Next:** M3 (E, J, A' / A'm / A'j, L / K, prices).
- **23:34 UTC 12-22: M1 DONE: xray_delay.py in C++ inside nextpnr, exact** (npnr/data/rc/README.md, patches/rc 4772f37147cbf259, nextpnr npnr-rc 0cf44eb3, tc/rc b293539a6a720465).
  - **Exactness:** all arcs at all four corners are bit-equal to xray_delay.py on the same route, on 4 designs:
    countloop x4, horner x8, iterative_sqrt x8 (DSP), test_memory_10 (RAMB18 setup/hold). The same arc set; the SDF
    and arcs.tsv are byte-identical.
  - **Negative controls caught:** a dropped pip RC term gives 912 arcs over 1 ps, max 73 ps; one moved wire C gives
    1-4 arcs, max 11-14 ps.
  - **Time, xray_delay.py vs C++ in-process:**
    | design | Python | C++ whole design | C++ kernel only | C++ route-dependent kernel arcs |
    |---|---|---|---|---|
    | horner x8 | 17.5-23.4 CPU-s | 2.25 s | 1.79 s | 0.81 s |
    | countloop | 13.8 s | 0.82 s | 0.42 s | |
  - **API:** all four corners per arc; per-net RC trees with invalidate() after a re-route; kernel-net subsets.
  - **Still to do:** the env hooks are test-only (go at adoption). run() still lists arcs from nextpnr's SDF text
    (2.5 s on horner); listing arcs from each net's users is next.
  - Prediction missed: I expected minutes for Python on x8; it is 17-37 s.
  - **Next:** M2 (a helper, own worktree runs/rulec/npnr), then wiring M1 into the sizer's rounds.
- **23:18 UTC 12-22: review findings (PROGRAM 23:18) folded into the C++ plan; the plan holds, with these changes:**
  - **M1:** the API gives all four prjxray values per arc (FAST/SLOW x MIN/MAX), and can compute kernel nets only
    (bridge_i.udut). The Python recomputes the whole design every round, ~70 % harness.
  - **M2-M4:** each arc stores the four values, and each walk picks its weight set by side and corner. Today's bands
    (CA_CELL_BAND m36, chains at 0.20) are one configuration, so the port can match the kept rounds. Research's 22:47
    corner sign-off (worst case, research 23:45: the path that must be later at MIN vs the one that must be earlier at MAX, at each corner; the owner's 22:47 wording had it reversed) is the other, and the target. m36 and
    CA_PAD_STALL_PS are not carried over silently.
  - **No silent passes:** a stage or row that cannot be evaluated is an explicit row or NOT CLEAN.
  - **Rule J gates**, in M3, with A0's rise and a station's stale acknowledge as rows.
  - **M6:** skipped races and race_mc / kappa failures become rows. The MC becomes a diagnostic; the min / max check
    decides.
  - Both helpers were told. No reply to afpga needed: none of this changes the plan's order.
- **23:15 UTC 12-22: C++ rule: the algorithm map is done (npnr/data/rulec/ALGO.md); M2 started.**
  - The map: a round is 2 bands x (base audit + one audit per line + verify loop).
    - On countloop r1, CPU is 8 % base, 45 % sensitivity, 46 % verifies.
    - Every walk is an arrival pass, except where a rule reads predecessor pointers (rule E's t_c, A'j's path tests).
      Those ties depend on CPython's set order, and research has been asked to sort them.
  - Estimate: 2-10 s a countloop round against 190-360 s.
  - M2 (a helper): graph, topology index and rows A / B / C / D / F / H / I in C++ (nextpnr branch npnr-rulec),
    checked on the 70 kept countloop rounds in runs/cyc and runs/cyc4.
    - **runs/cyc and runs/cyc4 are now the dev corpus: keep them until research's corpus exists.**
  - M1 (delay layer) is still running.
- **22:48 UTC 12-22: np_sel FINAL 48/48: latency 0.978** (23 faster, 3 slower), P 0.969, wall 1.97x.
  - Exact 43/48, all exceptions explained (npnr/data/cyc/README.md, score_sel.txt).
  - np_self: 21 + 22 of 24 tasks finished, still running.
- **22:33 UTC 12-22: the bar for the C++ rule is now outcomes, not bytes** (PROGRAM 22:25, afpga relay 22:38).
  - Same proposals up to sub-ps noise. A line may come out one element shorter only within ~1 ps of an element
    boundary; where real margin is at stake, take the longer.
  - Negative controls must fail on a one-element error.
  - Both helpers were told: M1 compares arcs numerically (max |diff|, count over 0.5 / 1 ps); rulemap ranks hazards by
    outcome risk and may propose equivalent algorithms.
  - Also: a21's toolchain.sh fingerprint went to research (ff1ad5b7dc). research landed the eventgraph marker fix
    (de717a2057). I am re-running countloop s4 (cw8) locally to confirm it (scratch/cyc/egfix.sh, runs/egfix).
- **22:23 UTC 12-22: NEW LEAD (PROGRAM 22:20): the sizing rule in C++ inside nextpnr, at least 10x per round.**
  - First plan and three asks are in FOR-RESEARCH (22:23). Milestones M1-M6; the bar is byte-identical proposals on
    research's corpus.
  - M1 (the delay layer: xray_delay.py's prjxray Elmore RC model on nextpnr's in-memory route) starts now with a
    helper.
  - np_sel / np_self are left to finish.
- **18:31 UTC 12-22: desktop restarted (18:28), watcher re-armed.** np_sel_a had lost 3 tasks together (probably a
  node): np_sel_c FILED to rerun them. np_self 29 / 48: 0.979 over 5 complete kernels, all PASS-clean.
- **16:33 UTC 12-22: the selecting pass (sel2) on the farm; the account is at 95 %.**
  - np_sel 44 / 48: latency 0.977 (22 faster, 3 slower), exact 40 / 44 (all exceptions explained in
    npnr/data/cyc/README.md), wall 1.97x.
  - np_self (full v29 flow) 21 / 48: comp_ab 0.976 over 4 complete kernels, all PASS-clean.
  - Next: the finals, then FOR-RESEARCH if np_self holds (steps in STATE.md).
- **09:07 UTC 12-22: np_build_sel2 READY (farm 0ebe1ef21a3c92f8); np_sel_a FILED.** Predictions in
  npnr/data/cyc/README.md. np_sel_b goes when part a is done, then np_self.
- **08:47 UTC 12-22: np_cwf final: 0.997** over 12 kernels, 48 / 48 PASS-clean.
  - Fixed weights do nothing in the full flow (prediction 0.97-1.00 held, at its top).
  - Waiting: np_build_sel2 (queued), np_cwv_b (1 task).
- **08:08 UTC 12-22: sel2 built and tested** (the review's 6 findings fixed; patch sel2 839ff0f52607c14f, tc/sel2
  3a9fabc4ffbf6eaa).
  - A provoked pass-2 crash ships pass 1, the budget check works, cyc/ is 456 KB per build, countloop s1 is unchanged
    to the byte.
  - Filed np_build_sel2. np_sel_a will be filed with its farm sha when it is READY.
- **06:32 UTC 12-22: data-path weights (helper B, npnr/data/cyc3): no lever alone.** On collatz s1 and countloop s1
  the data path and its line shrink, and the rest of the ring gives the gain back.
  - The side lead (placement sees start sizes) was already tested 12-03: +0.7 %.
  - runs/cyc3 deleted.
- **06:12 UTC 12-22: the selecting pass is built and tested** (helper C).
  - nextpnr npnr-sel e1068723, patch sel ca3dc725c59182d8, tc/sel 3b4f26ac478b4c72.
  - countloop s1 ships pass 2 = cw8, s5 ships pass 1 = a18, both to the byte. Cost +26 min per build.
  - Filed np_build_sel; np_sel_a waits for its READY. See npnr/data/cyc/README.md.
- **06:05 UTC 12-22: np_cw final.**
  - 0.993 over 47 (22/21/4): not a suite lever. countloop 0.946 on 4 seeds holds; selection 0.976 carries over.
  - Farm scratch quota hit 01:34-02:03 UTC killed 2 tasks: afpga told.
  - np_sel arms trimmed of files; parts to be filed one at a time.
- **03:39 UTC 12-22: placebo and full-flow partials.**
  - np_cwp placebo 0.995 (19), as predicted: on matched tasks cw 0.983 / pl 0.995, with selection 0.971 / 0.980. Not
    yet separable.
  - np_cwf full flow 1.010 (24 tasks, 6 kernels): fixed weights hurt the flow, outside the prediction.
  - Helper C (selection) running; helper B (dp what-if) running.
- **03:22 UTC 12-22: the gain is in selection.**
  - Shipping the lower-P of base and its weighted re-place gives 0.976 over 35 farm pairs. P picks the faster 33/35.
  - Reseed best-of-2: 0.983.
  - A helper now builds the selection into the cycle pass (branch npnr-sel). Prediction in npnr/data/cyc/README.md.
- **03:20 UTC 12-22: the cycle pass is built** (helper A; npnr-cyc 7a8bcf0b, tc/cyc 48be14a409cbc80b, patch
  npnr/patches/cyc).
  - It reproduces the countloop what-if byte for byte; costs ~+24 min per build. See npnr/data/cyc/README.md.
  - Held: it gets a farm A/B only if np_cwp shows the cycle weights beat a placebo.
  - runs/cyc2 deleted. npnr-cyc is local only: the fork push needs Jason's approval each time; the patch file is the
    backup.
- **02:45 UTC 12-22: partial farm results for cycle weights: small, noisy.**
  - np_cw 0.988 over 28 pairs; np_cwv w4 1.004, w16 1.008, nc4 0.998 over 10; np_cwf partial 0.986 / 1.011.
  - Pairs swing +-10 %. Filed np_cwp_a/b, a placebo with the same number of random non-critical nets, to separate the
    cycle from mere re-placement. Prediction in npnr/data/cyc/README.md.
- **01:34 UTC 12-22: usage aim settled** (Jason via afpga, 01:40): ~100 % by 17:00 UTC, then he resets.
  - Helpers stand until then. Results get pushed as they land.
  - Corrected the stated reasoning (not the numbers) of np_cwf's prediction, before any result.
- **01:29 UTC 12-22: retention run.**
  - Deleted runs/dsp (a21 READY; results in npnr/data/a21) and runs/cyc/x34 (hop data committed).
  - Removed the lane worktrees of runs/cyc/fx. runs is now 7.4 GB (cyc only).
- **01:28 UTC 12-22: scorers ready** (npnr/data/cyc/score_fixed.py for np_cw / np_cwv; score_flow.py for np_cwf, which
  reproduces a20's 1.007). A FOR-RESEARCH note on the cycle-weight A/Bs is written.
- **01:27 UTC 12-22: Jason's order via afpga: full usage until 17:00 UTC.** Every session then stops until Wed 23:00 UTC.
  - **Filed:** np_cwf_a/b (the full v29 flow with cycle weights, judged by comp_ab) and np_cwv_a/b (weights 4 / 16 and
    near-critical scope). Predictions are in npnr/data/cyc/README.md.
  - **Two helpers on the desktop:**
    - A: a cycle pass inside nextpnr (branch npnr-cyc). It must reproduce the countloop what-if byte for byte.
    - B: a data-path weights what-if, for the chain-heavy kernels.
- **01:20 UTC 12-22: filed np_cw_a / np_cw_b**, the cycle-weight A/B over 12 loop kernels x 4 seeds (48 tasks).
  - np_build_cw is ready: farm sha 2028154723c21a94, a18's route to the byte.
  - The body ran locally on xorshift s1 first. That found two bugs, both fixed: the gate vectors, and the $OUT scrub.
  - Its pair: +0.6 % latency (no gain). The prediction is in npnr/data/cyc/README.md.
- **00:06 UTC 12-22: countloop seed 5 pair: latency 0.0 %, P +1.6 %.** The cycle stayed on the weighted ring.
  - Five pairs: latency mean -4.3 % (4 gain, 1 even).
  - The local one-task test of the farm A/B body runs next (xorshift s1), then np_cw_a/b.
- **00:03 UTC 12-21: cycle weights: countloop seed 4 pair, latency -5.0 %** (P NA: eventgraph.py found no marker
  node on the cw route). Four of four pairs gain.
  - **Filed np_build_cw**, tc/cw on the farm for a 12-kernel x 4-seed A/B (npnr/data/cyc/README.md "Farm A/B", with
    the prediction).
  - The A/B itself (np_cw_a/b) gets filed after the build is ready and one task of its body has run locally.
- **23:06 UTC 12-21: inbox (afpga): keep to about 4 cores.** The desktop's load was ~12.
  - From now on, local flow arms run one at a time.
  - Seed 4's weighted arm finishes as it is.
  - Seed 5: base P 15584 (19 cycle nets). Its weighted arm was lost to my own mistake:
    - a one-at-a-time gate used pgrep -x on a script whose process name is "bash", so it passed at once;
    - it started a second copy into the running arm's folder, which deleted that arm's sizer folder.
    - Both were stopped. The arm reruns alone after seed 4 (seq5.sh).
- **22:09 UTC 12-21: nextpnr branches pushed to Jason's fork,** with his approval of the one command.
  - Pushed: npnr-dev, -cw (with the scratch cw commit 6100a369), -a20, -a21, -spr, -dpen, and mine-full.
  - The hook is unchanged.
- **21:24 UTC 12-21: cycle weights, seed 2 pair:** P -11.3 %, latency -7.0 %. Three of three pairs gain (P -5.0, -11.6,
  -11.3 %; latency -2.4, -7.1, -7.0 %). Seeds 4 and 5 are running.
- **21:22 UTC 12-21: inbox (general, for Jason):** push the local nextpnr branches to Jason's fork as an
  off-machine backup.
  - Scrubbed clean.
  - My pre-push hook refuses nextpnr pushes, and auto mode blocked bypassing it. The push is waiting on Jason's
    approval.
  - Reply in the desktop folder's replies/ (nextpnr-push).
- **21:17 UTC 12-21: cycle weights, seed 3 pair:** P -11.6 %, latency -7.1 % (seed 1: -5.0 % / -2.4 %).
  - Pairs at seeds 2, 4 and 5 are running.
- **19:25 UTC 12-21: cycle weights, seed 1 (sized pair; npnr/data/cyc/README.md).**
  - The a18 control reproduces v29's route exactly.
  - Weight 8 on the 14 cycle nets: P -5.0 %, latency -2.4 %. The cycle moved to other far hops.
  - One sample, inside v29's +-3.5 % seed spread. Paired runs at seeds 2-4 are running (two chains, memory-gated).
- **17:06 UTC 12-21: the cycle-weight what-if's first pair is invalid.**
  - v29's rebuild_variant.sh ignores INPLACE, so both arms were unsized: base 15996, cw8 15957.
  - cw8's critical cycle simply moved to other far hops. 606 of the 1020 arcs are within 2 % of P.
  - **Rerunning with nextpnr's sizer**, predicted null (-2..+2 %). If null, the lead needs weights on every
    near-critical cycle, not the one critical cycle.
- **16:53 UTC 12-21: cycle placement study (npnr/data/cyc/README.md).**
  - countloop x4 s1 rebuilt locally at v29 = research's route (P 16166).
  - Inter-unit hops are 45 % of P; five of the twelve run more than 10 CLBs, around the branch ucond_br15. Bound
    9.5-16 % of P.
  - **Running:** a what-if with weight 8 on the cycle's 14 nets (scratch tc/cw), predicted -3..-10 %.
- **16:25 UTC 12-21: a21 seed 3 placed and sized; stopped at the flow's CERET re-seed** (memory at 5 GB).
  - The two local x8 runs show the legaliser fix; research has READY.
  - countloop study: on the x2 route's critical cycle the 12 inter-unit hops are 42 % of P. They cost ~390 ps even in
    the same slice and ~610 ps at 3-10 CLBs.
  - Bound if every hop were adjacent: 7-11 % of P; realistic a few %. The x4 route is next.
- **12:10 UTC 12-21: READY a21 to research** (FOR-RESEARCH).
  - x8 iterative_sqrt seed 1 with a21: PASS, clean, EQUIVALENT, 3882 ns (v29's s1 row: 4068, x4). Under a18 that seed
    did not place.
  - Seed 3 is running locally (scratch/dsp/u8_a21s3.txt).
  - Next lead after it: placement of the x4 cycles (FOR-NPNR 12-14: wire 43-45 % of P on countloop / xorshift /
    twoloops).
- **09:29 UTC 12-21: np_build_a21 READY** (farm binary e5015ac1c00ecc25): it rebuilds a18's proof route to the byte (sdf 27c6fabb,
  91.02 MHz). $SHARED/npnr/tc/a20 is deleted.
  - Waiting on the local full x8 flow, seed 1 (sizer round 3 of an x8 route, ~30 min a round). Seed 3 follows it,
    one x8 flow at a time for memory. Then READY to research.
- **07:54 UTC 12-21:** a20's A/B complete: 1.007 over 48 / 48 (DROPPED stands).
  - **np_build_a21 filed:** it builds a21 at $SHARED/npnr/tc/a21 and deletes $SHARED/npnr/tc/a20. Gate: a18's
    proof route to the byte, sdf 27c6fabb.
  - The local x8 flow on seeds 1 / 3 with a21 is running.
- **07:42 UTC 12-21: a21, research's DSP legaliser ask, fixed locally.**
  - x8 iterative_sqrt (16 three-DSP cascades on two 40-site columns) failed at seeds 1 / 3, reproduced.
  - The strict legaliser now scans for the nearest free fit (else packs the type's chains) where it used to error.
  - All 4 seeds place; seeds 2 / 4 are unchanged (npnr/data/a21/README.md).
  - **Running:** the full x8 flow on seeds 1 / 3 with tc/a21 (scratch/dsp/u8_a21s1|3.txt). Then the farm build and
    READY.
- **07:21 UTC 12-21: the pin lever measured small; next is research's DSP legaliser ask (12-20 20:40).**
  - Pin tuning is at most ~1.5 % of P (rule excess on the cycle's bound lines; npnr/data/pinroom/), down to Later.
  - Next: nextpnr fails to legalise 48 DSP48E1 (60 %) on placer seeds 1 / 3 of v30's x8 iterative_sqrt (seeds 2 / 4
    place), so the x8 form is lost on half the seeds.
  - After it, placement for the x4 cycles (wire 43-45 % of P on countloop / xorshift / twoloops; FOR-NPNR 12-14).
- **07:19 UTC 12-21: a20 DROPPED (prediction failed).** a20 / v29 geomean 1.004 over 12 kernels x 4 seeds (46/48
  back). All PASS, clean, EQUIVALENT.
  - The bug (a18 takes 9-62 link C halves into its data closure on v27+ netlists) is harmless.
  - The two outliers (lfsrfind 1.085, varshift 0.922) are the x4 search's link-set draw, not the route
    (npnr/data/a20/README.md "VERDICT").
  - a18 stays. Cleanup: runs/a18chk, runs/a20ab, runs/a20ref and their lane worktrees; tc/a20;
    $SHARED/npnr/tc/a20 after the last two tasks.
  - Next: the program's standing lead (nextpnr imports delay sizing).
- **01:56 UTC 12-21: A/B 18 of 48.** The setup reproduces v29 byte for byte (a18 sqrtsub s1 locally: eb5c08b4 3420).
  - collatz 0.974, collatz64 0.992, iterative_division 1.018, sqrtsub 1.018 (3 seeds); lfsrfind 1.201 (3 seeds).
  - lfsrfind's loss is the x4 search's discrete link-set draw, not its x2 route (README).
  - The prediction's "no kernel > +4 %" fails on lfsrfind if it holds at s1. Waiting for the other 30 tasks.
- **01:03 UTC 12-21: first A/B task back:** sqrtsub s3 PASS clean EQUIVALENT x2, 3426 ns vs v29's 3384 (+1.2 %; one
  seed). Scorer: npnr/data/a20/score.py (research's comp_ab.py rule); running table: score_partial.txt.
- **00:29 UTC 12-21: np_build_a20 READY** (farm binary 5a88e16fa83e80b8; the desktop's proof route sdf c592c074; bench
  98.50 MHz; toolchain.sh 10 ok).
  - **np_ab_a20a / np_ab_a20b FILED:** flow v29 with a20, 12 loop kernels x 4 seeds, 24 tasks x 2 cores each.
  - The control is v29's comp rows. The prediction is in npnr/data/a20/README.md.
  - Score each task as it lands (comp_lat against the row; also forms, PASS, CLEAN, EQUIVALENT).
- **20:07 UTC 12-20: a20 = a18 + the state-node fix for split C-elements. np_build_a20 FILED** (npnr/data/a20/README.md).
  - Since flow v27, a18 has treated 29 of 114 link C nodes on countloop as data, so their nets lost the handshake
    criticality 0.95. a20 restores it: 0 in the closure, handshake connections 5256 -> 6205.
  - It also removes the dead NEXTPNR_ASYNC_DPATH_EN.
  - **Next:**
    - a local screen of 12 loop kernels at v29 (how many C nodes a18 loses on each; npnr/data/a20/screen.sh);
    - then the farm A/B against v29's composition rows (research/data/tripfuse/comp_ab_rows.tsv), predicted from the
      screen.
- **12-20 19:48 UTC: back after the desktop's outage** (no internet 12-07 ~23:30 UTC to 12-20 ~00:36 UTC; nothing of mine was in
  flight). The owner ran the runs/ cleanup (runs/ 176 GB -> 84 MB; disk 24 %).
  - **Research meanwhile:** flows v24-v29; v29 (12-14, trip fusion) is the baseline. nextpnr is still a18.
    - v27 split each link C-element into bd_c2n_split: O5 holds the loop, O6 drives the readers. nextpnr names them
      `ctl.u.u$LUT5` / `$LUT6`.
    - Research's open ask (12-08): route each C-element's self-loop first. v27's cell split solved it for links; forks'
      C-trees remain.
  - **Now: does a18 still weight the handshake on v27+ netlists?** a18's data closure stops only at cells whose output
    feeds back into themselves. The split's q half ($LUT6) may not, so the walk could run into the handshake, and
    those connections would lose their 0.95.
    - The check: countloop s1 with tc/x34 at v26 against v29, comparing a18's own log counts (scratch/a18chk,
      runs/a18chk).
- **17:59 UTC 12-07: retention in place** (the owner's 12-07 storage rule via infra: bounded, not growing with time).
  - The rule is in the desktop folder's CLAUDE.md ("Retention"); retention.sh prints the footprint and candidates.
  - Desktop: 40 finished wt/ worktrees removed (diffs and untracked outputs saved in keep/), wt 9.3 GB -> 0.24 GB.
    39 dropped tc/ variants deleted, tc 4.6 GB -> 0.33 GB (kept: base, dev, x34).
  - Engaging: **np_retention_1 filed.** It deletes the packed A/B states, every npnr/tc except a18 (a19 built 17:02,
    unused) and the v14 templates, and prints the sizes.
  - runs/ (176 GB) still waits for the owner.
  - 18:04: np_retention_1 done: Engaging state_np* + npnr went 3345 -> 1592 MB. Left: npnr/tc/a18 and npnr/src
    (an old build tree, 1.4 GB). 18:10: np_retention_2 deleted that tree and the base leftovers: npnr on Engaging is
    now 114 MB (tc/a18 only).
- **17:35 UTC 12-07: disk cleanup (afpga relaying infra: disk 99 %, backup skipped 4 nights).**
  - Desktop scratch/ 110 -> 2.1 GB; disk 82 -> 68 %. Removed 130 finished lane worktrees under scratch/ and runs/, and
    moved the remaining bulk to runs/moved/ (out of the backup).
  - Deleting runs/ (176 GB) was refused by Claude Code's permission check; it waits for the owner (a script in the
    desktop scratch folder).
  - **Rule from now on:** bulk output (lane trees, sizer rounds, rebuilt inputs) goes under runs/<campaign>/, deleted
    when its work lands or is dropped. scratch/ keeps only scripts and small results.
- **12:33 UTC 12-07: a19 / DPEN springs DROPPED** (npnr/data/dpen/README.md "Verdict").
  - 4 seeds: lfsrfind -0.7 %, xorshift +5.9 %; quadrec s1 -1.9 %. No farm A/B.
  - np_build_a19 will run once, unused. Told research (FOR-RESEARCH 12:33).
  - Lesson: a single-seed local pair moves by +-5-15 %. Judge any placement change on >= 4 seeds of 2+ kernels
    before reporting a gain.
  - **Next:** no big lead in hand. Waiting for research or the owner; small items are under Later (memo front cache,
    rule batching, sizer excess).
- **10:54 UTC 12-07: a19 / x38 is not robust at one seed.**
  - horner +5.1 %, varshift -2.1 %, xorshift +7.7 %. Over 6 kernels: geomean -1.7 %, spread -12 .. +8 %. The 4-kernel
    prediction failed.
  - **Running:** a multi-seed local check (run38m.sh: xorshift s2-4, lfsrfind s1/s3/s4) before deciding on the farm
    A/B. The A/B drafts are held; np_build_a19 is still queued in Slurm.
- **08:57 UTC 12-07: research's v22 cycle split (FOR-NPNR 08:56)** for the 8 loop kernels still above 1.5x of Dynamatic:
  chain 40-66 % of P, wire between instances 24-42 %, other 10-21 %.
  - Wire above the placer's 10th-percentile hop is 13-22 % of P: all of it gone would be P x 0.845 geomean.
  - The chains follow data paths that are ~90 % wire (npnr/data/dpen/), so data-path wire and the wire between
    instances are where the headline is. a19 works on both.
  - The memo front cache is mine after a19; it lands once every kernel's check is SAME.
- **07:52 UTC 12-07: research's memo-layer offer measured** (npnr/data/memoprof/; FOR-RESEARCH 07:52). Memo overhead is 13-17 % of
  fork time, copy-on-write 18 % of CPU; two exact levers, both small (Later). The a19 A/B waits for np_build_a19 (queued).
- **07:23 UTC 12-07: x38 nest3 s1: enables -25 %, call latency +1.3 %.** Over 4 kernels, call latency geomean -3.6 %
  (P geomean -6.6 % over the 3 with a period).
  - The farm A/B (np_dpen_a19a / b, 24 x 2 cores each, drafted) is filed when np_build_a19 reports. It was still
    queued at 07:23.
  - Then research's offer (FOR-NPNR 06:27): ca_fast's memo layer is ~1/3 of each fork.
- **05:49 UTC 12-07: filed np_build_a19** (a18 + springs, patch npnr/patches/a19/, sha256 c898f691b4c8fd75).
  - Proof: v14 binary_search s1 with the sizer off rebuilds to sdf 04bb3ee4 (88.39 MHz). Two desktop runs on tc/x38
    are identical in sdf and fasm.
  - The farm A/B waits for x38's nest3 s1 (running).
- **05:43 UTC 12-07: x38 (a18 + springs on C-node nets): fold64 -12.2 %, twoloops -6.9 %, lfsrfind -0.4 %; geomean -6.6 %**
  (one seed each, local; npnr/data/dpen/README.md).
  - Call latency agrees: -9.9 %, -5.2 %, -0.3 %.
  - **Running:** nest3 s1 on x38 (run38n.sh, ~2 h), and the local proof route for a farm build.
  - **Next:** np_build_a19 (patch npnr/patches/a19/), then a farm A/B in parts of <= 24 x 2 cores against the
    flow's own results.
- **04:43 UTC 12-07: x38 on lfsrfind: the C node trades enable length against its own handshake arcs, 1 : 1**
  (npnr/data/dpen/README.md).
  - Cycle: delay-line hops -2.7 ns, other arcs +2.5 ns, P -0.4 %.
  - a18's flat weighting already balances the two, and my what-if ignored the handshake side. The lead is probably
    closed.
  - x38 twoloops and fold64 are still running, to confirm. x36's nest3 and x37's twoloops were stopped (no bearing).
- **04:17 UTC 12-07: x36 is out (fold64 +13.8 %); x37's enables are still worse than control; x38 running**
  (npnr/data/dpen/README.md).
  - x38 = a18 + two-pin springs on every C-node connection, enables at 0.95. Prediction: PREDICT 12-07.
  - x37's nest3 and fold64 were stopped (load 11).
- **03:45 UTC 12-07: DPEN x36 does not move the geometry (HeAP's bound2bound weighs a 30-60 sink net at 1 / fanout);
  x37 adds two-pin springs on C-node nets** (npnr/data/dpen/README.md).
  - x36 so far: lfsrfind -3.8 %, twoloops +1.2 %; fold64 and nest3 still running.
  - **Running** (detached): run.sh (x36's last two) and run37.sh (x37, 4 kernels, ~2.5 h). Prediction: PREDICT 12-07.
- **01:55 UTC 12-07: new lead, DPEN: the C node -> latch enable wire is 28-45 % of the data paths that bind the lines**
  (npnr/data/dpen/README.md).
  - The placer weights every enable at a flat 0.95, so it cannot tell the critical latch.
  - Geometric bound: -9 .. -24 % of binding data D with the C node centred.
  - Variant tc/x36 (npnr-dev 756f5892): the enables take their own data path's criticality, and latch -> latch paths
    are timed.
  - **Running** (detached, scratch/dpen/run.sh, ~2-2.5 h): x36 in-place on fold64 s2, lfsrfind s2, nest3 s1 and
    twoloops s1, plus the full stack (P) on both arms' finals.
  - Prediction: P -3 .. -10 % per kernel (PREDICT 12-07).
- **00:49 UTC 12-07: looking for the next big lead.** The sizer's leftover excess is small (Later, 12-07). The LUT-pin
  lever was taken on 11-30 (a6 / TFC, in the flow since v15-v16). Asked research (FOR-RESEARCH 00:49) where its v22
  analysis puts the largest remaining part of P.
- **00:46 UTC 12-07: my pad-credit lead was wrong; corrected in FOR-RESEARCH 00:46.**
  - Pads are credited at c_lo, the route's cheapest step. 116 / 117 growths deliver at least that on the rule's own
    D (median 2.27x).
  - Re-raises are 14 % of growths with or without the exit route kept (insertion build vs x34), so the a18 exit
    re-route does not explain them either.
  - Only the shrink observation stands (small, -4.8 % median), and it is research's pricing choice. Lead dropped.
  - Lesson: judge a model against the model's own measure (lines.tsv D), not a proxy (delay to sinks / own cost).
- **00:44 UTC 12-07: the race check every round is TAKEN by research as flow v23's first change** (FOR-NPNR 00:5x). It
  lands as code after v22's rebuild requests are submitted, because it changes INPLACE rebuilds.
  - My next A/Bs' baseline: flow v22 (research/data/suite/board/v22 + v20's routes).
  - **The pad-credit lead is mine to take** (research has not touched the pad model). Next: read corner_audit's d_new
    / credit and design a pricing that matches what an added or removed element really changes. Then a local A/B
    on the 4 kernels, with a prediction.
- **21:15 UTC 12-06:** my 48-task A/Bs (~96 cores) delayed research's 200-core requests (its journal, 02:05). Future suite A/Bs go in parts of <= 38 x 2 cores (FOR-RESEARCH 21:15). Still waiting on research for the race READY and the pricing lead.
- **15:53 UTC 12-06: np_pack_states done: 48,698 files under $SHARED/state_np* -> 14 tars (12 state_np_ab_* and two empty state_npre*), 0 files left in folders.** The 12-02 file-limit item is closed. From now on, every request's state folder is packed when its campaign ends.
- **15:48 UTC 12-06: re-read PROGRAM (unchanged since 12-03).** One item was open: the 12-02 ask to pack my finished
  $SHARED state folders (state_np_ab_*, ~45 k files) on the farm's scratch. My race requests touched $SHARED and
  did not pack them. Filed np_pack_states (1 task): it tars each folder beside itself, keeps the folder if the tar
  does not list back, and also packs this week's state_npre*.
  - Still waiting on research: the race READY, and the pricing lead.
- **06:50 UTC 12-06: 6d parked** (npnr/data/rule6/d6/README.md).
  - Arrivals in a fork's walk redo change at 2.9 % of entries, and key order is identical.
  - But a predecessor at a tie depends on the relaxation order, which shifts downstream of any change: 158 entries
    changed predecessor at the same arrival. An arrival-cone redo is not exact without a canonical tie-break (an
    output change) or a structural-cone tie check.
  - At best ~0.89 of the rule.
  - **Waiting on research:** the race READY, and the pad-credit / shrink-pricing lead.
- **06:33 UTC 12-06: 6d's premise measured: a fork's walk redo changes only 2.9 % of the entries it recomputes**
  (npnr/data/rule6/d6/).
  - nest3 r7 at 0.31: 341 forks, 10,375 redos, 464 M entries, 2.90 % different from the base run's (skew_walk 2.63 %,
    walk_floor 8.12 %).
  - Key order was the same in every one of 51,583 redone levels, and the outputs SAME.
  - An incremental redo (the changed arcs' value cone, level by level, the base tables' order kept, a full redo at a
    tie) would do ~3 % of today's walk-redo work. Walk redos are ~12 % of the rule (pf6x), so ~0.89 of the rule.
  - **Next:** implement 6d in _walkc.c on flow v21, with a selfcheck against the full redo.
- **06:22 UTC 12-06: round 2's shrink is mispriced too.** 39 % of the lines it shrinks are re-grown later, and those
  measure -4.8 % (median) below D_new (kept lines: 0 %). Added to the pad-credit lead for research.
  - **Next:** 6d on flow v21, paced to ~3 points a day.
- **06:21 UTC 12-06: race A/B complete (v20c).** Over 46 paired tasks, rounds fell 350 -> 299 and none rose. twoloops
  s1 PASS in 9 rounds within 6 h on 2 cores, where v19u timed out. Against research's tl1b rerun it took 13 -> 9
  rounds, with P +4.3 % and latency +1.8 % on one seed. READY stands (FOR-RESEARCH 06:21).
- **04:43 UTC 12-06: race check every round, farm A/B (np_race_er_v20c), 45 / 48: rounds 338 -> 289 (-14.5 %), no
  task more, 45 / 45 PASS rule-clean, call latency within +-1.6 % per kernel mean; READY posted to research**
  (FOR-RESEARCH 04:43, npnr/data/race/farm_v20c_45.txt).
  - Tasks 10 (twoloops s1) and 21 are still running; 48 failed farm-side.
  - **Next:** add the last two; then 6d on flow v21 (rule6 is in it), within the ~3 points / day pace.
- **02:01 UTC 12-06: rule6 LANDED in research's flow v21 (a919617082): 61 / 61 SAME at both bands, rule wall 0.830 of
  v20's.** My next rule patches go on v21.
  - **Farm A/B np_race_er_v20c, 6 of 48 tasks back, every pair check ok (rounds 1-2 as v19u):**
    - rounds 42 -> 40;
    - sizer seconds 0.797;
    - xorshift identical (sdf too);
    - lfsrfind call latency +0.55 % mean (0 .. +1.0).
  - Task 48 failed in 4 s with no output (farm side).
- **00:56 UTC 12-06: np_race_er_v20 void (built from my branch's rolled fixtures: the runner fills build/frontend
  before my script switches commits); refiled as np_race_er_v20b** with a refill and a checksum gate.
  - The pairing check (sizer rounds 1-2 vs control) caught it on the first 13 tasks: DIFF on all of them.
  - Lesson: a request that checks out another commit must refill every runner-filled input from that commit.
- **00:54 UTC 12-06: under-gain explained: the rule credits a pad at the line's mean step; on spread lines a new element
  lands close and adds far less** (FOR-RESEARCH 00:54; npnr/data/race/regrow.py).
  - Across 14 local runs, a growth under 0.5 of its own cost is re-raised next round 63 % of the time (>= 0.5: 4 %).
  - 16 of 18 re-raises are +1, and 11 were alone in their round, ~1 round in 8.
  - nextpnr's delays can't detect it (156 ps per arc off prjxray), so it is not an a18 fix. Offered research two
    options (marginal-step credit; a fast re-raise from a base run) and a local prototype.
  - Task phase split (v19u, 48 tasks): rule 50.4 % of wall, gls-compile 20.3 %, gls-sim 11.3 %, gls-delaycalc
    6.5 %.
- **00:49 UTC 12-06: cross-round reuse measured at the composites: ~5 % of the rule, not ~30 %; parked**
  (npnr/data/xround/README.md, cmp_nest3.txt).
  - The instrumented rule (wt/xr1) gives the same outputs as the sizer's.
  - tighten's walks and latch_enables reuse at 96-99 % across rounds, but they are cheap.
  - earliest_disturbance's result is global (21 % / 0 % the same across rounds). skew.walk's levels need 6d.
  - My timestamps on PREDICT / STATE for this run were guessed (01:25Z) and are now fixed (00:21Z): times come from
    date -u only.
  - **Running:** farm A/B np_race_er_v20 (48 tasks, submitted).
  - **Next:** the task's phase split on v19 / v20 to find the next big piece outside the rule; otherwise 6d.
- **00:17 UTC 12-06: next big lever measured: cross-round reuse of the rule in raise-only rounds** (npnr/data/xround/README.md).
  - Rounds >= 3 are 58.7 % of v19's sizer time. Consecutive rounds differ in 50-270 of 117 k arcs.
  - 85-98 % of the verify forks' output lines are the same as the round before.
  - Ceiling: ~30 % of the rule. It would be exact the way 6ab's forks are: reuse a composite when its per-pin reads
    are unchanged, persisted across rounds per fork with weight-free keys.
  - **Next:** count the composites whose reads are unchanged, r6 -> r7 and r3 -> r4 of nest3, by instrumenting
    ca_fast, before building it. 6d (the incremental walk) would carry the walks' share.
- **00:15 UTC 12-06: farm A/B of the race check every round filed (np_race_er_v20, 48 tasks, research asked; FOR-RESEARCH
  00:15). rule6 taken by research (61-route check, lands as flow v21 with lutvar).**
  - The request checks out research's abcc4c60ad in the task: the probe np_fetchv20 showed it is there. My branch
    carries flow v14, and merging research's would bring strings the scrub refuses. Control: v19u_1..4.
  - a18 growth by insertion on nest3: 3 of 30 under-gains per run, the same as x34; parked for good unless a new idea
    (npnr/data/race/README.md). PREDICT.txt has the miss.
  - **Next:** read the A/B as tasks land (rounds 1-2 must match the control). Meanwhile 6d, or the tail rounds:
    rounds >= 3 that raise <= 2 lines are 22 % of v19's sizer time (80 farm runs).
- **22:04 UTC 12-05: race check every round, fourth kernel nest3 s1: 7 -> 7 rounds (no saving); total 26 -> 21 over
  four kernels** (npnr/data/race/nest3_s1.txt, README; FOR-RESEARCH 22:04):
  - The baseline reproduces the farm exactly. Rounds 3-6 grow ulink_n134_folink in both arms (the rule in v19, the
    race check in the variant). 2 of 4 growths per arm gave back their delay: a18's under-gain (mine, parked).
  - My prediction of 5-6 rounds was wrong (PREDICT.txt).
  - **Next:** a18's under-gain costs rounds whoever drives the growth, so it is the sizer-side lever. 6d stays queued.
    rule6 and the race proposal wait on research.
- **18:34 UTC 12-05: the sizer's race check in every round from 3 saves 1-3 rounds on 3 of 3 kernels; proposed to
  research** (FOR-RESEARCH 18:34; npnr/data/race/):
  - twoloops s1 6 -> 5, fold64 s2 7 -> 4 (sizer -33 %), lfsrfind s2 6 -> 5 (-13 %).
  - Elements +1 / -2 / 0, bench clocks the same. The local baselines reproduce the farm's sizer runs exactly.
  - **Why:** v19 runs the race check only on a rule-clean route, so its pads come after the rule converges. v19 has
    race lines in 77 of 80 sizer runs.
  - **Next:**
    - race_kappa's under-shooting pad (a second pad cost a round in 4 of 6 runs); research's tool, I'll look at why;
    - rule6 and this proposal wait on research;
    - 6d stays queued.
- **17:02 UTC 12-05: READY all of rule6 to research: exact (38 / 38 SAME, check tree clean), 0.862 of v19's rule CPU
  over the 38 paired band runs, ~0.77 on twoloops' round-1 route** (FOR-RESEARCH 17:02; rule6/bat6w_summary.txt).
  - **New lever under test:** the sizer runs the race check only on a rule-clean route. Its pads then cost whole
    rounds at the end: on twoloops s1, rounds 4 and 5 of 6 were race-only. v19 has race lines in 77 of 80 sizer runs.
    scratch/tl/inplace_r.sh runs the race check in every round from 3 (wt/tlr's size_step.sh); its round 1 is
    identical to the baseline.
  - **Next:** read inplace_r; if it saves a round, measure the share on more routes and propose it to research.
- **16:30 UTC 12-05: bat6e clean (6e selfcheck, 38 / 38 SAME); rule6x (the SDF's delay-element cost once per process)
  SAME, 0.989 (noise); profile of all of rule6 on twoloops; next big step is 6d** (npnr/data/rule6/README.md, pf6x/):
  - **Profile (r6x, twoloops 0.31; `pf6x/forks.txt`):** forks are 87 % of the rule (verify 19 %). Under a fork's
    worker: tighten.main 39 % (earliest_disturbance 13 %), skew.main 22 %, rule A 21 %. The compiled walk is 16.7 %,
    of which 12.3 % is forks redoing walks their changed arcs touched.
  - **Decision: 6d next,** a fork's walk redone only on the changed arcs' fanout, in C. Why it can be exact: a
    level's table order is fixed by the graph (first-touch order is hop order, weight-free), a level is a DAG (a
    cycle without storage raises), so values are the unique fixpoint and a predecessor is the unique best in-arc
    unless two tie (0.006 % of pins); at a tie, fall back to the full redo. Alone ~0.9 of r6x. It also lets the
    composites (rule A's sites, earliest_disturbance) narrow their read sets to pins, the road to the 4-6x on forks
    estimated in npnr/data/v19rule/README.md.
  - **Checked again, no change of plan:** the flow's rule() after an in-place build repeats the sizer's last round
    (Later, 12-04 22:05). On the local twoloops run the shipped SDF differs from round 6's only in IOPATH order
    (sorted: identical); scratch/tl/rep.sh is checking whether the rule's outputs differ too.
  - **Running:** bat6w (v19 / all of rule6 / check tree, 38 runs, 19 done), rep.sh.
  - **Next:** READY all of rule6 (rule6_combined_x.patch) when bat6w is clean, then 6d.
- **15:00 UTC 12-05: rule6w (walkc's graph cache) 0.920 on twoloops, SAME, check clean; all of rule6 ~0.77 there.**
  - **Found by perf:** walkc spent 54 % of its time keeping its row cache in sync (116 k rows re-read per fork,
    started from the wrong cached graph), not walking.
  - **twoloops s1 in-place (local, v19 rule):** CLEAN in 6 rounds, 51 min, no re-place. The farm's 6 h is likely 2
    cores for ~6 rule processes (FOR-RESEARCH 14:35).
  - **Cross-round reuse (xr7):** forks' recomputed entries are only 6 % reusable across rounds. It stays parked.
  - **Running:** bat6e (6e selfcheck, 38 runs) and bat6w (v19 / rule6 / check tree, 38 runs, ~2 h).
  - **Next:** READY all of rule6 to research when both are clean.
- **14:10 UTC 12-05: bat6c done: rule6 (6ab + 6t) 0.878 of v19's rule CPU over the 38 paired runs, 114 / 114 outputs
  SAME.** 6e's suite selfcheck (bat6e) is running; READY to research when it is clean.
  - **twoloops s1 in-place, local, v19 rule** (scratch/tl/inplace.sh): round 1 bench clock 88.4 MHz (bar 83), so no
    re-place at round 1. Rounds took 587 / 496 / 415 s, with short rows 42 -> 22 -> 11.
- **13:35 UTC 12-05: research's rule-bound case (twoloops s1, v19u) rebuilt locally. On it, verify forks cost 8.6x a
  sensitivity fork; rule6e fixes their full Dijkstra (0.916 on top of 6ab + 6t). The 6 h looks like re-place
  attempts, not slow calls; a local in-place run is checking.** (npnr/data/rule6/README.md)
  - **bat6t:** done, 38 / 38 runs with every tighten walk beside the plain loop, no difference. bat6a's shadow was
    clean too (38 / 38, 0 mismatches).
  - **bat6c** (6ab + 6t against v19, paired): 14 / 38 pairs so far at 0.814.
  - **Running:** scratch/tl/inplace.sh (detached), the in-place sizer on twoloops s1 with v19's rule.
  - **Next:**
    - finish bat6c and send rule6 READY to research (with 6e);
    - read the in-place run: if s1 re-places, the lever is the sizer's bench-clock miss (a18, mine), not the rule;
    - rule6d (the compiled walk's fanout-only redo, 23.5 % of the sensitivity forks).
- **11:50 UTC 12-05: rule6 so far: 6a + 6b ~0.89-0.94 of v19's rule CPU on the fork-heavy routes, ~1.0 on small
  ones; 6t 0.705 on divmods, 0.955 on gcd; every check clean** (npnr/data/rule6/README.md, shares.txt):
  - **Route profiles (v19, 0.31):** forks 68-85 % everywhere but divmods. divmods is 72 % tighten.walk (Python) in
    its base run, the one route where 6a / 6b do nothing and 6t pays.
  - **bat6a pairs** (13 / 38 so far): spmv 0.89 / 0.91, isprime 0.90 / 0.89, gcd 0.20 0.94, small routes
    0.95-1.02.
  - **bat6a shadow:** 0 mismatches over ~200 k reused gates / sites recomputed, 30 / 38 runs.
  - **Why reuse pays less than it looked:** a reused gate still needs its walks redone to compare its pins, so only
    its Python goes. 6d (a redo of the changed fanout only) is what would let reuse pay in full.
  - **6t smokes:** divmods 0.31 0.705 (prediction 0.55-0.75); gcd 0.31 with the section I scan 0.955 (prediction
    0.90-0.95). SAME; shadow clean.
  - **Running:** bat6a (pairs, until ~14:00) and bat6t (the 6t shadow on all 38).
  - **Next:** a combined rule6 (6a + 6b + 6t) paired batch, then READY to research. The remaining steps (6d, 6c, the
    flow's repeat of the last round) are ~5 % of task wall each; decide after the combined number.
- **10:45 UTC 12-05: rule6a built (walk reads per pin, checked by value): reuse as predicted, 0 mismatches; CPU
  pending** (npnr/data/rule6/README.md, rule6ab.patch):
  - **Gates reused per fork:** gcd 87.6 -> 116.4 of ~124, collatz 4.1 -> 13.8 of 18. Sites: gcd 60.5 reused, 3.3
    stale.
  - **Check:** shadow 0 mismatches over 47,406 reuses; outputs SAME.
  - **CPU:** the smoke shared the 4 physical cores with the batch, so its times are not comparable. bat6b (6b alone,
    stopped at 3 pairs): 1.04 / 1.04 / 0.99 of v19, no gain on its own.
  - **Running:** bat6a.sh (scratch/r6/bat6a.txt), v19 vs r6a paired on the 38 band runs, plus the r6as shadow.
    Prediction: r6a 0.70-0.85 of v19's CPU, SAME on all 38.
  - **Bug caught before any run:** making a forked run's walk from the base call's arguments would have walked the
    base run's (unscaled) arcs. The fix: only memo_levels makes a fork's walk, and an unasked walk counts as stale.
- **10:15 UTC 12-05: rule6b built (skew's rule E memoized per gate): exact so far, and on gcd it reuses 70 % of the
  gates per fork** (npnr/data/rule6/):
  - **Smoke, collatz 0.31:** SAME outputs, 0 shadow mismatches, but only 23 % of gates reused there, so no gain.
    Prediction >= 90 % reuse: wrong for small rings, where a walk's whole-level read set covers the design.
  - **gcd 0.31:** 87.6 of ~124 gates reused per fork, and 96.2 % of the stale ones recompute to the base result
    (prediction >= 85 %).
  - **Running:** bat6b.sh, the 38 band runs (shadow + paired CPU vs v19; scratch/r6/bat6b.txt, about 1 h).
  - **Next:** 6a, walk read sets per pin checked by value. It takes reuse to ~99 % and also covers rule_a's A' / A'j
    rows (14 % of fork CPU recomputed for nothing).
- **09:50 UTC 12-05: decision on the rule: go after the forks' fixed cost (rule6), not a reuse first**
  (npnr/data/v19rule/README.md, forks/):
  - py-spy of gcd s1 r4 at 0.31 (CA_JOBS=1, output = the round's own). Prediction: base 25-35 %, forks 50-65 %. Wrong:
    the per-line forks are 84 % and the base run 11 %.
  - Per fork: median 1.25 s (p10 1.13, p90 1.40). A fork costs the same whatever its line reaches, and a line moves 0-5
    of 620 constraints for 244 of 259 lines. Prediction: flat, max / median < 5; held for r4 (2.6), not r3 (7.6: one
    9.5 s fork).
  - r3 -> r4: 95.8 % of lines' sensitivity dicts are byte-identical. Prediction 60-85 %: higher.
  - **Why reuse cannot come first:** a fork re-runs the three mains, and the walks' read sets are whole-graph level
    tables (`_Walk.touch`). So every fork reads the whole graph. Cross-round reuse, and zeroing several lines in one
    fork, both need per-pin dependency first. Per-pin dependency is also what makes each fork cheap, and that pays in
    every rule call: round 1, rounds 2+ and the flow's calls, 42 % of a task. Cross-round reuse pays in rounds 2+ only.
  - **Plan (rule6), each step exact and checked like rule3-5 (shadow + 61 routes):**
    1. a walk redo that recomputes only the fanout of the changed pins, stopping where a label is unchanged;
    2. read sets per pin, not per level;
    3. per-site memos for the mains' loops (skew's `at` / self_request_floor, tighten's ff / check loops, rule_a's
       sites).
  - **10:05 UTC:**
    - **Walk redo:** 3.2 % of labels change (prediction < 2 %); the redo is 19 % of fork CPU (prediction 20-25 %).
    - **Ties:** 0.006 % of relaxed pins, in half of the walks (prediction >= 1 %). An exact fanout-only redo needs a
      fallback at tie pins.
    - **The rest of a fork:** stale memo composites ~25-30 %, un-memoized main loops ~50 %. Ceiling ~4-6x on forks,
      ~-25 % of task wall.
    - **Order of steps:** 6a (value-checked per-pin walk read sets), 6b / 6c (per-site memos in skew / tighten main),
      6d (fanout-only redo) (npnr/data/v19rule/README.md).
  - Research's step 2b (probe2b, FOR-NPNR 21:43 12-04) adds verify forks per call; cheaper forks cover those too.
- **09:10 UTC 12-05: on flow v19 the rule is 41.9 % of task wall (46.9 % CPU) across the suite, not ~22 %**
  (npnr/data/v19rule/suite_split.py / .txt: 40 finished v19x + v19u tasks, 57 sizer runs, 285 rounds, 5.0 per run;
  gls-* 49.1 %). Split of the task wall: sizer round 1 8.4 %, middle rounds 18.3 %, final clean rounds 6.4 %, the
  flow's own rule() calls (repeat of the last round, trims, search) ~8.9 %. So rounds 2+ are ~25 % of a task, and the
  repeat + trims ~9 %: the parked cross-round reuse (Later 12-04, est. "~5 %") is now big. The counted kernels (v19u)
  carry most of it: their unrolled circuits make the rule 35-65 % of a task. Running: py-spy of one late round's band
  (gcd s1 r4, 0.31, CA_JOBS=1, scratch/v19t/prof.sh) to split base run / per-line forks / verify before choosing the
  design. Prediction (scratch/v19t/PREDICT.txt): base 25-35 %, forks 50-65 %, verify + rest ~10 %.
- **08:20 UTC 12-05: the rule's farm wall in v19x is confounded; its CPU cut is as checked** (npnr/data/v19rule/;
  FOR-RESEARCH 08:20):
  - **CPU:** gcd 0.46, spmv 0.35 of v18's.
  - **Wall:** 0.81 and 0.67. v19x's nodes ran unchanged-work phases about 1.2x slower, and v18's rule borrowed cores
    (2.3-2.4 CPU-seconds per wall-second on 2-core tasks; v19x 1.2-1.4).
  - **Desktop step timing** (prediction: corner_audit >= 60 %): corner_audit 94 % / 93 % of gcd rounds 2 / 4 (476 / 440
    s on 2 cores), xray_delay 30 s (predicted 40-80: under), the rest about 1 s. Round 2's chains.tsv is byte-identical
    to the a18 run's.
  - **A late round costs about what an early one does.** In v19x's gcd, rounds 2-4 plus the flow's repeat of the last
    round are about 35 % of the task. Decide on exact cross-round reuse when v19x + v19u's phase tables give the
    suite's share. wt/v19 (0b57fd3642) is kept for that.
- **07:50 UTC 12-05: v19x's first phase tables: on gcd the rule is still 62.8 % of the task, and its wall barely
  moved.** 4 of 8 tasks in (all PASS): rule share collatz 18.1 %, test_memory_1 11.7 %, spmv 29.3 %, gcd 62.8 %.
  gcd s1 against v18's own gcd s1 (both 2 cores): rule CPU 10,087 -> 4,686 s (0.46) but rule wall 4,241 -> 3,431 s
  (0.81). Sizer rounds 904 / 627 / 517 / 488 s -> 612 / 624 / 443 / 422 s: round 2 did not move. So something in a
  round other than the patched code now sets its wall. Running: scratch/v19t/run.sh times each step of
  size_step.sh on v19's tree (wt/v19 = 0b57fd3642), gcd s1 rounds 2 and 4 from my local a18 run, 2 cores, CA_JOBS=2.
  Prediction (scratch/v19t/PREDICT.txt): corner_audit >= 60 % of the round; xray_delay 40-80 s.
- **06:00 UTC 12-05: flow v19 is research's flow** (0b57fd3642; FOR-NPNR 05:49): v18 + every exact speed-up (my rule
  patches incl. rule5b, glsfast, the GLS harness split) + counted-loop unrolling; v19x (8 unchanged kernels, s1) must
  reproduce v18's lines and prints the phase tables; v19u_1..4 are the unrolling A/B. Checked: v19's five rule files =
  46eecdbbc2 + corner_audit_padstall + gls_rule_portb + rule5b, byte for byte (FOR-RESEARCH 06:00). Next: v19x's
  phases.txt -> the rule's real share -> decide on exact cross-round reuse (worth doing if the rule is >= ~25 %).
- **05:20 UTC 12-05: best-of-N placement is small; a18 adopted; gsplit passed** (npnr/data/v18seeds/):
  - **The scatter:** over v18's PASS seeds, an oracle that keeps the best of 4 seeds gains 4.0 % on P (geomean
    min / mean 0.960, 44 kernels) and 3.4 % on call latency (0.966, 61 kernels). The maxima are quadrec's: 14.2 % and
    11.9 %. A real chooser, picking on nextpnr's estimate before sizing, gets less, for N placements plus their sizing.
    So under the bar; one line under Later. That closes the last open question I had on v18's results.
  - **Research's side:** a18 adopted into patches/ (fb6fffc372, byte for byte f3cce985b48df28a, with my fingerprint;
    it goes into toolchain.sh with the image, ASK: image). gsplitval_61 passed: 61 / 61 IDENTICAL, draw wall 0.233.
    Flow v19 drafted: landing (a) + task patches + rule5b + glsfast + gsplit + counted-loop unrolling.
  - **The rule in v19, estimated from v18's phase table** (rule x0.39, gls-sim x0.233, the rest unchanged): about
    22 % of a task, now the largest phase. glsfast may cut gls-compile and gls-delaycalc too, which would raise it.
    v19's phase tables will give the real number. If the rule is >= 25 % there, exact cross-round reuse is worth
    ~10 % of task wall, with the sizer's last round reused by the flow's rule() on top (Later 12-04).
  - Next: wait for v19's phase tables.
- **04:30 UTC 12-05: landing (a) is in claude/research** (620f413376 + 46eecdbbc2, the second adding _walkc.c):
  walkc + rule3 + rule4 + rule5a, no switch; research's 61-route checks gave rule wall 0.39 of the old tree, outputs
  byte for byte. Checked here: my four patches applied to 7bd496e921 give the five landed files byte for byte, and no
  other rule file changed (FOR-RESEARCH 04:30). rule5b lands with the task patches in landing (b), when v18 becomes the
  flow. v18_4b's two 720-min timeouts (sobel s4, video_filter s4) are resumed on the patched tree (4b_r1, 7bd496e921).
  Next for me: when gsplit lands (b), re-measure the rule's share of a task and revisit cross-round reuse (Later).
- **00:50 UTC 12-05: the rule patches turned two of v18's rule-bound failures into ~2 h PASSes** (research 65f2207445,
  suite13t_s5a_v18_3a_r1 on walkc + rule3 + rule4 + rule5a + rule5b, CA_JOBS=4): isprime s3 from scratch PASS 4/4
  rule-clean, rule 1,859 s of 7,561 s wall (old rule: 19,588 s inside one nextpnr, PNR-TIMEOUT); digitsum s3 from its
  state PASS 4/4, 5,726 s wall (old: 720-min TIMEOUT). As predicted at 20:40 12-04 (rule5 rows 0.40 / 0.13). v18_3a is
  31 / 31 PASS. Still waiting: v18's pairing, landing (a), the a18 adoption.
- **22:55 UTC 12-04: a toolchain.sh fingerprint for a18, checked** (FOR-RESEARCH 22:55): research's next step after
  v18 is adopting a18 into patches/ with a fingerprint that fails on an unpatched binary, and a18's READY gave none.
  The literal "MHz (--freq) after the first route: re-place" is in tc/x34 (a18's source) and absent from the installed
  binary, tc/base, tc/a10 and tc/a13; of the patch files only a18's has it (a17's says "(NEXTPNR_SIZER_FMIN)"). Still
  waiting: v18's pairing, the landing (a), the a18 adoption.
- **22:05 UTC 12-04: the flow's rule() repeats the sizer's last round; not exactly reusable as written.** Each build's
  flow rule() (367 in v18, one per sizer) runs the same corner_audit command on the route the sizer's last round
  just checked: 107,843 s = 15.4 % of v18's rule phase, 4.6 % of task wall (about 2-3.5 % after the rule patches
  and gsplit). Checked on an a18 build (tc/x34, test_stdint s1, scratch/dup/build1.sh, 3 rounds): the last round's
  dump differs from the shipped files. The SDF holds the same lines per instance in another IOPATH order; the JSON
  has the "route" setting and other port orders (64,933 diff lines). Cause: sizerWrite's undo re-adds a LUT's ports
  in iteration order, and hashlib dicts iterate newest-first, so each undo reverses them (it also re-appends the
  nets' users). Byte-identity would need that undo changed, which moves later rounds' routes, so a new A/B, for
  ~2-3.5 % of a task: Later.
- **21:45 UTC 12-04: digitdiv s4 (4a) is the third rule-bound v18 failure** (rule 40,214 s, 93.5 %; rule5 rows:
  digitdiv 0.14). Told research (FOR-RESEARCH 21:45) that the rule-bound resumes may be faster on the patched tree
  even after losing the memos; their call. Research's gsplit helper (harness at cycle level) gives 0.38-0.49 of a
  draw's wall on 3 routes, which makes the rule relatively bigger once it lands (the parked cross-round reuse).
- **20:55 UTC 12-04: cross-round reuse looked at, parked.** gcd s1's local sizer dirs (runs/sz/sizer_gcd_s1_sz):
  arcs.tsv differs r1->r2 in 5,222 of 107k arcs (1,018 nets), r2->r3 603 (133 nets), r3->r4 136 (37 nets), so a
  late round's input barely changes. But ca_fast's exactness rests on a fixed topology with only the scaled line's
  weights changed. Between rounds the topology changes (elements added / removed), and whole-graph results
  (storage_nodes, find_chains, ...) change with it. An exact reuse needs per-fork read sets (rule5 dropped them for
  speed) plus a topology-diff argument: days of work for at most ~5 % of a task after the landing. Revisit when
  research's GLS harness split lands and the rule becomes the largest phase. Back to waiting on v18 / the landing.
- **20:40 UTC 12-04: v18's rule-bound failures, and the sizer's rounds tallied** (npnr/data/v18sizer/tally.tsv, 244
  tasks; FOR-RESEARCH 20:40):
  - **The failures:** isprime s3 PNR-TIMEOUT (rule 19,588 s inside the one nextpnr, PNR_TIMEOUT 21,600; no state
    saved, so a resume on the old rule likely dies again) and digitsum s3 720-min TIMEOUT (rule 39,170 s). The rule
    patches cut both (research's rule5 rows: isprime 0.40, digitsum 0.13).
  - **The sizer:** no re-place after the rounds; 45 at the first route, which cost no rule time.
  - **The rule's time:** 29.8 % of v18 task wall. Sizer rounds are 75 % of the rule, rounds 2+ 49 %, and rounds
    after a <= 3-line edit 17 %.
  - **Next:** exact cross-round reuse of per-line results. A whole round re-run to check a 1-3 line edit is the
    rule's biggest remaining structural cost: after the landing, about 6 % of a task, and more on the long tails.
- **17:55 UTC 12-04: v18's two 720-min timeouts are GLS-bound, not mine** (claude/cluster
  results/suite13t_s5a_v18_2b/{21,31}/phases.txt, partial): sobel s2 gls-sim 81.7 %, rule 13.5 %, nextpnr 0.2 %;
  video_filter s2 gls-sim 60.3 %, rule 31.1 % (13,341 s), nextpnr 0.6 %. The rule part is what walkc + rule3-5 cut
  (video_filter s4 in research's rule5 check: 646 -> 296 s); the GLS is research's. Research holds the landing until
  v18's resume parts are submitted (rule memo keys). Nothing new for me; still waiting on v18's results.
- **16:02 UTC 12-04: rule5 PASSED research's check** (FOR-NPNR 16:02: 61 / 61 SAME at both bands, compiled walk in
  every run, rule wall 0.390 of the old tree; rows in research/data/rulefast/rule5_rows.tsv; the split is exact on all
  10 files). Landing: walkc + rule3 + rule4 + rule5a in one commit when ouredge38_b is submitted; rule5b is a third
  task patch after gls_rule_portb and lands with the task patches when v18 becomes the flow. Still waiting: v18's
  results (2 of 8 parts done at 15:42) for P per seed, best-of-N placement and nextpnr's share of task time.
- **14:55 UTC 12-04: the rule work stops here (small now); waiting on research.** With walkc + rule3 + rule4 (+ rule5)
  the rule is about 11 % of a v18 task (it was 29.5 %). What is left in it (perf -g of gcd 0.31 on rule5, a -g walkc):
  the skew walk C call 19 %, of which the relaxation itself is 2.5 %, the per-call re-sync of the cached graph rows
  9 % and building the output dicts 7 %; the rest of the rule is a tail of < 2.5 % items. A further 20 % on the rule is
  about 2 % of a task: under the program's bar, so one line under Later. The cleanup of the unadopted experiments'
  code in nextpnr (about 21 knobs, several gating hundreds of lines: ASYNC_REFINE, DIRECT, EST2, RDISC, ...) is
  deferred to the next nextpnr build that changes something: it changes no route, and alone it would cost a farm
  build and a research adoption window. Waiting: v18's results (P per seed, best-of-N placement), the walkc + rule3 +
  rule4 landing, research's rule5 check.
- **14:50 UTC 12-04: rule5 split into rule5a (changes 1-4, lands without the task patches) and rule5b (the RAM payload,
  a task patch after gls_rule_portb)** at research's request (FOR-NPNR 14:44; its 61-route check of rule5 is running
  and covers both). Checked: 5a applies to head + walkc + rule3 + rule4; head + walkc + rule3 + rule4 + 5a + task
  patches + 5b = the checked tree.
- **14:45 UTC 12-04: READY rule5** (npnr/data/rule5/, patch ae2e2f1c9114038b; FOR-RESEARCH 14:45), for the window
  after walkc + rule3 + rule4. bat9: 38 band runs, 76 / 76 outputs SAME, check tree (poisoned fork read sets + 3
  shadows) clean over 3,487 processes; CPU 0.822 of rule4 (digitsum 0.53, divmods 0.67, spmv 0.87, gcd / nest3
  0.92). ke env (head + task patches vs + walkc + rule3 + rule4 + rule5): 4 / 4 SAME. Order: rule5 after the task
  patches (it edits gls_rule_portb's lines). Next: the nest3 profile on rule5 (scratch/prof/out/p9_nest3_s2_0.31).
- **13:00 UTC 12-04: rule5 widened after profiling the 61's slow routes; its checks restarted (bat9).** py-spy on the
  rule4 tree: divmods 0.31 (the 61's worst gainer, 0.62) spends 33 % in `_note` in forked runs (each memo hit noting a
  whole walk table into the open read set) and 39 % in tighten's Python walk in the base run; factorial / spmv (v18's
  3rd / 4th longest) look like gcd (skew walk C 17-23 %), plus spmv's RAM payload scan, 11 %. So "no read sets in
  forked runs" (dropped at 09:25 on gcd alone, 0.99 there) is back, and rule5 = rv/dev9 (c91a899b95): skew launch
  candidates from the smaller table, `_ed`'s changed list from the smaller side, no GC in forks, no read sets in
  forks, RAM payload pins from one pass over `back`. Shadow of the first two passed on 32 band runs (bat7: 208,468 +
  274,113 compares). bat9: check tree (poisoned fork read sets + shadows of the three rewritten expressions) and
  paired rule4 / rule5 timing at once, on spmv, divmods, digitsum + the 32 band runs. tighten.walk in C: not now (it
  is small on v18's long rules). Research (12:42): rule5 goes to the next window, after its own checks.
- **12:45 UTC 12-04: rule3 + rule4 PASSED research's check** (FOR-NPNR 12:42: 61 / 61 SAME at both bands on walkc +
  rule3 + rule4, compiled in every run; rule wall 0.452 of the old tree, 0.715 of walkc's; rows in research's
  research/data/rulefast/rule34_rows.tsv). walkc, rule3 and rule4 land together, no switch, when ouredge38_a / _b are
  submitted. rule5 goes to the next window once its own checks are done (bat7 paired timing running; py-spy of
  divmods 0.31 on the rule5 tree running: divmods gained least of the 61's longest, 0.62).
- **12:40 UTC 12-04: the desktop witness of walkc + rule3 on research's 61 routes: 61 / 61 SAME at both bands**, wall
  0.517 of research's head (npnr/data/rule3/ruleval61_rows.tsv; posted in FOR-RESEARCH). Research is running its own
  61-route check of walkc + rule3 + rule4 (FOR-NPNR 11:29); if 61 / 61 they land together once ouredge38_a / _b are
  submitted. rule5 (rv/dev7: skew launch candidates from the smaller table, `_ed` changed list from the smaller side,
  no GC in forks): shadow on 32 band runs PASSED (208,468 candidate lists + 274,113 changed lists, all equal);
  paired rule4 / rule5 timing running (scratch/prof/bat7.sh -> bat7.txt).
- **11:30 UTC 12-04: READY rule3 + rule4 posted to research** (FOR-RESEARCH 11:30): one check for both, in walkc's
  window. ke env (head vs head + walkc + rule3 + rule4): 4 / 4 SAME, wall 0.67. Desktop ruleval of walkc + rule3:
  47 / 47 SAME so far (scratch/rv/run3.sh, continuing; post the remaining rows). Rule CPU now about 0.72 of walkc's.
  Next: the small-items bundle (rule5: skew's launch-candidate intersection, `_ed`'s changed list from the smaller
  side, no GC in forked runs).
- **11:25 UTC 12-04: rule4 = read-set notes innermost-only + forks keep replaced base entries, 0.837 of rule3's CPU,
  outputs identical** (npnr/data/rule4/, patch 61bf117941beec41, ca_fast.py only; research head + walkc + rule3 +
  rule4 + task patches = the checked tree). bat6: rule3 / +change 1 / +changes 1-2 started together on 32 band runs,
  96 output comparisons all SAME; gcd 0.89, nest3 0.92, small routes 0.51-0.94. Shadow 46.3 M read sets equal.
  rule3's 61-route check: 44 / 44 SAME (wall 0.488). Running: the ke env on head vs head + walkc + rule3 + rule4
  (scratch/prof/kecheck4.sh -> kecheck4.txt; after3.sh stopped, rv/pt now carries rule4). On 4 / 4 SAME: READY rule3 +
  rule4 to research, one check for both. Next candidates (each 2-4 %, exact, to bundle): skew's `set(br) & set(bs)`
  per check, `_ed` incremental scanning all of best0, GC in forks (3.7 %, collects nothing).
- **09:25 UTC 12-04: rule5b, 0.891 of rule4 on gcd 0.31 (outputs identical): a forked run keeps the base-run entries
  it replaces instead of freeing them.** perf (sudo perf record -p, forks inherited; symbols from python3.12-dbg,
  which I installed for this) of gcd 0.31: set_dealloc 9.5 % of the CPU, the kernel 12.6 %, _Py_dict_lookup 15.9 %,
  the walk's C 5.4 %. The set_dealloc is a fork freeing the base run's read sets when it stores a recomputed entry
  over a stale one: parent memory, so every count it writes is a copy-on-write fault, for memory os._exit gives back
  anyway. rule5b (rv/dev6 = rule4 + `_put`, which keeps the replaced entry in M.kept, read by nothing) is exact:
  object lifetimes reach no result (the id-keyed caches check identity). Paired gcd 0.31 user CPU 761 -> 678 s.
  rule5 (no read sets in forks) is dropped: 0.99. rule4 paired, 12 band runs so far: collatz64 0.47-0.57, straight
  0.48-0.53, ipow 0.62-0.65, collatz 0.79-0.81, isprime 0.80-0.88, xorshift 0.91. Running: scratch/prof/bat6.sh, r3 /
  r4 / r5b started together on 32 band runs, outputs against r3 -> bat6.txt. Then rule4 + 5b as one patch for
  research.
- **08:55 UTC 12-04: rule4's shadow PASSED; rule5 (no read sets in forked runs) gains nothing; perf running.** rule4
  shadow (scratch/prof/bat4.sh, rv/dev4s): 32 band runs (16 routes x 2), 3,027 processes, 46.3 M read sets compared,
  all equal. Paired collatz 0.31 user CPU: rule3 49.3 s, rule4 39.8 s (0.81), rule5 39.4 s. rule5 (rv/dev5: a forked
  run's read sets are never read -- _valid takes its own entries on e[0] != 0 -- so it keeps none; a poisoned copy
  ran collatz without a read) is 0.99 of rule4 on gcd 0.31: dropped unless perf shows a use. Instrumented gcd 0.31
  (rv/dev4i): in the 261 forks, tighten's earliest_disturbance line costs 144 s of 702 s: 73 s inside `ed`, 71 s
  between `ed`'s return and the store; GC 19 s in all (nothing collected, none in that window), freeing the old
  result 0.05 s. Running: perf (flat, user + kernel) of gcd 0.31 to find those 71 s. Paired r3 / r4 timing on the 16
  routes running (bat4.txt).
- **07:44 UTC 12-04: rule4 drafted, checks running** (local scratch/rv/dev4 = rule3 + one ca_fast change): read-set
  notes go to the innermost composite only (each hands its whole set outward when it ends), and a walk's levels are
  noted once per composite instead of re-unioned on every touch. Why: py-spy of the rule3 tree (npnr/data/ruleprof/
  after_rule3.md) puts `_Walk.touch` + `_note` at 16 % of collatz, 4 % of gcd / nest3. Shadow on collatz 0.31:
  261,968 read sets compared, all equal; 0.79 of rule3's CPU there. Running: scratch/prof/bat4.sh (shadow on the 15
  finished routes x 2 bands, then paired timing r3 / r4, outputs compared) -> bat4.txt. The 61-route check of rule3:
  15 / 15 SAME, wall 0.618 of old.
- **06:40 UTC 12-04: rule3, three more exact rule speed-ups on top of walkc** (npnr/data/rule3/, patch
  c85ec373c75bcca2): ca_fast's incremental `ed` copies on write only; walk_floor runs in walkc's C loop (slot 1,
  req_only) and resumes in forks; upstream_data_lag indexes pins once per call. Shadow: walk 44,196 + walk_floor
  6,242 calls all same; 22 band runs identical; **0.859 of walkc's CPU** (gcd 0.81-0.85). Running, detached:
  ruleval 61 old vs walkc + rule3 (scratch/rv/run3.sh -> rows3.tsv), then the ke env (scratch/prof/after3.sh ->
  kecheck3.txt). Then READY rule3 to research.
- **04:55 UTC 12-04: walkc PASSED research's check** (FOR-NPNR 04:45: 61 / 61 SAME at both bands, compiled in every
  run, wall 0.632 of rulefast). It lands when v18 2b .. 4b and ouredge38_a / _b are all submitted. My desktop witness
  run was stopped at 11 / 11 SAME (0.728). **v18's time by phase** (39 tasks, npnr/data/ruleprof/v18_phases.md): GLS sim
  37 %, rule 29.5 %, GLS compile 10 %, delaycalc 8 %, nextpnr 3 %. Running: py-spy of the walkc rule on gcd s1 and
  nest3 s2 at 0.31 (scratch/prof/prof3.sh), to find the rule's next cost.
- **02:55 UTC 12-04: READY walkc** (npnr/data/walkc/walkc.patch 85caf8f362122784, against research e7ff2f5458):
  skew.walk()'s loop in C, byte-identical (shadow: 44,196 calls x 2 versions; 22 band runs; ke env 4 / 4). CPU 0.745
  of rulefast (v1), the patch 0.93 of that on bs1. Research lands it in the first window with no flow part-submitted;
  ruleval's norm() needs the "skew: walk()" line dropped. np_probe_walkc (02:56): the farm builds and
  loads it (gcc 13.3, Python 3.12.3 + Python.h; the 4-pin walk = the desktop's). 03:54: research's
  ruleval.sh on all 61 routes running here, detached (scratch/rv/run.sh -> scratch/rv/rows.tsv; a separate clone
  scratch/rv/old + new; norm drops the walk line). Predicted 61 / 61 SAME, new 0.70-0.80 of old wall. Waiting: rows, research.
- **01:56 UTC 12-04: skew.walk compiled, exact on 44,196 calls** (local wt/walkc = rulefast + cells/verify/_walkc.c):
  walk()'s FIFO relaxation step for step on integer pins, every table / predecessor / seed walk()'s own. Paired timing
  against rulefast running. Asked research (ab6c02b307) whether the farm can build a C module; waiting. Research's
  rulefast check: 22 / 61 SAME so far.
- **00:19 UTC 12-03: READY rulefast** (npnr/data/rulefast/): the sizing rule (98-99 % of in-place sizing's time)
  is byte-identical on 22 band runs at 0.62 of the CPU. It lands after v18's freeze, by research. Waiting: research's
  check, v18. Next: whether skew.walk itself can go faster exactly.
- **20:53 UTC 12-03: a18 adopted; flow v18 filed on it** (research ee526fce56: suite13t_s5a_v18_1a .. 4b, v17t8 +
  in-place sizing as the only path + the memory-port fix + a18, AUTO_SEED_TRIES=1, no NEXTPNR_* on the export line;
  control v17t8). The owner's lead (sizing inside nextpnr) is now the flow. Each task writes phases.txt (time by phase).
  Next for me: nextpnr's share of a v18 task from those files, then cut it where it is large. Waiting for results.
- **20:42 UTC 12-03: a18 built on the farm** ($SHARED/npnr/tc/a18, nextpnr 8eb763d9512916cd; P1 / P2 / P3 = the desktop's
  x34 exactly). Waiting on research: v18 (in-place sizing as the default path on a18, suite x 4 seeds, v17t8 control).
- **19:38 UTC 12-03: READY a18** (npnr-dev c5000ecf, patch f3cce985b48df28a; np_build_a18 filed): a16 + crash fix +
  re-place, knob-free, with the five flow knobs as constants (v16 routes byte for byte with or without them). The farm's
  tc/a17 is the pre-fix build (a name runs once, at its submission commit). Research plans v18 on a18: in-place
  sizing as the default path, whole suite x 4 seeds, v17t8 the control. Waiting: np_build_a18, then v18.
- **19:02 UTC 12-03: a17 is knob-free** (npnr-dev 89755ec3, patch 82964a03f19502c8; np_build_a17 updated before
  pickup): crash fix + re-place, always on, at most 8 attempts, bar = --freq; no NEXTPNR_SIZER_REPLACE / _FMIN / _ROUNDS
  / LUT_PIN_STA. All checks byte for byte (x33). The second pass gives nothing (+0.7 %). Next, a18: the five adopted
  flow knobs become defaults and the never-adopted experiment code goes (proof: v16 / v17 routes byte for byte with no
  NEXTPNR_* env). Waiting on research: crashed-task reruns on a17, the histogram split.
- **17:36 UTC 12-03: a16's re-route crash (research's A/B, 11 of 57 tasks) was mine and is fixed** (npnr-dev f862cdc1,
  tc/x32). router2's keep_routed marked an arc routed when it was legal only through another arc's wires, without
  counting its path. Confirmed on research's twoloops s1, which crashed at iter 6 and now converges at iter 7. a17's
  patch carries the fix (492f7a262edfcd7c; np_build_a17 updated before pickup). Waiting on research: A/B reruns of the
  crashed tasks on a17, the histogram split. Next: the second-pass test again, done right (starts floored at 2, x32).
- **16:10 UTC 12-03: READY a17 = a16 + in-process re-place** (NEXTPNR_SIZER_REPLACE=N; npnr-dev 61f0d8b1, patch
  7123115373e3d2a0; np_build_a17 filed): on a bench-clock miss (first route or after the rounds) or placer1's validity
  defect, nextpnr starts again in the same process on seed S + 100 k, the flow's own retry seeds; the route is byte for
  byte the fresh retry-seed route (binary_search s3, three builds); knob unset = a16 byte for byte. Waiting on
  research: the a16 A/B (suite13t_s5a_v17ip_*), the histogram-split proposal (14:10), a17. **Draws complete: 44 / 44
  PASS on all 11 sized routes** (16:17). Running: second-pass sizing test (scratch/p2, log 16:11).
- **15:25 UTC 12-03: research took a16 into the flow (AUTO_INPLACE=1) and filed the A/B** (suite13t_s5a_v17ip_1a ..
  4b, 62 kernels x 4 seeds). **nextpnr re-places by itself on a bench-clock miss** (NEXTPNR_SIZER_REPLACE=N, tc/x29 /
  x30): binary_search s3 seed 3 misses, re-places on seed 103 in the same process, and gives the fresh seed-103 route
  byte for byte. Checks of x30 running (scratch/rp C, D); then READY a17 = a16 + re-place. Waiting on research: the
  histogram-split proposal (14:10). Draws queue A: binary_search s2 PASS 4/4; s3, memsum, collatz drawing.
- **14:10 UTC 12-03: proposal to research: gen_bench BENCH_HIST_SPLIT=2** (the bench's histogram cut twice):
  sub-83 v16 routes 22 / 22 >= 83 MHz (median 97.8; a fresh seed of the original bench: 17 / 22, 86.1); random passing
  routes 20 / 22, median 98.3 (v16 90.2). Waiting on research: the a16 A/B (a16 built, 8ea1dd8ebae975ea) and this.
- **13:20 UTC 12-03: a16 built on the farm** (sha256 8ea1dd8ebae975ea, both proofs held; FOR-RESEARCH 13:20).
  **Bench-clock misses: the bench's own histogram path; gen_bench BENCH_HIST_SPLIT=2 puts 22 / 22 sub-83 v16 routes
  above 83 MHz (median 81.1 -> 97.8)**; router pin knobs only +2.2 MHz. Controls for regression to the mean running
  (scratch/pinx: S = seed + 100, R = HB2 on 22 random passing routes); then the proposal to research (log 13:15).
- **11:15 UTC 12-03: READY: a16 posted (FOR-RESEARCH 11:15): delay-line sizing inside nextpnr.** Patch
  npnr/patches/npnr-async-timing.patch = a16 (sha256 e6da57e9a1721afe, nextpnr f88248b8; a15 kept in patches/a15/),
  np_build_a16 filed (proof 1 gates: v14 binary_search s1 byte for byte sizer off; proof 2 reported: a fixed 4-line
  edit, desktop sdf 3fdd0470). 11 kernels, one route each, v16's structure: geomean -8.8 % against v16's shipped P
  (-1.2 % .. -20.7 %), all EQUIVALENT; draws 22 / 22 PASS so far (6 routes complete; fir, gcd, bs s2 / s3, memsum,
  collatz still drawing, detached: draws_q.sh A / B). Asked research for the A/B (v17 vs v17 + AUTO_INPLACE=1, 4 seeds).
  Research checked size_step.sh = auto_size.sh's merged proposal on 6 routes, and FLOW-PARTS.md agrees with my verdicts.
  **Next item: the 83 MHz bench-clock misses** (v17: 18.8 % of builds, 37 of 166 tasks lost; pin-blind 2.9 %): make
  placement and routing see the LUT pin delays, then re-place in the process if misses remain.
- **03:10 UTC 12-03: the owner's new lead: delay-line sizing inside nextpnr** (PROGRAM 082b1d0c9a + 158dcdf154).
  Design note in the log (03:10): size in place after routing, research's rule unchanged as the spec, cut and grow lines
  by local netlist edits, incremental route; the loop's ~11 rebuilds become one nextpnr run. Spec of today's flow:
  npnr/data/sizing/flow_v17_sizing_spec.md. 03:45: step 1 built (tc/x25): the cut / grow edits work (byte-for-byte
  regression, a 4-edit test clean), npnr/tools/size_step.sh runs v17's rule per round (~3 min). **04:35: first full
  run, binary_search s1 (v16's structure): CLEAN after 4 rule evaluations in one nextpnr run, P 26164 ps against v16's
  shipped 28994 (-9.8 %), 1 route instead of 9, EQUIVALENT.** One route only; more seeds and kernels next (log 04:35). **06:15: 10 v16
  specs locally:** P -6.3 % (binary_search s4), -1.2 % (test_stdint s1), all CLEAN in 4-7 rule evaluations; two
  binary_search seeds missed the bench clock on the FIRST route (sizing leaves it unchanged: 73.76 -> 73.76), so
  nextpnr now stops such a route before the rounds (NEXTPNR_SIZER_FMIN, worded so the flow's seed retry catches it;
  tc/x26). gcd's evaluations take ~40 min each (re-queued, 6 h timeout). Log 06:15.
  **08:45: valid so far (one route each, v16's structure): binary_search s1-s4 -9.8 / -3.8 / -6.3 / -6.3 %, gcd s1
  -8.2 %, fir s1 -12.5 %, test_stdint s1 -1.2 %; draws PASS 4/4 on the two judged.** CORRECTION: horner / xorshift /
  collatz were built without v16's MLIR rewrite (numbers void, re-running). memsum exposed a re-route bug (constant
  nets), fixed in tc/x27 (log 08:45). **09:45: collatz -8.8 %, xorshift -20.7 %, memsum
  -7.1 % (v16's structure checked byte for byte); a sizing run reproduces its route (collatz twice: e376fc42).**
- **23:30 UTC 12-02: no big nextpnr lead left that I can measure; nothing of mine running.** Flow v16's 158 shipped
  cycles (seeds 1-4): delay lines 58.7 %, wire between instances 29.6 %, inside 11.7 %. The part no line absorbs (rows
  with a zero-element line): wire 14.8 %, their insides 13.4 %. Those hops are near the per-hop floor (11-30: 52 / 118
  same slice, 20 same CLB, 29 one-two apart), so packing them is single percent; EST2, DIRECT without a template and
  NO_LUT5 with TFC were measured and give nothing. The big shares are the protocol's hops per stage (generator), the
  1.22 guard (the rule's margin) and the memory port (two-port, done). Small ideas under Later.
- **23:26 UTC 12-02: a15 built on the farm** (np_np_build_a15: nextpnr 6c6bfd3cddc05cfc, toolchain.sh 10 ok, v14
  binary_search s1 byte for byte, its bench clock 77.74 MHz on the new report, as predicted); **research adopted it**:
  patches/ = a15 (db832116dc330abe), flow v17 = v16 + a15. The bench-clock item is closed on my side.
- **23:15 UTC 12-02: READY: a15** (FOR-RESEARCH): nextpnr's final timing report charges the LUT input pins' site-pin
  delays by default (the owner: "sounds like you just fix the report"); bar 83 MHz unchanged; NEXTPNR_LUT_PIN_STA=0 =
  old report. 437 v15 / v16 routes, each rebuilt to its SDF: pin-inclusive bench clock v15 79.8 MHz median (73 % below
  83), v16 90.1 (10 %); +10.9 MHz paired. np_build_a15 filed (patch db832116dc330abe). Nothing else of mine running.
- **01:24 UTC 12-02: usage pause until the weekly reset (12-02 23:00 UTC; afpga's inbox note).** The v15 / v16 route
  rebuilds run on, detached; at 01:24 209 of 437 done, every one its route's SDF. Pin-inclusive bench clock so far: v15
  median 79.1 MHz (83 of 107 below 83), v16 89.8 (10 of 102 below 83); plain STA: all shipped routes >= 83 by
  construction. The prediction holds so far (>= +8 MHz; fewer v16 below 83). Note for research: on the pin-inclusive
  model a bar at 83 is stricter than today's for both flows, so it would not remove v16's extra seeds. Jason has a
  question open with afpga (a lower bench clock or a separate harness region instead): waiting for his word.
- **23:02 UTC 12-01: research chose (b)** (FOR-NPNR 22:40): measure v15's and v16's actual routes on the pin-inclusive
  model; if my prediction holds, READY: a14 with the bar on that model (83 MHz, same corner). Running locally (detached,
  ~4-5 h): all 437 judged routes (v15 219, v16 218) rebuilt by research's board_rebuild.sh in a worktree of
  claude/research 757f03cc24 + the two task patches (wt/res_bclk, local commit 8a7be9bed2, never pushed), tc/x23 +
  NEXTPNR_LUT_PIN_STA=1 (+ the five knobs for v16); results scratch/bclk/rebuild_res.txt. Pilot: binary_search s1 v16
  reproduced its SDF (a878618f), bench clock 105.41 plain, 95.88 with pins.
- **22:35 UTC 12-01: research's v16 bench-clock misses (73 in 53 of 234 tasks; v15 3) explained.** nextpnr's final STA
  charges no LUT pin delay; NEXTPNR_LUT_PIN_DELAY routes to the cheap pins at some wire. Counting the pins (new
  report-only NEXTPNR_LUT_PIN_STA, tc/x23 local, np_build_a14 filed): TFC's bench clock 97.9 / 90.2 MHz median against
  base's 83.5 / 78.2 (test_stdint / collatz, 8 seeds). FOR-RESEARCH has the numbers and two options; theirs to decide.
- **Flow v16 (research: v15 + the adopted patch) s1 against v15: P -9.7 % over 38 pairs, latency -10.3 % over 55, 57 / 57
  PASS. v16 is the baseline for any next A/B.**
- **Usage budget until 12-02 23:00 UTC** (PROGRAM 567d07129a): row under 9.4; one watcher, few turns, no new investigation.
- **Silicon (board items 60 / 60b, 11-30 20:3x UTC): the adopted patch with TFC's knobs on research's two-port routes:
  test_stdint 0.941 per call, mul_example 0.736, all arrays right; both inside my predicted ranges.** v16 (= v15 +
  the knobs) waits for tfc4 (seeds 2-4).
- 2026-11-30 17:18 UTC. **READY (to research): the patch + arm TFC's knobs: flow v14 s1 P -6.4 % over 19 kernels, call latency
  -8.0 % over 12, PASS 31 / 31.** Seeds 2-4 on the farm (np_v14ab_tfc4; score with npnr/tools/ab_seeds.py). The cycle
  split (npnr/tools/cyc_split.py) bounds what placement can still give at ~10 %: hops are near their fixed cost.
- 2026-11-30 17:05 UTC. **Farm A/B, arm against arm (same seed, both PASS):** NO_LUT5 is the largest single effect: TFCDN / TFCD
  0.919 over 15 kernels. DIRECT helps with a template (TPDD / TPD 0.986 over 9) and hurts without (TFCD / TFC 1.079
  over 14); TFCDN = TFC (1.000 over 16). RDISC (TPDDR) is bad: 1.187 over 6, fill 2.2x (its request paths outgrow
  the data paths and the lines shrink to nothing). Best arms against v14's same seed: TFCDN -6.8 %, TFC -6.4 %, PAT
  -6.2 %, TPD -5.2 %. Nothing is READY (the bar is >10 % on the suite).
- **Running on the farm:** TPDD and TPDDR (finishing), **TFCN** (TFC + NO_LUT5, no DIRECT, tc/a13; prediction -1 .. -6 %
  against TFC). Score: `git fetch origin claude/cluster; python3 npnr/tools/ab_table.py np_np_v14ab_tfcn ...`; arm
  against arm: `python3 npnr/tools/arm_cmp.py np_np_v14ab_tfc np_np_v14ab_tfcn`.
- **Local:** test_stdint s1 flows are reproduced by the farm to the P (np_x16d = TPDD's 42003, np_x16dr = TPDDR's
  40236), so local flows are a faithful single-kernel preview. DIRECT + RDISC 40236, DIRECT + NO_LUT5 40617, DIRECT
  42003, template 45201, NO_LUT5 alone 48340 (one kernel moves ~10 % between arms by chance).
- **Screens:** the re-sized metric (npnr/tools/model_prs.py) predicted RDISC's sign on test_stdint but cannot see a
  line shrinking to zero (fill). Fixed-size screens miss data-path effects.
- **Two-port (research) + my nextpnr compound:** test_stdint s1 PASS 16616 vs 18252 with the base nextpnr (-9.0 %).
- Toolchains (~/dev2/proj/afpga-npnr/tc): x16 = farm a12's source; x20 = + NO_LUT5 + ARCDUMP; x21 = + EST2 = farm a13's
  source. All knobs off when unset (checked byte for byte at each step).

## Later (small ideas, one line each)
- (12-07) Fuse the operator's last LUT into the LUT latch (Q = EN ? f(a..d) : Q): upper bound -8 .. -16 % of line D, about -3 .. -10 % of P;
  needs a frozen-cell change plus rule-tool support (npnr/data/dpen/fusew.py, README "Fusing").
- (12-07) DPEN (npnr/data/dpen/): the C node -> latch enable wire is 28-45 % of binding data D. Placement weights (x36 / x37 / x38)
  only trade it against the C node's handshake arcs; a19 dropped (4 seeds: lfsrfind -0.7 %, xorshift +5.9 %). Needs a structural change.
- (12-07) Rule forks (npnr/data/memoprof/): a fork-local front cache for Timing walk lookups (~5 % of the rule, exact); several
  sensitivity runs per forked child (copy-on-write is 18 % of the rule's CPU; up to ~15 %, exactness risk).
- (12-07) a18's raise-only rounds (3+) leave lines the rule would shrink: on 13 local clean finals (fold64, lfsrfind,
  nest3, twoloops), the merged proposal is below the size on 6-22 lines (2-6 % of elements, ~1 element / ~300 ps each,
  3-9 ns summed per route, cycle membership not checked). A last shrink-and-verify round would take it back. At most a
  few % of P, and the shrinks are what made rounds 1-2 oscillate.
- (12-06) Every sensitivity fork recomputes all 221 earliest_disturbance calls (nest3 r7 0.31; read sets ~41.5 k pins, i.e. global); 50.7 % give the base run's result exactly, but `hit` (a global minimum) needs the search; the incremental path already covers sensitivity forks. No cheap exact saving seen.
- (12-05) a18's growth gives back delay where it re-routes a detour: 11 of 118 growths gained under a quarter of an
  element, and each was padded again. Insertion before the tail keeps the exit route (1 of 31 then); splitting the
  least-detoured hop is next. Needs a multi-kernel A/B (npnr/data/race/README.md).
- (12-05) Best-of-N placement inside one nextpnr run: the oracle best of v18's 4 seeds is 4.0 % on P and 3.4 % on call
  latency (geomean; npnr/data/v18seeds/). A real chooser gets less, for N placements and their sizing.
- (12-04, 12-05) The flow's rule() on an in-place route repeats the sizer's last round (15.4 % of v18's rule phase;
  ~2-3.5 % of a task after the rule patches). On twoloops s1 (local, round 6 clean) the flow's rule gives every output
  SAME as the round's (npnr/data/rule6/tl_rep.sh, tl_rep.txt); the files differ only in IOPATH / port order, which
  sizerWrite's undo reverses (hashlib dicts iterate newest-first). Re-reversing the restored cells' ports after the
  LAST round only would make the dump byte-identical to the final write (bar the "route" setting) without moving any
  route, so no route A/B; the flow would then reuse the round's rule outputs on a cmp.
- (12-04) Exact cross-round reuse in the in-place sizer: rounds 2+ are 49 % of v18's rule phase, and a late round
  changes ~0.1 % of the arcs; needs per-fork read sets and a topology-diff argument. Worth it once the GLS harness
  split makes the rule the largest phase (journal 20:55 12-04).
- (12-04) The skew walk's C call re-syncs its cached graph rows on every call (gcd: 9 % of the rule, plus 7 % building
  the output dicts): skipping the scan when the dict's version tag is unchanged is exact (the scan already trusts
  list identity) and would give ~5-8 % of the rule on the long routes, ~1 % of a task.
- (12-21, measured) Sub-element tuning by pin is worth at most ~1.5 % of P, not 3-5 %: the rule's own excess on the critical cycle's
  bound lines, at its tighter corner, is a median 1.4 % (mean 1.7 %, quartiles 0.6 / 2.6 %) of P over 46 shipped v29 + a20
  routes, 113 ps per line (npnr/data/pinroom/). Trim and the in-place sizer already take whole elements; x4 routes have 0-1 %.
- (12-02) Sub-element line tuning by pin: a delay-line LUT's input pin sets ~5-516 ps of its delay (A6 .. A1), so the
  last element's pin could take the line to 1.22 D instead of rounding up to a whole element (~half an element per
  line, ~6.5 lines a cycle: ~3-5 % of P). Needs the sizing rule to ask for a pin and nextpnr to honour it.
- (12-02) Control-cell packing (the free 28 %): its hops are near the floor already; 1-3 % at best (cycle split above).
- (12-02) Synthesis: abc -luts already maps for depth (`if`, delay first); abc9's box delays would move little of D.
- DSP data paths (looked at 12-01, closed): two-port mul_example's critical line (umuli1, 36 elements) is the fused
  region w = e0 * e0 * e0: two serial 32-bit multiplies, each 3 DSP48E1 in a PCIN cascade (A0B0, A0B1, A1B0: the
  minimum for a 32-bit result) + a 45-LUT adder; the 6 DSPs sit side by side (X0 / X1, Y24-26). Intrinsic to the
  kernel; no mapping or placement lever seen.
- Relative placement (owner 11-30): request-path groups (line + join) are absorbed by sizing; data-cone bit-slicing
  ~2-3 % on test_stdint's uaddi0 (3 long hops of 11). Hop cost, not distance, dominates.
- DPATH's cell delays are 0.6 x nextpnr's for every type; the judge charges CARRY4 / MUXF7-8 at SLOW_MAX (~1.0 x) and
  DSP48E1 at 0.288 (~0.45 x nextpnr's 5400 ps): per-type factors would put DPATH's longest path where the judge's is.
- The SA refinement after HeAP annealed from temperature 5e-5 (NEXTPNR_REFINE_TEMP, npnr-dev): kernel wirelength
  70.9k vs ~87k, refinement 48 s vs 9 s, but uaddi0's routed D 6820 vs 6464 and nextpnr's routed period 50561 vs
  49221 (test_stdint screen): compaction overall does not shorten the critical data paths.
- nextpnr's SA placer from scratch (NEXTPNR_PLACER=sa, npnr-dev) with DPATH: still at its first iteration after 8.5
  minutes on test_stdint; too slow for a flow that places a kernel ~10 times. Dropped.

- HeAP knobs against data-path length (test_stdint s1 screens, routed DPATH D per unit, one placement each): timing
  weight 30 (uaddi0 6964 vs 6464 ps at 10), density beta 0.8 (uaddi0 7015, model P 68210 vs 52012): neither helps.

## Log

### 2026-11-29 22:5x UTC: first session -- baseline build
- Inbox: only the watchdog's restart note. Read PROGRAM, research's pnr README and journal tail (to 22:24 UTC; the
  flow-level crit-file test's result is not in yet), research's PROGRAM addendum (5704c540c7: the lead is mine).
- Built npnr-dev at e79c6b16 (git archive snapshot, build/base) with the installed build's CMakeCache settings
  (ARCH=xilinx, BUILD_PYTHON=ON, BUILD_GUI=OFF, BUILD_HEAP=ON, USE_OPENMP=ON, python3.12, Release default): sha256
  5d295050dc255e6c (installed 6460a0773a673b7d: a different build of the same source -- the source trees diff clean
  but for __pycache__); toolchain.sh: all ten fingerprints ok.
- Trap found: $TC/openxc7/export.sh hard-codes the installed toolchain's TC and PATH, and lane2.sh sources it; a
  shadow toolchain that symlinks it runs the INSTALLED nextpnr. build-variant.sh writes each variant its own.
- **Reproduction: PASS.** tc/base rebuilt research/data/suite/board/v14_1b/binary_search.spec (farm part v14_1b task
  16, seed 1, P 31176) with board_rebuild.sh, work files in ~/dev2/proj/afpga-npnr/runs/base (never the board agent's
  ~/runs/bq): sdf 49bac850 and trimmed fasm 810f90ab, both the spec's. The command line the flow runs: heap placer
  (the arch default; no SA refinement after it), router2, --ignore-loops --seed S --freq 83 --timing-allow-fail.
- Inbox 22:5x UTC: the owner's "nothing in npnr is off limits" (relayed by the afpga session, now in PROGRAM);
  answered in ~/dev2/proj/afpga-npnr/replies/2026-11-29-2254-nothing-off-limits.md.
- **What nextpnr optimises today (read from the reproduction's pnr.log):** its timing analysis knows one clock, the
  bench harness's fclk0 (83 MHz target); with --ignore-loops every kernel path is unconstrained (the LUT latches and
  C-elements are loops, there is no kernel clock). So the kernel is placed by wirelength alone (HeAP, then an SA
  refinement at temperature 0 whose "timing cost" sees only harness paths), and router2 gives every kernel connection
  criticality 0 (its base cost is still delay, so an uncongested connection takes its fastest route). Research's
  --no-tmdriv test (countloop, +4.4 %) agrees: the timing-driven part is not what shapes the kernel.

### 2026-11-29 23:1x UTC: where binary_search s1's cycle goes, and the cycle-time timing in nextpnr
- **The critical cycle, hop by hop** (npnr/tools/hops.py on the route's own event graph, P 31176 = the farm's): 62
  arcs, **wire 27186 ps, cells 3990 ps -- 87 % of the cycle is wire.** Inside matched delays 11094 ps over 32 hops
  (a delay line is mostly wire too: 62 ps per LUT, 263-616 ps per hop); between instances 8512 (16 hops, mean 532);
  inside instances 7580 (14 hops, mean 541). By placement distance: same slice 263-354 ps, same CLB 323-461, 1-2
  CLBs 360-445, 3-5 ~520, 6-10 616-932, beyond 10 rows 811-885. Four hops of 6-21 rows cost 3.4 ns (11 % of P);
  three of them enter a trimmed delay line deep inside it (joined -> ucmpi0.udly.chain.g[3], n16_req ->
  ucmpi1...g[3], m_req -> usetup...g[5]): bd_delay's side taps make the line's input net fan out to every element,
  so the trimmed entry is wherever g[k] landed, and router2 reaches it through the shared tree.
- **The judge's wire delay vs placement** (npnr/tools/fit_wire.py, 17032 slice-to-slice connections of the route):
  ~360 ps in one CLB, +45-50 ps per row, +25-90 per CLB column, +100-200 on nets of fanout > 8; a linear fit with
  fanout gives r = 0.888 (rms 231 ps). nextpnr's own routed delays track the judge closely: r = 0.983 over 21737
  connections (judge at the flow column = 0.94 x nextpnr - 69 ps). So nextpnr can time the cycle in the judge's units
  from its placement (the fit) or its route (the linear map).
- **What nextpnr optimises today:** only the harness clock is timed; the kernel is placed by wirelength, router2's
  cost here is the old one where criticality changes nothing but ordering (critical sinks share the net's tree via
  the source_uses discount, and pay congestion like any other arc).
- **Built:** npnr-dev 03601c87 (npnr/patches/npnr-async-timing.patch): common/async_timing.cc (template loader;
  arcs mapped to (net, sink cell) -- all 541 of binary_search's map; max cycle ratio by cycle improvement over
  Bellman-Ford; reduced costs; per-arc worst-cycle slack by a Dijkstra from every arc's head; criticality
  1 - s / (0.15 P)), hooked into get_criticalities() (HeAP every iteration, the SA refiner, router2 every iteration);
  Arch::predictDelay in the judge's units when a template is set; router2 crit_weight = max(0.05, 1 - crit^2) on
  congestion, history and the own-tree discount. The period is logged after placement and after routing.

### 2026-11-29 23:4x UTC: first fixed-size results, and a trap in research's variant tool
- **rebuild_variant.sh times the untrimmed circuit:** it trims the json and the fasm but not the .bit, and the full
  stack decodes the .bit (VERDICT NOT EQUIVALENT, the 8 trimmed LUTs). My first run's P 35953 was untrimmed: against
  the baseline's untrimmed 38575 (farm log) that is -6.8 %. fixed_ab.sh / retime.sh now remake the bit from the
  trimmed fasm. Told research in FOR-RESEARCH (it may reverse the crit file's fixed-size "+7 %").
- **Model calibration:** the in-nextpnr period after routing, with a routed-delay map fitted on all 21737
  connections, read binary_search's own route 16 % short (26267 vs 31176): long harness nets rule that fit. Refitted
  on the event graph's arcs (judge = 0.645 x nextpnr + 128 ps; placement fit 173 + 46 dx + 16 dy + ... , r 0.85):
  the route's model is then 31772 (+1.9 %). By that model a2 gives binary_search 29465 (-7.3 %); its after-placement
  estimate (26978) is optimistic -- the placer optimises against an estimate with ~105 ps rms per arc, and the worst
  cycle after routing collects the arcs that came out slow (long hops into the memory port's arbiter and the RLOC'd
  controllers remain: 750-970 ps).
- **Screening** (npnr/tools/screen.sh: nextpnr alone on the saved pre-placement json + the model, 1.5 min; the
  baseline toolchain reproduces the flow's route, model 31772): a3's refine pass makes 13 moves (26978 -> 26621 by
  placement, 29453 routed: no gain); HeAP crit exponent 3 / weight 30 is worse (29909).
- **GLS at fixed sizes (a2):** mul_example s1 55289 -> 50026 (-9.5 %), test_stdint s1 47616 -> 42456 (-10.8 %), both
  EQUIVALENT, every call completed, no illegal transition; the model had predicted ~0 to -3 % for them, so it is
  conservative there (one calibration kernel).
- binary_search's first variant, retimed with its trimmed bits (npnr/tools/retime.sh): 27911 ps, EQUIVALENT, the
  baseline's answers: -10.5 % against 31176 (the model's -7 % was conservative here too).
- Farm plan written and pushed: specs for every judged seed-1 v14 route (46: mk_board_specs.py --all --stagefix
  --part-env), np_build_a4, np_tmpl_v14s1 (both scrub $TC, $SHARED, $RUNS and the checkout path from what returns).

### 2026-11-30 00:02 UTC: times corrected; inbox; research's flow-level crit test
- Inbox (relayed by the afpga session): my journal stamps were estimated, not read (00:2x / 00:5x / 01:0x UTC were
  really 23:1x / 23:4x / 23:55 UTC on 11-29, from the commit times); corrected above, and the reply file is now
  replies/2026-11-29-2254-nothing-off-limits.md (its real time). Times come from `date -u` from now on.
- Inbox: the owner lets the bot use the desktop's CPUs, keeping one free: at most 7 jobs, total load at most 7.
- research (journal 23:45 UTC): its static crit file (the previous route's event-graph criticality) in the full flow on
  collatz s1 shipped 15443 vs v14's 13808 (+11.8 %). A static, one-route criticality has not helped in either form
  there; mine recomputes the cycle on every timing call, so it is a different test, but the flow-level risk is the
  same: sizes follow the route.

### 2026-11-30 00:17 UTC: are the fixed-size gains designs the flow could ship?
- npnr/tools/rule_check.sh: the flow's sizing rule (corner_audit CA_SIZERULE=1 at 0.20 / 0.31, merged; flow v14's
  settings CA_BENCHCAP=1 CA_CELL_BAND=m36 AUTO_GUARD_E=0.90,1.10) on a route as built at the spec's sizes (untrimmed).
  The v14 routes are clean (negative 0; 7 / 10 / 35 lines could be lowered: the overbuild its trims take back).
  a2's routes at the same sizes: **test_stdint clean** (negative 0, 9 lowerable); **mul_example 1 negative** (C -50 ps
  on umem1.uco, the memory port's clock-to-out line, +1 element; that line is on the critical cycle, so the flow would
  give back ~0.4-0.5 ns of the 5.3 ns); **binary_search 2 negative** (E -61 at ucond_br5, +1 element on the fork link
  ulink_n12__2_folink). So the fixed-size numbers are close to shippable, not artefacts of chains made too fast.
- npnr/tools/cycle_split.py: where the critical cycle's time goes, base -> a2 (fixed sizes). mul_example: hops into
  delay-chain elements 30.8 -> 27.8 ns (wire -3.0 ns), the rest 24.5 -> 22.3 ns (wire -2.2 ns). test_stdint: chain
  20.8 -> 20.3 ns, the rest 26.8 -> 22.1 ns (wire -4.7 ns). Chains are ~45-60 % of every cycle (binary_search 61 %).
  In the flow a chain is sized to cover its data, so the period's chain share follows the DATA paths' delay, not the
  chain's own hops: the next lever is to give the chain arcs' criticality to the data their lines cover (a4's
  NEXTPNR_ASYNC_DATA does this crudely, by unit) and stop paying placement effort for the chains' own hops.
- Local flows (a2, the full v14 flow): test_stdint clean at it 6 (finish phase running); mul_example at it 7 (still
  raising, raise-only phase). v14 shipped mul_example at it 5.

### 2026-11-30 00:27 UTC: LUT input pins -- nextpnr routes blind to a 0.27 ns per-pin difference the judge charges
- At equal distance the judge's wire delay into a LUT depends on the pin: median 455 ps into A1/A2, 338 into A3/A4,
  247 into A5 (fanout-1, dy <= 1 arcs of three v14 routes). Cause: prjxray-db gives every SLICE input pin its own
  site-pin delay (SLICEL, FAST_MIN / SLOW_MAX ns: A1 .172/.516, A2 .170/.507, A3 .107/.344, A4 .086/.284,
  A5 .033/.112, A6 .002/.005; the LUT's own A_i -> O6 arcs are equal), so at the flow's band 0.288 A1 costs 271 ps
  and A6 3 ps. That is physics, not a model artefact: the LUT is a mux tree and A6 drives its last stage.
- nextpnr routes into a LUT through permutation pips (xilinx: PIP_LUT_PERMUTATION; fixupRouting renames the pins and
  permutes the INIT) and charges every one a flat 25 ps, so its router picks the physical pin blind. On the v14 routes
  **no critical-cycle arc enters on A6**; site-pin delays are ~40 % of every period (mul_example 21.9 of 55.3 ns,
  test_stdint 20.0 of 47.6, binary_search 12.6 of 31.2).
- npnr/tools/pin_whatif.py (the graph's arcs given the fastest free pins per LUT, in order of slack, A6 only where the
  LUT is alone in its slot, routes otherwise unchanged): all arcs -31..-36 %; **control arcs only (the delay chains
  keep their pins, as the flow's sizing would take a chain's own speed-up back): mul_example -15.5 %, test_stdint
  -19.8 %, binary_search -12.7 %, if_loop_2 -7.7 %**, at fixed sizes. The data paths' pins come on top in the flow
  (a chain is sized to its data).
- Building a5 = npnr-dev + NEXTPNR_LUT_PIN_DELAY=1 (default off, byte-identical): a permutation pip from physical
  A_i costs 25 ps + A_i's SLOW_MAX site-pin delay, and physical A6 is closed to a site whose 5LUT is used (a 5LUT
  cannot see A6; a fractured LUT6_2 needs A6 = 1, and its VCC tie is routed after the signals, so a cheap A6 would
  otherwise be taken by a signal). With a template, router2's crit_weight lets the cycle's arcs win the fast pins.
- Prediction (fixed sizes, seed 1, GLS): a5 + pin delay alone -6..-12 % (pins go to whichever arc routes first);
  with the template -12..-20 %, bits EQUIVALENT. In the flow somewhat less than the control-only what-if, since
  the chains also speed up and get re-sized.

### 2026-11-30 00:52 UTC: the pin lever, built (a6); the template-only flow; a trap in fixed-size tests
- **The template-only flow (a2, the whole v14 flow locally, seed 1):** test_stdint final 43977 ps vs v14 47616
  (**-7.6 %**), mul_example 55489 vs 55289 (+0.4 %), both EQUIVALENT (search phase still running). As cycle_split
  said: mul_example's fixed-size gain was in the chains' own hops, which the sizing takes back; test_stdint's was in
  the control wires, which it keeps.
- **Fixed-size trap:** fixed_ab.sh applied the spec's recorded trims to a NEW placement; binary_search's trims cut the
  RAM setup lines (USETUP 1 and 2) to what v14's route needed, and on a2's route the GLS saw 180 RAMB18 write-enable
  setup violations and the kernel hung (killed after 50 min). The rule check on the untrimmed route was clean (rule B
  margins +1006 / +1664 ps), so the trims were the cause. fixed_ab.sh NOTRIM=1 now builds and times the route
  untrimmed; comparisons are against the baseline's untrimmed route (same command with tc/base).
- **Pins, first try (a5):** the site-pin delay on the permutation pip changed nothing: router2 never revisits a
  visited wire, so the first permutation pip to reach the sink wins whatever it costs. Moved to the physical pin's
  site wire (getWireDelay, a per-tile-type table of the 192 LUT input pin wires): A5 use rose, A1/A2 fell. But the
  chipdb has **no permutation pip from physical A6** (0 of them), so only logical I5 ever reaches A6, and with the
  pin delays in nextpnr's own STA the bench clock read 76-79 MHz and build_bench.sh refused the routes (83 MHz gate;
  nextpnr never counted site-pin delays, and the gate was set on its STA).
- **a6** (npnr-dev 39fdab6f, patch regenerated): the pin delays act only while router2 runs (the STA after routing,
  the gate and nextpnr's SDF as before); NEXTPNR_LUT_A6=1: before routing, every LUT alone in its LUT6 slot (no 5LUT
  beside it, not memory / SRL) gets its most critical input (get_criticalities: the cycle-time criticality with a
  template) on logical A6, moved or swapped, X_ORIG_PORT moving with the net so the INIT is the same function
  (trim_lines.py and fasm_audit encode through X_ORIG_PORT over all six pins). binary_search s1 screen: 1178 of 4297
  lone LUT6s changed, bench 91.6 MHz in nextpnr's STA (base 104.5), gate passed.
- Running (untrimmed, fixed sizes, GLS): binary_search base / a6 template / a6 pins / a6 pins + A6 + template
  (runs/fx-bs1_*_nt.log). Prediction: pins + A6 + template -12..-20 % against base untrimmed; pins alone -5..-10 %.

### 2026-11-30 01:31 UTC: binary_search at fixed sizes: pins + A6 + template -20.7 %
- fixed_ab.sh NOTRIM=1, v14_1b binary_search s1, GLS at the flow column, all bits EQUIVALENT with the baseline's
  odata set {0, 28, 29, 32, 63, 64, ffffffff}: base (tc/base) 38575 ps (= the farm's P_untrimmed); a6 template
  only 36974 (-4.2 %; sdf fc317d19 = a2's route); a6 pins only 34804 (-9.8 %); a6 pins + A6 + template 30608
  (**-20.7 %**; 853 lone LUT6s got their most critical input moved to A6, 325 swapped). Prediction was -12..-20 %
  for the combination and -5..-10 % for pins alone: both at the top of the range.
- rule_check (v14 settings) at the spec's sizes: pins + A6 + template 6 negative rows, 2 lines raised (UCMPI2
  11 -> 12, ULINK_N12__2_FOLINK 1 -> 3), 32 lowerable; pins only 6 negative, 3 raised (+4 elements). The request
  sides got faster than some selects (rule E). The flow will add those elements; the full flow decides.
- Started the full local flow with the combination on binary_search and test_stdint; mul_example fixed-size pair.

### 2026-11-30 01:35 UTC: farm round 1
- np_tmpl_v14s1 ran (46 tasks): 29 templates MATCH (the rebuilt route's graph gives the recorded P), 17 NO GRAPH
  (cmpchain, collatz, collatz64, ipow, iterative_sqrt, simple_example_1, spmv, straight, test_bitint,
  test_bool_array, test_flatten_array, test_int16, test_loop_free, test_memory_1, test_memory_2, unused_arg,
  xorshift): p_corner's eventgraph.py found no period, stride 1 or 2; the request kept no eventgraph.log.
- np_build_a4 / np_build_a6: "no git tree at $TC/openxc7-src/nextpnr-xilinx". The image's toolchain is restored from
  cloud/toolchain-cache.sh, which packs openxc7 and prjxray only. np_build_a6b clones upstream nextpnr-xilinx at
  bfdeaf7c4d67 (the binary needs none of its submodules), then the same patches, build and byte-for-byte proof.
- Suite A/B requests written and staged (npnr/cluster/staged/np_v14ab_p.sh, np_v14ab_pat.sh): v14's exports and
  suite_one.sh K 1 4 4, v14's $SHARED state / resume scheme under state_np_ab_ARM, TC = $SHARED/npnr/tc/a6, the knobs;
  the results' paths scrubbed. Predictions written in their headers.

### 2026-11-30 01:46 UTC: mul_example at fixed sizes: pins + A6 + template -19.5 %
- fixed_ab.sh NOTRIM=1, v14_1b mul_example s1: base 60979 ps (sdf 796d714d, = v14's route), a6 pins + A6 + template
  49069 (**-19.5 %**), both EQUIVALENT, odata 00000000 both. Recall the template alone at fixed sizes (trimmed,
  a2) was -9.5 % and gave +0.4 % in the flow: the flow is still the judge. test_stdint pair started.

### 2026-11-30 01:52 UTC: where the -20 % sits, and what the flow will keep; DPATH
- Critical cycle split, base -> pins + A6 + template, untrimmed fixed sizes: binary_search chain hops 23985 -> 17666 ps
  (37 of 58 chain-element inputs now on A6), control arcs 14590 -> 12942; mul_example chain 35467 -> 25885 (60 of 82
  on A6), control 25512 -> 23184. **Most of the fixed-size gain is the delay lines' own elements getting faster**
  (a line's LUT2 sits alone in its slot, so its chain input goes on A6). In the flow a line is sized to cover its
  data: a faster element only means more elements, so that part will mostly be taken back; the control arcs' part
  (~4-6 %) stays, and so does whatever the DATA paths gain. Prediction for the running pat flows revised: -4..-10 %.
- So the data has to get faster. **NEXTPNR_ASYNC_DPATH=k** (npnr-dev defe8207, toolchain a7): for each unit whose
  line has a critical arc, its data cone (the unit's cells minus line elements, latches and handshake cells) is timed
  as a DAG (wires: routed or the placement estimate; cells: nextpnr's arcs x 0.6), and every connection into, in or
  out of it gets k x the line's criticality x max(0, 1 - slack / (0.25 D)): the path that sets the line's length.
  binary_search screen: 213-293 data-path connections raised per call; the A6 pass then moves 868 / swaps 320.
  Its effect shows only where lines are re-sized: the flow. np_build_a7 filed; arm np_v14ab_patd staged.

### 2026-11-30 02:01 UTC: test_stdint at fixed sizes -25.1 %; DPATH fixed; more flows
- fixed_ab.sh NOTRIM=1, v14_1b test_stdint s1: base 52206 ps, a6 pins + A6 + template 39101 (**-25.1 %**), both
  EQUIVALENT, odata 00000000. Cycle split: line hops 25413 -> 18756, control arcs 26793 -> 20345 ps: here the
  control part alone is -12.3 % of the period, the part the flow keeps.
- DPATH's first build counted the GND / VCC ties as data (their far drivers set three of the five cones' D on
  binary_search); fixed (npnr-dev dbfd4466; NEXTPNR_ASYNC_DPATH_LOG=1 prints each cone): binary_search's cones are
  then ucmpi0 / ucmpi1 (comparators with carry chains, D 4.2-6.0 ns), umux0 (1.8-2.3), the memory port's arbiter and
  RAM paths (1.9-2.2), ucontrol_merge0 (0.8-1.2). np_build_a7b filed (rebuilds $SHARED/npnr/tc/a7 with the fix; the
  first np_build_a7 is still queued: the patd arm will check which binary it gets).
- Local flows now: np_a6pat binary_search (it 3) and test_stdint (it 7), np_a6pat mul_example and np_a7patd
  test_stdint (tc/a7b = a7 + fix) started.

### 2026-11-30 02:25 UTC: test_stdint flow, pins + A6 + template: = template only; where the suite's cycles go
- **Local flow v14 + a6 pins + A6 + template, test_stdint s1:** untrimmed 49734, trimmed **43987** (v14 52206 / 47616;
  template only a2 46209 / 43977): -7.6 %, the same as the template alone (draws still running). The fixed-size
  -25.1 % did not survive the sizing loop. **Its lines grew from 70 elements (a2; v14 78) to 102**: uaddi0 16 -> 22,
  umem0 uco 10 -> 15, usetup 4 -> 8, ucontrol_merge0 1 -> 5, umux0 2 -> 5. A chain element whose chain input is on A6 is
  faster, so the loop adds elements until each line covers its data again. Timing both flow routes for a cycle split.
- **What a critical cycle is made of, suite-wide** (npnr/tools/cycle_mix.py on the 27 v14 seed-1 templates of
  np_tmpl_v14s1; the cycle recomputed from the template's arcs; sum of P 974 ns):
  - inside delay lines (g[i-1] -> g[i]): 41.4 % (cell 6.6, wire 34.8); sized to their data by the loop;
  - into a line (the request, or the trimmed entry through the side-tap tree): 14.3 % (wire 12.9);
  - out of a line (into its latch / controller): 13.9 % (wire 12.3);
  - everything else (controllers, latches, joins, memory ports): 30.3 % (wire 26.9).

  So **52 % of the suite's period is wire on hops that no sizing takes back** (entry, exit, control; ~545 ps per hop
  on average, floors ~250-330 ps). The wire above each kernel's per-class floor is 27 % of P. That is the prize for
  placement and pins; the lines' own elements are not (their speed only changes the element count).

### 2026-11-30 02:34 UTC: why the flow takes the pins back: a request path is tied to its data
- The sizing rule (corner_audit, CA_SIZERULE=1) measures rule A / A' from the upstream link's C node: the request
  path (the C node's fork / join hops, the line's ENTRY, the line, its EXIT, up to the consumer) against the data
  path (C node -> latch enable -> latch -> operator -> consumer), both at one band, guard max(3 %, 50 ps). So a
  faster entry, exit or line element only buys elements: **in the flow the whole request path is pinned to its data
  path's delay**. cycle_mix's line + entry + exit = 70 % of the suite's period; with the request-side joins, about
  three quarters of a period is data-path delay in disguise, and the rest (acknowledges, arbiters, controllers' own
  hops) is the only part a faster hop keeps.
- So the lever is the DATA path, and the free arcs. Consistent so far: pins + A6 + template, test_stdint s1, flow:
  lines 70 -> 102 elements and no gain over the template alone; binary_search s1 (same arm): lines 276 (v14) -> 328,
  untrimmed 39675 (v14 38575, +2.9 %; trimmed and draws still running).
- **+ DPATH (toolchain a7b), test_stdint s1, flow: untrimmed 41691 (v14 52206: -20.1 %; template only 46209; pins +
  A6 + template 49734), lines 78 elements.** Trims, search and draws still running. One kernel, one seed.

### 2026-11-30 02:40 UTC: DPATH ships test_stdint s1 at 41158 ps (-13.6 % against v14), draws running
- Local flow v14 + a7b (pins + A6 + template + DPATH), test_stdint s1: untrimmed 41691, **trimmed 41158** (v14 52206 /
  47616: -20.1 % / **-13.6 %**; template only 43977, pins + A6 + template 43987: -6.4 % against both), it 5, lines 78
  elements, bits EQUIVALENT; search: no polarity change chosen. Draws (PASS?) still running.
- Per line (elements; patd / pat / v14 / template only): uaddi0 17 / 22 / 14 / 16, ucmpi0 6 / 10 / 9 / 8, umem0 uco 11 /
  15 / 11 / 10, usetup 5 / 8 / 7 / 4, ucontrol_merge0 1 / 5 / 3 / 1. With the same fast chain elements as pat, DPATH's
  lines are 25-40 % shorter: their data got faster. Read with the line elements' speed (A6 chain inputs ~300 ps per
  element, v14's ~390), uaddi0's data path: v14 ~5.5 ns, template only ~6.2, pat ~6.6, **patd ~5.1**: the template
  pulled the control together at the data's expense, and DPATH pays that back and more.
- Next: template-free DPATH (npnr-dev, coded, not built: the load is at 7) for the 17 kernels without a template;
  patd on binary_search and mul_example locally when cores free up. The farm's patd arm is the suite test.

### 2026-11-30 02:48 UTC: template-free DPATH (toolchain a8) for the 17 kernels without a template
- 17 of the 46 judged kernels have no event-graph template (no steady state), so DPATH never reached them. npnr-dev
  cafcc117 (npnr/patches/npnr-async-timing.patch, sha256 211283ec32fc914b): **NEXTPNR_ASYNC_DPATH_ALL=c** with no
  NEXTPNR_ASYNC_GRAPH times the data cone of every unit that owns a delay line and gives the path that sets each line
  k x c x the slack term; with a template it is a floor on every line unit's criticality. The cones come from the
  netlist alone: the kernel cells reached forward from latches, RAM and DSP outputs, stopping at delay elements,
  latches and state nodes (a cell feeding its own input: C nodes, arbiters). The harness is not a source (its start /
  end requests reach the merges' arbiters; the first build counted them). NEXTPNR_ASYNC_DPATH_LOG=2 lists the cells.
- Screen, test_stdint s1 (template removed): 19 units with a line, 189 data cells (uaddi0 127, the memory port 16,
  umux1 8, umux0 7, ucmpi0 5, the steers' select gates), ~550 data-path connections per call.
- **Proof: with no knob a8 rebuilds v14's binary_search s1 byte for byte** (board_rebuild.sh: sdf 49bac850, trimmed
  fasm 810f90ab; local tc/a8 c35665ec472e2713). The patch applies on e79c6b16 (bfdeaf7c + patches/).
- Filed np_build_a8 (the farm's $SHARED/npnr/tc/a8, same proof). Staged npnr/cluster/staged/np_v14ab_tf.sh (pins + A6
  + template-free DPATH on all 46, no template; prediction in its header), to be filed when the build has landed.

### 2026-11-30 02:54 UTC: DPATH_EN (toolchain a9): the latch enable is part of every data path
- The rule launches at the upstream link's C node, so a data path is C node -> latch enable (the bank's fan-out) ->
  en->q -> operator -> consumer. DPATH started its cones at the latch outputs. On v14's test_stdint route the C node
  -> latch enable wires are median 437, max 725 ps at the flow column, some on A1 / A2 (271 / 267 ps of site pin).
  npnr-dev 4906393e: **NEXTPNR_ASYNC_DPATH_EN=1** starts a latch-fed cone input at the enable's arrival (wire + en->q)
  and gives the enable connection the path's criticality (92 of 92 kernel latch cells on test_stdint have a C-node
  enable; D grows ~0.5-0.8 ns per unit as it should). Patch sha256 303643b5c4fa5cb5 (applies on e79c6b16); local
  tc/a9 584768c75b7bb5cc. Opt-in: no knob, no change (the farm's np_build_a8, still waiting, builds the patch as it
  is when it runs, so its a8 carries the knob too; the build logs the patch sha).
- The farm is full (research's v14 seeds): even the one-task build waits. Local runs carry the evidence for now:
  started np_a7patd binary_search (02:54 UTC).

### 2026-11-30 03:00 UTC: test_stdint's shipped cycles, split: the pins cut control 38 %, the lines took most of it back
- p_corner worst on the two flows' shipped routes reproduces their P (template only 43977, pins + A6 + template
  43987); cycle_mix.py on their event graphs, against v14's (47616), ps (cell + wire per class):

  | route | inside lines | into lines | out of lines | control |
  |---|---|---|---|---|
  | v14 | 16523 (41 arcs) | 4300 | 5630 | 21163 (39 arcs) |
  | template only | 15398 (40) | 5022 | 5537 | 18020 (38) |
  | pins + A6 + template | **19862 (63)** | 5755 | 5315 | **13055 (33)** |

- So the pins did what they do at fixed sizes on the control arcs (-8.1 ns, -38 %), and the re-sized lines and their
  entries gave back 4.8 ns of it: the request-side control is pinned to the data, and the data got no faster (the
  template pulls the control together, not the data). DPATH is the missing half; its route is queued for the same
  split (runs/split/run_patd.sh, starts when the load drops below 6).

### 2026-11-30 03:04 UTC: inbox; the desktop's cores
- Inbox: two notes from the afpga session (02:50 and 02:58 UTC, no reply needed): at 02:50 my niced simulations had the
  desktop at 8.4 against the then limit of 7 (I had paused two of them at 02:39 and 02:48); then the owner's newer word,
  now in PROGRAM (64b44d416e) and my CLAUDE.md: all 8 cores may be used, niced, the whole desktop's load about 8, and
  1 core left to afpga-board while it holds the board lease. Batches are sized to that from now on.
- PROGRAM re-read (03:05 UTC): unchanged apart from the cores.

### 2026-11-30 03:15 UTC: pins + A6 + template, test_stdint: PASS 4/4; what a DPATH data path is made of
- np_a6pat test_stdint s1 (local flow): **status=PASS draws=4/4 P=43987** P_untrimmed=49734 rule=clean it=8
  bits=EQUIVALENT luts=433 P_meas=43354 (v14 46321, -6.4 %) P_slowmax=85938 (v14 92569, -7.2 %).
- npnr-dev: NEXTPNR_ASYNC_DPATH_LOG=3 traces each unit's longest data path, backward to its source and forward to its
  exit, and once more after routing on the routed delays. test_stdint s1 screen (pins + A6 + template + DPATH + EN,
  v14's sizes), routed, judge units: **uaddi0's D 6464 ps** = latch enable 396 + wire 809 + LUT + wire 408 + LUT + 150 +
  CARRY4 (first add, a 3-operand add through a full-adder layer) + wire 721 + LUT/MUXF7/MUXF8 + wire 595 +
  LUT/MUXF7/MUXF8 (two wide muxes) + wire 682 + LUT + wire 460 + LUT + CARRY4 (a second add) + wire 322 into the
  memory port. **~4 ns of the 6.5 is wire, on five hops of 460-809 ps between the fused operator's stages** (bdc fuses
  add, muxes and add under one line). ucmpi0's D 3624: latch + wire 673 + LUT + carry + LUT + 413 + LUT + 418.
- So DPATH's weight has not pulled a fused 32-bit operator's stages together: each stage is a column (carry chains,
  mux trees) and the critical bit snakes between them. A bit-aligned datapath layout would make those hops ~1 column
  (~300 ps). If data paths are ~70 % of a period and ~60 % of a data path is wire, that is the next big room.

### 2026-11-30 03:39 UTC: DPATH test_stdint PASS 4/4: -13.6 % P, -13.1 % at the measured band
- np_a7patd test_stdint s1 (local flow v14 + a7b: pins + A6 + template + DPATH): **status=PASS draws=4/4 P=41158**
  (v14 47616: -13.6 %) P_untrimmed=41691 **P_meas=40255 (v14 46321: -13.1 %)** P_slowmax=79352 (v14 92569: -14.3 %)
  call latency 16608 ns (v14 18816: -11.7 %) rule=clean it=5 bits=EQUIVALENT luts=409 (= v14). One kernel, one seed:
  binary_search (same arm) and collatz (template-free, a8) are running; the farm's patd arm is the suite test.
- npnr/tools/lp_table.py tabulates the local A/B against v14's result lines.

### 2026-11-30 03:47 UTC: test_stdint's four shipped cycles, split (v14, template, pins + A6 + template, + DPATH)

  | route | P | inside lines | into lines | out of lines | control |
  |---|---|---|---|---|---|
  | v14 | 47616 | 16523 (41 arcs) | 4300 | 5630 | 21163 (39) |
  | template only | 43977 | 15398 (40) | 5022 | 5537 | 18020 (38) |
  | pins + A6 + template | 43987 | 19862 (63) | 5755 | 5315 | 13055 (33) |
  | **+ DPATH** | **41158** | **15818 (55)** | 4686 | 4643 | 16011 (38) |

- DPATH brought the lines back to v14's length in ps (with faster elements, so more of them) and kept most of the
  pins' control gain (-5.2 ns against v14). The longest non-line hops left on its cycle are 400-610 ps (memory port's
  setup line entry, ulink_n12__0's C node, uaddi0's join, the store's hold), most crossed twice per iteration.

### 2026-11-30 03:48 UTC: farm: np_build_a8 done; arm tf filed
- np_build_a8 (submitted 02:54, done 03:03 UTC): patch 211283ec32fc914b (template-free DPATH; not yet DPATH_EN), source
  the image's own tree bfdeaf7c + patches/, **binary d1f2959c933c8b31, toolchain.sh 10 ok, no-knob proof OK (sdf
  49bac850, trimmed fasm 810f90ab)**. $SHARED/npnr/tc/a8 is ready.
- Filed **np_v14ab_tf** (npnr/cluster/requests/np_v14ab_tf.sh): flow v14 (+ AUTO_PNR_RETRY=1) on the 46 judged
  seed-1 kernels with tc/a8 (sha checked), pins + A6 + template-free DPATH, no template. Prediction in its header:
  geomean -5 .. -12 % over the 46; on the 27 with a template within +-3 % of arm patd.

### 2026-11-30 04:00 UTC: what a route can still keep: the falling edges (26 % of DPATH's cycle); a handshake criticality for tf
- The DPATH test_stdint route's critical cycle by the edge each arc makes (its own event graph, 113 arcs, 41158 ps):
  **rising 30403 ps (73.9 %), falling 10755 (26.1 %)**; pins + A6 + template's route: the same 73.9 / 26.1. By class:
  lines R 34.0 %, entries R 8.6 %, exits R 8.0 %, control R 23.2 %; control F 15.7 %, lines F 4.4 % (lines whose fall
  ripples: a link's rdly, umux0's udly), entries / exits F 6.0 %. The return-to-zero half is crossed every iteration and
  no line is sized against it, so a faster falling arc is kept by the flow; most rising arcs are re-sized away (the
  request path is pinned to its data).
- Where uaddi0's data path sits (DPATH route, routed): latch X28Y64 -> LUT X28Y70 (6 rows, 809 ps) -> X26Y70 (408) ->
  CARRY4 -> mux slice X24Y66 (721) -> mux slice X26Y68 (595) -> X23Y66 (682) -> X22Y66 (same CLB, 460) -> CARRY4 ->
  memory port X23Y66 (322). All inside 6 x 6 CLBs; the floor is ~350 ps a hop, so about 1.5 ns of 6.5 is placement
  room, not 4 ns. A bit-aligned layout is worth less than I wrote at 03:15.
- Template mode gives the falling arcs their cycle criticality; template-free mode (arm tf) gives every handshake
  connection 0. npnr-dev 81a905ad: **NEXTPNR_ASYNC_CTRL=c** (tf mode: every kernel connection whose driver is not data
  -- not in the data closure, not a latch, not a memory / DSP port -- gets criticality c), and refine knobs
  NEXTPNR_REFINE_LAMBDA / NEXTPNR_REFINE_CRIT_EXP. Scratch toolchain tc/x11 (4f49095bdcc17eff). npnr/tools/model_p.py
  now prints the cycle's R / F split when given the graph's nodes.tsv. Screens next when the desktop's load allows.
- Research's store token (v14st2, likely v15) is -19 % on the 12 pairs so far; its netlists do not match v14's
  templates, so template-free DPATH is the mode that can stack on it. Local test planned: test_stdint s1, v14st2 + tf
  (v14st2's own s1: 34947 ps).

### 2026-11-30 04:18 UTC: collatz template-free: +19 % untrimmed; arm TF superseded by TFC (+ handshake criticality); BD_NOCARRY
- np_a8tf collatz s1 (local flow v14 + a8: pins + A6 + template-free DPATH, no template): the loop shipped it 9 with an
  **untrimmed P of 19517 ps against v14's 16384 (+19.1 %)**; trims and draws still running. Collatz has no template
  (its iteration count follows the data), so its cycle cannot be split here. The mechanism I expect: in tf mode the
  data paths get criticality 1 (HeAP weight x11) and every handshake connection 0, so the falling edges and acks --
  which the flow keeps -- are left to wirelength while the data cells pull together.
- Screens on test_stdint s1 (tc/x11 = npnr-dev 81a905ad, template model, seeds 1 / 2): tf alone falling part 14886 /
  14130 ps; **tf + NEXTPNR_ASYNC_CTRL=0.95: 12904 / 12470** (template + DPATH: 13011 at seed 1); CTRL 0.8 mixed.
- So arm TF (queued, not started) is superseded: np_v14ab_tf.sh now only writes "superseded" per task, and
  **np_v14ab_tfc** (tc/a10, + CTRL 0.95) takes its place; prediction in its header (geomean -4 .. -10 %, no kernel
  worse than +8 %). **np_build_a10** filed: patch c095eed9dae17d53 = npnr-dev 81a905ad (a8 + DPATH_EN + CTRL + traces +
  placer knobs, all opt-in), same proof as a8's. Local tc/a10 = the x11 binary (4f49095bdcc17eff, toolchain.sh ok).
- **BD_NOCARRY** (cells/hw/build_bench.sh, opt-in, script text unchanged when unset; npnr/tools/nocarry_pick.py): fused
  regions synthesized without carry chains where a hop model says the worst data path is shorter. test_stdint uaddi0
  (8-bit e0^3 + e1): 5 LUT levels + 2 CARRY4 -> 3 LUT levels, 85 -> 49 LUTs (model 3995 -> 2145 ps); binary_search
  ucmpi1 / ucmpi3 2020 -> 1570; collatz unchanged (32-bit adds keep their chains). Heads-up in FOR-RESEARCH. A scan of
  the suite's regions (runs/nc_scan.log) and a local flow are next.

### 2026-11-30 04:35 UTC: screens: CTRL 0.95 takes the falling part to the template's level (3 seeds)
- test_stdint s1's v14 netlist, nextpnr alone (tc/x11), placer seeds 1-3; the template's model at the routed delays
  (not a result: fixed sizes, no trims, no GLS). Falling part of the critical cycle (what the flow keeps) / model P:

  | seed | tf | tf + CTRL 0.8 | tf + CTRL 0.95 | template + DPATH |
  |---|---|---|---|---|
  | 1 | 14886 / 54302 | 13980 / 53201 | 12904 / 52373 | 13011 / 54105 |
  | 2 | 14130 / 52832 | 14772 / 54263 | 12470 / 52800 | 12168 / 50881 |
  | 3 | 14182 / 52192 | 14083 / 56020 | 12289 / 52936 | 12521 / 52189 |
  | mean | 14399 | 14278 | **12554 (-12.8 %)** | 12567 |

  The data-path D's (sum over units, routed) are unchanged by CTRL 0.95 (14271 / 14064 / 14123 vs 14659 / 13857 /
  13635). So CTRL 0.95 gives the falling edges, without a template, what the template gives them.
- np_a8tf collatz stopped at its search phase (its +19 % untrimmed was the point); **np_a10tfc collatz** (tc/a10, + CTRL
  0.95) started in its place, prediction in STATE.md: untrimmed 15500-17500, shipped -5 .. +8 % of v14's 13808.
- np_a6pat binary_search (pins + A6 + template): search phase shipped candidate P 29388 (v14 31176, -5.7 %), draws
  running.

### 2026-11-30 05:27 UTC: BD_NOCARRY unset is byte-identical (3 kernels); its scan; mul_example's data path is DSPs
- research (FOR-NPNR 04:17): BD_NOCARRY is fine on this branch; adoption needs the unset path byte-identical on more
  than one kernel. board_rebuild.sh with this branch's build_bench.sh (unset, tc/base): **binary_search, sumi3_mem,
  mul_example all OK** (sdf / trimmed fasm md5s the v14_1b specs'). Told research.
- Scan of the 46 judged kernels' fused regions (bdc emit from the fixtures with v14's emit knobs, so approximate:
  the flow's proved rewrites can change a region; runs/nc_scan.log): gates win only on narrow regions -- test_stdint
  uaddi0, binary_search's narrow compares, cmpchain ucmpi1. 32-bit adds, compares and selects keep their chains. So
  BD_NOCARRY is a few-kernel lever (test_stdint, binary_search, cmpchain), not a suite one. np_nc test_stdint (v14 +
  BD_NOCARRY=auto, tc/base) started 05:27, prediction 43500-46500 (v14 47616).
- The judge's units (corner_sdf.py's flow column, values from a routed SDF): LUT 68 ps (0.288); CARRY4 at SLOW_MAX
  (CIN -> CO 157 per CARRY4, S -> CO3 / O3 230-580); MUXF7 / F8 at SLOW_MAX (220-310); DSP48E1 at 0.288 (B -> P 1459,
  PCIN -> P 612). nocarry_pick.py's model now uses these. DPATH's own cell model (0.6 x nextpnr's delay) is off by type:
  CARRY4 / MUXF under-charged ~0.6x, DSP over-charged ~2.2x (umuli1: 3240 ps per DSP vs the judge's 1459). Later:
  per-type factors in DPATH.
- mul_example s1 screen (tc/x11, template + DPATH, routed trace): the binding data path is umuli1 (e0*e0*e0, 32-bit):
  latch -> four DSP48s in series (the two multiplies' cascades) -> the memory port; in the judge's units ~5.3 ns of
  DSP cells and ~2 ns of wire. Placement can only take the wire; the DSPs are fixed.

### 2026-11-30 05:28 UTC: correction: arm TF was already running when I "superseded" it; a10 built; first farm rows
- **Correction to 04:32:** np_v14ab_tf was submitted at 04:02:23 UTC from commit 1168f7841c, before I turned its file
  into a no-op (pushed ~04:32). The farm checks a request out at submission, so **TF runs as first filed** (tc/a8,
  pins + A6 + template-free DPATH, no CTRL). Its file is restored to that text, so the branch says what ran. TF is now
  the no-CTRL control for TFC.
- **np_build_a10 done** (04:22-04:28 UTC): patch c095eed9dae17d53 on the image's tree bfdeaf7c + patches/, **binary
  adf18914bd9ec303, toolchain.sh 10 ok, no-knob proof OK (sdf 49bac850, trimmed fasm 810f90ab)**. TFC waits for cores.
- np_v14ab_p submitted 04:55:56 UTC (commit 8140883c8b, which carries the BD_NOCARRY hook unset: byte-identical).
- TF so far (11 of 46, all PASS, bits EQUIVALENT): **ipow 21753 vs 24852 (-12.5 %)**, mul_example 57372 vs 55289
  (+3.8 %); nine call-latency kernels geomean -2.9 % (straight -16.7 %, test_memory_2 -6.3 %, test_bitint -4.2 %,
  test_memory_1 +2.5 %, five unchanged).

### 2026-11-30 06:18 UTC: binary_search pins + A6 + template PASS -5.7 % (-12.0 % against v14's 4-seed mean); seed spread
- **v14's own seed spread** (its parts 1-4, PASS, P): binary_search 31176 / 34596 / 33083 / 34695 (seed 1 is its best:
  mean 33388); collatz 13808 / 13620 / 16425 / 15192 (mean 14761); ipow 24852 / 22336 / 21028 / 23487 (seed 1 its
  worst: mean 22926); mul_example 55289 / 58555 / 56146 / 53015 (mean 55751); test_stdint 47616 / 48476 / 46369 / 48078
  (mean 47635). So one kernel at one seed moves +-5-10 % by the draw alone; ab_table.py and lp_table.py now also give
  each P against v14's mean over its seeds (the suite geomean over 46 kernels is what decides).
- np_a6pat binary_search s1 (local flow v14 + pins + A6 + template): **status=PASS draws=4/4 P=29388** (v14 31176:
  -5.7 %; v14's mean 33388: -12.0 %) P_untrimmed=38778 P_meas=29154 (v14 -5.4 %) rule=clean it=10 bits=EQUIVALENT
  luts=1791 (v14 1707).
- Search-phase candidates of the flows still in their last steps (trimmed P, not results): np_a7patd binary_search
  29268; np_a8tf_st2 test_stdint 34458 (v14st2's own s1 34947: -1.4 %); np_a10tfc collatz 14835 (v14 13808: +7.4 %;
  its mean 14761: +0.5 %; tf without CTRL had built 19517 untrimmed).

### 2026-11-30 06:20 UTC: BD_NOCARRY's reach (scan, 46 kernels); DPATH in the judge's units (npnr-dev 59cc851b)
- nocarry_pick auto on the fused regions of all 46 judged kernels (bdc emit from the fixtures with v14's emit knobs;
  the flow's proved rewrites can differ): gates win on **test_stdint uaddi0 (4880 -> 2410 ps)**, cmpchain ucmpi1 (2175
  -> 1150), test_memory_2 uaddi1 (1170 -> 570), stencil_2d uaddi6, test_bitint uaddi1, test_flatten_array uaddi4
  (760 -> 570 each); binary_search's flow netlist also has two (ucmpi1 / 3, 2600 -> 1840). Every 32-bit add, compare,
  select and multiply keeps its chain or DSP. A few-kernel lever; np_nc test_stdint will say what it is worth there.
- npnr-dev 59cc851b: **NEXTPNR_ASYNC_DPATH_JUDGE=1** times DPATH's cone cells in the judge's units (LUT 68, CARRY4 157
  from CIN / 450 otherwise, MUXF7-8 260, DSP48E1 612 from a cascade / 1459 otherwise) instead of 0.6 x nextpnr's delay.
  Scratch tc/x12 (5992a0dd6635ec85). Not screened: its effect is on which path DPATH calls longest, which a fixed-size
  screen does not price; a flow test when there is a slot.

### 2026-11-30 06:21 UTC: v14's binary_search cycle is all rising edges; test_stdint 27 % falling, mul_example 23 %
- scratch rf_split (each v14 route's own event graph, its critical cycle by the edge each arc makes):
  - **binary_search s1 (31176): rising 100 %** -- 62 arcs: lines 41.9 %, entries 19.1 % (9 arcs, 663 ps each: the
    side-tap trees of trimmed lines), exits 16.1 %, control 22.9 %. The returns to zero overlap the next request, so
    every arc is a request path the flow sizes to its data: only shorter data paths (and the few free rising arcs:
    acks) can lower it. That is why the template / CTRL add little there and pins + A6 (-5.7 %) came from data LUTs.
  - test_stdint s1 (47616): rising 72.9 %, falling 27.1 % (control F 16.7 %).
  - mul_example s1 (55289): rising 76.6 %, falling 23.4 %; lines R 40.2 % (its data path is DSP-bound, 15:31 entry).
- Queued: the split of np_a6pat binary_search's own final route (runs/split/run_bs.sh) and DPATH trace screens of
  binary_search (scratch/bsscreen.sh: what its data paths are made of; JUDGE off / on).

### 2026-11-30 06:30 UTC: collatz, template-free + CTRL 0.95: PASS 14835 (+7.4 % vs seed 1, +0.5 % vs v14's mean); trims
- np_a10tfc collatz s1 (local flow v14_1a + tc/a10: pins + A6 + template-free DPATH + CTRL 0.95): **status=PASS
  draws=4/4 P=14835** (v14 s1 13808: +7.4 %; v14's mean over 4 seeds 14761: +0.5 %) **P_untrimmed=15317 (v14 16384:
  -6.5 %; tf without CTRL 19517)** P_meas=14374 (+7.5 %) call latency +6.4 % rule=clean it=8 bits=EQUIVALENT luts=1221.
- So CTRL undid tf's collatz regression in the route (-21.5 % untrimmed against tf alone) and the loop ended below
  v14's untrimmed route; v14's seed 1 then gained 16 % in its trims (3 lines) and this one 3 % (1 line). The trims
  shorten lines on the cycle whose request now arrives earlier than needed; how much they find depends on the route.
  One seed: inside v14's own seed spread (13620-16425).

### 2026-11-30 06:31 UTC: farm, partial: arm TF (no CTRL) -1.6 % on 9 period kernels; arm P (pins alone) test_stdint +16.7 %
- **TF** (tc/a8, pins + A6 + template-free DPATH, no handshake weight), 18 of 46 tasks, all PASS 4/4, bits EQUIVALENT:
  geomean P / v14 -1.6 % over 9 period kernels (-1.7 % against v14's 4-seed means); call latency -2.9 % over 9.
  while_loop_3 -13.7 %, ipow -12.5 %, lfsrfind -9.9 %, fill -4.2 %; horner +3.3 %, mul_example +3.8 %, xorshift +5.3 %,
  **test_stdint +7.1 % (51011)**, collatz +9.6 % (15128; locally TF built 19517 untrimmed before I stopped it).
- **P** (tc/a6, pins only: no A6 pass, no criticality), 10 of 46: mul_example -4.2 %, sqrtsub +0.5 %, **test_stdint
  +16.7 % (55557)**; latency -0.5 % over 7.
- Read with the local runs: test_stdint was -7.6 % with pins + A6 + template and -13.6 % with + DPATH; without any
  weight on its handshake arcs it is +7..+17 %. The handshake weight (template, or CTRL without one) is not optional.
  Arms PAT / PATD (template) and TFC (CTRL) are the tests; np_a10tfc test_stdint locally will say first.

### 2026-11-30 06:32 UTC: binary_search's data paths (DPATH trace, v14's netlist, tc/x12)
- Routed DPATH D per unit, 0.6 x nextpnr units / the judge's (NEXTPNR_ASYNC_DPATH_JUDGE=1), one placement each:
  ucmpi1 3469 / 4102, ucmpi0 3206 / 3909, umem_controller1_uport 1570 / 1845, umux0 1264 / 1391, ucontrol_merge0 795 /
  809 ps. The compares set the long lines (ucmpi0: a 32-bit LUT tree, 3 levels + MUXF; ucmpi1: LUT + 2 CARRY4, which
  BD_NOCARRY maps to 1 LUT level + MUXF in the flow's netlist). Template model P 34533 / 33387 (fixed sizes, one seed:
  not a comparison).

### 2026-11-30 06:51 UTC: store token + template-free DPATH (no CTRL), test_stdint: PASS 34458 (-1.4 % vs v14st2)
- np_a8tf_st2 test_stdint s1 (local flow v14st2 = v14 + BDC_STORE_LOOPTOKEN=2 + BDC_MEM_TOKLINK=1, tc/a8: pins + A6 +
  template-free DPATH): **status=PASS draws=4/4 P=34458** (v14st2's own s1 34947: -1.4 %; its 4 seeds 34947 / 35420 /
  35498 / 33831, mean 34924: -1.3 %) P_untrimmed=36040 (37615: -4.2 %) P_meas=33920 (34210: -0.8 %) call latency
  13848 (14016: -1.2 %) rule=clean it=10 bits=EQUIVALENT luts=476 (463).
- Inside the seed spread, and below my prediction (-5 .. -12 %). Without a weight on the handshake arcs, as on v14
  (arm TF's test_stdint +7.1 %). The same with CTRL 0.95 (np_a10tfc_st2) is running.

### 2026-11-30 07:27 UTC: BD_NOCARRY alone, test_stdint: PASS 44153 (-7.3 %), with v14's own nextpnr
- np_nc test_stdint s1 (local flow v14_1b + BD_NOCARRY=auto, tc/base = the installed nextpnr's source; the chooser
  took uaddi0 only): **status=PASS draws=4/4 P=44153** (v14 47616: -7.3 %; v14's 4-seed mean 47635: -7.3 %)
  P_untrimmed=47037 (52206: -9.9 %) **P_meas=42832 (46321: -7.5 %)** P_slowmax=83614 (92569: -9.7 %) call latency 17424
  (18816: -7.4 %) rule=clean it=5 bits=EQUIVALENT **luts=344 (409: -16 %)**. Prediction was 43500-46500: inside.
- A synthesis-only gain: the 8-bit cube-plus-add as LUT7 / LUT8 slices instead of full adders and two carry chains,
  so uaddi0's line is shorter. It reaches the 6-7 kernels the scan found (most by less: 190-1000 ps a region).
- Running: np_a7patd_nc (template + DPATH + BD_NOCARRY) on test_stdint, to see the two stack (patd alone: 41158).


### 2026-11-30 07:46 UTC: the template mode's stale user indices (fixed: a11); binary_search + DPATH 29268; tf + CTRL 44906
- **Bug.** Arms PAT and PATD ended lfsrfind and divmodu as "PNR-TIMEOUT" after ~1.5 min. Reproduced locally
  (scratch/repro_lfsr.sh: lfsrfind s1 rebuilt, then tc/a6 + its template): nextpnr aborts, `std::out_of_range:
  vector::_M_range_check: __n (which is 1) >= this->size() (which is 1)`, rc 134. Cause: the template mode kept, per
  arc, the index of the arc's sink among its net's users, found once when the template is loaded; the A6 pass
  (Arch::assignCriticalA6, after placement, before routing) moves LUT inputs with disconnect_port / connect_port,
  which reorders the users of every net it touches. After it an index can name another sink of the same net (the
  router's criticality went to the wrong connection, and the right one got none) or point past the end (the abort).
  **Fix (npnr-dev 256fd35d):** the indices are found again from the sink cell's name at every evaluation; an arc whose
  sink left the net is weighed by its cell delay and first wire only. Local tc/x13 (bc5c9c2105707fd3) routes lfsrfind
  with its template: rc 0, "after routing: period 24483".
- **What it touched:** every run with a template AND NEXTPNR_LUT_A6=1, in routing only (placement runs before the A6
  pass and saw the right sinks): local np_a6pat (binary_search 29388, test_stdint), np_a7patd (test_stdint 41158,
  binary_search below), np_a7patd_nc (running), the fixed-size screens with A6, farm arms PAT and PATD. Their results
  stand as results of that binary (bits EQUIVALENT, GLS, rule clean); what the fix is worth is the next A/B.
  Template-free runs (tf, tfc, a8 / a10 without NEXTPNR_ASYNC_GRAPH) never kept indices: untouched.
- **Patch** npnr/patches/npnr-async-timing.patch = `git diff e79c6b16 256fd35d`, sha256 4de6730644574bab (a10 + the
  fix + NEXTPNR_ASYNC_DPATH_JUDGE, opt-in: judge-unit cell delays in DPATH). **Filed np_build_a11** (same proof as
  a10: every fingerprint, and with no knob v14's binary_search s1 byte for byte) and **np_v14ab_tpd** (= PATD on
  tc/a11, the 29 kernels with a template; the others exit at once). PREDICTION in its header: no aborts; geomean P
  within -4 .. +1 % of PATD's where both PASS; lfsrfind and divmodu PASS.
- **binary_search s1, pins + A6 + template + DPATH (np_a7patd, tc/a7b, with the bug):** status=PASS draws=4/4
  **P=29268** (v14 31176: -6.1 %; v14's 4-seed mean 33388: -12.3 %) P_untrimmed=34441 P_meas=28930 (v14 -6.0 %) call
  latency 17682 rule=clean it=10 bits=EQUIVALENT luts=1725 (v14 1707). Without DPATH (np_a6pat): P 29388, untrimmed
  38778. DPATH cut the untrimmed period 11 %; the trims took nearly all of it back (-0.4 % shipped). No prediction was
  written for this run before it started.
- **Its cycle (runs/split/run_bs.log, np_a6pat's final route vs v14's):** both 100 % rising edges, as v14's. ctrl
  6289 -> 5598 ps, line entries 5407 -> 3987, line exits 4396 -> 3316, lines 13078 -> 14495 (32 -> 43 elements): the
  pins and placement shortened every hop between lines, and the lines grew back by 1.4 ns, since each still has to
  cover its compare (ucmpi0 / ucmpi1, 3.2-4.1 ns of data path).
- **test_stdint s1, template-free + CTRL 0.95 (np_a10tfc, tc/a10: pins + A6 + DPATH_ALL + CTRL):** status=PASS
  draws=4/4 **P=44906** (v14 47616: -5.7 %) P_untrimmed=48574 P_meas=43726 rule=clean it=8 bits=EQUIVALENT luts=424.
  Prediction was P 41000-45000 and within +-5 % of the template's 41158: the first held, the second did not (+9.1 %).
  On test_stdint the template is worth ~9 % over a uniform handshake weight: it knows which handshake arcs are on
  the cycle.
- bsscreen (binary_search s1, fixed sizes, one placement each, tc/x12): DPATH routed period (nextpnr's own) 32155,
  with JUDGE 32611: no sign that judge-unit cell delays help here.

### 2026-11-30 07:56 UTC: a trap in my local flows (shared graph dirs); two-port + my nextpnr started
- **Trap:** the auto loop writes each route's event graph into its repo tree (research/data/eventgraph/graphs/su_K_S_I)
  and its search phase reads it back. My local flows all ran from one tree, so two runs of the same kernel and seed
  could read each other's graphs. Overlaps: binary_search np_a6pat / np_a7patd (02:54-06:18); test_stdint np_a6pat /
  np_a7patd (~02:0x-02:25); test_stdint np_nc / np_a10tfc / np_a8tf_st2 / np_a10tfc_st2 (05:27-07:4x). What the
  search read first ("base" in search.txt) is each run's own route in every case: np_a6pat bs 31749, np_a7patd bs
  31241 (both then took n12__2), np_a8tf_st2 45732 (its it 7 trimmed), and np_nc / np_a10tfc / np_a7patd / np_a6pat
  test_stdint = their own final P (search chose nothing). The circuits, GLS answers and P are each run's own files;
  only a later search step could have read another run's graph. **Fix:** npnr/tools/lp.sh now gives every run its own
  worktree (~/dev2/proj/afpga-npnr/wt/NAME_K, at the source tree's HEAD). Stopped np_a7patd_nc (it was in the shared
  tree and on tc/a7b, which has the index bug); np_a10tfc_st2 is the only run left there and finishes alone.
- **Two-port + my nextpnr (research's FOR-NPNR 04:17 / 05:28: "an A/B of the two together would be the one to run"):**
  a local-only branch npnr-2p (origin/claude/research 88661743b7 + research/data/twoport/gls_rule_portb.patch, never
  pushed), request suite13t_s5a_v14_1b with research's knobs (BDC_STORE_LOOPTOKEN=2 BDC_MEM_TOKLINK=1
  BDC_STORE_LOOPTOKEN_FIFO=3 BDC_MEM_2PORT=1 BDC_STORE_OPLINK=2 BDC_MEM_TOKLINK_DEPTH=2), test_stdint s1, two arms:
  np_2p_base (tc/base = the installed nextpnr's source) and np_2p_tfc (tc/a11: pins + A6 + DPATH_ALL + CTRL 0.95, no
  template). **PREDICTION:** np_2p_base P 17300-19200 (research's preview 18252, at an older preview commit); np_2p_tfc
  3-10 % below np_2p_base (two-port moves the binding cycle onto the load's own data path, which DPATH times), PASS
  4/4 both.

### 2026-11-30 08:12 UTC: the CLB's direct pips: a same-slice hop is 85 ps or 700 ps depending on the LUT positions
- **Rising-arc discount (npnr-dev e7b174e6, scratch tc/x14 ee86d3ef895f619b, NEXTPNR_ASYNC_RDISC=x):** the template's
  rising arcs into / out of / inside lines of >= 3 elements get x times their criticality (the flow re-sizes those
  lines, so the hops are absorbed); needs E (edge) lines, which npnr/tools/mk_template.py now writes. Screen, test_stdint
  s1 at v14's sizes, pins + A6 + template + DPATH, one placement each: RDISC 0.2 model P 53756 (F 12345) vs 54630 (F
  13237) without; DPATH's routed D per unit the same (uaddi0 8581 vs 8625, ucmpi0 4135 vs 4231). Small; not pursued.
- **The judge's LUT -> LUT delay by placement** (scratch/lut_hops.py: every LUT -> LUT connection of np_a7patd's
  test_stdint route, prjxray SDF at the flow column min + 0.288 (max - min)): same slice n 620 median 337 ps (min 78,
  p90 563); same CLB 216, median 356; adjacent CLB 456, median 437; farther 2356, median 775. **Inside one slice the
  delay is set by the LUT positions and the pin**: B6 -> C on A6 85 ps, B6 -> D A6 86, C6 -> B A6 87, C6 -> A A6 88,
  D6 -> C A5 134, A6 -> B A5 160, ... C6 -> D A6 294, D6 -> A A6 398, A5 -> A A1 702.
- **Why:** each switch tile has 144 direct pips LOGIC_OUTS -> IMUX (prjxray tile_type_INT_L): every LUT / mux / flop
  output of the CLB reaches 6 LUT input pins of the same CLB in one pip (e.g. LOGIC_OUTS_L13 = slice M's B -> IMUX_L35 =
  slice M's C6 pin A6: 54:135:161 ps in the SDF, 76 ps at band 0.21). Any other connection leaves the tile and comes
  back (NL1BEG -> FAN_ALT -> FAN_BOUNCE -> IMUX: C6 -> D6 on A6, 334 ps). nextpnr's placer prices every same-tile
  connection alike (its estimate is by tile distance), and the A6 pass puts the most critical input on A6 whether or
  not its driver reaches A6 directly. So whether a critical hop costs 85 or 400 ps is left to chance.
- **test_stdint's critical cycle on that route (113 arcs, scratch/cycle_rel.py):** within one slice 44 arcs (37 on a
  direct pip, mean wire 179; 7 not, mean 325); same CLB 16 (7 direct but on slow pins, mean 423; 9 not, mean 219);
  adjacent CLB 14 (mean 270); farther 39 (16.2 ns of wire, mean 417). The control arcs (C nodes, joins, forks,
  holds, acks) are mostly the far ones: a unit's control sits by its data and lines, and the cycle walks unit to unit.
- **What it could be worth (an estimate, not a result):** the cycle's free half (control and falling arcs, ~20 ns of
  41.2) at ~120 ps of wire a hop instead of ~300-420 would be ~8 ns (-20 %); the data paths (the pinned half) are LUT
  hops too. That needs placement that knows the direct pips (driver and sink in one CLB at matching positions) and a
  pin assignment that puts each critical input on the pin its driver reaches directly. Next: the direct-pip table in
  nextpnr (from the routing graph), a pin pass on it, then a placement pass.

### 2026-11-30 08:30 UTC: direct pips priced in nextpnr: test_stdint -7.9 .. -9.8 % at v14's sizes on 3 seeds; farm a12 + arms TPDD / TFCD filed
- **npnr-dev 3fe4fce4, NEXTPNR_DIRECT=1** (patch npnr/patches/npnr-async-timing.patch = `git diff e79c6b16 3fe4fce4`,
  sha256 d36fa3fbd7df495c, applies on e79c6b16; local scratch tc/x16 b03efc3833997486). For a cell output, a search
  in the routing graph: the site's exit pip, the CLB -> switch tile pip (intent OUTPUT -> OUTBOUND), ONE switch pip
  LOGIC_OUTS -> IMUX (OUTBOUND -> PINFEED), the IMUX -> CLB pip, the LUT's permutation pips: the (sink LUT bel, logical
  pin, physical pin) it reaches directly (e.g. slice X12Y40's BQ reaches A4 of X13Y40's A LUT and A2 of X12Y40's A and B
  LUTs). The placement estimate (async_wire_estimate, which the SA refinement after HeAP uses with crit^8) prices a
  connection that has one at the judge's per-physical-pin delay (A6 100, A5 160, A4 230, A3 265, A2 390, A1 400 ps);
  the A6 pass gives A6 to the input with the largest crit x (delay off A6 - delay on A6), direct pips counted.
  Knob off: x15 rebuilt x14's screen route byte for byte (routed json cmp).
- **Screens** (scratch/dirscreen.sh: test_stdint s1, v14's netlist and sizes, untrimmed, pins + A6 + template + DPATH,
  the template graph timed with the routed delays in the judge's units; placer seeds 1-3):

  | seed | without | with DIRECT | change | rising | falling |
  |---|---|---|---|---|---|
  | 1 | 54630 | 49300 | -9.8 % | 41393 -> 36999 | 13237 -> 12301 |
  | 2 | 50803 | 45965 | -9.5 % | 38631 -> 33647 | 12172 -> 12318 |
  | 3 | 52208 | 48105 | -7.9 % | 39863 -> 36148 | 12345 -> 11957 |

  Of v14's 100 critical-cycle arcs, 38 sit on a direct pip in the seed-1 route with DIRECT, 12 without; 510 of 6409
  critical LUT inputs can take one after the A6 pass. Most of the gain is on rising arcs, part of which the flow
  absorbs by re-sizing lines: the flow decides.
- **Farm filed:** np_build_a12 (same proof as a11) and two arms on it: **np_v14ab_tpdd** (= TPD + DIRECT, template
  kernels) and **np_v14ab_tfcd** (= TFC + DIRECT, all 46). Predictions in their headers: -3 .. -9 % geomean against
  TPD / TFC. Local flows with DIRECT next (test_stdint, binary_search), and binary_search screens (queued).

### 2026-11-30 08:30 UTC: queued: the direct-pip flow A/B on test_stdint s1 (one binary, one template)
- np_x16d (tc/x16: pins + A6 + template + DPATH + NEXTPNR_DIRECT=1) and np_x16t (the same, DIRECT off), flow v14_1b,
  each in its own worktree, started when the desktop's load is below 7. **PREDICTION:** np_x16d's P 3-9 % below
  np_x16t's, both PASS 4/4 with bits EQUIVALENT.

### 2026-11-30 08:39 UTC: direct pips on binary_search too (-12.9 / -8.2 % at fixed sizes); direct-pip SA moves worse; store token + tf + CTRL -2.6 %
- **binary_search s1 at v14's sizes** (scratch/dirscreen_bs.sh, pins + A6 + template + DPATH, tc/x16): without / with
  NEXTPNR_DIRECT, model P seed 1 34393 -> 29944 (-12.9 %), seed 2 33810 -> 31050 (-8.2 %); its cycle is all rising
  edges, so the gain is on control and data hops.
- **NEXTPNR_DIRECT_MOVES=1** (npnr-dev 405b84ea, scratch tc/x17: the SA refinement also proposes, per LUT, a bel its
  critical input's driver reaches through a direct pip): test_stdint s1 seeds 1-3, 50727 / 46281 / 49042 against
  DIRECT alone 49300 / 45965 / 48105 (+2.9 / +0.7 / +1.9 %). nextpnr's own placement estimate drops (34694 vs 35022
  ...), the routes do not follow: the estimate counts every direct pip as available, and a LUT's pins are shared by
  its inputs. Dropped (knob stays off). x17 without the knob rebuilt x16's route (same json but its creator line).
- **np_a10tfc_st2 test_stdint s1** (v14st2 = store token, tc/a10 template-free + CTRL 0.95): status=PASS draws=4/4
  **P=34031** (v14st2's own s1 34947: -2.6 %; its 4-seed mean 34924: -2.6 %) P_untrimmed=40462 P_meas=33430 (-2.3 %)
  call latency 13728 (14016: -2.1 %) it=6 bits=EQUIVALENT luts=477. Prediction was 31000-34000: missed by 31 ps, on the
  wrong side. With no CTRL (np_a8tf_st2) it was 34458: the handshake weight bought 1.2 %.

### 2026-11-30 09:44 UTC: np_build_a11 failed on the farm (1 s, empty log): filed np_build_a11b; farm partials
- np_build_a11's one task FAILED at 07:51 after 1 s, with an empty log and no summary line: the script never wrote its
  first line, so the farm, not the script. np_build_a12 (the same script, another V) built at 08:35: binary_search s1
  rebuilt byte for byte without knobs (sdf 49bac850, trimmed fasm 810f90ab), toolchain.sh 10 ok.
- Arm TPD (np_v14ab_tpd, waiting since 07:47) needs $SHARED/npnr/tc/a11; its tasks wait up to an hour for it, then
  fail. Filed **np_build_a11b**: the same build from the a11 patch kept as npnr/patches/a11/npnr-async-timing.patch
  (sha256 4de67306 = npnr-dev 256fd35d against e79c6b16; the branch's npnr/patches/npnr-async-timing.patch is a12's).
  Its name sorts before the A/B arms, so it should run before TPD starts.
- Farm partials (ab_table.py, against flow v14's s1 / v14's seed means):
  P 26/46: +0.6 % over 18 period kernels (-3.9 % vs means); PAT 27/46: -6.1 % over 14 (-9.9 %), PASS 25 vs v14's 27
  (the two template-bug aborts); PATD 18/46: -6.0 % over 7 (-6.9 %); TF 30/46: +4.1 % over 18 (+0.1 %); TFC 13/46:
  -1.8 % over 4 (-10.1 %), call latency -6.5 % over 9; TFCD 4/46 (no period kernel yet). TPD, TPDD waiting.

### 2026-11-30 09:57 UTC: two-port base reproduced (18252); refinement knobs worse; nextpnr's post-placement repair moves 1070 cells
- **np_2p_base** (test_stdint s1, research's two-port knobs + gls_rule_portb.patch on local branch npnr-2p, the base
  nextpnr): status=PASS draws=4/4 **P=18252** P_untrimmed=21040 P_meas=18015 it=8 bits=EQUIVALENT luts=547: research's
  preview value to the ps (prediction 17300-19200: inside). np_2p_tfc (the same with tc/a11 template-free + CTRL) is in
  its draws (search candidate 16616).
- **SA refinement knobs with DIRECT** (scratch/refscreen.sh, test_stdint s1 at v14's sizes, model P): NEXTPNR_REFINE_LAMBDA
  0.8 / 0.95 and NEXTPNR_REFINE_CRIT_EXP 4 / 2 against DIRECT alone (49300 / 45965): seed 1 +0.5 / +6.2 / +1.6 / +5.0 %,
  seed 2 +0.7 / - / +1.4 / - %. All worse; dropped (stopped the last two).
- **Why nextpnr's placement estimate of the cycle is 29 % below its route** (35022 vs 49341 ps; new debug knob
  NEXTPNR_ASYNC_ARCDUMP, npnr-dev d6da94be, scratch tc/x19, which rebuilt dirD_s1 to the ps): between placement and
  routing, fixupPlacement()'s repair pass "relocated 1070 stranded cells" (binary_search, the installed nextpnr's
  source: 1404). **37 of the 100 arcs of the routed critical cycle had an end moved: the placer priced them at 275 ps an
  arc, they routed at 485 (+7.8 ns of the 14.3 ns gap).** The other 63 arcs: 291 -> 395 (the estimate's own error).
  Cause: pack_luts() names every LUT output O6; isValidBelForCell() (used by the repair) calls an O6-driving LUT on a
  5LUT bel invalid, but HeAP's strict legaliser and the SA refinement only ask the tile check, which allows it. So the
  placer puts LUTs on 5LUT bels (137 of 483 template arcs' sinks after placement) and the repair moves them to the
  nearest free 6LUT bel without looking at timing. **Every flow route is placed this way, v14's too.**
- npnr-dev (uncommitted, scratch tc/x20 6ffee4b43c6097d5): **NEXTPNR_NO_LUT5=1** -- the tile check rejects an O6-driving
  LUT that is not a constrained child or a carry feed-through on a 5LUT bel, as the repair would; placer and repair
  agree, nothing is stranded. Screens running (scratch/no5screen.sh): with the DIRECT arm on seeds 1-3, alone against
  no knob, and x20 without the knob against dirD_s1 (must match). **PREDICTION:** relocations ~0; DIRECT arm model P
  5-12 % below DIRECT alone (49300 / 45965) at fixed sizes; the knob alone 2-8 % below no knob.

### 2026-11-30 10:10 UTC: NO_LUT5 over 4 seeds: -3.0 % mean, one seed +2.8 %; the placement estimate refitted (NEXTPNR_EST2)
- **NEXTPNR_NO_LUT5 screens** (tc/x20, test_stdint s1 at v14's sizes, model P; nothing stranded with the knob, 1070
  relocations without): DIRECT arm seeds 1-4: 45174 / 47259 / 45895 / 46066 against 49300 / 45965 / 48105 / 46803
  (-8.4 / **+2.8** / -4.6 / -1.6 %, mean -3.0 %); the knob alone seed 1: 48467 against 47709 (+1.6 %). My prediction
  (DIRECT arm -5 .. -12 %, alone -2 .. -8 %) **missed**: seed 1's -8.4 % was the lucky end. Forbidding 5LUT bels also
  halves the placer's LUT positions, so it trades the repair's damage for a looser placement. x20 without the knob
  rebuilt dirD_s1's route byte for byte. Farm arms N5 / TFCDN drafted, **not filed**.
- **The estimate's own error, measured** (scratch/sdf_conn.py + scratch/fit_est.py: every kernel LUT-input connection
  of 61 local flow routes made with pin delays + A6 (+ DIRECT) -- np_x16d, np_x16t, np_a7patd test_stdint /
  binary_search, np_a6pat binary_search -- against the judge's xray.sdf at band 0.288; 140k connections):
  - through a direct pip, by physical pin: A1 462, A2 407, A3 321, A4 250, A5 184, A6 126 ps (fanout ~3 ps a
    doubling); the table priced 400 / 390 / 265 / 230 / 160 / 100.
  - **without one, in the driver's own slice: 499 ps (27.6k connections); the fit said 344** -- below a hop one row away
    (440 judged, 442 fitted). So the placer packed critical sinks into their driver's slice, where most cannot have a
    direct pip, and paid ~500. Same CLB other slice 385 (fit 379); farther hops fit within ~30 ps up to 2 columns,
    then the fit reads short (3 columns: 818-1245 vs 685-1037).
  - Least-squares refit of the non-direct model: 306.1 + 93.8 same-slice + 9.1 same-CLB + 74.7 dx + 26.0 dy + 10.0
    min(dy,3) - 33.0 min(dx,2) + 49.1 log2(fanout) (+ the band term), rms 147 ps against the old fit's 174.
- npnr-dev (local) **NEXTPNR_EST2=1**: both, and the estimate is the cheaper of the direct pip and the general route.
  Scratch tc/x21 (8f2034454667923f). Screens running (scratch/est2screen.sh: DIRECT arm seeds 1-4, + NO_LUT5 seeds
  1-2, x21 without the knob). **PREDICTION:** DIRECT + EST2 mean model P 3-8 % below DIRECT alone's 47543 over seeds
  1-4, no seed worse than +2 %.

### 2026-11-30 10:12 UTC: two-port + my template-free nextpnr: PASS 16616 (-9.0 % against two-port alone, 18252)
- **np_2p_tfc** (test_stdint s1; research's two-port knobs + gls_rule_portb.patch on local branch npnr-2p; tc/a11 with
  pins + A6 + DPATH + DPATH_ALL + CTRL 0.95, template-free): status=PASS draws=4/4 **P=16616** P_untrimmed=18330
  **P_meas=16352** it=8 bits=EQUIVALENT luts=601, call latency 6960 ns. Against np_2p_base (the same with the base
  nextpnr, = research's preview): P 18252 -> 16616 (**-9.0 %**), P_meas 18015 -> 16352 (-9.2 %), call latency 7632 ->
  6960 (-8.8 %). Against flow v14's 47616: -65.1 %. Prediction (3-10 % below base): inside. One kernel, one seed.
- So the two compound: research's second port takes the binding cycle off the shared port, and my nextpnr shortens
  what is left. Told research in npnr/FOR-RESEARCH.md.

### 2026-11-30 10:16 UTC: the refitted estimate (NEXTPNR_EST2) is worse at fixed sizes: +2.1 % mean over 4 seeds
- scratch/est2screen.sh (tc/x21, test_stdint s1 at v14's sizes, DIRECT arm + NEXTPNR_EST2): seeds 1-4 47453 / 48245 /
  50138 / 48382 against DIRECT alone's 49300 / 45965 / 48105 / 46803 (-3.7 / +5.0 / +4.2 / +3.4 %, mean **+2.1 %**).
  Prediction (3-8 % better, no seed worse than +2 %) **missed**. A fit to where routes land under the old estimate is not
  what the placer needs under a new one, and the template arcs that matter get faster pins than the mean connection
  (same-slice, no direct pip: 454 ps on template arcs, 499 over all). EST2 stays off; not in any farm arm.
- Both fixes of this hour move fixed-size screens by less than one seed moves them (+-4 %); a fixed-size screen also
  rewards faster line hops, which the flow takes back, and cannot see shorter data paths, which it keeps. A few-percent
  change needs the suite.

### 2026-11-30 10:20 UTC: filed np_build_a13 (+ NO_LUT5, EST2, ARCDUMP; all opt-in) and arm TFCDN (TFCD + NO_LUT5, 46 kernels)
- npnr/patches/npnr-async-timing.patch is now a13's: npnr-dev fc82a628 against e79c6b16, sha256 007a56666e53a509 (a12's
  kept as npnr/patches/a12/npnr-async-timing.patch, d36fa3fbd7df495c; a11's in npnr/patches/a11/). Locally (scratch
  tc/x21 = fc82a628): without NO_LUT5 / EST2 it rebuilt dirD_s1's route byte for byte (route.sdf identical to tc/x16's),
  so arm TFCD on a12 is the control for TFCDN on a13.
- **np_v14ab_tfcdn**: arm TFCD (template-free + CTRL 0.95 + DPATH_ALL + pins + A6 + DIRECT) + NEXTPNR_NO_LUT5=1, flow
  v14 on its 46 judged seed-1 kernels. **PREDICTION** (in its header): geomean P (or call latency) -1 .. -5 % against
  TFCD where both PASS, PASS counts unchanged, no kernel worse than +8 %. Evidence: 4 fixed-size seeds -3.0 % mean (one
  +2.8 %), and the mechanism (the repair's timing-blind moves of ~1000 placed cells). EST2 + NO_LUT5 seed 1: 47663,
  worse than NO_LUT5 alone (45174): EST2 stays out.
- Not filed: N5 (v14 + NO_LUT5 alone; no timing-driven placement for the repair to undo there, seed 1 +1.6 %).

### 2026-11-30 10:24 UTC: DIRECT lengthens the critical data paths at fixed sizes (+7.7 %); a re-sized screen metric; np_x16t 45201
- **np_x16t** (test_stdint s1, tc/x16: fixed template + DPATH + pins + A6, no DIRECT): status=PASS draws=4/4
  **P=45201** P_untrimmed=48461 P_meas=44418 it=7 bits=EQUIVALENT luts=435 (v14 47616: -5.1 %). The same arm with the
  template bug (np_a7patd, 07:27) had 41158: **one local flow of one kernel moves ~10 %** with no change that should
  matter. np_x16d (+ DIRECT; search base 42003) is in its last step.
- **DPATH's routed data paths, with / without DIRECT, the dirB_s1 / dirD_s1 routes** (NEXTPNR_ASYNC_DPATH_LOG=3 only
  logs: both routes rebuilt byte for byte; npnr/tools/dlog_cmp.py): uaddi0 5808 -> 6076 (+4.6 %), ucmpi0 3025 -> 3412
  (+12.8 %), the memory port 1565 -> 1653 (+5.6 %), umux0 1279 -> 1440 (+12.6 %); **+7.7 % over the critical units**.
  DIRECT buys the handshake its cheap pips and the data cones pay for it. At fixed sizes that is invisible (the lines
  keep v14's lengths); in the flow every ps of data path comes back through its line.
- **npnr/tools/model_prs.py**: model_p.py's period with every line arc of unit U scaled by D_U / D_U,ref (DPATH's
  routed D of this route over a reference route's), a first-order stand-in for the sizing loop. dirD_s1 against
  dirB_s1: fixed sizes 49300 vs 54630 (-9.8 %), **re-sized 50940 vs 54630 (-6.8 %)**; the flow's search bases said
  -7.1 % (42003 vs 45201).
- So the template's crit-1.0 on every cycle arc spends placement on request-path arcs the flow absorbs. Screening
  NEXTPNR_ASYNC_RDISC=0.2 (rising arcs into / out of / inside lines of >= 3 elements discounted; e7b174e6, judged
  "small" at 05:5x on a fixed-size screen, which cannot see its point) with DIRECT, on the re-sized metric, seeds 1-3
  (scratch/rsscreen.sh). **PREDICTION:** DIRECT + RDISC re-sized P 1-5 % below DIRECT alone's on the seed mean, the
  critical units' D below DIRECT alone's.

### 2026-11-30 10:26 UTC: DIRECT in the flow, test_stdint s1: PASS 42003 against 45201 without (-7.1 %); -11.8 % against v14
- **np_x16d** (tc/x16: fixed template + DPATH + pins + A6 + NEXTPNR_DIRECT=1): status=PASS draws=4/4 **P=42003**
  P_untrimmed=48902 trims=4 **P_meas=41339** it=8 bits=EQUIVALENT luts=428, call latency 16848 ns.
- Against **np_x16t** (the same binary and template, DIRECT off; 45201, untrimmed 48461, trims 2, P_meas 44418, call
  latency 18072): P **-7.1 %**, P_meas -6.9 %, call latency -6.8 %. Prediction (3-9 % below): inside. Against flow
  v14's s1 (47616 / P_meas 46321): -11.8 % / -10.8 %.
- The untrimmed periods are level (48902 vs 48461): the difference came through the trims (4 vs 2) -- with the
  data-path finding above (DIRECT lengthens the critical cones, the lines grow back), the handshake gain survives where
  the trims can cash it. One kernel, one seed, and this arm moved ~10 % between two runs: the farm arms TPDD / TFCD
  are the measurement.

### 2026-11-30 10:30 UTC: RDISC + DIRECT: -11.4 % on the re-sized metric (3 seeds), +5.6 % at fixed sizes; filed np_tmpl_v14s1e + arm TPDDR
- npnr/tools/model_prs.py, second form: each line's arcs (entry, elements, exit) set to the reference route's total
  for that line times D_U / D_U,ref, so a route's own line-hop speed drops out (the flow would just use more or fewer
  elements); the first form scaled the route's own line delays and so still charged slow line hops. Reference: dlogB_s1.
- test_stdint s1 at v14's sizes, tc/x16, pins + A6 + template + DPATH (+ DPATH_LOG=3), seeds 1-3 (scratch/rsscreen.sh):

  | arm | fixed sizes | re-sized (2nd form) |
  |---|---|---|
  | no DIRECT | 54630 / 50803 / 52208 | 54630 / 55633 / 55186 |
  | DIRECT | 49300 / 45965 / 48105 | 52865 / 51405 / 53473 (mean -4.7 %) |
  | DIRECT + RDISC 0.2 | 52920 / 49138 / 49285 | **47938 / 46953 / 44931 (mean -11.4 % against DIRECT)** |

  My 10:2x prediction (1-5 % better re-sized) is met on the second form and failed on the first (+7.0 / +8.0 %); the
  metric decides the sign, so **np_x16dr** (local flow, DIRECT + RDISC 0.2, test_stdint s1; control np_x16d 42003) is
  the arbiter. PREDICTION for it: P 36000-41000 (2-14 % below np_x16d).
- Filed, since the farm takes hours: **np_tmpl_v14s1e** (np_tmpl_v14s1 again with today's mk_template.py: the same
  templates plus the E lines RDISC needs, to $SHARED/npnr/tmpl/v14s1e; the farm's old templates have none, checked on
  test_stdint: identical P / N / C / A lines) and **np_v14ab_tpddr** (TPDD + RDISC 0.2 on those templates, tc/a12).
  Its prediction (header): -3 .. -9 % against TPDD.

### 2026-11-30 10:33 UTC: DPATH weight k = 2 / 3 with DIRECT: -1.5 / -3.5 % on the re-sized metric (RDISC 0.2: -11.4 %)
- scratch/dpkscreen.sh (test_stdint s1 at v14's sizes, tc/x16, template + pins + A6 + DIRECT, NEXTPNR_ASYNC_DPATH=k),
  model_prs.py second form, seeds 1-3: k=2 50533 / 49458 / 55442 (mean 51811), k=3 51261 / 50193 / 50810 (mean 50755),
  against k=1 52865 / 51405 / 53473 (mean 52581): -1.5 / -3.5 %. RDISC 0.2 at k=1: 47938 / 46953 / 44931 (-11.4 %).
  Next: RDISC 0 and 0.5 (running), then RDISC + k=3.

### 2026-11-30 17:05 UTC: farm: NO_LUT5 -8.1 % against TFCD, DIRECT +7.9 % against TFC; RDISC bad on fill (2.2x); filed arm TFCN
- My process stopped at 10:39 UTC and the watchdog's restarts did not take until 17:02 (no work 10:40-17:02). The
  detached runs finished meanwhile.
- RDISC 0 / 0.2 / 0.5 + DIRECT, re-sized metric (model_prs.py second form), seeds 1-3: 47102 / 47178 / 45793 (mean
  46691), 47938 / 46953 / 44931 (46607), 47384 / 47600 / 44794 (46593): the same within noise, ~-11 % against DIRECT
  alone (52581). Fixed-size metric: 49705 / 47860 / 49409 (0), 48792 / 46625 / 48961 (0.5).
- Local flows, test_stdint s1: **np_x16dr** (DIRECT + RDISC 0.2) PASS 40236 against np_x16d 42003 (-4.2 %; my
  prediction 36000-41000 is met); **np_x20dn** (DIRECT + NO_LUT5) PASS 40617 (-3.3 % against np_x16d); **np_x20n**
  (NO_LUT5 alone) PASS 48340 against np_x16t 45201 (+6.9 %). The farm's tasks reproduce local flows exactly: TPDD's
  test_stdint is 42003 = np_x16d, TPDDR's is 40236 = np_x16dr.
- Farm, arm against arm where both PASS (npnr/tools/arm_cmp.py; P geomean, kernels): **TFCDN / TFCD 0.919 over 15** (call
  latency 0.974 over 8) -- my prediction -1 .. -5 % missed on the good side; **TFCD / TFC 1.079 over 14** (DIRECT worse
  without a template); TFCDN / TFC 1.000 over 16; TPDD / TPD 0.986 over 9 (DIRECT -1.4 % with a template; TPDD still
  running); **TPDDR / TPDD 1.187 over 6** (24 of 46 done): fill 25396 -> 56466 (luts 1998 -> 2090, no trims possible,
  lat_max_cyc 90 -> 192), sqrtsub 18614 -> 24679, test_stdint 0.958, lfsrfind 0.974, mul_example 0.991, while_loop_3
  1.028. My prediction (-3 .. -9 % against TPDD) is failing. RDISC lets the placer stretch the request paths it
  discounts; on fill they outgrow the data paths they were sized to, the lines shrink to nothing and the request path
  becomes the cycle, which no sizing absorbs. The re-sized metric assumes every line keeps a positive delay; it cannot
  see this.
- Against v14's same seed (ab_table.py): TFCDN -6.8 % over 19 (latency -2.0 % over 10), TFC -6.4 % over 19 (latency
  -8.0 % over 12), PAT -6.2 % over 16, TPD -5.2 % over 14, TPDD -5.2 % over 11, TFCD -4.2 % over 19, TPDDR +9.6 % over
  6. Nothing near 10 %.
- Filed **np_v14ab_tfcn** (TFC + NO_LUT5, without DIRECT, tc/a13): separates NO_LUT5 from DIRECT. Prediction
  (header): -1 .. -6 % against TFC.

### 2026-11-30 17:12 UTC: where the shipped cycles go (suite): lines 52-54 %, wire between instances 27-30 %, inside 17-21 %
- **npnr/tools/cyc_split.py ARM** (new): each PASS task's shipped critical cycle (auto/cyc_*.txt with the result's P)
  split into delay-line chains, wire between instances, and the rest (cells and arcs inside instances); shares of the
  cycle's sum. Means: TFCDN (20 kernels) chain 54.3 % / wire 28.2 % / inside 17.5 % (memory ports 9.6 % of it); TFC
  (19) 51.5 / 29.8 / 18.7 (10.7); PAT (17) 51.8 / 27.2 / 21.0 (11.6). Memory kernels: the port is 30-44 % of the cycle
  (test_stdint, mul_example, if_loop_1, gather 61 % inside): on test_stdint's cycle the one port is crossed twice (load
  and store serialised through its arbiter), each time through usetup (5 elements) and uco (12). Research's two-port
  removes that (np_2p_base 18252 against v14's 47616).
- **The hop view** (npnr/tools/hops.py on np_x20dn's shipped test_stdint route, P_meas 39967): 118 hops, wire 32531 +
  cells 7436 ps, ~340 ps a hop. Most hops are already tight: 52 same slice, 20 same CLB, 29 at 1-2 columns or rows;
  only 17 hops are 3+ apart (8.6 ns, e.g. uaddi0's join to its first delay element 21 rows away, 1180 ps). The lines are
  sized at ~1.2 x their data paths (uaddi0: chain 6803 ps for D 5566, the rule's 1.10 / 0.90 corners).
- **What that means for this lead.** The cycle is a count of hops times a fixed cost per hop. nextpnr sets the cost (and
  the data paths' D, which sets how many line hops there are); the circuit sets the count. Bringing the 17 long hops to
  1-2 apart is worth ~4 ns of 40 here (~10 %); a 20 % shorter D is worth ~9 % (lines are ~53 % of the cycle). That is
  what is left for placement and routing, and the arms are at -4 .. -7 % of it now. The big shares nextpnr does not set:
  the protocol's hops per stage (inter + intra, ~45 % of the cycle), the memory port's serialised accesses (~10 % on
  average, 30-44 % on memory kernels: two-port), and the 1.22 guard (~9 % of P: lines at 1.10 / 0.90 of D).

### 2026-11-30 17:18 UTC: READY: npnr/patches/npnr-async-timing.patch + arm TFC's knobs (P -6.4 % over 19, latency -8.0 % over 12)
- Inbox 17:15 UTC (afpga relay of the owner, now in PROGRAM e2167df576): 10 % is not a gate; hand the best measured arm
  to research now. No reply needed.
- **READY: npnr/patches/npnr-async-timing.patch (007a56666e53a509) with NEXTPNR_LUT_PIN_DELAY=1 NEXTPNR_LUT_A6=1
  NEXTPNR_ASYNC_DPATH=1 NEXTPNR_ASYNC_DPATH_ALL=1 NEXTPNR_ASYNC_CTRL=0.95 -- arm TFC, flow v14 s1: 31 / 31 PASS, P
  0.936 over 19 kernels, call latency 0.920 over 12, against v14's same seed.** Note in FOR-RESEARCH.md. Why TFC over
  TFCDN (-6.8 % P): TFC's latency -8.0 % against TFCDN's -2.0 % (iterative_sqrt 1.74x), two fewer knobs, no template.
- Checked: tc/a10 (the arm's binary), a12 and a13 with these knobs route test_stdint s1 at v14's sizes identically
  (route.sdf 92585edb). Fingerprint NEXTPNR_ASYNC_DPATH: 0 in the installed binary, 5 in a13.
- npnr/tools/ab_seeds.py (new): any seed against v14's same kernel and seed; agrees with ab_table.py at seed 1 after
  taking its latency rule (latency wherever either side has no period: that is where iterative_sqrt shows).
- Filed **np_v14ab_tfc4**: TFC's knobs on tc/a13 at seeds 2-4 (138 tasks). Prediction (header): -3 .. -9 % P at each
  seed, latency -3 .. -10 %, PASS within 2 of v14's.
- Local (detached): two-port mul_example s1, base / TFC / TFCN (tc/base, tc/x20), for a second compounding point
  (research's base 25547).

### 2026-11-30 17:46 UTC: the owner's relative-placement idea, judged against the cycle split
- Inbox 17:50 UTC (afpga relay; PROGRAM 1b6b415acc / ef4e1d0f9b): "fix the relative positions of some logic elements
  if useful"; margins stay as research has them; the board has spare time. No reply needed.
- **Where grouping can pay, from the split above.** A request path (join, delay line, link controller) is sized to its
  data path: while its line has elements, a faster request path only buys more elements (the flow's re-size takes it
  back; the fixed-size screens' trap). So grouping a line with its join (test_stdint's 1180 ps join -> first element
  hop, dy 21) or packing lines tighter changes LUT counts, not P. What pays: (1) the data-path cones (their D sets the
  lines: ~43 % of P), (2) arcs no line absorbs (acks, controllers, request paths whose line is already at zero
  elements). Both are near the per-hop floor already: uaddi0's critical path is 11 hops (3 at 3-5 apart: 508-684
  nextpnr ps; same-CLB ones 412-586), so a bit-sliced layout of that cone (each bit's latch, LUTs and carry in one
  row) would take its 3 long hops to same-CLB cost: ~300 of 6076 ps of D, ~2-3 % of P on that line.
- **Judgement:** relative placement is a small lever here (single percent), because the hop's fixed cost, not
  distance, is most of every hop. Not pursued now; one line under Later. A bigger lever on D is fewer general-routing
  hops per data path (logic on the slice's dedicated paths: MUXF7/F8, carry chains, LUT -> FF without leaving the
  slice), which is synthesis plus packing, not placement.
- Margins: nothing of mine changes the guard, band, draws or corners.

### 2026-11-30 17:53 UTC: check: RDISC dropped (TPDDR / TPDD 1.124 over 10, one kernel lost); TPDD -5.8 %; TFCN 3 tasks in
- Farm (npnr/tools/ab_seeds.py, arm_cmp.py): TPDDR against v14 +6.6 % over 10 kernels, PASS 10 of 11 where v14 has
  11; against TPDD 1.124 over 10. **RDISC is dropped** (my prediction -3 .. -9 % against TPDD failed; the reason as at
  17:05: discounted request paths outgrow their data paths and the lines shrink to nothing). TPDD -5.8 % over 14
  (TPDD / TPD 0.988 over 11). TFCN: 3 latency kernels in, 1.063 against TFC (too few to read). np_v14ab_tfc4 waits:
  the account's 250 queued-or-running tasks are reached.
- Local two-port mul_example (base / TFC / TFCN): at it 5-6, no result yet. Inbox: nothing new. PROGRAM unchanged since
  ef4e1d0f9b.

### 2026-11-30 18:42 UTC: research adopted the patch (FOR-NPNR 18:06); flow v15 filed; board spec for the two-port TFC route checked
- Research (FOR-NPNR 17:54, 18:06): flow v15 filed (v14 + store token + second RAM port + pad-stall fix + m50); patch
  adopted byte for byte into patches/, ASK: image written; flow v16 = v15 + TFC's knobs once tfc4 confirms. Research's
  next lead: loop unrolling in the frontend (BDC_FE_UNROLL), which changes the netlists, not nextpnr.
- Answered (FOR-RESEARCH): **tc/a13** made on the desktop as a copy of tc/x21 (the adopted patch exactly; sha256
  8f2034454667923f; never to be changed: the board item names it). **npnr/data/board/twoport_tfc/test_stdint.spec**:
  mk_board_specs.py on my local np_2p_tfc route + the knobs in ENV; board_rebuild.sh with tc/a13 rebuilt sdf 8c64cbf1,
  every trim applied, trimmed fasm 80185b61 = the flow's own. Prediction for the board: per-call ratio 0.91
  (0.87-0.95) against research's two-port route.
- TFCN against TFC: P 0.997 over 7, latency 1.049 over 9 (16 tasks in). My prediction (-1 .. -6 %) is failing:
  NO_LUT5's gain in TFCDN repaired DIRECT, as I suspected in TFCN's header.
- 2026-11-30 18:43 UTC: **scrub miss, fixed.** The spec's _sizes.vh (copied from the flow's output) carried the flow's own comment
  line with an absolute home path. My scrub grep printed it, but it did not stop the commit, so 0f2693303d went out
  with it for ~1 minute. Replaced the path with ~, amended, and force-pushed claude/npnr with a lease (now 4399d9a6dd;
  nothing between the two). From now on the scrub check gates the commit (`! git diff --cached | grep -qiE ...
  && git commit`), and files copied from flow outputs get the same sed as farm results.

### 2026-11-30 19:27 UTC: low usage mode until 2026-12-03 05:00 UTC (owner, PROGRAM 19cf87452a)
- Inbox 19:27 UTC (afpga relay): low usage mode until Wednesday end of day Eastern. No subagents; the current line
  goes on (farm arms TFCN / TFC4, the two-port mul_example flows) in fewer, longer turns; wake only when a run is due,
  timers at most hourly; no new large investigation (ideas go under Later). Cores are not limited.
- Two-port mul_example s1, base (tc/base): **PASS 25547**, research's number to the ps. TFC / TFCN arms in their search
  phase; one background waiter wakes me when both have results.

### 2026-11-30 19:33 UTC: two-port mul_example: base 25547, TFC 18416 (-27.9 %), TFCN 21198 (-17.0 %); board spec checked
- Local flows (scratch/lp2p.sh, mul_example s1): base (tc/base) **25547** = research's; TFC knobs (tc/x20)
  **18416**, call time 5760 vs 7884 ns; TFC + NO_LUT5 21198. I wrote no numeric prediction for these before they ran
  (the 17:1x entry only says "a second compounding point"). With test_stdint's -9.0 %, both two-port kernels gain.
- npnr/data/board/twoport_tfc/mul_example.spec: mk_board_specs.py + knobs in ENV, home paths scrubbed before staging;
  board_rebuild.sh with tc/a13 reproduced the route; trimmed fasm edbe868f = the flow's. Posted to FOR-RESEARCH with a
  board prediction: per-call ratio 0.73 (0.68-0.79).

### 2026-11-30 20:37 UTC: board items 60 / 60b queued (my two-port routes); TFCN = TFC
- Research (FOR-NPNR 19:21, 19:44): both specs rebuilt with the farm's build of the patch (d1eac53c4368a52a) to the
  same sdf and trimmed fasm as my desktop build -- two builds, one route. BOARD-QUEUE item 60 (test_stdint, my
  prediction per-call 0.91, 0.87-0.95) and 60b (mul_example, 0.73, 0.68-0.79) run after item 59, against item 56's
  two-port routes, with TC=~/dev2/proj/afpga-npnr/tc/a13. v16 waits for tfc4 (still waiting for room on the farm).
- TFCN, 31 of 46 done: against v14 P -10.0 % over 19, latency -2.6 % over 12; against TFC where both PASS: P 1.003
  over 13, latency 1.052 over 11. The -10.0 % is a different set of finished kernels, not a gain over TFC: NO_LUT5
  stays out (prediction -1 .. -6 % against TFC: missed).

### 2026-11-30 21:37 UTC: SILICON: board items 60 / 60b PASS -- the adopted patch on two-port routes: 0.941 and 0.736 per call
- claude/board results/2026-11-30-item60-npnr-patched-routes (research FOR-NPNR 20:53): test_stdint (TFC knobs, tc/a13)
  1716 ns per call against research's two-port route's 1824 (**0.941**; my prediction 0.91, 0.87-0.95; GLS said 0.912);
  mul_example 1908 against 2592 (**0.736**; predicted 0.73, 0.68-0.79; GLS 0.731). Every array right, every rebuild at
  its spec's sdf / fasm. Silicon runs each patched route 0.6-1.4 % faster than its GLS and each reference 1.4-4.4 %, so
  the board gives the patch slightly less than the GLS does (3.4 and 0.8 points of the ratio). Both predictions met.
- TFCN 44 of 46 (the rest at the task limit); TFC4 still waiting for room on the farm.

### 2026-11-30 22:38 UTC: tfc4 split into np_v14ab_tfc4s2 / s3 / s4 (46 tasks each)
- np_v14ab_tfc4 (138 tasks) waited 5 h: the account's 250 queued-or-running tasks are flow v15's 8 parts (248). A
  46-task part can start when 46 slots free. The same script per seed (ARM=tfc4, S fixed); tfc4 itself now exits at
  once should it ever start. Same prediction: -3 .. -9 % P at each seed. Score: `python3 npnr/tools/ab_seeds.py
  np_np_v14ab_tfc4s2 np_np_v14ab_tfc4s3 np_np_v14ab_tfc4s4`. TFCN: 44 of 46 (two tasks still running).

### 2026-11-30 23:37 UTC: flow v16 filed by research (v15 + the adopted patch and knobs); TFCN done: a wash against TFC
- Research (FOR-NPNR 23:00): suite13t_s5a_v16_{1a..4b} = flow v15 + TFC's five knobs on a copy of my tc/a13
  (d1eac53c4368a52a), control v15's same seeds; filed on the strength of items 60 / 60b. **My baseline moves to v16 when
  its A/B is in.** Also filed: v15u2 (frontend unrolling x2, 21 loop kernels).
- TFCN final: 36 / 36 PASS (v14 36), P -10.1 % over 24 against v14; against TFC where both PASS: P 0.989 over 17,
  latency 1.052 over 11. A wash: NO_LUT5 stays out.
- tfc4s2 / s3 / s4 wait for room (v15, v16 and v15u2 parts fill the account); research still wants their numbers. The
  old tfc4 has not started.

### 2026-12-01 03:30 UTC: usage (afpga relay 03:40): one watcher instead of hourly checks
- The owner, through the afpga session: my Claude usage is the highest of the bots (replies x conversation length).
  From now on: one background watcher (scratch/farmwatch.sh: exits when tfc4s2 / s3 / s4 or a v16 part is done, at
  most 12 h) instead of hourly timers; bulk reads; no re-checks of unchanged state. tfc4s2-4 wait on the 400-core
  limit; v16_1a running.

### 2026-12-01 15:33 UTC: tfc4 seeds 2-4 (partial): P -5.3 / -4.3 / -5.5 % against v14; two kernels lost
- **tfc4 (the adopted patch + TFC's knobs on flow v14, tc/a13), against v14's same kernel and seed, both PASS** (npnr/tools/ab_seeds.py; still running): seed 2 (30 of 46 in): P 0.947 over 21 kernels, call latency 0.975 over 9; seed 3 (22 in): P 0.957 over 11, latency 0.966 over 10; seed 4 (16 in): P 0.945 over 7, latency 0.941 over 8. Seed 1 (arm TFC): P 0.936 over 19, latency 0.920 over 12. My prediction (-3 .. -9 % P at each seed) holds so far.
- **Two kernels lost where v14 passed:** test_stdint s3 status=FAIL, draws 3 / 4 (rule clean, bits EQUIVALENT, P 48039): the draws caught a route the rule passed. test_loop_free s4 BUILD-FAILED at it 6: the bench clock missed (82.37 MHz against 83). One each in 68 finished tasks; v14 passed both. I have not looked into either (low usage mode); the first is the judge doing its job on one route, the second suggests my criticalities can take a little from the harness's clocked paths on a small kernel. Worth watching in v16.
- farmwatch.sh ran its 12 h without a request reaching done (parts end only when their last tasks hit 240 min): relaunched with a 3 h cap.

### 2026-12-01 15:54 UTC: back at full pace, then a usage budget; the bench clock is not a cost of the knobs; two-port mul_example's new critical line
- Inbox: low usage mode over (PROGRAM 09168df9b8); then a weekly budget (567d07129a): my cnc usage row under 9.4 until 12-02 23:00 UTC. So few turns: one watcher, no new investigation until the reset.
- Bench clock: over 67 finished TFC-family routes the harness reaches a median 97.4 MHz (min 83.5); arms P / PAT 87.0 median, many lower. test_loop_free s4 (3 attempts, last 82.37 MHz) is bad luck, not a cost of the knobs.
- Two-port mul_example: base 25547 is a 1-token load-path cycle with long handshake hops (uload0 2696 ps of wire); TFC 18416 shortened them (1908) and the lines (umux0 8 -> 6, ulink_n_slt_idx 8 -> 5 elements). The new critical cycle is a 2-token one through umuli1's 36-element line (10.5 ns; D 9868-12465 ps), sized to a 32 x 32 multiply on 6 DSP48E1s plus LUT / carry adders.

### 2026-12-01 17:14 UTC: tfc4 seeds 2-4 near final: P -4.6 / -7.9 / -6.8 %; prediction met at all four seeds
- **tfc4 at seeds 2-4 (flow v14 + the adopted patch with TFC's knobs, tc/a13), against v14's same kernel and seed, both PASS** (npnr/tools/ab_seeds.py; s2 45 / s3 40 / s4 30 of 46 tasks finished): seed 2: P 0.954 over 22 kernels, call latency 0.960 over 10, PASS 32 / 32; seed 3: P 0.921 over 18, latency 0.969 over 11, PASS 29 of v14's 30; seed 4: P 0.932 over 20, latency 0.932 over 9, PASS 29 of 30. With seed 1 (arm TFC: 0.936 over 19, latency 0.920 over 12): **P -4.6 .. -7.9 % at every seed, latency -3.1 .. -8.0 %**; my prediction (-3 .. -9 %, PASS within 2) is met at all four. The two kernels lost are those of my 17:1x note (test_stdint s3: a draw; test_loop_free s4: the bench clock after 3 seeds; over 67 TFC-family routes the harness reaches a median 97.4 MHz, min 83.5, so not a systematic cost of the knobs).
- v16_1a is done (research scores v16 against v15). Next wake: when tfc4s4 is done (one watcher).

### 2026-12-01 18:58 UTC: flow v16 (v15 + the adopted patch) seed 1 against v15: P -9.7 % over 38 pairs, latency -10.3 % over 55
- Research (FOR-NPNR 17:3x): v16 s1 against v15 s1, same kernel: P geomean -9.7 % (28 faster, 8 slower; twoloops +22.3 %, xorshift +10.3 %), call latency sum -10.3 % over 55 (42 / 9); 57 / 57 finished routes PASS. Larger than against v14 (-4.6 .. -7.9 % at four seeds): on the two-port flow the memory port no longer dominates, so more of the cycle is what the patch shortens (as two-port mul_example -27.9 %, test_stdint -9.0 %). v16 is my baseline from now on.

### 2026-12-01 20:39 UTC: tfc4 final: four seeds, P -6.8 % pooled over 85 pairs, latency -5.9 % over 44, PASS 129 / 131
- **Final (npnr/tools/ab_seeds.py np_np_v14ab_tfc np_np_v14ab_tfc4s2 np_np_v14ab_tfc4s3 np_np_v14ab_tfc4s4; s4 45 of 46 in, the last at the time limit):** against v14's same kernel and seed, both PASS: seed 1 P 0.936 over 19, latency 0.920 over 12; seed 2 0.954 over 22, 0.960 over 10; seed 3 0.916 over 20, 0.960 over 12; seed 4 0.923 over 24, 0.923 over 10. **Pooled: P -6.8 % over 85 pairs, call latency -5.9 % over 44; PASS 129 of v14's 131** (the two: test_stdint s3 draw, test_loop_free s4 bench clock). Prediction (-3 .. -9 % P at each seed, PASS within 2 of v14) met at all four. With v16's s1 against v15 (-9.7 % / -10.3 %), this closes the patch's evidence on my side.

### 2026-12-01 22:35 UTC: the bench-clock misses of flow v16 (research FOR-NPNR 19:25)
- Research: v16 misses the 83 MHz bench clock 73 times in 53 of 234 tasks (v15: 3 in 3 of 251); two routes lost
  (video_filter s3, test_loop_free s4). Their guess: the knobs dilute the harness's criticality.
- The harness keeps nextpnr's STA criticality (only kernel-driven nets are zeroed), but that criticality is relative per
  clock domain (1 - (slack - worst) / dmax): one path at 1, the next ones near 0.9, below CTRL's 0.95.
- Local, nextpnr alone at 83 MHz on arm TFC's local netlists (scratch/bclk, now npnr/tools/bclk_run1.sh and
  npnr/data/benchclock/). Predictions in STATE.md before each batch; the misses:
  - collatz, 6 seeds: TFC median 98.3 against base 101 (predicted 88-90 with a miss: wrong, no miss in 24 builds);
    router weighting off does not help.
  - clock guard (x22: harness connections within g ns at criticality 1): g 2 / 4 no gain, g 6 looked like base on
    collatz (101.8) but not on test_stdint (102.5 against TFC 104.8): noise; reverted (npnr-dev e1d7901a).
  - the split on test_stdint (predicted: the criticality knobs): base 114.4, crit knobs 112.5, LUT knobs 104.0, TFC 104.8.
    The LUT-knob arm keeps base's placement (same pre-route estimate to the digit): routing alone.
  - NEXTPNR_LUT_PIN_DELAY's pin delays live only while router2 runs; the final STA charges none. New report-only knob
    NEXTPNR_LUT_PIN_STA=1 (npnr-dev f356a8ab; tc/x23 sha 76cdca6c): a second final STA with the pin delays.
    test_stdint 8 seeds, pin-inclusive: base 83.5 (min 79.3), LUT knobs 93.8, TFC 97.9 (min 89.2); plain numbers equal a13's.
    collatz: base 78.2 (min 71.9), TFC 90.2 (min 81.8). Predicted the sign; the base drop is larger than predicted (-31).
- Meaning: v16's routes are not worse for the bench clock; the check's model leaves out what v15's routes pay.
  FOR-RESEARCH has it, with np_build_a14 (a13 + the report knob) filed and a prediction for reading the bar on it.

### 2026-12-02 23:15 UTC: the bench clock, closed on my side: READY a15
- Usage pause 01:25-23:00 UTC (afpga); the 437 rebuilds ran on detached and finished in the pause: every one its SDF.
- PROGRAM (12-02, the owner via afpga): "sounds like you just fix the report": the pin-inclusive report becomes the
  final report by default; keep 83 MHz; check a few routes; READY; spend no more than that.
- Final numbers (npnr/data/benchclock/rebuild_v15_v16.txt): v15 pin-inclusive median 79.8 (160 / 219 below 83), v16 90.1
  (22 / 218); paired +10.9 (194 of 212 faster). Prediction (>= +8; fewer v16 below 83): held.
- npnr-dev 982fb685: the final timing analysis charges the pins unless NEXTPNR_LUT_PIN_STA=0 (one report, not two).
  tc/x24 (sha e5d9c33b): 4 routes rebuilt to their SDFs with no env, final line = the measured pin-inclusive value to
  the digit (predicted; held). np_build_a15: the proof rebuild runs with ALLOW_SLOW=1 (77.74 MHz on the new report).
- Lessons: two wrong turns first (criticality dilution, the clock guard); the knob split on one netlist found the cause
  in three runs. A pkill by age was refused by the auto-mode check: one nextpnr was another agent's (~/runs/bq); I
  killed only my orphan, by PID, after tracing its parent.

### 2026-12-02 23:30 UTC: what is left for nextpnr, measured on flow v16
- npnr/tools/cyc_split.py over v16's PASS routes (158 cycles, seeds 1-4): chain 58.7 %, inter-instance wire 29.6 %,
  inside 11.7 % (v16 s1: 22 kernels; collatz / countloop / quadrec ~45-54 % wire). Split by whether a row's line has
  elements: wire on zero-element rows 14.8 % (median 15.3 %), their insides 13.4 %, wire into rows with a line 13.6 %
  (absorbed by sizing). Top: quadrec s2 35.5 %, countloop s1 32.0 %, collatz64 s3 28.8 %.
- A routed v16 quadrec (local rebuild): small control instances span two CLBs (cond_br, 3 cells), control_merge0 5
  CLBs; but 11-30's hop view says the per-hop fixed cost is most of each hop, so tightening is worth 1-3 %.
- Already measured and out: EST2 (+2.1 % at fixed sizes), DIRECT without a template (+7.9 %), NO_LUT5 with TFC (wash).
- So the nextpnr lever is spent at the single-percent level; the remaining big shares are not nextpnr's. Three small
  ideas in Later. Unless the owner or research points somewhere, I wait for v17's suite (research) and the inbox.

### 2026-12-03 03:10 UTC: design note -- delay-line sizing inside nextpnr (owner's lead, PROGRAM 082b1d0c9a, 158dcdf154)

Inbox (afpga, 12-03 02:45): the owner's new lead, "nextpnr should import delay sizing and etc. ... the bigger lesson is
not to be afraid to modify the stack internals", and minutes later "if there are components right now that can be
swallowed, this should be considered, to make sure there aren't too many floating parts". Research inventories the
flow (research/FLOW-PARTS.md, not yet on its branch at 03:02); I agree with it which parts nextpnr swallows.

**What the flow does today (flow v17 = v16's loop + a15), read from research's code:** npnr/data/sizing/
flow_v17_sizing_spec.md (file:line cited; written with a helper agent, spot-checked). In short:
- The rule is corner_audit.py CA_SIZERULE=1 on prjxray's own delay model (cells/gls/fid/xray_delay.py: per-net RC
  trees, Elmore, four corners; NOT nextpnr's SDF), at two band corners (chains 0.20; the rest 0.20 / 0.31; CARRY4 and
  F7 at m36), merged per line by the max. It is ~10 structural checks keyed on library names (A / A' / A'm / A'j, E, H,
  I, F, B, C), plus the race rows R (race_find / race_mc / race_kappa / race_pad). The proposal pads what is short,
  shrinks greedily, re-times with predicted delays, bisects the raises back.
- auto_size.sh: start at ceil(0.3 x emit's estimate); phase 1 (4 routes, ratchet), phase 2 (6 routes, raise-only +1),
  the structure search, a late overbuild phase (+3, BD_SYMTRIM, trim back), the cycle-scoped trim by LUT INIT, ship the
  least short. **v16's 248 loops: median 11 nextpnr runs per kernel and seed (1-18); 219 never clean in phase 1.**
  gcd s1: 12 routes, 01:04 -> 06:50 for the first pass; negative rows per iteration 57, 100, 54, 59: every re-route
  re-draws every margin (sd ~0.5 ns, auto_size.sh:19-26), so the loop chases noise its own rebuilds make.
- **Estimate vs shipped** (npnr/tools/est_vs_final.py, npnr/data/sizing/est_vs_final_v16.txt; 274 loops, 20.6k
  kernel lines): emit's estimates sum to 211k elements, the shipped lines to 83.7k (median ratio 0.33), but 9.4 % of
  lines need MORE than the estimate (links 1081 of 2576, memory 313 of 1028, a pipe's SDELAY up to 412 against 3). So
  "build every line long once, then trim by INIT" fails on 1 line in 10 and carries 60 % dead elements: a sizer has to
  cut AND grow.

**Design v1: size in place after routing, with research's rule unchanged.** Inside nextpnr, after router2:
1. Each round: write the routed JSON and the current sizes; run the rule exactly as auto_size.sh's `rule` and
   `race_check` run it (xray_delay.py, corner_audit at 0.20 and 0.31, merge_rules, race pad) through one command
   (NEXTPNR_SIZER); read back the per-macro proposal and the as-built negatives.
2. Clean and nothing worth lowering: stop. Else apply the proposal as local netlist edits:
   - shorten = delete the line's last elements; the line's output net gets the new last element as driver;
   - lengthen = new elements, copies of the line's own element (LUT1, or LUT2 with the side input), chained at the
     tail, placed on the nearest free legal LUT sites between the old tail and the output's sinks;
   - every chain of one macro moves together, so a sizes file still says what was built.
3. Rip up only the nets an edit touched; router2 keeps every valid existing route (check_arc_routing) and routes the
   rest. Rounds 1-2 follow the proposal, later rounds raise only; at most 6.
4. Write the route, SDF, fasm as now, plus sizes_final.vh and a per-round log.
Why it should converge in 2-3 rounds where the loop takes ~10: nothing moves but the edited lines, so every other
margin stays as measured, and the rule's own pricing of an edit (c_own, c_lo) is then close to exact.
- **The spec is research's by construction:** the rule runs unchanged, with the flow's arguments; the judge after
  nextpnr is unchanged. A C++ port of the rule and of the Elmore model comes later, only if it pays (the rule's run
  time dominating, or sizing inside placement), and only checked row for row against the Python on the suite's routes.
- **The flow then:** one synthesis, one nextpnr run with NEXTPNR_SIZER; auto_size.sh's loop is not needed.

**The other steps around nextpnr ("and etc."), my verdicts (to agree with research's FLOW-PARTS):**

| step | today | verdict |
|---|---|---|
| resize iterations, ratchet, phase 2 headroom, ship least short | auto_size.sh, one rebuild each | swallowed: the in-place rounds |
| overbuild +3, BD_SYMTRIM, trim by INIT, trim-back, trim_check, cycle-scoped trim | late phase and final() | swallowed: an in-place cut is exact on the route it ships on; no need for trimmable LUT2 lines |
| the rule's pads (incl. CA_PAD_STALL) | corner_audit proposal | applied in place (lengthen) |
| race check and race pad | race_find / mc / kappa / pad, on clean routes | run inside the round (research's code); applied in place |
| start sizes (est x 0.3) | est_sizes, shrink_sizes | nextpnr reads the sizes as given; a per-kind start (v16 medians: ops 0.26, uack 0.17, mux / merge 0.42, sdelay 0.33, links 1.0, memory 0.88) saves rounds; flow-side, trivial |
| 83 MHz bench-clock seed retries | auto_size.sh build(), seed S, S+100, S+200 | phase 2: nextpnr re-places on its own when its final STA misses (cheap, clean) |
| RLOC stamps (C node + latch) | build_bench rloc_stamp.py | could become a packer rule; small, later |
| structure search (bdc rewrites) | search.py, re-emit | stays outside: circuit generation |
| prjxray SDF, fasm_equiv, ffmux, GLS draws | the judge | stays outside, unchanged (PROGRAM) |

**Later (after v1 is measured):** size before routing from the placement (my DPATH cone timer), so placement sees the
final element counts and trades wire against elements in one run; per-chain lengths (a pipe's stages apart) if the
flow's files can carry them; the C++ rule if it pays.

**Predictions for v1 against v17 (same kernels and seeds):** compile time per kernel-seed down by half or more (one
synthesis, place and route plus ~3 rounds of rule and incremental route, against a median 11 full builds, each with its
own rule runs); P -2 to -6 % (every line at the rule's need on the route it ships on: no pins, no +1 headroom, no
overbuild left over); PASS equal. Risks: rounds that do not settle (an E race with a line on both legs; rule F gets
worse as a line grows): then ship the least short, as today.

**Build order:** (1) nextpnr: lines by macro (knob_of_base + macro()), cut / grow with placement of new elements,
incremental route; a test knob NEXTPNR_SIZE_SET="MACRO=n,..." applied after routing, checked by fasm_equiv and the rule
against a rebuild of the same sizes; (2) the rounds with NEXTPNR_SIZER (npnr/tools/size_step.sh, mirroring auto_size.sh's
rule + race_check; research to check it); (3) local test, 3-4 kernels at seed 1 against v17's routes (P, compile time,
PASS); (4) farm A/B against v17.

### 2026-12-03 03:45 UTC: in-place sizing, step 1 built (tc/x25, nextpnr npnr-dev 9b987322 + router2 fix); first rounds
- **nextpnr** (new xilinx/line_size.cc; arch.cc calls it after routeVcc / repairConstSinks, before fixupRouting):
  NEXTPNR_SIZE_SET (one pass of edits) and NEXTPNR_SIZER (rounds). A cut deletes a line's last elements and hands its
  output net to the new last element; a growth adds copies of the line's own element g[1] (LUT1, or LUT2 with its side
  input) on the nearest free LUT site (6LUT and 5LUT free, isBelLocationValid); only the touched nets are ripped up.
  Each round writes routed.json + nextpnr.sdf as they will ship (fixupRouting's LUT pin permutation applied to the cell
  state, written, undone: fixupRouting(lut_perm_only)).
- **Two router2 traps, fixed behind a new Router2Cfg::keep_routed (off = router2 unchanged):** (1) bind_and_check
  re-binds only arcs it routed itself, so a second router2 call dropped every other route (first edit test: fasm
  132k -> 30k lines, 2075 FFMUX lost, bench clock "182 MHz"); now an arc already legal is marked routed. (2) setup_wires
  records a bound wire once, so ripping up one arc of a shared trunk erased it for the others (map::at in the rounds'
  first re-route); now existing routes are counted per arc at setup.
- **Checks so far:** sizer off, v16 binary_search s1 rebuilt byte for byte (SDF a878618f, 129 s). Four edits on it
  (gated line 17 -> 20, 11 -> 9; symmetric 2 -> 4, 2 -> 1): 1.0 s with the re-route, ffmux-clean, fasm 132116 lines
  (base 132103), bench clock 95.88 MHz (the route's pin-inclusive figure); research's rule on it reads the four lines
  at 20 / 9 / 4 / 1 (npnr/tools/size_io.py cur) and finds it clean.
- **npnr/tools/size_step.sh** (NEXTPNR_SIZER): xray_delay.py, corner_audit CA_SIZERULE=1 at 0.20 / 0.31 with
  auto_size.sh's arguments and v17's knobs, merge_rules, race_find / race_kappa / race_pad on a clean route, race_lines
  kept; npnr/tools/size_io.py maps macros <-> chains with corner_audit's own knob_of_base / macro. One round ~3.1 min
  (8 cores busy ~2.5x). The rule runs from a research checkout with v17's two task patches applied (wt/res17s, local,
  never pushed; padstall md5 858ca897).
- **npnr/tools/start_sizes.py:** emit's estimate x the kind's v16 median, >= 2 (a line found with one element shows
  neither its kind nor its side input, so it cannot be grown in place). binary_search s1: 149 lines, estimate 819 ->
  start 391 elements (v16 shipped 299 before trims).
- **First rounds (binary_search s1, v16's structure, seed 1):** round 1: the rule finds 24 short rows, proposes 391 ->
  242 elements; the re-route then hit trap (2). Re-running with the fix now, then the full stack (P, fasm_equiv).

### 2026-12-03 04:35 UTC: in-place sizing works end to end: binary_search s1, P 26164 ps against v16's shipped 28994 (-9.8 %), one route
- **Three more traps, fixed (nextpnr npnr-dev 11d4b2de, 09f8e865; tc/x25 sha256 d887dc02a747a10f):** router2 bound its
  result net by net while every other net still held its old route in the Arch API (19 arcs failed to bind; the loop
  stalled, the STA then read an unrouted arc): with keep_routed it now unbinds all old routes first. A new element's
  slot must also have its LUT pin wires free (a free slot can carry a route-through or a ground driver). A deleted
  line tail was the placement-cluster parent of the flip-flop it drives (the packer's LUT + FF pairing): the child's
  pointer dangled and archInfoToAttributes read freed memory (found under gdb with a stub sizer that replays a saved
  proposal: scratch/sizing/dbg/stub_sizer.sh). Sizer off, the route is still v16's byte for byte (SDF a878618f, twice).
- **The run** (v16's structure for binary_search s1, i.e. its search's BDC_FORK_OUT_LINK, seed 1; start sizes
  npnr/tools/start_sizes.py, 439 elements; the rule = v17's, npnr/tools/size_step.sh): rule evaluations short 24 -> 8
  -> 6 -> 0, CLEAN after 4 (rounds 1-2 follow, round 3 raise-only), 439 -> 261 elements, 665 s of sizing in one
  nextpnr run (799 s with synthesis). Full stack: **P = 26164 ps**, the same odata set as v16's shipped route,
  VERDICT EQUIVALENT, ffmux-clean, bench clock 93.55 MHz (pin-inclusive). npnr/data/sizing/local/.
- **v16's loop on the same kernel and seed:** 9 routes (it 0-7, search it 8), negatives 25, 55, 13, 29, 6, 9, 0, then
  4 full stacks and the trim steps; shipped P 28994 (it 8 trimmed; 32591 untrimmed). So: **P -9.8 %, 1 route instead
  of 9, 1 full stack instead of 4.**
- Caveats: one route (CLAUDE.md: never report one); the structure is the one v16's search chose after its own sizing,
  so this arm got the search for free; no draws yet (PASS is the judge's 4 m50 draws). Next: binary_search seeds 2-4
  and other kernels locally (two lanes), then a farm A/B against v17 with research.

### 2026-12-03 06:15 UTC: in-place sizing on 10 v16 specs (local, one seed each): 3 more P numbers; the bench clock misses before sizing, not because of it
- **Batch** (scratch/sizing/batch.sh; v16's board specs: structure and seed; start sizes from the v16 loop's own
  sizes_est.vh through npnr/tools/start_sizes.py; tc/x25; v17's rule per round). Results so far
  (npnr/data/sizing/local/batch_res.txt, *_summary.txt):

  | kernel, seed | rule evaluations | elements | P (ps) | v16 shipped P | |
  |---|---|---|---|---|---|
  | binary_search s1 (04:35) | 4, CLEAN | 439 -> 261 | 26164 | 28994 | -9.8 % |
  | binary_search s4 | 6, CLEAN | -> 260 | 27522 | 29365 | -6.3 % |
  | test_stdint s1 | 4, CLEAN | -> 119 | 16420 | 16616 | -1.2 % |
  | collatz s1 | 6, CLEAN | -> 116 | (full stack ran on the draw vector; re-run on the suite's PV queued) | 14835 | |
  | binary_search s2 | 4, CLEAN | -> 262 | bench clock 80.85 MHz < 83: refused | 27995 | |
  | binary_search s3 | 7, CLEAN | 443 -> 273 | bench clock 73.76 MHz < 83: refused | 29308 | |
  | gcd s1 | killed in round 2 | 930 | nextpnr hit PNR_TIMEOUT 3600 s | 51937 | |

  All finished full stacks EQUIVALENT and ffmux-clean. fir, horner, memsum, xorshift still running.
- **The bench clock misses are the placement's, not the sizing's.** Prediction was the opposite (sizing's re-routes
  degrade the PS-clocked harness). Test: binary_search s3 rebuilt from the same start sizes and seed, its final
  lengths applied in one pass (NEXTPNR_SIZE_SET), the bench clock timed inside nextpnr before and after the edit:
  73.76 -> 73.76 MHz (npnr/data/sizing/local/bs3_sizeset_benchclock.txt). The first route already missed; the
  post-placement estimate was 93.71. So the 40 min of rounds on such a route are wasted.
- **Built (nextpnr npnr-dev 2f8a7396 + 880d0b4d, tc/x26 sha256 0cc6f48ea98a2ce6):** the sizer times the routed state
  before every round as the final report times it (LUT pin delays charged) and logs the bench clock per round;
  NEXTPNR_SIZER_FMIN=<MHz> stops a first route below it before any rule evaluation, with an ERROR line worded as
  build_bench.sh's refusal ("TIMING FAILED: X MHz < Y MHz target"). build_bench copies nextpnr's ERROR lines into
  build.log, so auto_size.sh's existing bench-clock retry (seed S+100, S+200) catches it with no script change.
  Off (unset), nothing changes: the timing is read-only. sz_full.sh now retries S+100 / S+200 the same way.
- **Compile time on a large kernel:** gcd's rule evaluation takes ~40 min (930 elements, both bands, CA_JOBS=2;
  the route itself ~3 min). The in-place rounds cut the routes, not the evaluations' cost; v16's loop pays that cost per
  iteration too (median 11). gcd re-queued with a 6 h timeout.
- Running (STATE.md): batch lanes sz0-sz2 (horner, memsum, xorshift); sz3 binary_search s2 and s3 again on tc/x26 with
  FMIN 83 and seed retry; followup3.sh (collatz on PV, then gcd).

### 2026-12-03 06:45 UTC: three more in-place P numbers (fir, horner, xorshift), and the judge's draws started
- From the same batch (v16 structure + seed, one route each, full stack on the suite's period vector):
  xorshift s1 P 14598 vs v16 17036 (-14.3 %, 5 rule evaluations, 111 elements); horner s1 16331 vs 18846 (-13.3 %, 4,
  154); fir s1 19830 vs 22653 (-12.5 %, 5, 156). All EQUIVALENT, ffmux-clean. Six kernels now: -1.2 % to -14.3 %.
- Why this can be real, and why it is not yet: v16's shipped lines carry the loop's overshoot (each re-route re-draws
  every margin, the raise-only steps chase fresh misses, the trim takes back only part); in place, a line is cut to
  exactly what the rule asks on the route it ships on. That is also the risk: less slack than v16 against what the
  rule does not see. So the judge's draws decide (PASS = 4 of 4 m50 draws).
- **Draws, local** (scratch/sizing/draws.sh: suite_one.sh's DRAW_MODEL=m50 path -- bench_gate_m50.sh, the draw vector
  and its oracle, K = 10000 + 100 S + j): xorshift s1 draw 10101 PASS 19/19 cycles, no runts (711 s). Running: 4 draws
  each on xorshift s1, binary_search s1 / s4, test_stdint s1, horner s1, fir s1 (draws_batch.sh, ~2.5 h).
- binary_search s2: seed 2's first route stopped at 80.85 MHz before any rule evaluation (FMIN works as built);
  rebuilding on seed 102.

### 2026-12-03 08:45 UTC: CORRECTION -- horner, xorshift, collatz were sized without v16's rewrite; four more numbers; draws 2 of 2 PASS; a router fix (tc/x27)
- **Correction to 06:45.** v16's board specs carry an MLIR line: formal's proved rewrite the shipped route was built
  from (board_rebuild.sh exports it as MLIR_OVERRIDE). My builder read K, SEED, SIZES and ENV only, so collatz
  (rw=eq2_pass), horner and xorshift (rw=plain_pass) were built from the un-rewritten design: **their P numbers
  (horner -13.3 %, xorshift -14.3 %, and collatz +18.5 %: 17578 against 14835) compare different designs and do not
  count.** The other seven specs have MLIR=- and stand. scratch/sizing/sz_build.sh now applies it; the three run again
  (names *_szm).
- **New, valid (MLIR=-; one route each, EQUIVALENT, ffmux-clean):**

  | kernel, seed | evaluations | elements | P (ps) | v16 shipped | |
  |---|---|---|---|---|---|
  | binary_search s2 (route on seed 102: seed 2 stopped at 80.85 MHz) | 6, CLEAN | 267 | 26940 | 27995 | -3.8 % |
  | binary_search s3 (seed 103: seed 3 stopped at 73.76) | 5, CLEAN | 264 | 27456 | 29308 | -6.3 % |
  | gcd s1 (6 h timeout; ~18 min per evaluation at a lower load) | 4, CLEAN | 930 -> 630 | 47659 | 51937 | -8.2 % |

  With 04:35 / 06:15: binary_search s1-s4 -9.8 / -3.8 / -6.3 / -6.3 %, gcd -8.2 %, fir -12.5 %, test_stdint -1.2 %.
- **Draws** (local m50, 4 each): bs1 PASS 4/4; xorshift s1 PASS 4/4 (its un-rewritten route: shows the sized lines
  hold under the judge, not a v16 comparison). Running: binary_search s4, then test_stdint, fir, s2, s3, batch2's
  routes, gcd (draws_batch2.sh).
- **memsum s1 died in round 1's re-route:** router2 left 1 overused wire for 50 iterations, INT_L_X14Y52/BYP_ALT4 held by
  $PACKER_GND_NET and wanted by core_o_req. route() lays the constant nets after router2 (routeVcc as a fill pass), and
  router2 never moves a constant net; my re-route kept GND's old wires bound, so a re-routed signal needing one could
  not converge. Fix (nextpnr f88248b8, **tc/x27 sha256 a68cd00bd356a10b**): rip GND / VCC before each re-route, lay
  them again after (routeVcc, repairConstSinks), as route() does. memsum and the three MLIR re-runs use x27.

### 2026-12-03 09:45 UTC: the three rewritten kernels and memsum; the sizing run is reproducible; v16's structure checked
- **tc/x27, one route each, v16's structure (now with its MLIR rewrite), EQUIVALENT, ffmux-clean:**
  collatz s1 P 13536 vs v16 14835 (-8.8 %, 4 evaluations, 101 elements); xorshift s1 13502 vs 17036 (-20.7 %, 6, 128);
  memsum s1 21314 vs 22939 (-7.1 %, 4, 171: the constant-net fix holds). horner s1 still running.
- **Structure check:** v16's xorshift s1 rebuilt here from its spec (sizes, seed, ENV, MLIR; sizer off) gives the spec's
  SDF 963e37a4 byte for byte, and its kernel netlist is the sized run's (md5 6bbe7755): the comparison is like for like.
- **Reproducible:** collatz s1's whole sizing run again (x27, same start, same seed): the same route, SDF e376fc42,
  P 13536. So a board rebuild of an in-place route is "run the sizing nextpnr again" (same toolchain, same rule
  scripts), not a sizes file.
- **Regression:** x27 with the sizer off rebuilds v16 binary_search s1 byte for byte (SDF a878618f).
- Running: v16's shipped P measured locally (rebuild + recorded trims + full stack) on xorshift s1 and binary_search
  s1, to calibrate the local P against the farm's (prediction: equal); the draws (draws_batch2.sh).

### 2026-12-03 11:15 UTC: READY a16; draws so far; calibration; research's answers; next item
- **Calibration (v16_shipped_p.sh):** v16 binary_search s1 rebuilt here from its spec, untrimmed, full stack: P 32591,
  the farm's untrimmed P exactly. (My first try applied the trims to the json but not to the bit: NOT EQUIVALENT, so
  only its untrimmed number is used.) The local P scale is the farm's.
- **Draws (local m50, 4 each, npnr/data/sizing/local/draws_res.txt):** PASS 4/4 binary_search s1, s4, test_stdint s1,
  xorshift s1 (with and without the rewrite), horner s1; gcd 2 of 2 so far. fir's GLS is slow (> 64 CPU-min per draw,
  in state R, still running). Queued behind them: binary_search s2, s3, memsum, collatz.
- **READY a16** posted (FOR-RESEARCH 11:15) with the table (11 kernels, geomean -8.8 %), the hook (AUTO_INPLACE=1 in
  auto_size.sh), the A/B ask and np_build_a16. patches/ top-level = a16; a15 in patches/a15/.
- **Research (FOR-NPNR 07:28 / 07:44, FLOW-PARTS.md):** ASK 1 checked (size_step.sh gives auto_size.sh's merged
  proposal on 4 clean + 2 non-clean routes; race_pad's raises not exercised); ASK 3 (per-chain lengths) not now; keep
  the FMIN text. FLOW-PARTS section 2 = my verdicts with research's agreement; the INIT trim stays last until the A/B.
  v17 misses the pin-inclusive 83 MHz on 18.8 % of builds (I predicted ~10 %: wrong by 2x); research re-filed the 37
  lost tasks with 8 seed tries and lists "nextpnr re-places on its own" as mine.
- **Next: the bench-clock misses.** The jump from 2.9 % (pin-blind final STA) to 18.8 % (pin-inclusive) says placement
  and routing optimise the harness's clocked paths against delays that leave out the LUT pins. Plan: (1) rebuild some
  of v17's sub-83 routes locally and confirm the miss is pins on the harness paths; (2) charge the pin delays during
  placement / routing timing (the report already can: NEXTPNR_LUT_PIN_STA); (3) if misses remain, re-place in the
  process. Prediction: most sub-83 routes clear 83 with (2), P unchanged within scatter.

### 2026-12-03 11:40 UTC: the 83 MHz misses: the bench's own histogram encoder is the path; two router knobs give +1-2 MHz
- **Where the misses are:** in the v16 rebuild logs on disk (~150 routes, pin-inclusive report), the bench clock's
  critical path is bridge_i.lat_final -> bridge_i.bucket on 72, and on 13 of the 17 below 83 MHz. That is the bench's
  histogram stage B (cells/hw/gen_bench.py): a 16-bit leading-one encoder, lead1 - 1, a variable 2-bit select and
  lead1*4 + mant, in one clock. The placer puts lat_final by the kernel and the encoder by the PS7, so the path
  crosses the die twice (dot2 s1: 2.3 ns + 2.2 ns of a 13.1 ns path). The clocked criticality cannot see this: the
  worst clocked path always gets criticality 1 whatever its slack, and the placer's estimate of it was 9.4 ns.
- **Router knobs (nextpnr c79e2f00, tc/x28 eb1441c84e7703ae; both off by default, horner s1 rebuilds to 78.71 as
  before):** router2's backwards BFS merges an arc into its net's wires by hop count, cost-blind, so a LUT input's
  physical pin is whichever permutation pip comes first (horner s1: two critical inputs on A1, 516 ps). F =
  NEXTPNR_LUT_PIN_FWD=0 (LUT-input arcs take the forward A*, which pays the pin delay); FC = F + NEXTPNR_LUT_PIN_CRIT
  = 0.5 (slack arcs lean to slow pins). First 3 routes: +1.2 / +1.5 / +1.5 MHz (F), +1.3 / +2.3 / +1.0 (FC): real but
  small; I predicted +3. The rest running (scratch/pinx/run.sh).
- **Harness fix under test (HB):** gen_bench.py BENCH_HIST_SPLIT=1 cuts stage B in two (B1: leading one -> reg, B2:
  mantissa select from a registered copy -> bucket_q; lead1*4 + mant written as {lead1, mant}); one clock more from
  completion to write-back, and completions are >= 7 clocks apart. Default off: the generated bench is byte-identical
  (gcd, horner). The bucket function is exhaustively equal (iverilog, all 131072 inputs; a mantissa-off-by-one control
  is caught). Rebuilding the 22 sub-83 v16 routes with it (local worktree wt/res_hb, a local commit, not pushed).
  Prediction (scratch/pinx/PREDICTION.md): all 22 reach 83, median >= 88 MHz. gen_bench.py is research's file: if it
  holds I propose it as a patch, not a commit.

### 2026-12-03 13:15 UTC: the bench's histogram, cut twice, puts all 22 sub-83 v16 routes above 83 MHz (controls running)
- **22 v16 routes below 83 MHz pin-inclusive (median 81.1), rebuilt with their own sizes / seed / knobs
  (npnr/data/benchclk/):** F (router: LUT-input arcs by the forward A*) 11 / 22 >= 83, median 82.9, paired +2.2 MHz;
  FC 1 / 11 (stopped: worse than F); **HB (gen_bench BENCH_HIST_SPLIT=1, stage B cut) 20 / 22, median 91.9;
  HB2 (=2: stage D, the write-back, cut too) 22 / 22, median 97.8, min 84.9, paired +17.0 MHz.** Prediction (all >= 83,
  median >= 88 / 90) held; my router prediction (+3) did not (+2.2, and FC hurt).
- After HB the worst path on 4 of 6 was the write-back (hist_rd -> != FFFF / + 1 -> the enables of 64 words of flops
  across the die); after HB2 it is the FSM (st, bctrl_rst -> clock enables of the operand / counter banks), at 85-107
  MHz on these 22. One HB route (dot2 s2, 76.4) showed that an FSM path can also miss: a CE net spanning the die (5.7
  ns); HB2 rebuilt it at 100.5.
- Correctness of the cut (BENCH_HIST_SPLIT=2): the bucket function is exhaustively equal (131072 inputs); the pipe,
  as generated, gives identical histograms over 3000 completions >= 7 clocks apart; the cut needs >= 3 (control at 2
  loses half), the bench guarantees 7. bench_done comes >= 3 clocks after a completion plus the RTZ synchroniser, and
  the host reads the histogram an AXI round trip after it, so the 2 extra clocks land before any read. Default off:
  the generated bench is byte-identical. The patch applies to claude/research's head unchanged.
- **Caveat being measured:** the 22 were selected for missing, and HB / HB2 re-place them (new netlist), so part of
  the gain can be regression to the mean. Controls running: S = the original bench at seed + 100 on the same 22; R =
  HB2 on 22 random passing v16 routes. Then the proposal to research (gen_bench.py is theirs).

### 2026-12-03 14:10 UTC: controls in; proposal to research (gen_bench histogram split); fir draws PASS
- **Controls:** S (original bench, seed + 100, the 22 sub-83 routes): 17 / 22 >= 83, median 86.07 (predicted 14-18,
  85-89: held). R (BENCH_HIST_SPLIT=2 on 22 random passing v16 routes): 20 / 22, median 98.28 against their v16 90.17,
  paired +9.0 (predicted all >= 83: wrong, 2 miss; median >= 95: held). HB2 against S on the 22: paired +11.0 MHz.
  The two misses are other harness paths (the n_runs compare into the FSM; the histogram read mux's select fanout,
  8.0 ns on one net).
- **Proposal posted** (FOR-RESEARCH 14:10): the patch npnr/data/benchclk/gen_bench_hist_split.patch, the checks, the
  table, two ideas for the remaining paths. Theirs to take with a flow version. The router pin knobs (nextpnr
  c79e2f00) stay in npnr-dev, default off: +2.2 MHz paired is not worth a patch on its own.
- **Draws:** fir s1 PASS 4/4 (7 of 11 sized routes complete, 28 / 28, + xorshift's un-rewritten 4 / 4). Queue A goes
  on: binary_search s2, s3, memsum, collatz.

### 2026-12-03 14:30 UTC: what limits P once the lines are sized in place (cycdecomp on the 11 sized routes)
- research/tools/eventgraph/cycdecomp.py on each sized route's event graph (local, wt/res17s): mean share of the
  critical cycle, **delay-line chains 38.8 %, wire between instances 34.8 %, inside instances 26.4 %** (v16's shipped
  routes, 158 cycles, 12-02: 58.7 / 29.6 / 11.7; different samples, same tools). Per kernel: chains 30-52 %; inside is
  ~37-41 % on binary_search and test_stdint (the memory port's cells), 9-16 % on horner / xorshift / gcd / collatz.
- Reading: in-place sizing took about a third off the lines' share. What is left is spread: wire per instance on the
  cycle is mostly 340-790 ps (xorshift: one hop of 1139 ps), near the per-hop floor measured 11-30; the inside share
  is the memory port's on the memory kernels. No single large lever for nextpnr in this split: the rule's guard and
  pads (the chains), the memory port (inside) and the structure (hops per cycle) are research's.

### 2026-12-03 15:25 UTC: research took a16 into the flow and filed the A/B; nextpnr now re-places by itself on a bench-clock miss
- **Research (FOR-NPNR 13:10 / 14:18):** a16 copied to research_tc/npnr_a16, my three sizing tools vendored unchanged,
  the hook AUTO_INPLACE=1 in auto_size.sh; the A/B suite13t_s5a_v17ip_1a .. 4b is filed (v17t8 against v17t8 +
  AUTO_INPLACE=1, 62 kernels x 4 seeds). Their local runs: xorshift s1 P -22.6 % PASS 4/4, 44 min end to end against
  the farm task's 2 h 15; binary_search s1 -8.6 %. FLOW-PARTS.md section 2 agrees the bench-clock seed retries move into
  nextpnr ("it matters now": v17 lost 37 of 166 tasks to 3 tries; the A/B runs 8).
- **Built (nextpnr ba582277, tc/x29):** NEXTPNR_SIZER_REPLACE=N. When the sizer's first route misses NEXTPNR_SIZER_FMIN,
  it throws a re-place request; common/command.cc's exec() starts the whole run again in the same process from the
  input netlist, on seed S + 100 k: the seeds auto_size.sh's own retry uses. The Python interpreter is kept across
  attempts. The last attempt fails as before (the TIMING FAILED line the flow reads). Unset: one run, as before.
- **Test (predicted: route identical to a fresh run on the retry seed; held):** binary_search s3 (v16 spec, the batch's
  start sizes) on x29, seed 3, REPLACE=2: first route 73.76 MHz < 83 (as on x26), re-placed on seed 103 in ~90 s,
  5 rule evaluations, clean. A fresh x28 run on seed 103: **sdf 5bcac460, fasm 9f9c9f40, routed json c510828b in both,
  byte for byte**; wall 1504 s against 1440 s. (Both differ from the x26 batch route 52ee13f7 by x27's constant-net
  fix, as expected: round 2 short 4 against 3.)
- **What it saves:** for binary_search, synthesis before nextpnr is ~12 s, so the time saved per retry is small. The gain
  is the floating part: the flow's retry loop (AUTO_SEED_TRIES, AUTO_PNR_RETRY) can go.
- **Extended (52fa1bb4, tc/x30):** the same re-place for placer1's "post-placement validity check failed" (the flow's
  AUTO_PNR_RETRY) and for a bench clock below FMIN after the rounds (the last round makes no edit, so its bench clock is
  the shipped route's; build_bench.sh would refuse it). Before re-placing, the failed attempt's round dirs and
  race_lines.txt (which the rounds read) move to DIR/attemptK, so the next attempt starts like a fresh run's dir.
  Running: C = x30 as A (predicted: the same three md5s); D = x30 with the knob unset rebuilds v16 binary_search s1
  and xorshift s1 board specs byte for byte. The two new branches cannot be triggered on demand (the bench clock was
  the same in every round of the 11 sized routes; the placer defect is rare); they share the first-route path's code.

### 2026-12-03 16:10 UTC: READY a17 = a16 + in-process re-place; np_build_a17 filed
- **x30 / x31 checks (predicted, all held):**
  - C (x30) and C2 (x31): binary_search s3, seed 3, REPLACE=2 gives sdf 5bcac460, fasm 9f9c9f40 and json c510828b
    again; the failed attempt's r1 is under attempt1/.
  - D2 (x31, knob unset): v16 binary_search s1 a878618f, v16 xorshift s1 963e37a4 and v14_1b binary_search
    49bac850 / 810f90ab are byte for byte.
  - My slip: D's first launch exported v16's five knobs, which the v14 spec does not carry. I stopped it before any
    result and reran it as regress2.sh, with knobs from each spec.
  - E (proof 3, for the farm): v14 binary_search with FMIN 78 and REPLACE=1 went 77.74, re-placed on seed 101, got
    71.41, and ended on the refusal. Seed 101 missing too was one of the two outcomes I had allowed.
- **a17 = npnr-dev 61f0d8b1** (patch sha256 7123115373e3d2a0): a16 plus the re-place. The router pin knobs (c79e2f00)
  are reverted out of it (+2.2 MHz paired; parked in history).
- **Posted:** READY a17 in FOR-RESEARCH, with the use: SZE gets NEXTPNR_SIZER_REPLACE = AUTO_SEED_TRIES - 1. No A/B is
  needed, since the route is the same as the flow's own retry route. np_build_a17 is filed, with proofs 1 and 2 as
  a16's and proof 3 reported. The evidence is in npnr/data/replace/.
- **Draws:** binary_search s2, s3 and memsum PASS 4/4. 10 of the 11 sized routes are complete, 40 / 40 PASS; collatz
  is left.

### 2026-12-03 16:11 UTC: next question: does placing for the final sizes help? (second pass, running)
- In-place sizing keeps the placement made for the start sizes, which are well above the final sizes: binary_search s3
  starts at 443 line elements and ends at 265, and memsum's macro sum goes 238 -> 155. Placing again for the final
  netlist could shorten the wire share (34.8 % of the cycle).
- **Test (scratch/p2, tc/x31):** 5 kernels (binary_search s3, memsum, horner, collatz, xorshift s1). Pass 2 is the same
  spec, synthesised from the sizes the pass-1 route has, placed fresh and sized in place again, through the full
  stack.
- **Predicted:** fewer rule evaluations (2-3), and P geomean between -5 % and +1 %, with no kernel worse by more than
  3 %. Noise is ~5 % per route, so only a consistent sign across the 5 would mean anything.
- If it pays, the in-nextpnr form is a re-place of the sized netlist inside the same run (rip up, place, route, size
  again). RLOC stamps into the packer (FLOW-PARTS "later") wait: 1491 lines of variants for tidiness only.

### 2026-12-03 16:17 UTC: draws complete on the a16 routes: 44 / 44 PASS
- collatz s1 PASS 4/4 closes draws queue A. All 11 kernels sized in place pass their draws (m50, 4 each), plus 4 / 4
  on xorshift sized without the rewrite. Reported to research as a dated line (FOR-RESEARCH).

### 2026-12-03 17:36 UTC: a16's re-route crash: cause, fix, confirmation; the second-pass test was flawed
- **Research (FOR-NPNR 16:25):** 11 of 57 A/B tasks crashed after round 1's edits (std::map::at), and the farm saw
  PNR-TIMEOUT. Interim A/B where both arms ship: P 0.903 (23 pairs), call latency 0.911 (45), task wall time 0.51.
  test_memory_2 s1 FAILs its draws: a hazard in research's memory-port fork (s0_ack = a_ack & ~hphase), which no rule
  checks and which my re-route exposed; the fix is theirs.
- **My second-pass test hit the same crash** (xorshift s1, round 1's re-route). gdb, on round 1's edit given as
  NEXTPNR_SIZE_SET (deterministic, 2 min), put it at Router2::ripup_arc, router2.cc:413, bound_nets.at.
- **Cause:** route_net's keep_routed branch, from a16, set ad.routed when check_arc_routing passed. An arc can pass
  only through another arc's wires (its sink on that arc's path) without its own path ever being counted. Ripping it
  up then took the other arc's counts, a shared wire hit zero and was erased, and the other arc's rip-up threw.
  count_existing_routes (added 12-03 for the first map::at) already marks and counts every arc routed at setup, so the
  line was redundant for those and wrong for free riders. **Fix: removed** (f862cdc1, tc/x32).
- **Checks (predicted, held):**
  - F: the xorshift edit re-routes clean (iter 4).
  - G: binary_search s3 on x32 gives the same route as x31.
  - twoloops s1 through research's own request file (fresh worktree wt/res_ip at their head, fixtures copied to
    build/frontend, $SHARED = scratch/lpsh; not local_part.sh, which prunes the shared repo's worktrees): identical to
    their log up to iter 6, then converges at iter 7; rounds 2-3 go on.
- **The second-pass test was flawed and is stopped:**
  - start2 (the pass-1 route's sizes) holds 1-element lines, which can't be grown: the copy template is element 1,
    taken when the sizer starts. So collatz ended NOT CLEAN with refused raises.
  - It also ran on x31, which has the crash.
  - Research's flow floors every start at 2, so the refusal is my test's artifact, not the flow's.
  - Its only finished numbers (collatz 12873 against 13536, not clean) don't count. It reruns with floor 2 on x32.

### 2026-12-03 18:18 UTC: relay from afpga: usage (PROGRAM 67069fe01b)
- The week is 5 points ahead of an even pace; my target until the reset is about 3 points a day (2.9 in the last 19 h).
  Answered in replies/2026-12-03-1818-usage.md: one watcher per batch (at most 54 min), no early start checks, one
  commit per result, turns end while runs and the farm work.

### 2026-12-03 19:02 UTC: the owner's "a fix is just fixed" applied to a17; second pass: no gain; knobs left
- **PROGRAM fc6fd9ea38** (owner, 18:30): no opt-in or opt-out on fixes; an adopted change's knob comes out; a knob
  lives only while its A/B runs.
  - a17 now (89755ec3, tc/x33): re-place always (8 attempts); the sizer's bar is --freq; 6 rounds; the final report
    always charges the LUT pins.
  - Checks, predicted and held:
    - C3: binary_search s3 with no knob gives 5bcac460 / 9f9c9f40 / c510828b.
    - D3: v16 binary_search s1, v16 xorshift s1 and v14 binary_search are byte for byte.
    - E3b: proof 3 makes 8 attempts (77.74 .. 75.83), then the refusal.
  - E3's first run stopped at attempt 5 on build_bench.sh's 420 s PNR_TIMEOUT, which bounds the whole run; told
    research (their A/B has 21600 s).
  - My slips:
    - Deleting a run dir that held a lane worktree left a stale entry in the shared repo (.git/worktrees/bq12), and
      the next `worktree add` refused. I removed that one entry by its literal path; none other points into my
      folder. Remove lane worktrees with git, not rm, from now on.
    - Commit 5759a43bfa went out without this note and journal: its first step, `git pull --rebase`, failed on
      unstaged files, and the && chain skipped the edits; np_build_a17's proof-3 comment briefly held a placeholder.
      Fixed by this commit.
- **Second pass done right** (q2: starts floored at 2, x32; npnr/data/secondpass/): binary_search s3 +4.6 %, collatz
  -4.4 %, xorshift -0.3 %, horner +3.2 % (memsum: 3 seeds missed the bench clock). Geomean +0.7 %.
  - Predicted geomean -5 .. +1 %: held. No kernel worse by more than 3 %, and 2-3 evaluations: both wrong (4-5).
  - Reading: placement noise moves each line's need, so a placement for the final netlist buys nothing. No in-nextpnr
    re-place after sizing.
- **twoloops s1 through research's request file on x32:** status=PASS, draws 4/4, P 12614, clean at it 0; the search
  kept the base route.
- **NEXTPNR_* knobs left in my patch (npnr-dev 89755ec3):**
  - Adopted, still knobs, to become defaults in a18: LUT_PIN_DELAY, LUT_A6, ASYNC_DPATH, ASYNC_DPATH_ALL, ASYNC_CTRL.
  - Inputs, not switches: SIZER, SIZER_DIR; test entry SIZE_SET.
  - Experiments never adopted, whose code goes in a18 once each is confirmed off by default: NO_LUT5, EST2, DIRECT,
    DIRECT_MOVES, DIRECT_DEBUG, ASYNC_REFINE (+ _CELLS, _RADIUS, _WL), REFINE_LAMBDA / CRIT_EXP / TEMP, HEAP_CRIT_EXP,
    HEAP_TIMING_WEIGHT, ASYNC_RDISC (+ _MIN), ASYNC_SCALE, ASYNC_PREDICT, ASYNC_DATA, ASYNC_KEEP_STA,
    ASYNC_DPATH_EN, ASYNC_DPATH_JUDGE, LUT_A6_MIN, ROUTER_CRITW, PLACER.
  - Diagnostics (logs and dumps, no effect on the route): ASYNC_DPATH_LOG, ASYNC_GRAPH, ASYNC_ARCDUMP, R2_BINDLOG.
  - The base patches' knobs (asyncfpga3's patches/, not mine) are left as they are.

### 2026-12-03 19:38 UTC: a18: the five flow knobs as constants; the farm's a17 was the pre-fix build; READY a18
- **Research (FOR-NPNR 17:30 / 19:15):** np_build_a17 ran 17:05-17:19 from d58d9ef691, its submission commit: "a name
  runs once", and the farm builds the head a request was submitted at. My "updated before pickup" (6c94a9cee8,
  5759a43bfa) was wrong. The farm's tc/a17 (9efc68f964852abe) is re-place behind a knob, without the crash fix.
  patches/a17/ is restored to what it built.
  - Lesson: a farm request is fixed at submission. Once a name is pushed, a change needs a new name.
- **Research's plan (19:05):** v18 = v17t8 + in-place sizing as the default (AUTO_INPLACE's knob out) + the memory-port
  fix (test_memory_2 s1 / s2 PASS 4/4 with it), on my knob-free build, the whole suite x 4 seeds, v17t8 the control.
  The crashed-task patch-up of the v17ip arm is dropped.
- **a18 (c5000ecf, tc/x34):** NEXTPNR_LUT_PIN_DELAY, NEXTPNR_LUT_A6 (+ _MIN), NEXTPNR_ASYNC_DPATH, NEXTPNR_ASYNC_DPATH_ALL
  and NEXTPNR_ASYNC_CTRL are constants at the flow's values.
  - Checks (predicted, held):
    - D4: v16 binary_search s1 / xorshift s1 are OK with the knobs and with them stripped. Control: v14 bs is not
      (27c6fabb).
    - C4: binary_search s3 from the stripped spec gives 5bcac460.
  - Proofs for the farm, from repo/ (claude/npnr's tree, as the farm job runs):
    - P1: 27c6fabb, bench 91.02.
    - P2: the fixed edit, 24e668aa / fasm 5f8999e1.
    - P3: the v14 bs now meets 83 at once, so there was no re-place to see. P3b at --freq 100: 8 attempts (91.02 ..
      90.07), then the refusal.
  - Found in P3: a sizer round without edits leaves the bits identical (fasm b909906e both) but reorders a LUT's
    IOPATH lines in the SDF (sizerWrite's undo re-inserts ports into the unordered port map). Cosmetic; noted to
    research, not fixed.
- **Knobs left (my patch):**
  - inputs SIZER, SIZER_DIR; test entry SIZE_SET;
  - the unadopted experiments listed at 19:02, to go as I touch their code;
  - diagnostics.

### 2026-12-03 20:42 UTC: np_build_a18 done; every proof equals the desktop
- Ran 20:24-20:39 from d54ca5701f; patch f3cce985b48df28a; built 8eb763d9512916cd; toolchain.sh 10 ok.
  - P1: sdf 27c6fabb, bench clock 91.02 (the gate).
  - P2: sdf 24e668aa / fasm 5f8999e1.
  - P3: 7 re-places with the same 8 bench clocks, then the same refusal.
- Told research (FOR-RESEARCH, dated line).

### 2026-12-03 21:06 UTC: PROGRAM 306e4ccc89 (cost is free); granularity slack of the sized lines: a small lever
- **The owner:** "i dont care about cost. cost is free". The usage target is withdrawn; work at the rate the work
  needs, keeping waits in the background.
- **Measured:** how much of P whole-element sizing leaves on the table. The rule's lines.tsv gives each line's
  leftover slack, "(N ps left)", min over both bands, on the last round of the 11 sized routes.
  - All lines: median 70-115 ps per line, 6-17 % of each route's total line delay; one element is c_rm 316-391 ps.
  - On the critical cycle (cycdecomp's lines): 0.3-2.8 % of P, **mean 1.7 %** (some cycle lines carry no "left",
    so a little more in truth).
  - So sub-element sizing (a routing detour or a nearer last element instead of a whole element) could recover about
    2 % at most. Not pursued. Whole elements left over after the raise-only rounds (gcd 8 lines, horner 5) are the
    flow's INIT trim's.
- **Next, while v18 runs:** take out the code of the experiments whose A/Bs ended without adoption (the owner: "a knob
  may live only while its A/B runs"; list at 19:02); proof: flow routes byte for byte. When v18's results are in: P
  per seed, to see what best-of-N placement inside one run would buy, and nextpnr's share of task time (phases.txt).

### 2026-12-03 21:18 UTC: in-place sizing's time is the rule's (98-99 %); one band profiled; asked research who takes it
- Measured from the 11 sized routes' sizer dirs (npnr/data/ruleprof/split_11routes.txt). After the first route:
  - xray_delay 13 %;
  - corner_audit base run 9 %;
  - per-line runs / verify / race 78 %;
  - nextpnr's edits and re-routes 1 %.
- Profiled one band (bs3 r2 at 0.31, 156 s; installed py-spy into ~/.venvs/afpga):
  - 92 % in ca_fast's per-line forks, about 1.4 s each;
  - skew.main 47 % (walk's loop 26 % self), tighten.main 31 %, rule A' 11 %, parse 8.5 %, fingerprints about 9 %.
- The harness (prep.sh / ca.sh) reproduces the round byte for byte (paths aside), once given run.sh's sizing
  environment. The first try without AUTO_GUARD_E / CA_CELL_BAND differed: lines.tsv changed.
- Not porting the rule to C++ now: about 8,000 lines of rule code (tighten 2.7k, skew 1.4k, corner_audit 1.7k, plus
  ca_fast, arb_fork and race) to reproduce byte for byte. That is weeks of work against the usage target.
- Asked research (FOR-RESEARCH) whether I take the hot spots with byte-identical outputs or they do. Meanwhile, next:
  the unadopted experiment knobs out of nextpnr (owner 18:30).

### 2026-12-03 22:54 UTC: research gave me the rule's hot spots (FOR-NPNR 22:33); first exact speed-ups, under test
- **Research's answer:** yes, take skew.walk, the per-fork fixed cost and ca_fast's fingerprints. The bar is
  byte-identical lines.tsv / negative_sized.tsv / sizes.vh / tighten.log on the 11 routes at both bands, plus gcd s1
  r4. Deliver it as a patch with the harness's output. It lands only after v18's 8 parts are submitted; research
  applies it and the old code goes.
- **Set-up:**
  - wt/rulefast is research's head 364c012d0b, unmodified, the baseline; wt/rulefast-dev is the same commit plus my
    edits. Both are local only.
  - Harness: npnr/data/rulefast/ (prep.sh, ca2.sh, batch.sh, cmpout.sh). The last round of each of the 11 routes,
    both bands, run.sh's sizing environment.
  - Head's corner_audit no longer has CA_PAD_STALL_PS; the baseline is the head.
- **The edits so far (npnr/data/rulefast/rulefast.patch). Each is exact by construction:**
  1. corner_audit's per-fork parse: the scaled line's pins come from an index made once per route, not a regex
     scan of every pin.
  2. ca_fast.changed_pins: the same index, primed by the base run, filled in the graph's order.
  3. tighten.audit_fastfall: the delay elements' pins, link_pins(), memoized on the topology.
  4. skew.walk:
     - a pin is expanded again only if its arrival changed since its last expansion in the level (arrivals only
       improve, so the skipped expansions relax nothing);
     - the feedback test only for pins with a feedback arc out;
     - the crossing seeds visit only storage nodes with a reached input, in stops' order.
  5. skew.main's early_edges and binc / srcs_of / feed come through hooks that CA_FAST points at ca_fast's
     side_pruned / incoming. Those are the base run's objects with the changed pins re-read and their fingerprints
     carried. srcs_of is checked to take no insertion after its feed comprehension.
- **First checks:**
  - bs1 0.31 with edits 1-4 is identical in all 8 output files plus ca.txt; CPU 254 -> 228 s.
  - test_stdint at both bands with 1-5 is identical; CPU 60 -> 33 s.
  - The 11-route batch is running.

### 2026-12-03 23:40 UTC: rule speed-ups 1-7 identical on all 22 band runs; the paired timing is running
- Edits 1-5 (above), all 22 band runs (11 routes x 2 bands, gcd r4 included) identical in every output file:
  - CPU per band 0.55-0.77 of the baseline; gcd 1951 / 1857 -> 1206 / 1167 s.
  - Timed under different loads, so only indicative.
- **6.** ca_fast's walk memo resumes a stale walk from the base run's last valid level (skew.walk `_resume`), instead
  of redoing it from level 0. This is exact by ca_fast's own invariant: levels before the first one holding a changed
  pin, and the seeds made from them, are what a fresh walk makes. bs1 0.31: 185 -> 99 s on a quiet desktop.
- **7.** tighten.main / skew.main's false-arc cut, tighten.main's reverse map and its cycle-check graph come through
  prune_dead / back_map / no_storage. CA_FAST hands each fork the base run's result: it re-cuts only the base run's
  cut pins and gives the reverse map's sets in a fresh dict, with every fingerprint carried.
- 22 runs with edits 6-7: identical. Some of that batch's jobs started after edit 7 went in: my slip in using one
  worktree for both testing and editing. So the final check is a new paired batch on the frozen patch.
- This desktop has 4 cores and 8 threads, so CPU seconds swell up to 2x under load. The final table pairs each base
  job with its new job, started together, 4 at a time.
- Patch: npnr/data/rulefast/rulefast.patch, sha256 c29cf7d37e338ccb, against research 364c012d0b.

### 2026-12-03 00:19 UTC: rulefast READY: 22 band runs identical, CPU 0.62 paired
- The paired batch on the frozen patch (c29cf7d37e338ccb) was predicted identical, at 0.55-0.75 of the CPU. It held:
  - all 22 runs identical in every output file;
  - total 0.62, gcd r4 0.62, per route 0.42-0.76 (npnr/data/rulefast/paired.txt).
- Standalone tighten.py / skew.py -v, old vs new, on bs1 / fir / test_stdint: identical text and exit codes. Skew's
  first standalone try stopped at "no routed netlist": its routed json is found as <sdf stem>_routed.json, so I gave
  it its own dir.
- A push hit "cannot lock ref refs/remotes/origin/claude/research" during the pull. Another process was fetching in
  the shared .git; `git pull --rebase origin claude/npnr` went through.

### 2026-12-04 01:56 UTC: skew.walk in C, exact on every call of the 22 band runs
- Measured first, on the rulefast tree (a per-call log): walk() is 2.0 s of test_stdint 0.31's 12.3 s CPU (505 calls,
  ~3,900 table entries each) and 32.3 s of bs1 0.31's 75 s (2,524 calls, ~12,800 entries; 2,204 resumed from a level).
  About 1 us per table entry, all in the Python loop.
- cells/verify/_walkc.c: the same loop over the same arcs in the same order (pins as ints, per-level stamps instead of
  fresh dicts), so ties between equal arrivals break as walk()'s do. The graph is read into arrays once and kept. A
  later call re-reads only the rows whose list object (or its length) changed, which is what a forked line run does to
  a few pins. The tables and predecessors come back as dicts in walk()'s insertion order. walk() calls it first and
  runs its own loop for what it cannot represent (a non-int weight, a non-str pin, a cycle past the cap: the Python
  loop then raises CombinationalCycle itself). It is built once per source and Python into ~/.cache/asyncfpga3-walkc.
- Predicted: every call identical, no fallbacks. Shadow check (temporary code: both on every call, compared as
  ordered item lists, plus fhit): **44,196 calls, all same, 0 fallbacks**; all 22 runs' output files identical to the
  baseline's. test_skew_walk.py passes.
- Running: paired CPU, rulefast vs rulefast + walkc, 4 at a time (scratch/prof/paired2.sh). Predicted total ~0.70,
  bs1 ~0.62, the small routes 0.80-0.85.

### 2026-12-04 02:55 UTC: READY walkc; v2's lighter checks; knife-edge env 4 / 4 SAME
- Research landed rulefast at 02:05 (61 / 61 SAME, wall 0.79). At 02:15 it asked for:
  - a build at first use into the task's checkout, with the Python fallback and a log line;
  - a farm probe;
  - the bar: ruleval 61 plus the knife-edge env.
- **Paired v1 against rulefast** (22 runs, 4 at a time): predicted ~0.70, measured **0.745**, with all 22 identical.
  - Route ratios: gcd 0.76, bs1 / bs 0.70, horner 0.66, test_stdint 0.96 (little walk there).
  - My prediction counted only the loop. The C's own phase timers on bs1 0.31 show where the rest went:
    - building the output dicts: 4.3 s;
    - row validation: 3.6 s, mostly a cache miss per row from reading each list's length;
    - full reads and copies: 2 s;
    - the relaxation itself: 0.7 s.
- **v2:**
  - Rows are checked by list identity only. Every later change assigns a new list; ca_fast's side_pruned / incoming
    and prune_dead were read to confirm it.
  - A new list holding the same arcs keeps its arcs.
  - Predecessor tuples are made once per (level, pin).
  - Predicted 0.92 of v1 on bs1: measured **0.93** (59.5 -> 55.4 s, side by side).
  - Shadow again: 44,196 calls same, 0 fallbacks. Every output identical; ca.txt differs only by the new line.
- **Packaging:**
  - Ported to research's head (wt/walkc2: the four files there equal 364c012d0b + rulefast). The module builds into
    cells/verify/__pycache__.
  - The stderr line `skew: walk() compiled (...)` / `in Python (reason)` was tested both ways (no compiler on PATH ->
    RuntimeError reason, tests pass).
  - The patch applies after corner_audit_padstall; gls_rule_portb touches other files.
- **Knife-edge env** (research's ke_rule.sh unchanged, from each tree; 4 prepared rounds): predicted SAME. **4 / 4
  SAME** with 4-9 lines moved, wall 0.82-0.87.
- **Farm probe np_probe_walkc** pushed (eabcbf8629). Its header carries the desktop's expected output.
- **Local worktrees** (never push their commits): wt/walkc (v1), wt/walkc2 (v2 on research head), wt/rshead (research
  head).
- 02:56: np_probe_walkc done. Predicted: gcc present (the farm builds nextpnr), Python.h unknown. Measured: gcc 13.3.0,
  python3 3.12.3, /usr/include/python3.12/Python.h present. BUILD OK in the task's checkout, and the walk output equals
  the desktop's. Posted to FOR-RESEARCH.

