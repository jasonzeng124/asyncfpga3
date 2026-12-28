# The 2026-12-23 rewrite of PROGRAM.md: what it resolved and what it left out

Drafted by a reviewer agent from the old file (now PROGRAM-HISTORY.md), checked by the afpga session, which decided
the open calls listed under "Must decide" below; PROGRAM.md marks each with [afpga 12-23]. Not a required read.

# Conflicts in the old research/PROGRAM.md, and how the draft resolves them

Old file: `git show origin/claude/research:research/PROGRAM.md` as fetched 2026-12-23 ~02:00 UTC (2,381 lines, last
commit dae431972c). "L123" is a line of that file. Default rule: the newest dated section wins, unless a later section
explicitly restores an older value. Sections are cited by date and time, UTC.

## A. Conflicts resolved

### 1. Helper cap (research's own subagents)
- 11-05 (L2082-2084): at most 4 at a time (owner's setting of 11-07); "Wait for one to finish before starting another".
- 11-18 16:48 (L1579, L1592): up to 8 until 23:00 UTC 11-18, then at most 4.
- 11-20 15:00 (L1568): at most 2, "replaces every helper limit below". 11-29 04:15 (L1521): the 2 still holds.
- 12-03 02:30 (L1156): "PROGRAM allows 2". 12-03 18:15 (L1118): "One helper, not two".
- 12-03 23:00 (L916-917): the main session waits while a helper runs; ~30 tool calls an hour.
- 12-04 16:15 / 19:00 (L821, L844): "the one-helper slot".
- 12-21 21:20 (L684): "more than the usual one" while usage is spare.
- 12-22 01:20 (L583-585): the one-or-two / 30 calls / main-waits rules suspended until 17:00 UTC 12-22; L603 up to 10;
  steer 04:10 (L596) about 4; steer 09:10 (L587-590) about 8.
- 12-22 21:40 (L480-486): steer 12-23 01:46 "about 6 helpers" (was about 9, up to 10); the 01:20 suspension extended
  to 23:00 UTC 12-23.
- 12-22 22:10 (L391): "2 of the ~9 helpers" on speed-ups.
- 12-22 23:16 item 8 (L163): at most 10, about 6 until the usage steer says otherwise.
- **Draft:** about 6, at most 10, until 23:00 UTC 12-23; then the "usual" rules return: one or two helpers at most,
  ~30 tool calls an hour, the main session waits. **Why:** newest (21:40 steer of 01:46 and 23:16 item 8) for the
  temporary value; the return value is the list the 01:20 section says it suspends (L583-585), which 21:40 says stays
  suspended "until 23:00 UTC 12-23" (L485). 22:10's "2 of the ~9" is kept as "2 of the helpers" (see C.3).

### 2. Audit's subagents
- 12-22 21:40 (L490): "Audit may run up to 4 subagents". Steer 12-23 01:46 (L480): "audit at most 2 subagents".
- **Draft:** at most 2. **Why:** the steer is newer. Formal: no section sets a number; the draft says so.

### 3. Farm core ceiling
- 11-14 (L2047): "as many cpus as you want". 11-17 (L2044, L1590, L1736): 200. 11-29 22:21 (L1513; L1381 "share the
  400-core ceiling"): 400. 12-03 20:25 (L1080): 200. 12-21 21:20 (L665-666): 300; restated 12-22 01:20 (L606), 21:40
  (L494), 23:16 (L31).
- **Draft:** 300. **Why:** newest. Outside PROGRAM: `research/cluster/README.md` "Limits" (its L92) still says 200;
  the draft's peers section says section 3 wins. The README should be corrected.

### 4. Farm task time and splitting
- 11-29 20:07 (L1506-1510): limit 720 min (was 240); "Ask for what a task needs, up to time=720, rather than splitting
  work into resume parts".
- 12-10 18:05 (L751): set `time` to about three times what tasks of that kind took, not 720.
- 12-22 23:16 item 2 (L45-49): `time=` at 2-3x the measured maximum; tasks known to exceed 12 h split by form or round.
- **Draft:** limit 720; `time=` 2-3x the measured maximum; split tasks known to exceed 12 h. **Why:** newest; 23:16
  reverses 11-29's "rather than splitting" for tasks over the limit.

### 5. Usage target
- 12-03 18:15 (L1105, L1128): about 6 points a day for research until that week's reset; "If the week falls back to an
  even pace, the target goes away". 12-03 22:15 (L925): the target stands.
- 12-22 01:20 (L574-580, L636): ~100 % at 17:00 UTC 12-22; "After the reset the usual targets come back."
- 12-21 21:20 (L685): spare usage "does not change the usual targets after the weekly reset (Wed 12-23 23:00 UTC)".
- 12-22 21:40 (L476-482): ~90 % at 23:00 UTC 12-23, ~3 points an hour; research 86 points this week, audit 15.
- **Draft:** the 21:40 values until 23:00 UTC 12-23; after that "the usual targets", with the note that no number is
  restated for the new week and the last number was ~6 points a day (12-03). **Why:** newest for the temporary value;
  the 6-a-day number was set "until the reset" of the week of 12-03, so it is not clearly current (see C.1).

### 6. The headline speed method
- Goals (undated, L2290-2292): ns per loop iteration and transaction latency, means across seeds.
- 11-17 (L1659-1662): one table, ns per iteration vs Dynamatic's number.
- 11-29 04:15 (L1523-1529): both sides at the same corner (SLOW_MAX and the measured band).
- 11-30 17:4x (L1351-1352): run Dynamatic's clock "with the margin our lines carry, not at the last frequency that
  passed".
- 12-03 20:30 (L1049-1061): each design at its simulated GLS edge; one guard factor (1.155) cancels.
- 12-21 04:00 (L735): validation "both sides at the GLS edge, measured band, 4 seeds".
- 12-22 22:34 (L264-266): kernel-only time (GLS kernel window).
- 12-22 22:38 (L208-217): static timing both sides; "apply the same factor to Dynamatic's STA period"; keep both
  corners' columns.
- 12-22 22:47 (L174-176): corner-based sign-off is the headline; measured band a "typical silicon" column; "The extra
  1.155 / 8.5 % guard is then not needed on either side".
- **Draft:** kernel-only time (22:34), static timing (22:38), corner sign-off as the headline (22:47); SLOW_MAX column
  kept (22:38, not dropped by 22:47). **Why:** newest; 22:38 itself says it replaces the 12-03 20:30 method (L203).

### 7. The matched margin
- 12-03 20:30 (L1057-1059) and 12-22 22:38 (L214-216): the same guard factor on both sides (1.155 etc.).
- 12-22 22:47 (L175-176): the guard is not needed on either side; say what replaced it.
- **Draft:** 22:47. **Why:** newest. (Audit T270 ST2 in the journal, 12-23 01:22, examines the matched margin; under
  22:47 it is moot for the headline.)

### 8. The sign-off direction on our side (NOT resolved: carried as Open)
- 12-22 22:47 (L171-173): "the path that must be later is taken at that corner's MAX against the path that must be
  earlier at its MIN". The same section's Dynamatic sentence (L169-170) is the standard worst case (launch at max,
  capture at min).
- Journal 12-22 23:49: research decided the worst case (later at MIN, earlier at MAX), reading L172 as a slip. Audit
  T270 ST0 (journal 12-23 01:22) CONFIRMED that reading. `ASK OWNER` posted 12-23 01:22.
- **Draft:** quotes L171-173 verbatim, marks it Open with the ASK, and chooses no direction. **Why:** the rewrite
  decides nothing; this needs the owner's answer (or the afpga session's call). See "Must decide" below.

### 9. What decides a build or a race
- Goals (L2283-2289): the verification ladder (check.sh, every post-route audit, routed GLS on >= 4 seeds).
- 10-27 (L2179-2186, L2271-2277): rules are heuristics; once the GLS passes acceptance they never gate; a GLS failure
  always blocks.
- 11-15 (L1841-1848): a select link needs rule E (arrival) and H / I (hold) clean at both corners on >= 32 routes.
- 11-16 (L1786-1794): "Static rules are not gates"; the routed design simulated as the board runs it decides; report
  the fraction of draws passing.
- 12-01 (L1294-1311): a corner check now and then, "not a gate".
- 12-22 22:47 (L180-181): "The min / max check above is what decides a race"; race_mc and draws are diagnostics.
- 12-22 23:16 item 4 (L81-104): any nonzero audit exit is NOT CLEAN; rule J gates; the suite verdict becomes the static
  check at both corners; draws at the two sign-off vertices only.
- **Draft:** 22:47 + 23:16 item 4. Kept from older sections because nothing withdrew them: `toolchain.sh`,
  `fasm_equiv`, `ffmux_scan` required (11-16, L1796-1799); "A failing simulation always blocks" (11-15, L1866).
  **Why:** newest; the static check now gates, reversing 11-16's "static rules are not gates".

### 10. Shortening lines; who sets sizes
- 11-04 (L2138-2145): shrink matched delays to what the simulation proves.
- 11-16 (L1820-1822): sizes may be chosen by the simulation; shorten while the passing fraction stays at its ceiling.
- 11-17 (L1654-1658): sizes from one rule, checked by the draws.
- 12-22 22:38 (L212-213, L226-227): ours is never measured on lines trimmed by GLS below the static rule; "A line is
  never shortened on that basis" (ship / edge).
- 12-22 22:47 (L177): make sign-off the sizing rule's target.
- **Draft:** 22:38 + 22:47. **Why:** newest.

### 11. Edge searches
- 12-03 20:30 (L1071-1076): Dynamatic's and our GLS edges on all 38 kernels; every later flow version gets the table.
- 12-21 21:20 (L701-702), 12-22 01:20 (L619-620), 12-22 22:10 (L404-405): make edge searches cheaper.
- 12-22 22:38 (L222-228): edges stop being any speed figure; not filed for new kernels, forms or versions; M10 closed.
- **Draft:** 22:38. **Why:** newest.

### 12. Knobs
- 11-12 (L1987-1988): new cell variants opt-in, off by default. 11-14 (L1964): the `!=` loop test as an opt-in knob.
  11-17 (L1647-1649): one switch `BDC_AUTO=1`, unset byte-identical. 11-16 (L1800-1802): +META_INIT opt-in.
- 12-03 18:30 (L1091-1097): no opt-in, no opt-out; a knob lives only while its A/B runs.
- 12-22 21:55 (L470-471): a define is fine for the trial's A/B; if adopted, no knob.
- **Draft:** 12-03 18:30 + 12-22 21:55. +META_INIT kept as a diagnostic (the owner's explicit "make it no" is about
  the default, and it is not a fix). **Why:** newest.

### 13. Validation kernels and the suite
- 12-21 04:00 (L729-733): flow frozen; validation kernels never join suite_x4.sh, an A/B or an adoption rule; nothing is
  changed because of their results.
- 12-22 02:05 (L547-566): record the held-out table first, never re-score it; then the 21 join the suite; what they
  found is flow work.
- **Draft:** 02:05. **Why:** newest. Consistent with the journal holding step 4i (intrin) until the table is recorded.

### 14. How many kernels, routes and seeds per change
- Goals (L2286): >= 4 placer seeds. 10-25 (L2102): 8+ seeds for a default. 10-27 (L2272-2273): >= 8 seeds.
  11-14 (L2055-2058): "ask for 32" routes; a candidate as a distribution over >= 32 routes. 11-15 (L1842-1843): 32.
- 12-22 02:05, owner 02:00 (L531-541): per change only the kernels whose circuit changes; a sample by kind; the full
  suite only at a headline refresh.
- **Draft:** 02:05 for which kernels; the seed / route counts are NOT resolved and sit under "check status first".
  **Why:** 02:00 is about kernels, not seeds; the older counts were never withdrawn but current A/Bs use 4 seeds.

### 15. The simulator
- 12-21 21:20 (L691-698) and 12-21 22:37 (L645-660): CVC and a generated simulator, chosen by measurement; the bar
  first, then vvp leaves.
- 12-22 22:12 (L351-353): switch now; the bar's checks go on beside it.
- 12-22 22:12 (L374-375): shadow about 1 in 20, compared at full level. 12-22 23:16 item 5 (L112-113): shadows only
  from runs under ~10 s on the generator. 12-22 22:25 (L300-301): a DIFFERS that moves no outcome blocks nothing.
- **Draft:** 22:12 + 23:16 item 5 + 22:25. **Why:** newest; the journal records the switch landed 12-23 00:15.

### 16. Re-reading PROGRAM
- 11-18 (L1598): every two hours. 12-03 20:35 (L895-897): `git diff HEAD ...` at each wake and hourly.
  12-04 00:50 (L887-890): the `program_read` log check, which replaces 20:35's (it missed sections after a rebase).
- **Draft:** 12-04 00:50. **Why:** newest and explicitly a fix of 20:35.

### 17. Watchers
- An earlier "at most 3 hours" (cited at L1214-1215). 12-01 18:15 (L1214): 55 minutes. **Draft:** 55. **Why:** 12-01
  says it replaces the 3 hours.

### 18. Session cadence and toolchain set-up
- Budget (L2307): "One session starts per day (owner, 2026-10-29)". Each session step 3 (L2323):
  `cloud/setup-toolchain.sh`.
- 11-17 (L1610-1613, L1621-1624): the cluster wrapper starts a new session the moment one ends; no setup-toolchain.
- **Draft:** 11-17. **Why:** newer, and describes how the bot runs now.

### 19. Frontend availability
- Goals (L2300-2303): Dynamatic not built here, build it only as a background job. 11-17 (L1664-1667): `ASK: frontend
  output`. 11-17 (L1727-1734): run the frontend yourself; "No ASK is needed for a new kernel any more".
- **Draft:** drops both (no longer a constraint). **Why:** 11-17 L1727-1734 is newest; the wrapper sets the link.

### 20. The board
- 10-25 (L2097-2100): no board for a long time. 11-29 04:15 (L1531): the board runs again.
- 11-30 (L1321-1324): keep the queue full; a standing idle list. 12-22 23:16 item 7 (L153-155): no repeats of I1 / I2
  until something can move the operating point (journal 12-23 00:10: "RUN ORDER NOW" replaces the idle list).
- **Draft:** 11-29 04:15 and 23:16 item 7. **Why:** newest.

### 21. "The die moved 7.7 %"
- 11-29 04:15 (L1536-1537) and 11-29 20:30 (L1461, L1491-1495): the die's operating point moved 7.7 %.
- 12-22 23:16 item 7 (L152-154): whether that was the die or the host's clock is open; correct the line.
- **Draft:** the 7.7 % claim is not carried; FCLK0 in the ring window is an open item. **Why:** newest.

### 22. The decoupled latch controller
- Done section (L2076-2077): "the decoupled controller buys nothing". 11-29 20:30 (L1471): parked.
- 12-22 21:55 (L444-446): "you can try it"; no longer parked.
- **Draft:** a trial, open item 12. **Why:** newest.

### 23. Two-phase
- Goals (L2296-2297): "two-phase links (bd_mlink.v)" listed as a speed lead. 11-12 (L1904): no two-phase rewrite.
  12-04 16:15 (L825-826): a test only; adopting anything is the owner's call.
- **Draft:** 11-12 + 12-04 16:15. **Why:** newer than the Goals list.

### 24. xorshift at 15 ns
- 11-12 (L1900-1906): FIRST; the owner wants a harder push. 11-17 (L1672-1674): the target stands, via the automatic
  path. 11-19 (L1675-1679): "just arbitrary", a yardstick. 12-03 22:00 (L941): working target, no kernel worse than
  1.5x.
- **Draft:** 11-19 + 12-03 22:00. **Why:** newest.

### 25. Which lead is "first"
- 10-27 (L2174-2175) THE priority, the board-fidelity GLS; 11-01 (L2167) the gcd target before other leads; 11-12
  (L1900) xorshift FIRST; 11-17 (L1644) the automatic path first; 11-17 17:15 (L1738) "First: where does the board sit";
  11-29 22:45 (L1389-1390) nextpnr first; 11-29 23:00 nextpnr moved to npnr; 12-03 21:40 (L946) single-loop collatz
  "the next big item"; later orders in 12-03 23:00, 12-04, 12-06, 12-21, 12-22 21:40 (L491-493) and 23:16.
- **Draft:** section 5 follows the newest sections' own words ("NOW", "before the table ships", "today", "now");
  older "first" leads are finished or superseded (DROPPED.md). **Why:** newest; no explicit cross-section order exists,
  so the order is the draft's reading of those words, stated in the file.

### 26. Dynamatic's forms and input
- 12-03 20:30 (L1062-1064): same input, or both without it. 12-04 16:00 (L870-872): Dynamatic on its rolled input and on
  the same unrolled input, both columns. 12-22 23:16 item 3 (L53-58): the same menu of forms including the rolled C,
  each side its best per kernel.
- **Draft:** 23:16, plus 12-03's same-input rule (compatible). **Why:** newest.

### 27. Reading formal's answers
- 11-15 (L1892): at session start and every two hours. 12-02 (L1188-1199): formal on call; answers in
  `formal/FOR-RESEARCH.md`. **Draft:** read at session start. **Why:** on call replaces the running bot.

### 28. Asking questions
- File head (L3-4): "Nobody will answer questions". 12-22 02:00 (L514-524): `ASK OWNER:` for ambiguous decisions;
  12-22 22:34 (L275-276): measurement fixes are not ambiguous. **Draft:** 02:00 + 22:34. **Why:** 02:00 amends L3-4.

### 29. Storage
- 12-02 (L1178-1186), 12-07 (L757-768), 12-22 23:16 item 1 (L13-26): consistent; merged. 12-07's "Today you are
  fine" (L765) is a one-off and was dropped.

## B. Places where the draft keeps the PROGRAM's text although the journal or audit points elsewhere

- **Audit exit gate** (23:16 item 4, L83-84: "Any nonzero audit exit makes the route NOT CLEAN"). Journal 12-22 23:49:
  read literally it fails every route (tighten exits 1 on all 12 corpus rounds; skew exits 1 on "VIOLATED +0"), so
  research uses exit >= 2 as the gate and lets rows decide exit 1. Draft: PROGRAM text in 4.3, the journal's reading
  under "check status first".
- **Dynamatic's nextpnr binary** (23:16 item 3, L63-65: route with npnr_a18 after checking the async patches do nothing
  to a clocked netlist). Journal 12-23 00:29: a18 changes Dynamatic's routes (0.944 / 0.957 of the 6e5d period); flow
  v32 pins npnr_a21 (journal 12-23 00:08-00:09). Draft: PROGRAM text in 4.2, the facts under "check status first".
- **Clock uncertainty** (22:47 L170; 23:16 L73-74: "the value from the PS7 FCLK constraints, stated"). Audit T270 ST18
  (journal 12-23 01:22): 3 % of P (AMD AR 56156), as a separate factor. Draft: PROGRAM text.

## C. Items I was unsure were still current, and what I did

1. "A failing simulation always blocks" (11-15, L1866; 10-27, L2277) beside 22:47's "draws are diagnostics": kept,
   because no section withdraws it and 22:20 (L341-342) says the GLS judge still checks every route.
2. +META_INIT as an opt-in diagnostic (11-16, L1800-1802): kept as a diagnostic, not a knob.
3. "2 of the ~9 helpers" on speed-ups (22:10, L391) now that the cap is about 6: kept as "2 of the helpers".
4. The usage number after the 12-23 reset: not restated anywhere; the draft says so (see A.5).
5. The draft PR `claude/research -> main` (Landing work, L2352-2353) beside "the afpga session merges into main"
   (11-29 20:30, L1472-1474): both kept.
6. Seed and route counts (A.14): under "check status first".
7. Older open leads I could not confirm finished in the journal, all under "check status first": the arbiter tree's
   fe_unroll follow-up (12-06); memory ordering steps 2-3 (12-03 23:00); a general stage-assignment pass and Fast Token
   Delivery as a Dynamatic column (12-03 21:40; the journal has no FTD entry); steer / merge instead of select (12-01);
   timing parts and Dynamatic circuits on the board (11-30); FLOW-PARTS.md merges (12-03 03:00); the audit's 10-27 open
   defects and the bd_prims_sim corner fix.
8. Credit-based sharing "matters only if we compare area" (12-03 21:40, L986-987), and 22:47 (L184) now adds an area
   column: listed under "check status first", not turned into work.
9. Pipelining across calls (22:47, L188-192) beside 11-01's note (L2168-2169) that the gcd kernel reorders pipelined
   pairs and "the board harnesses must stay sequential": the 11-01 note was dropped as history; a pipelined bench
   must still match results to calls, which the 22:47 work will meet. Flagged, not added.
10. The farm's "30 minutes to `submitted`, else the runner is down" (11-14, L2059-2061): dropped; requests now wait for
    room by design (cluster README) and are submitted in parts (23:16 item 2).
11. The afpga session's 22:44 / 22:45 additions inside the owner's 22:38 section (DSP holes, best clock, assumption
    sweep): treated as standing, since they sit in an owner section and answer his question.
12. The 12-03 22:00 phrase "The original goal is met: the flow works on silicon" is the afpga session's text in that
    section, not the owner's: the draft states it without quote marks.
13. Section 1's one-sentence project description comes from the rewrite brief, not from a dated section; it is
    descriptive only.

## Must decide (for the afpga session, not decided in the draft)
- The sign-off direction on our side (A.8): relay the owner's answer, or correct L172's sentence if he confirms a slip.
- The audit exit gate wording (B, first item): adopt the journal's exit >= 2 reading or keep "any nonzero".
- Which nextpnr binary Dynamatic is routed with for the table (a18, a21, or the 6e5d image), given the journal facts.
- Clock uncertainty: PS7 FCLK constraints (PROGRAM) or 3 % of P (audit ST18).
- The usage target and helper cap for the week starting 23:00 UTC 12-23.
- Whether the 32-route / 8-seed rules still hold.
- Fix `research/cluster/README.md` "Limits" (says 200 cores).


# Left out of the current-state PROGRAM.md, with the reason

One line per old section (by its heading line in the old file) or per item inside a kept section. "Kept" sections are
listed only for the parts that were dropped. Journal times are the research journal's progress notes (UTC).

## Items dropped from sections that are otherwise kept
- L7 23:16 item 1, "Done by me at 23:10-23:15" (task logs deleted, object store repacked): one-off event.
- L7 23:16 item 1, research/data/suite/resume/ as .tar.xz: finished (journal 12-22 23:40); the general rule is kept.
- L7 23:16 item 2, how the runner's parts submission works and the 00:28 withdrawal fix: one-off event (the withdrawal
  behaviour is kept in Peers, "Farm").
- L7 23:16 item 2, withdraw ruleval_v3 and ruleval_v8, re-file ruleval_v8s: finished (journal 23:38, 00:30).
- L7 23:16 item 2, land the switch chain, the x8 landing and v32: finished (journal 12-22 23:49, 12-23 00:08-00:15).
- L7 23:16 item 3, "Stale: the SLOW_MAX column is from v25": one-off note, covered by the re-based table.
- L7 23:16 item 3, x8's gain split and the unroll8/README RESULT correction: finished (journal 00:08); the rule
  "report progress on ours alone" is kept.
- L7 23:16 item 4, "kwin: take run 1's window": finished (kwin landed, journal 01:20).
- L7 23:16 item 5, the 1-in-20 shadow under ~10 s: landed with switch_land (journal 00:15); the rule is kept in 4.5.
- L7 23:16 item 7, fix BOARD-QUEUE (70b then 70, supersede 73b s3/s4 and 71, headline38/README lines): finished
  (journal 00:10, 01:46); the board work still open is kept as item 9.
- L7 23:16 item 7, correct SIM-VS-BOARD rows 1 and 10: finished (journal 01:46).
- L7 23:16 item 8, "I am rewriting it": this rewrite; the helper line is kept in limits.
- L166 22:47, the journal reference 16378 on calls not pipelined: history only.
- L197 22:38, the first estimate (0.66 / 0.57 / 0.782; fold64 1.670 -> 0.87): history only, to be recomputed.
- L197 22:38, "Re-time now" filing details: in progress (kwin_ship filed, journal 01:20); kept as open item 3.
- L258 22:34, "Do not wait for a refresh; the bench change rides tonight's generator switch": finished (kwin landed,
  journal 01:20).
- L303 22:20, the profiles' numbers and the list of Python tools: history only; "research's helper rulepar turns to
  this": finished (SPEC v1 and a 22-round corpus, journal 01:20-01:22).
- L349 22:12, "Land the held chain today, in order" and the md5 re-cut: finished (journal 00:15).
- L349 22:12, gensuite_x2c / x2r / x2a and gendyn_a1 / a2 / v finish and are judged (genbar): finished (journal 00:24);
  the shadow and stamps are kept.
- L349 22:12, the census numbers (139 / 139, 175 / 175) and the expected 44-58x gain: history only.
- L349 22:12, "The routed-file cache lands with the switch or right after": superseded by open item 6.
- L382 22:10, open item 2 (the rule in Python, incremental and parallel): superseded by 22:20 (the rule in C++).
- L382 22:10, item 4 (edge_task idle cores, earlystop): earlystop landed (journal 00:15); edges are no longer a speed
  figure (22:38).
- L382 22:10, item 5's 22:20 measurement (prime's resume): history; the checkpoint item is kept in open item 7.
- L417 22:05, the cache's design detail (what is cached, fill, retention): left to the history pointer in open item 6.
- L442 21:55, September's and November's details: left to the history pointer in open item 12.
- L474 21:40, the list of candidates to call audit and formal on: one-off (called, journal 21:48).
- L474 21:40, "The decoupled-controller ASK OWNER (16:07) is answered": one-off.
- L474 21:40, "I read the bar and steer here about every 5 h (next ~03:00 UTC)": superseded by the steer's own times
  (03:10, 09:10, 19:10).
- L529 02:05, the partial held-out numbers (1.742 over 13 kernels, PREDICTION 0.90 failed): history only.
- L529 02:05, "Today, only add to validation/README.md a short list of the public sources still unused": finished
  (journal 12-22 02:17, "the reserved list of unused public kernels").
- L928 12-03 22:00, the list of tight loops at 2.2-2.8x and "Today's farm was mostly tuning-shaped": history only.
- L1188 12-02, the item 50 example: history only.
- L1200 12-02, the bench-clock example (v16's 83 MHz misses, npnr's report fix): history only.
- L1208 12-01 18:15, the prompt-cache cost arithmetic: history only (the 55-minute rule is kept).
- L1224 12-01, the 11-29 / 11-30 session statistics: history only (the habits are kept).
- L1251 11-30, "Low usage mode ended early": one-off.
- L1384 11-29 22:45, the in-flight list (v14 parts, v14fc8, v14st2, sibb, v15): finished, history only.
- L1384 11-29 22:45, the nextpnr angles: moved to the npnr bot (11-29 23:00).
- L1423 11-29 20:30, item 1 (nextpnr aimed at async circuits): moved to the npnr bot (11-29 23:00).
- L1423 11-29 20:30, item 2's "Measured so far" list: history only.
- L1423 11-29 20:30, item 4 parked list: the decoupled controller is unparked (12-22 21:55); the gcd bitstream proof
  stays parked and is formal's.
- L1423 11-29 20:30, item 5's "Done 2026-11-29 20:05" and main's caveat list: history only (keeping caveats current is
  kept).
- L1423 11-29 20:30, item 7 "Make it fail on purpose" (margin ladders): finished (items 54 / 55 ladders, cited in the
  11-30 section, L1347-1348).
- L1423 11-29 20:30, the fork's name and where it is pushed: dropped (a user name; the afpga session pushes it).
- L1423 11-29 20:30, item 6's 400-core ceiling: superseded by 12-21 21:20 (300).
- L1540 11-18, "First: build the automatic column with the rewrites off": finished long ago (the automatic path is
  the flow); the no-kernel-list rule and T161's counting rule are kept.
- L1626 11-17, the `BDC_AUTO=1` switch and "unset byte-identical": superseded by fixes-are-just-fixed (12-03 18:30).
- L1626 11-17, items 2-6 (one sizing rule instead of factors, the six-kernel table, the farm for the automatic flow,
  ideas): superseded by 12-22 22:38 / 22:47 or finished; history only.
- L1696 11-17, the shapes list and "About ten kernels first": finished (37 headline kernels, 21 validation, ~165
  fixtures in the journal).
- L1696 11-17, how to run the frontend (the dynamatic link): dropped; the wrapper does it since the next job (L1732).
- L1779 11-16, "fraction of draws that return the right answers" as the result: superseded by 12-22 22:47 (draws are
  diagnostics).
- L1779 11-16, "Sizes may be chosen by this simulation": superseded by 12-22 22:38 / 22:47.
- L1779 11-16, the August board builds comparison (xorshift 47.66, ...): finished (SIM-VS-BOARD.md).
- L1779 11-16, formal's simx running the same draws: superseded by formal on call (12-02).
- L1830 11-15, the select rule's withdrawal and its two checks on >= 32 routes: superseded by 12-22 22:47 / 23:16 item 4
  (sign-off decides each race); the principle is kept.
- L1830 11-15, "Find the others" (table of never / always rules): one-off task from 11-15, history only.
- L1871 11-15, formal's first-job list (item 27's route, collatz items 25 / 26, xf2_1): one-off, history only.
- L2079 11-05, "at most 4 at a time" and "Wait for one to finish before starting another": superseded by 12-22 limits.
- L2079 11-05, "The limit on progress is now memory and disk, not usage": history only (free / df check kept).
- L2279 Goals, the verification ladder: superseded by 12-22 22:47 / 23:16 item 4.
- L2279 Goals, goal 2's lead list (rule E blocks tightening, enable replication, launch selection, rloc_stamp, gcd's
  RTZ tail, two-phase links): history only; superseded by 12-03 22:00 (structure), 11-29 22:45 (big gains) and 11-12
  (four-phase).
- L2279 Goals, goal 3's "Dynamatic is not built in this sandbox": superseded by 11-17 (L1727-1734).
- L2305 Budget, "One session starts per day (owner, 2026-10-29)": superseded by the cluster wrapper (11-17).
- L2315 Each session, step 3 `cloud/setup-toolchain.sh` and step 6's wording: superseded for cluster sessions (11-17);
  the rest is kept in section 8.
- L2350 Landing work, the names in "never delete or rewrite ... history": kept as "anyone else's history" (no names in
  a public file).
- L2358 audit section, the 10-27 corner misreading's examples (BD_T_RISE 56 / BD_T_FALL 124 etc.): history; the fix
  and the open defects are under "check status first", the corner rule is kept in 4.3.

## Whole sections dropped
- L571 Owner 12-22 01:20 (use the rest of the week by 17:00 UTC): expired at 17:00 UTC 12-22, superseded by 12-22 21:40;
  only its list of suspended rules is kept, as the "usual" rules that return after 23:00 UTC 12-23.
- L638 Owner 12-21 22:37 (build the compiled simulator): finished, the generator switch landed (journal 12-23 00:15);
  the CVC choice is superseded by 12-22 22:12.
- L662 Owner 12-21 21:20 (make long-running programs faster): superseded by 12-22 22:10 / 22:12 / 22:20; the 300-core
  ceiling and the bar are kept; the phase table is history.
- L709 Owner 12-21 04:00 (validation kernels): the method's measurement (GLS edge) superseded by 12-22 22:38, the
  "never join" rule by 12-22 02:05; the held-out record rule is kept through 02:05.
- L770 Owner 12-06 03:50 (chain arbiters): built (journal 12-06 04:15, "the arbiter tree ... built, RTL 9 / 9"); its
  follow-up is under "check status first".
- L790 12-05 08:45 (board item for the memory-port fix): one-off; the item ran (item 67, a record per BOARD-QUEUE's
  RUN ORDER NOW, journal 12-23 00:10).
- L803 Owner 12-04 19:00 (take the harness out of the GLS): finished (gsplit; gsplitval_61 passed 61 / 61, journal
  12-05 04:46).
- L823 Owner 12-04 16:15 (two-phase test): finished (journal 12-05 02:28: 11.47 ns, 1.20x four-phase); "adopting is
  the owner's call" is kept.
- L847 Owner 12-04 16:00 (unroll): finished (counted loops adopted; predicated K = 4 / K = 8 forms shipped, journal
  12-16 07:12; x8 landed 12-22 23:49); its fairness item superseded by 12-22 23:16 item 3.
- L877 12-04 00:50 (missed five sections): the five-section read is a one-off; the re-read check is kept.
- L892 12-03 20:35 (re-read when it changes): superseded by 12-04 00:50.
- L899 Usage 12-03 23:00: numbers are history; its habits are kept (fan-outs to the farm, main waits, ~30 calls).
- L921 Owner 12-03 22:15 (usage target stands): its number (6 a day) belonged to that week; noted in limits.
- L946 Owner 12-03 21:40 (single-loop collatz): finished (journal 12-04; result quoted in the 12-04 16:00 section);
  the stage-assignment pass and FTD are under "check status first"; "Speculation is out" is kept.
- L990 Owner 12-03 23:00 (memory ordering): step 1 finished (memorder README, cited 12-06); steps 2-3 under "check
  status first".
- L1023 Owner 12-03 20:35 (make the simulation fast): superseded by 12-21 21:20, 12-21 22:37 and 12-22 22:12.
- L1044 Owner 12-03 20:30 (Dynamatic comparison at simulated edges): the headline method superseded by 12-22 22:38 /
  22:47; the same-input rule and "silicon checks the model" are kept; the 38-kernel edge task is finished (headline38).
- L1078 Owner 12-03 20:25 (200 cores): superseded by 12-21 21:20 (300).
- L1100 Usage 12-03 18:15: the 6-a-day target expired with that week; its habits are kept.
- L1130 Owner 12-03 03:00 (nextpnr imports delay sizing): superseded by 12-22 22:20 (C++ sizing with npnr); "modify the
  stack" is kept; FLOW-PARTS.md under "check status first".
- L1152 Owner 12-03 02:30 (unrolling rewrites): the unrolling lead is finished (unroll adopted); rewrites in general
  and formal's proofs are kept.
- L1178 12-02 (scratch file share): the list of old state folders is a one-off; the retention rule is kept.
- L1269 Owner 12-01 (steer / merge): under "check status first" (step 4f, adopted 12-22, is a frontend if-conversion,
  the other direction).
- L1294 Owner 12-01 (occasional corner check): superseded by 12-22 22:47 (sign-off at both corners); dieshift.sh was
  run (journal 12-01).
- L1313 Owner 11-30 17:3x: the margin and no-overfit orders are kept; "keep the queue full" / the idle list superseded
  by 12-22 23:16 item 7; timing parts and Dynamatic on the board under "check status first".
- L1354 Owner 11-29 23:00 (npnr bot): kept in Peers; "finish the crit-file test" is a one-off; the 400-core sharing
  superseded by 300.
- L1519 11-29 04:15 (resumed): the same-corner restatement superseded by 12-22 22:38 / 22:47; item 36 and the 7.7 %
  results are history (7.7 % disputed by 12-22 23:16 item 7); "the board runs again" kept in Peers.
- L1566 Quota 11-20 15:00 (2 subagents): superseded by 12-03 18:15 and 12-22 21:40.
- L1573 Quota 11-18 16:48 (full allowance until the reset): one-off; its 8-lead list is history.
- L1600 11-17 (bot on the cluster): job dates and the cloud-session handover are one-offs (cloud routines are off);
  "the wrapper tells each session when its job ends" and the toolchain difference are kept.
- L1738 11-17 17:15 (where the board sits in the band): finished (SIM-VS-BOARD.md; item 36 measured CARRY4 / F7, 11-29).
- L1763 11-17 (paths no vector can reach; preload): superseded by 12-22 22:38 (static timing over all paths).
- L1900 Owner 11-12 (xorshift at 15 ns): superseded by 11-19 (yardstick) and 12-03 22:00 (1.5x target); the four-phase
  and full-range rules are kept; the `!=` loop test was taken up (indvars, journal 11-30).
- L2015 Owner 11-15 (collatz delay accounting): finished (itercost; the 12-01 breakdown is cited in 12-03 21:40).
- L2042 Owner 11-14 (the farm): "read the cluster README" kept; the 32-route rule under "check status first"; the
  30-minute runner-down rule and farm_check are stale / one-off.
- L2065 Done (kept for the record): history only.
- L2095 Owner 10-25 (no board): superseded by 11-29 04:15; negative controls are kept.
- L2112 Owner 11-04 (now that ring128 matches): finished (acceptance) or superseded (shrinking by simulation, 12-22
  22:38).
- L2153 Owner 11-01 (full-width gcd target for formal): superseded; the gcd bitstream proof is parked (11-29 20:30).
- L2172 Owner 10-27 (board-fidelity GLS): finished per 11-04 ("every runnable hard acceptance item matches"); its
  rules-as-heuristics stance is superseded by 12-22 22:47.
