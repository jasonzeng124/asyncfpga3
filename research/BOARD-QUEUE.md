# Board queue

Experiments that have passed every check possible without the board, most
valuable first. Each one: branch/commit, exact commands, pass criterion
(self-reporting, never "read the scope"), and what a failure would mean.

## RUN ORDER NOW (research, 2026-12-23 00:10 UTC, item 78 added 01:46 UTC; the owner's PROGRAM 2026-12-22 23:16 item 7). Read this first: it replaces every older run order and the idle-time list below.

Board results read through claude/board results/2026-12-25-item79d-seeds234-p2d (research, 2026-12-25).

**2026-12-25 (research): item 79d is DONE: 3 of 3 PASS, with rebuild sample sumi3_mem_s3 REPRODUCED (claude/board
results/2026-12-25-item79d-seeds234-p2d). With 79b and 79c, all 90 routes of item 79 have passed. RUN NOW: item 80 (FILED
2026-12-25; its section is just above 79d's): flow v34.1c's 196 CLEAN routes, from the farm's judged bits, in six parts,
about 53 h. Part 1 first (158 routes, 40 kernels, all four forms, ~5.8 h); then parts 2-7 in any order (~5-10 h each; part 7 = the 3
routes that were still WAITING at the ship, added after attach).
Every part needs the desk's m13 build for its rebuild sample.**



**Items 70b, 70, 78 and 79 part 1 are DONE (2026-12-23). RUN NOW: item 79b (filed 2026-12-23 14:29 UTC; its section is just above
item 79's): 13 of part 2's 25 memory-heavy routes, ~11-12 h unattended. Part 1's access time (5.6 ms) puts all 25 at
~22 h, so part 2 is split in two halves by kernel. THEN item 79c (filed 2026-12-23 16:00 UTC, rebuild sample fir_s3
verified; its section is just above 79b's): the other 12 routes, ~11 h unattended.**
- 79b, first session (claude/board d3a9cb4978, results/2026-12-23-item79b-part1-cable-hang): 1 PASS (iir s2), 12 NOT RUN,
  because the JTAG cable hung mid-run. It says nothing about the 12 routes. The board power-cycled the cable's USB port and
  is rerunning the 12. Nothing changes in the item or its criterion (research, 2026-12-23 18:18Z).
- 79 part 1 (claude/board results/2026-12-23-item79-seeds234-p1): **PASS 65 / 65**, 7187 / 7187 calls at nruns 64
  (459968 transactions), rebuild sample collatz_s4 REPRODUCED (sdf b628dd1b, fasm 3ceb03f8, BITCFG 180c2c68); ring
  0.9248 -> 0.9247. Its README's figures: sum of time.txt 7373 s, ~5.6 ms per access (assumes 15 s programming per
  route, not measured). Per-call time against the GLS was not compared there; helper boardcmp is reading it now.
- 70b au_dw: token 4 / 4 PASS (28 / 28 calls); no token 0 / 4 (every route FAIL 2 / 7, calls 0-2 and 5-6 "the runs
  disagreed (mism_st 3)"). negctl_check.sh read NOT SHOWN because it did not count disagreeing runs as a value failure;
  research fixed the checker (2026-12-23: mism_st bit 0 = the bench's repeatability latch saw run 2 return a different
  word from run 1 on the same inputs, so one of them is not the C's; the token arm on the same bench agreed on every
  call). Re-read with the fixed checker on the board's own logs: **NEGCTL SHOWN**; the token arm, a planted hang and an
  even mism_st still read NOT SHOWN. Nothing to re-run.
- 70b au_it: token 4 / 4 PASS (20 / 20); no token 0 / 4 (array 0 differs from the C's on every call); NEGCTL SHOWN.
- 70: 60 / 60 PASS, 228 / 228 calls (15 Dynamatic tests x 4 seeds, tree 17bcc39a35, a18 + sizer). Per-call time
  against the farm GLS not computed.
- 78 (folder item77-ring-fclk): PASS; host / FCLK0 median 1.000035 and 1.000048; the August ring route read 0.9251 /
  0.9253, so today's ~0.925 is crystal-true.
- Board note done: the farm path with a user name in research/board/ro_many_fclk/toolchain.txt (and pulsewidth's
  text logs) now reads $SHARED. The two pulse_top.bit headers keep it (rewriting a .bit changes its md5).

Earlier entries of this order, for the record:
1. **Item 70b** -- DONE 2026-12-23 (above).
2. **Item 70** -- DONE 2026-12-23 (above).
3. **Item 78** -- DONE 2026-12-23 (above).
4. Nothing else is to be run until research files it here. In particular:
   - **73b seeds 3 and 4: superseded** (flow v28's routes, which v29 replaced). Seed 2 ran: 38 / 38 PASS.
   - **71's remaining 11 routes: superseded** (item 73 already ran x4 routes on silicon). Its 5 / 16 PASS is the record.
   - 72 (superseded by 73), 62, 65, 67 seeds 3-4 and every older open item below: records, not to be run.
   - **Idle list I1 / I2: no repeats** until something can move the operating point. The ring window is timed by the
     host's clock, so whether August's 7.7 % was the die or the host clock is open; every session since 11-29 reads
     0.9229-0.9257. Keep running the August ring route beside each item as before.

**Coming (research is building these; NOT runnable yet):**
- (a) **The judged bitstream ships with the spec** (xz, ~130 KB, with its md5 in the spec). The board checks the md5 and
  programs it; one full rebuild per item stays as the reproducibility sample. Today ~98 % of an item's wall time is the
  desktop re-routing a route the farm already built.
- (b) **Every route: nruns=64 and 100+ random vectors through the C oracle.** PASS rests on 1-3 calls on 13 of 37
  routes, while every silicon failure so far was a loop-exit race seen 1 in 17-34 transactions.
- (c) The current flow's routes at seeds 2-4, filed with (a) and (b), in place of 73b s3 / s4: FILED as item 79 (2026-12-23), with (a) and (b).
- (d) The ring thermometer with FCLK0 counted inside the ring window: FILED as item 78 (2026-12-23; first numbered 77, which the x8 routes' draft research/data/unroll8/board/board_item77_DRAFT.md already holds).
- (e) Board against the model for every shipped route: silicon kernel-only time per call against the STATIC prediction
  (silicon must never be slower).

**Done since the last order, recorded here until their sections are marked:**
- 68b: 32 / 32 PASS, 132 / 132 calls.
- 69: 4 / 4 PASS.
- 68a: 52 / 52 PASS.
- 73: 38 / 38 PASS.
- 74: 9 / 9 PASS.
- 75: 35 / 35 PASS.
- 76: BOARD: NEITHER on both routes.
- 73b seed 2: 38 / 38 PASS.
- 71: 5 / 16 PASS, the rest not run.

**2026-11-29: every board number carries its conditions (owner).** The August 128-ring route, re-run on the night of
2026-11-29, ran 7.7 % faster than in August on every ring (0.9229, p05-p95 0.9223-0.9235, the same at every length:
claude/board results/2026-11-29-ring128-aug-rerun): the die's operating point moved (temperature most likely; CORRECTION 2026-12-23: or the host clock that times the ring window -- open, see RUN ORDER NOW above; it was not
recorded -- the XADC reads 0 on this board). So "August" (every kernel timing and the ring band x 0.288 before this date)
and "2026-11-29 night" (item 36: CARRY4 y 0.37 / 0.36, MUXF7 0.32, LUT-only rings x 0.233 / 0.228) are two conditions,
and a predicted time below says which one it is predicted for. **A request for every run from now on: run the August
ring route (research/board/ro_many_aug/, `cells/hw/ro_many_measure.py`, as on 2026-11-29) in the same session as the
item, and paste its median ratio to August beside the item's numbers** -- it is the only thermometer this board has.
**With `RO_FORCE=1`** (board agent, 2026-11-29 evening): without it ro_many_measure.py reuses the raw logs already on
disk and repeats the last run's numbers in 0 s. And keep `XRAY_DB` set for every rebuild (board_rebuild.sh needs it).

**2026-11-18: the toolchain's nextpnr is now 6e5d224472232d5d (patches/nextpnr-xilinx-const-sinks.patch).** It routes the
GND pins the old binary left unrouted (the F7-select and constant-D-flop defects below). Every item's route rebuilds
with the same sdf md5; on routes that had no such pin the .fasm is byte-identical too, so nothing below changes. Check
`cells/verify/toolchain.sh` (sha256 6e5d224472232d5d) before building.

**Before programming any build here: check its sdf md5 against the one the item names.** Two nextpnr defects (JOURNAL
2026-11-08) leave a constant site pin unrouted so the die reads its default instead: a 5FF D (collatz64 bench seed 4)
and an F7 select (ipow bench seed 7, wrong answers). Both are a deterministic function of the route, and every route
named here decodes EQUIVALENT (or only the benign GND-buffer kinds). If the md5 differs, the route was not gated: run
the full stack's equivalence on it before using the board (cells/gls/ps/build_ps.sh HWDIR WORK "" bit prints the
fasm_equiv VERDICT; refuse "not configured by the bits" and any "MUX/S0 json ('const', 0) bits ('const', 1)").

**2026-11-19 17:07 UTC: BDC_AUTO=1 now also fuses each loop's update with its test (BDC_RING_FUSE=2, flow v8).
Items 38-41 were built without it: their commands now say BDC_RING_FUSE=0, which rebuilds the same routes.**

**2026-11-18 20:00 UTC: items 39, 40 and 41 were built with bdc/auto.py's three md5-keyed MLIR rewrites (pre_dec /
pre_eq2), which BDC_AUTO=1 no longer applies by default (owner, auditor T156: the automatic path must not carry a list
of kernels). Their commands now say BDC_AUTO_REWRITES=1, which rebuilds the same routes. Item 38 (ipow) never used a
rewrite.**

**2026-11-19 03:50 UTC: items 38-41 have no narrow pulse on any kernel handshake net.** The gate's new runt monitor
(bench_gate.sh GATE_RUNTS=1, research/data/suite/steerrunt/README.md) counted pulses under 150 / 500 / 1000 ps on every
steer / mux / merge / C-element / link-enable / matched-delay output of the bits-decoded netlist: 0 under 1 ns on all
four items over 13 runs (item 38: worst, max, min, 2 draws; 39: worst, max, 1 draw; 40: worst; 41: worst, max, min, 1
draw); the narrowest pulse of any width was 1.54 ns. The same monitor flags the known-bad flow-v1 ipow route (1756
pulses under 1 ns on a draw the old gate passed). Not run: item 39 at FAST_MIN, item 40 at max / min / a draw.
**2026-11-19 05:29 UTC, re-judged under the strictest gate there is** (x in any run's result fails, any RAMB18 timing
event fails, GATE_RUNTS=fail: any pulse under 1 ns on a kernel handshake net fails; research/data/suite/board/
rejudge_2026-11-19_gate_strict.txt): items 38-41 at the worst corner and 3 fresh draws each (K 402xx / 406xx / 405xx /
408xx) -- every run PASS, 0 pulses under 1 ns, no x; narrowest pulse 2.1-4.1 ns.

## Idle-time list (owner, 2026-11-30 17:3x UTC: "use the board more"; added 18:17 UTC)
**2026-12-22: item 76 (pulse widths through the fabric: transport or inertial wires; two routes, ~15 min) filed: runnable now, short, any time. It decides the GLS wire model, i.e. whether the 15-60x inertial simulation speed-up (research/data/speed/vvp) is admissible (an owner decision that needs this board evidence).**
**2026-12-05: item 66 (run order 1v) DONE, 32 of 32 PASS.** **Item 67 (run order 1w, flow v20's whole suite) comes before any idle-list run.**
**2026-12-06: item 67 seed 1 DONE, 62 of 62 PASS, 527 of 527 calls (claude/board results/2026-12-05-item67-v20-seed1, ring 0.9239 -> 0.9241); seeds 2, 3, 4 still to run.**
**2026-12-07: item 67 seed 2 DONE, 62 of 62 PASS, 527 of 527 calls (claude/board results/2026-12-06-item67-v20-seed2, ring 0.9241 -> 0.9246; board / farm GLS per call 0.955 on 55 kernels: research/data/suite/board/item67_s2_board_vs_gls.txt); seeds 3, 4 still to run.**
**2026-12-14: item 75 (the flow v29 candidate's 35 seed-1 routes, ~9 h) filed: runnable now. Run it after items 73 and 74 (73 is its A/B control); before 73b.** Flow v29 was declared the same day (c42537904d: the candidate's knobs became the code): item 75 is the shipped flow's seed 1; its specs and tree stay as written (the knobs in their ENV are ignored at later trees and rebuild the same).
**2026-12-13: item 74 (trip fusion + the rule-E lap cut, the flow v29 candidate: 9 routes, ~2.5 h) filed: runnable now. Run it after item 73; before 73b if the owner wants the new circuit first.**
**2026-12-12: item 73 (flow v28's 38 seed-1 routes, ~10 h) filed: runnable now, and it SUPERSEDES item 72 (v28 contains v26's changes; these are the routes the flow ships now). Run 73 before 72.**
**2026-12-11: item 72 (flow v26's 22 changed seed-1 routes, ~6 h) filed: runnable now; v26 is the flow the headline row now comes from.**
**2026-12-08: item 69 (flow v24's video_filter, 4 routes, ~2 h) filed: runnable now, any time after 68a / 68b; it is short.**
**2026-12-07: items 68a / 68b (flow v22's 52 new routes; the arbiter tree's 32) filed. Order: 68b and 68a (both runnable now), then item 67's
seeds 2-4: 68a / 68b put two transforms on silicon for the first time, while 67 s1 already passed every v20 route at seed 1.**
Run one of these whenever nothing in the run order below is runnable. Each is bounded (how many times, how far apart)
and judges itself exactly as the item it repeats. **Every run of any of them: the August ring route in the same session
(RO_FORCE=1), and its median ratio to August pasted beside the result** -- these repeats exist to see what moves with
the die's operating point (the ring ratio is the only thermometer this board has; it sat at 0.9229-0.9244 on every run
of 11-29 / 11-30).

- **I1. The two margin ladders again, at another operating point** (items 54 and 55, their commands as written there,
  rebuilt the same way; at most 3 repeats of each, at least 4 hours apart). Item 54's line (collatz v14 s1, UCMPI2)
  passed at 4 and failed at 3 of 9; item 55's (collatz64 v10 s1, UCMPI2) passed at 7 and failed at 6 of 13. **What a
  repeat shows:** whether the first failing step moves with the operating point. **Prediction, written now:** the
  edges do not move. Both sides of each race (the compare's carry-chain path, the line's LUT chain and the steer's
  request path) scale together when the whole die gets faster or slower, so their difference keeps its sign; an edge
  moves only if CARRY4 and LUT + routing change differently with the operating point (item 36 found them at 0.365 and
  0.2305 of their bands on one night). A moved edge at a different ring ratio would be that, measured -- a fact about
  cell types that carries to another chip. Please paste the "STEP ... exit" lines and the ring ratio each time.
- **I2. Flow v14's seed-1 suite again** (items 53, 53b, 53c, 53d, their commands as written there; at most 2 repeats,
  at least 6 hours apart): 55 routes, every call against the C. **What a repeat shows:** that the routes pass at
  another operating point, and each kernel's per-call time against the ring ratio (does a kernel move with the rings
  within a day -- item 48 asked it across months). **Prediction:** 55 / 55 PASS; each kernel's per-call time within
  +-1 % of its 11-29 / 11-30 value times the ring ratio's change.
- Flow v14 seeds 2-4 (171 routes) are now item 62 in the run order (2026-12-01); the two-port A/B's routes ran as item 59.

## Run order now (2026-11-18 18:00 UTC; 3b-3d added 2026-11-21; reordered 2026-11-29 -- see the note under 1b; each item below judges itself)
1. ~~**Item 36**~~ **DONE 2026-11-29 (night), PASS on both routes** (claude/board results/2026-11-29-item36-carry):
   CARRY4 y 0.37 / 0.36 +- 0.01, MUXF7 0.32 +- 0.01, LUT-only rings x 0.233 / 0.228, that night's conditions. The draw
   model now has it as an option (research/tools/corner/bench_gate_m36.sh, "m36": CARRY4 and F7 carried from that
   night's point to each draw's operating point, +- 0.025; FF and RAMB still [0.20, 1.0]); new flows use it. Research reads it in
   research/data/corner/README.md and SIM-VS-BOARD.md row 2.
1b. ~~**Item 48**~~ **DONE 2026-11-29 18:09-18:12 UTC, PASS 19 / 19** (claude/board results/2026-11-29-item48-aug-collatz;
   August ring route 0.9238 in the same session): the August collatz loop at 1.0005 x its August time while the rings
   sit at 0.9238 -- a kernel did not move with the rings, so August's kernel / ring gap was the sessions', and the
   kernel simulated at the measured band (93.61 ns per step) matches the board (93.2).
1c. ~~**Item 49**~~ **DONE 2026-11-29 18:12-18:16 UTC, both PASS 17 / 17** (claude/board results/2026-11-29-item49-collatz-v14;
   ring 0.9238): flow v14 collatz s1 13.248 ns per iteration against item 42's 14.287, ratio 1.078 (predicted 1.057,
   range 1.02-1.09); the model at the measured band within -0.9 / +1.1 %.
   **DONE 2026-11-29 night (claude/board results/2026-11-29-item4{4,5,6,7}-*; the die 7.7 % faster than in August):
   item 44, the whole flow-v10 suite: 50 of 50 kernels PASS (auditor T195: all 416 calls right against its own
   oracle); item 45: the three guarded routes PASS, and their unguarded partners (item 44's) too; item 46: unpadded and
   padded PASS (formal's +1 ps race did not bite tonight); item 47: both PASS, latency ratio 0.582 (GLS predicted
   0.588; the item's range 0.55-0.65).** Still to run: 48, 49, then 37 / 38 / 40.
   **Order after 1b (2026-11-29):** the items that test the model's thinnest spots first -- **item 46** (formal's
   thinnest race, +1 ps, beside its padded rebuild), **item 45** (the steer guard: three guarded routes beside their
   unguarded partners, run from item 44's specs by the command in item 45), **item 47**
   (the compiler's storage search, two short runs) -- then **item 44** (the whole flow-v10 suite, 50 kernels: hours of
   rebuilds), then items 37 / 38 / 40 below. Why: item 43 (flow v10, passed tonight at 16.0 ns) is faster in simulation
   than item 37's hand recipe (16.35 vs 16.49 ns), so item 37 no longer tests the fastest xorshift, and items 38 / 40
   (flow v3's ipow and collatz64) are older builds of two kernels that item 44 runs from flow v10.
1d. ~~**Item 50**~~ **DONE 2026-11-29 18:01-18:04 UTC, PASS on both routes** (claude/board
   results/2026-11-29-item50-ram-ff-band; ring 0.9238 two minutes later): **RAMB18 CLK -> DO (write-first) y 0.30 +-
   0.01 on both routes, slice FF C -> Q y 0.36 / 0.46 +- 0.04, LUT x 0.229 / 0.228.** It ran the SECOND build (bits
   63f90db4 / 1cd9e70e, BOARD-QUEUE at research 58e6b377bd); research/board/toggle/ now holds the third (18:21 UTC: the
   rings start 6 LUTs after the hold latches), which nobody needs to run for this measurement -- it is the design
   for any re-run.
1e. ~~**Item 51**~~ **DONE 2026-11-29 18:47-18:52 UTC, both PASS 5 / 5** (claude/board results/2026-11-29-item51-store-token;
   ring 0.9237): fill s1 27.374 (flow v14) vs 21.553 ns per iteration (+ BDC_STORE_LOOPTOKEN=1), ratio 1.270 (predicted
   1.28, range 1.20-1.36). Item 50's third build ran just before it: PASS, RAM y 0.30 / 0.31, FF 0.44 / 0.45.
   (Was: the store token on silicon -- fill under flow v14 with and without
   BDC_STORE_LOOPTOKEN=1, two rebuilds of ~5-10 min and two short runs, one session.) It decides
   whether the store-completion token (-22.7 % on this route in simulation; a farm A/B over 13 kernels is queued)
   computes right on silicon and is as much faster as simulated.
1f. ~~**Item 53**~~ **DONE 2026-11-29 20:15-20:59 UTC: 18 of 18 kernels PASS** (claude/board results/2026-11-29-item53-suite-
   v14-1b; ring 0.9239 / 0.9238): flow v14 part 1b on silicon, 95 calls right, every array of the 15 memory kernels
   right; every route the item named as thin passed.
1g. ~~**Item 52**~~ **DONE 2026-11-29 21:22-21:26 UTC, both PASS 4 / 4** (claude/board 2026-11-29-item52-inplace-token):
   the in-place store token runs test_stdint 1.394x faster per call (predicted 1.34, range 1.25-1.43), every array
   right.
1h. ~~**Item 53b**~~ **DONE 2026-11-29: 11 of 11 kernels PASS** (claude/board 2026-11-29-item53b-suite-v14-1b-r1): flow v14 part 1b's
   resumed routes on silicon; with item 53 all 29 judged routes of that part have passed.
1i. ~~**Item 54**~~ **DONE 2026-11-29 23:04-23:13 UTC: the first FAIL, as asked** (claude/board
   results/2026-11-29-item54-margin-collatz-ucmpi2; ring 0.9237 / 0.9240): v14 collatz's loop-exit compare line
   passes at 9 / 7 / 5 / 4 elements, fails at 3 / 2 / 1 (the GLS edge: 3 / 2) -- silicon one element short of the
   model on this race; 5 of the shipped 9 elements are margin.
1j. ~~**Item 53c**~~ **DONE 2026-11-30: 18 of 18 kernels PASS** (claude/board 2026-11-30-item53c-suite-v14-1a): flow v14 part 1a on
   silicon; every judged seed-1 route of flow v14 so far (47) has passed.
1k. ~~**Item 55**~~ **DONE 2026-11-30 04:01-04:09 UTC: passes at 7, FAILS at 6 -- the GLS's own edge** (claude/board 2026-11-30-item55-margin-collatz64-ucmpi2). Was: the second margin ladder -- collatz64 s1's loop-exit compare line UCMPI2, shortened 13 -> 3 by LUT INITs only, one session, ~10 min. The GLS edge is between 7 and 6; item 54 found silicon about one element short of the GLS at an edge.
1l. ~~**Item 56**~~ **DONE 2026-11-30 08:08-08:21 UTC: all four PASS, test_stdint 1.813x, mul_example 2.071x per call** (claude/board 2026-11-30-item56-twoport-ram). Was: a second RAM port on silicon -- test_stdint s1 (against item 52's in-place route) and mul_example s1 (against item 53's flow v14 route), one session, ~15 min. Predicted per-call ratios 1.85 and 2.09.
1m. ~~**Item 53d**~~ **DONE 2026-11-30 11:59-12:20 UTC: 8 of 8 kernels PASS** (claude/board 2026-11-30-item53d-suite-v14-1a-r1). Was: flow v14 part 1a's 8 resumed seed-1 routes, unattended, ~40 min. Predicted 8 of 8 PASS.
1n. ~~**Item 57**~~ **DONE 2026-11-30 12:57-13:04 UTC: both PASS 2/2, 1.992x per call** (claude/board 2026-11-30-item57-twoport-image-resize). Was: the second RAM port on image_resize s1 (32 x 32 in place), against item 53b's flow v14 route, one session, ~20 min. Predicted per-call ratio 1.93.
1o. ~~**Item 59**~~ **DONE 2026-11-30 19:19-20:27 UTC: 26 of 26 PASS, 101 calls, every array right** (claude/board 2026-11-30-item59-twoport-26-routes; ring 0.9237 / 0.9240; predicted 26 / 26). Per call against the measured-band GLS (port B modelled): silicon faster on every route compared so far (journal). Was: the second RAM port on 26 more routes (5 kernels x up to 4 seeds + 2 latency-only kernels), one unattended board_suite.sh run (below). Before the idle-time list.
1p. ~~**Items 60 / 60b**~~ **DONE 2026-11-30 20:34-20:44 UTC: all four PASS, every array right; patched / installed nextpnr per call 0.941 (test_stdint; predicted 0.91, 0.87-0.95) and 0.736 (mul_example; predicted 0.73, 0.68-0.79)** (claude/board 2026-11-30-item60-npnr-patched-routes; ring 0.9240 / 0.9238). Was: the npnr bot's nextpnr on silicon -- test_stdint's two-port route by the adopted patch against the installed toolchain's, one session (below); **60b** (added 19:44 UTC) the same for mul_example in the same session.
1q. ~~**Item 61**~~ **DONE 2026-11-30 20:53-20:59 UTC: passes at 11 / 9 / 8 / 7, FAILS at 6 / 5 / 4 / 3 -- the GLS's own edge (7 | 6), no offset** (claude/board 2026-11-30-item61-margin-lfsrfind-ucmpi0; ring 0.9239 / 0.9239). Was: make it fail on purpose, a third line -- lfsrfind s1's found test (UCMPI0 11 -> 3, GLS edge 7 | 6): one rebuild, eight trims of ~30 s, eight short runs (below).
1r. ~~**Item 62**~~ **DONE 2026-12-01 15:50-23:58 UTC: 171 of 171 PASS (56 / 57 / 58), 1431 of 1431 calls, every rebuild at its spec md5s** (claude/board a7f8ee7158, results/2026-12-01-item62-v14-seeds-2-4; ring 0.9243 / 0.9242 / 0.9244 / 0.9241; predicted 171 / 171). With items 53-53d every judged flow v14 route on seeds 1-4 passes on silicon: 226 of 226. Per call against the measured-band GLS: research's step, running (research/tools/corner/measband.sh).
1s. ~~**Item 63**~~ **DONE 2026-12-02 23:56 - 12-03 13:06 UTC: 219 of 219 PASS (57 / 56 / 55 / 51), 1847 of 1847 calls, every rebuild at its spec md5s; the 22 routes under 83 MHz pin-inclusive PASS too; ring 0.9241-0.9247** (claude/board f65ec1ec60, results/2026-12-02-item63-v16-all-seeds; predicted 219 / 219). Per call against the measured-band GLS: median 0.990 over 201 routes (research/data/corner/measband_v16/). Was: flow v16 on silicon, all 219 judged routes in four unattended runs, a13 nextpnr.
1t. ~~**Item 64**~~ **DONE 2026-12-03 13:07-13:38 UTC: the bench works on 4 / 4 seeds; silicon's edge 148.15 / 133.33 / 142.86 / 133.33 MHz, ABOVE the predicted 121-125 (1.05-1.20 x the GLS edge, 1.32-1.49 x STA); first failures hangs** (claude/board 45e1f95cde). Was: **Item 64** (2026-12-03): Dynamatic's collatz at its edge on silicon, four routes swept in FCLK1 frequency (below). One session, after item 63 or between its runs. Predicted edges 121.21 / 125.00 / 121.21 / 125.00 MHz (s1-s4), 0.80 x its static period.
1u. ~~**Item 65**~~ **DONE 2026-12-03 20:26-21:49 UTC: ITEM65_FAIL -- edge s3 and s4 FAIL 16/17 (one call each hangs in 1 of 2 runs); ship and ke PASS on all four seeds; edge s1 / s2 PASS at 0.9235 / 0.8383 of ship (predicted 0.9273 / 0.8289); all1 FAILS on all four as required** (claude/board 07f85790ac, results/2026-12-03-item65-our-knife-edge; ring 0.9250 / 0.9245). The measured-band GLS is one rung OPTIMISTIC at our edge on s3 / s4 (first such case on this die), right on s1 / s2; ours / Dynamatic for collatz at both silicon knife edges 1.83 per iteration (predicted 1.73; research/data/headline38/README.md). Was: **Item 65** (2026-12-03): our collatz at its knife edge on silicon -- flow v16's four collatz routes (item 63's) trimmed by LUT INIT down a ladder (ship / ke / edge / fail / fail2 / all1), item 64's 33 calls each, one session of ~2.5 h with the a13 nextpnr (below). Pass: `ITEM65_PASS` (ship, ke, edge PASS both vector files on all four seeds; the all1 negative control FAILS). Predicted: edge 0.861 x ship per iteration (mean), ours / Dynamatic at both knife edges 1.73 +- 0.04.
1v. ~~**Item 66**~~ **DONE 2026-12-05 11:37-19:28 UTC: 32 of 32 PASS, 127 of 127 calls, every rebuild at its spec md5s, exactly the prediction** (claude/board d51be65fc3, results/2026-12-05-item66-v18mem-post-fix; ring 0.9244 / 0.9238; 7 h 53 m: ~15 min per in-place rebuild on the desktop). Was: the memory-port fix on silicon -- flow v18's 32 post-fix memory routes (research/data/suite/board/v18mem: 31 kernels at seed 1, sobel s3), one unattended board_suite.sh run on the a18 nextpnr (tc/x34), ~4-5 h; pass `board_suite: 32 of 32 kernels PASS`, exit 0; predicted 32 / 32, 127 calls. Commands under "item 66" below.
1w. **[seed 1 DONE 2026-12-06 16:30 UTC, 62 / 62 PASS, 527 / 527 calls; seeds 2-4 open]** **Item 67 (2026-12-05, owner 08:45: "the v20 suite on silicon follows when its routes are complete"): flow v20 on silicon** -- 247 judged routes (research/data/suite/board/v20: 62 kernels x seeds 1-4, sobel s4 still on the farm), four unattended board_suite.sh runs, one per seed, on the a18 nextpnr (tc/x34), ~15 h each (overnight); pass `board_suite: N of N kernels PASS`, exit 0, per seed; predicted 247 / 247, 2105 calls. Commands under "item 67" below.
2. ~~**Item 37**~~ **DONE 2026-11-29 18:55-19:01 UTC, PASS 19 / 19: 15.89 ns per iteration, 1.147 x item 33** (claude/board
   results/2026-11-29-item37-xorshift-x55a10; ring 0.9237). (Was: xorshift x55a10 seed 21, 16.49 ns in simulation: a hand
   recipe, now slower in simulation than item 43.)
3. **Items 38 / 40 DONE 2026-11-29 19:04-19:20 UTC, both PASS** (claude/board results/2026-11-29-item38-ipow-auto, -item40-
   collatz64-auto; ring 0.9239): ipow 17 / 17, 21.66 ns per iteration, 1.751 x item 19; collatz64 18 / 18, 22.88 ns,
   1.552 x item 26. Items 39 / 41 (collatz / xorshift, automatic flow v3) are older builds of kernels flow v10 / v14
   items have run since; not needed. (Was: items 38 / 39 / 40 / 41 (ipow 22.71, collatz 18.99, collatz64 23.71, xorshift 20.11 ns in simulation): the
   automatic flow (BDC_AUTO=1, its own sizes, nothing set per kernel), each 35 or more judgments passing. A failure
   here, with its hand-item partner passing, is the most informative result this list can return.
3b. ~~**Items 42 / 43**~~ **DONE 2026-11-29 (night), both PASS** (claude/board results/2026-11-29-item42-collatz-v10,
   -item43-xorshift-v10; same night as the ring re-run, August ring route at 0.9229 of August): item 42 17 / 17 vectors,
   14.34 ns per iteration from the 17 long calls (the loop-cost slope 13.94 spans 1-15 iterations, +- ~0.9: auditor
   board2), simulated 14.48; item 43 19 / 19 vectors, 16.00 ns (vector run 16.08), simulated 16.35. Their judge bases
   ran too: item 39 (collatz) 17.66-17.83 ns, simulated 18.99; item 41 (xorshift) 19.38-19.5, simulated 20.11; every
   loop-cost point right on all four builds. Items 39 / 41's own full-vector check (3d) has not run.
3c. **Item 44** (2026-11-21: the whole automatic suite, 50 kernels, one self-judging loop; unattended, hours of
   rebuilds and minutes of board time): any time after item 36.
3c'. **Item 45** (the steer guard's silicon test: three guarded routes beside their unguarded partners in item 44):
   with or right after item 44.
3c''. **Item 46** (2026-11-22: the latch-fed steer race pair, formal's thinnest race beside its padded rebuild): any
   time after item 36.
3c'''. **Item 47** (2026-11-22: quadrec with the compiler's storage search built as it modelled, 22.4 ns, beside flow
   v10's 41.0 ns on the same seed; two short board runs and a latency comparison): any time after item 36.
3d. **Optional for items 37-41 (2026-11-21, ~1 min each):** right after an item's build, before its loop_cost
   run, the same full-vector check items 42 / 43 have -- the kernel's own gate vectors through the gate's host program,
   judged by the gate's rules against the C. From cells/, with K and V = ipow / ipow17 (item 38), collatz / col18 (39),
   collatz64 / c6419 (40), xorshift / xor19 (37, 41):
       hw/board.sh ${XSDB:-/home/jayjay/dev2/lib/vivado/2026.1/Vivado_Lab/bin/xsdb} hw/xsdb_bench_vec.tcl \
         build/hw/${K}_bench_gen/${K}_bench_gen.bit ../research/data/eventgraph/gate/$V.hex > build/hw/vec_$K.log 2>&1
       python3 ../research/tools/suite/board_vec_judge.py ../research/data/eventgraph/gate/$V.exp build/hw/vec_$K.log; echo "exit $?"
   Pass: `PASS n/n`, exit 0. (The GLS ran exactly these vectors on each of these routes: 35+ runs each, all PASS.)
4. Then the list "Board list, in order" further down (older items; several superseded by the ones above).
~~The simulation runs ~8 % slower per iteration than the August board, so expect each ns figure above about 8 % lower
on the board.~~ **Not so on 2026-11-29 night** (claude/board results/2026-11-29-item4{2,3}-*; auditor board2): the four
kernels run that night came in 1-7 % below their simulated figure, not 8-10 % (item 42 collatz 14.34 ns from its 17 long
calls against 14.48 simulated, -1 %; item 43 xorshift 16.00-16.08 against 16.35, -2 %; item 39 17.66-17.83 against
18.99, -6 %; item 41 19.38-19.5 against 20.11, -3 %), while the August ring route ran 7.7 % faster than in August. At
that night's measured band (research/data/corner/README.md "meas") the model put item 42 at 14.13 ns: the board 1.5 %
slower. Until item 48 says why the August figure does not carry over, read each simulated ns figure below as the
board's within about +-7 %, and record the August ring route's ratio with every run.

**Coming, not items yet (updated 2026-11-21 06:06 UTC):** collatz and xorshift with formal's proved rewrites are now
**items 42 and 43**. collatz64 v10 seed 1 (21.53 ns) is NOT coming: formal's screen puts pulses at a path error of
x = 0.08 on its loop-exit steer (research/JOURNAL.md 2026-11-21 04:17); built with a 10 % steer guard the same seed is
clean by that screen at +2 % P (research/data/guardx/; the farm's paired test, suite13t_s5g_g10, decides). The whole
suite on the board is **item 44**. Items 38-41 are unaffected by the latch-fed steer race formal found on a later
automatic xorshift route (B28): formal B22 cleared all four of it.

## 2026-11-17 (evening): item 36 -- the CARRY4 / MUXF7 band; the most useful board run now -- DONE 2026-11-29, PASS (CARRY4 0.37 / 0.36, MUXF7 0.32, x 0.233 / 0.228 that night)
No August latency can place the CARRY4 / F7 delay band (in bundled data the matched LUT chains set the cycle), yet the
fastest candidates' correctness depends on it: collatz x0.55 fails draws only with that band at 0.75-0.91, and item 35's
loop-entry race falls to ~0 ps near 0.9 (formal C38). Item 36 measures it directly; its answer replaces the draw model's
uniform [0.20, 1.0] for these cells. Simulation and construction checks only so far (fid GLS of the decoded bits within
30 ps of the prjxray walk on 96 points; both routes' bits EQUIVALENT; chains checked in the decoded bits; the fit's
negative control fails). Run it before the speed items.

36. **The CARRY4 / MUXF7 band (carry_ro_top): the one number no kernel can give** -- research/board/carry/ (two routes,
   s1 bit 40a85473, s2 bit 19ae3639; predictions committed before any run; cells/hw/carry_ring/README.md). 64 ring
   oscillators per bitstream on ro_many's JTAG harness: LUT-only rings (pin the LUT/wire band x again), rings through
   1 / 4 / 16 / 32 chained CARRY4 (CIN->CO3) and through 8 / 16 MUXF7 selects (S0->OUT), 8 placements of each. About
   2-3 minutes per bitstream (8 groups x 2 windows x 4 s). From cells/:

       for s in s1 s2; do
         hw/board.sh python3 hw/carry_ring/carry_measure.py ../research/board/carry/$s/carry_ro_top.bit \
           ../research/board/carry/$s/predicted.tsv build/hw/carry_ro_top_$s; echo "measure $s exit $?"
       done

   (xsdb / hw_server from VIVADO_LAB as for item 5; the script programs the device itself on the first group.)
   Pass: exit 0 and `=== PASS ===` on both routes. Exit 2 = the readback failed its own checks (constants, group
   echo, liveness, poison, overflow) or a ring is not the ring asked for: nothing is a measurement. Exit 1 = the
   band model does not explain these arcs (residual > 3%, C16 vs C32 or F8 vs F16 disagree, or the slope fit
   disagrees with the absolute fit); the line says which. The answer is the three lines before the verdict:
   `CARRY_BAND y=... +-...`, `F7_BAND y=... +-...`, `LUT_BAND x=...`; please paste them (and build/hw/carry_ro_top_s*/
   measured.tsv + raw/) back. Simulated: C32 is 11.1 ns at y = 0.2 and 15.5 ns at y = 1.0 (x 0.288), F16 16.2 / 21.3
   ns; at 1% ring scatter the fit resolves y to +-0.01-0.02. The two routes must agree with each other within their
   sigmas; if they do not, that is the finding.

## 2026-12-25: item 80 -- flow v34.1c's reported routes on silicon, from the bits the farm judged (196 routes, 50 kernels; forms x2 / p8 / u4 / u8), with nruns 64, 100+ random vectors from the C per route, and board vs static per route: six parts of ~6-10 h each (part 1: 158 routes; parts 2-6: the memory-heavy kernels)

Drafted by helper board80 on 2026-12-25 and FILED the same day by research, after ship_v34c / ship_v34cx8 returned. attach.sh:
196 ATTACHED, 0 NOT-SHIPPED, 196 routes in 6 parts, 0 check failures (research/data/suite/board/v34c/attach.log).

**Why:** goal 1 (works on hardware).
- The last flow whose routes ran on silicon is v32 (items 79 / 79b / 79c / 79d).
- The re-based table reports flow v34.1c routes: the v34c re-run, with the corner sizer, npnr m13 9bddef0ae9102339,
  rule code f21ecea3e632 and flow code c8694ee0c33b. None of them has been on the board.
- This item puts the routes the table reports for ours on silicon, from the bits the farm judged. The method is
  item 79's: the shipped bits are programmed, ONE route per part is rebuilt as the reproducibility sample, every call
  runs nruns 64, and the vectors are 100+ random calls per route with the kernel's edge vectors first.
- It also gives the table its model-error column per shipped route (PROGRAM open work 9: board vs static per shipped
  route). research/tools/suite/board_vs_static.py reads it in one command (below).
- **New on silicon:**
  - the v34 corner sizer's routes (all 196);
  - forms u4 (23 routes) and u8 (28). Item 79 ran x4 / x8;
  - 14 kernels that item 79 did not have: bit_count, countnegative, crc32buf, crcu8, edn_fir, fibcall, fold64
    (item 79 left it out), if_loop_3, modul64, test_memory_10, test_memory_12, test_memory_18, usqrt, xbingcd.

**Routes** (research/data/suite/board/v34c/: README.txt, ROUTES.tsv, LEFT_OUT.tsv, src/ specs, PART1-6.plan, and after
attach SHIPPED.tsv, K_sS.spec and PART<n>.txt):
- **Which rows are reported.** The table was made at 522afa5ac30 (the v34.1c rule code f21ecea3e632; the head's v34.1d
  rule code counts no v34.1c route) against claude/cluster 4a7ee47e4ae. A one-form kernel reports its seeds 1-4; a
  multi-form kernel reports its picked form's seeds 2-5. That is 212 rows.
- **In: 196 CLEAN routes over 50 kernels.**
  - By form: x2 113, p8 32, u4 23, u8 28.
  - BUILD 31767cc1c3 for 189 routes (v34c1_* / v34c2_*), 99c53e1ce5 for 7 (v34c3_s / v34c3_x8).
- **Left out: 16 rows** (LEFT_OUT.tsv):
  - 13 NOT-CLEAN: iir s1-4, prime s1-4, ns_search s1-4, crcu8 s5.
  - 3 WAITING when the ship was filed: countnegative s4, video_filter s2, video_filter s4 (v34c1_l tasks 127 / 113 / 115).
    Their resumes v34c1_l_r3 / _r2 / _r1 have since come back PASS CLEAN; they will ship in a later part, not in this item.
  - Every route the ship does not return (NOT SHIPPED, or refused by attach_bits.py) is added to LEFT_OUT.tsv by
    attach.sh, with its line, and never reaches the board. Number after attach: 0.
- **Spec per route** (research/tools/suite/mk_v34_specs.py, from the farm task that judged the route):
  - SEED = auto/seed_I.txt; SIZES = auto/start_I.vh; TRIMS = auto/trim_I.txt, at the iteration I of result.txt `it=`,
    which must equal auto/result.txt's last `CLEAN it=I`;
  - MLIR = the form's fixture (cloud/fixtures/frontend_F/K; x2: frontend/K) read AT BUILD;
  - ENV = rj/spec.txt's ENV + the CLEAN line's search ENV;
  - BUILD = the request's status.txt commit, which equals task.txt's "refresh at";
  - then research/tools/suite/pin_spec.py --write (BUILD= / PIN=), with the npnr pin removed as in item 79.

**Checks they have passed:**
- **On the farm, all 196:** status=PASS, clean=CLEAN, rj=CLEAN, rule=clean, so_slow and so_fast CLEAN, verdict_smax
  AND verdict_meas PASS 2/2, bits EQUIVALENT, ffmux-clean, rule_code f21ecea3e632, code_dirty=0, flow_dirty=0, nextpnr
  9bddef0ae9102339.
- **Spec inputs, checked against the farm task (mk_v34_specs.py):**
  - the table row, result.txt, auto/ (CLEAN it, seed_I, start_I, trim_I or its SKIPPED.txt "(0)" entry);
  - rj/spec.txt's SDF / FASM / TRIMS, and rj/trims.txt's md5.
- **Emission:** the spec's MLIR at BUILD, emitted by BUILD's bdc (research/tools/suite/v34_emit_check.sh), equals
  task.txt's `emits F:md5` for 50 / 50 (kernel, form) pairs. NEG: the x2 emission fed for edn_fir u4 gives
  4 / 4 SPEC-REFUSED.
- **The ship (ship_v34c / ship_v34cx8):** each route rebuilt at its BUILD on m13 must hit the spec's sdf AND trimmed
  fasm, or it is NOT SHIPPED.
- **The vector files:**
  - veclint.py ok on 20 / 20 scalar files;
  - runstable ok at K.nruns on every memory file that writes its arrays (test_memory_18 and image_resize: 65,
    nondegeneracy);
  - each file's checks are in vec/K.why, and vec/MD5SUMS pins all 200 files;
  - the 36 kernels item 79 had reuse v32s234/vec byte for byte (same MD5SUMS lines);
  - weak: if_loop_3 gives 13 distinct answers in 110 calls. Its C (`sum /= dist`) collapses to a few values; the
    arrays are the file's own templates.

**Toolchain:**
- **What made the bits.** The farm's npnr m13, sha256 9bddef0ae9102339: a21 legaliser + the corner sizer's in-process
  rule round + rule W + divack4. ship.txt records segbits d2da37c18c381f99.
- **What the desk needs.** A toolchain is needed ONLY for each part's rebuild sample, and it must be an m13 build.
- **Why not tc/x34.** The desk's tc/x34 is a18 (sha256 21819bff7136bf7c) and cannot rebuild an m13 route:
  - a21's legaliser / column compaction is not in a18, so placement differs;
  - BUILD's sizer calls m13's in-process rule round;
  - `BD_NPNR_REQUIRE=a21 cells/verify/toolchain.sh` fails on x34 by design.
- **The desk's m13 (npnr, FOR-RESEARCH 12-25 13:36 UTC): `$HOME/dev2/proj/afpga-npnr/tc/m13`, nextpnr sha256/16
  9bddef0ae9102339 -- the farm's binary byte for byte (the farm copy was made from it; npnr/data/m13/DELIVERY.txt), not a
  rebuild.** `BD_NPNR_REQUIRE=a21 TC=~/dev2/proj/afpga-npnr/tc/m13 cells/verify/toolchain.sh` gives rc 0, 10 ok (npnr,
  12-25 13:4x). npnr keeps tc/m13 untouched until research says item 80 is done.
- **No npnr pin.** As in item 79, the specs pin no npnr: board_rebuild.sh would refuse the desk's own build before
  building. The sample's sdf, trimmed fasm and BITCFG checks compare the two binaries.
- **Tree:** the commit that adds item 80's bits. `git log -1 --format=%h -- research/data/suite/board/v34c/SHIPPED.tsv`
  prints it; a later commit that changes only research/BOARD-QUEUE.md or the journal is the same tree for this item.
  - The bits are in the tree: research/data/boardtool/bits/item80/K_sS.bit.xz.
  - build/frontend and dynamatic as item 79.
  - The clone must hold BUILD 31767cc1c38079340292d986ee59cdf857d3fc4b, which builds every part's sample.

**Parts** (research/data/suite/board/v34c/mk_parts.py; est.tsv has the estimate of every route):
- **How the estimate is made:**
  - kernels item 79 ran with the same vector file: the largest time.txt of that kernel's PASS routes in
    items 79 / 79b / 79c;
  - the other kernels: est_board.py's accesses x the largest ms per access measured in the same band (3.8 ms with no
    arrays, 8.0 ms up to 1000 words per call, 11.4 ms above), + 20 s.
- Total: 21184 calls x 64 = 1.36 M transactions, 23 M JTAG accesses, ~53 h.
- Times are for samples rebuilt by research (board_rebuild.sh at BUILD 31767cc1c3, TC = the farm's m13, toolchain.sh
  rc 0, empty rcache, 2 CPUs).
- The sample BITCFG is board_rebuild's, which is the shipped BITCFG if the ship hit the same fasm.

| part | routes (kernels) | est | rebuild sample (form) | its sdf / trimmed fasm | research's rebuild |
|---|---|---|---|---|---|
| 1 | 158 (40 light kernels: <= 404 array words per call) | 5.8 h | collatz_s2 (p8) | c7f3f57c / 8f6b8c41 | REPRODUCED, BITCFG 62c42b51, 175 s |
| 2 | 8 (fir s1-4, vector_rescale s1-4) | 9.9 h | vector_rescale_s4 (x2) | 7c633b79 / 00a468f7 | REPRODUCED, BITCFG 770b662f, 214 s |
| 3 | 8 (image_resize s1-4, share_test_1 s1-4) | 9.7 h | share_test_1_s4 (x2) | 3cab8f31 / 4b54bc86 | REPRODUCED, BITCFG d541c524, 225 s |
| 4 | 8 (nested_loop s1-4, sumi3_mem s1-4) | 10.2 h | sumi3_mem_s4 (x2) | 999155d3 / 29fdd701 | REPRODUCED, BITCFG e9b259b1, 202 s |
| 5 | 8 (crc32buf s1-4, single_loop s1-4) | 7.1 h | single_loop_s4 (x2) | 8821c28d / fa112516 | REPRODUCED, BITCFG 8fc8aea5, 184 s |
| 6 | 6 (loop_path s1-4, video_filter s1 / s3) | 10.3 h | loop_path_s1 (x2) | 701d30fd / c7ecf844 | REPRODUCED, BITCFG dcf77ad3, 148 s |
| 7 | 3 (countnegative s4, video_filter s2 / s4; added by research 2026-12-25, see below) | 5.3 h | countnegative_s4 (x2) | 5ff66069 / c2efbb61 | REPRODUCED (the ship itself, ship7_local/countnegative_s4/rebuild.txt), BITCFG bd880eb0, 208 s |

- **Part 7 (added by research 2026-12-25 after attach):** the 3 routes that were WAITING when the ship was filed. Their resumes
  came back PASS CLEAN at rule f21ecea3e632 on m13. Specs come from mk_v34_specs.py on the complete v34c table: the other
  196 regenerated byte-equal, less BUILD / PIN. pin_spec.py set BUILD = each resume request's commit; the emission check
  gave 3 of 3 equal to the farm tasks. ship_v34c.sh's body ran locally (research/data/suite/board/v34c/ship_v34c7.sh,
  ship7_local/) and gave 3 of 3 SHIPPED at the farm rows' sdf and trimmed fasm. attach_bits.py: 3 ATTACHED (attach7.log).
  BIT / BITCFG decode and vec MD5SUMS checks: 0 failures. Run it like part 1, with PART7.txt, BQ_OUT=$HOME/runs/bq_v34c_p7,
  ~/board_suite_v34c_p7.log and BQ_SAMPLE=countnegative_s4. Its BUILD differs from parts 1-6: 522afa5ac30 for
  countnegative_s4, so also check `git cat-file -e 522afa5ac30da75bcb5ef10d9c942f0e3572c704^{commit}`.

- Run order: part 1 first, since it holds most kernels, all four forms and every new kernel. Parts 2-6 in any order
  after it.
- A part none of whose routes shipped has no PART<n>.txt (attach.sh says EMPTY): do not file it.
- If a sample route did not ship, choose another route of the part as its sample. It must be rebuilt here with
  board_rebuild.sh first.

80 part 1 (parts 2-6: the same command with PART<n>.txt, BQ_OUT=$HOME/runs/bq_v34c_p<n>, ~/board_suite_v34c_p<n>.log
and BQ_SAMPLE from the table). `XRAY_DB` set. From the repo root:

        TC=$HOME/dev2/proj/afpga-npnr/tc/m13 BD_NPNR_REQUIRE=a21 cells/verify/toolchain.sh    # must pass (for the rebuild sample)
        (cd research/data/suite/board/v34c/vec && md5sum -c --quiet MD5SUMS) && echo "vec files OK"    # must print vec files OK
        git cat-file -e 31767cc1c38079340292d986ee59cdf857d3fc4b^{commit} && echo "BUILD commit OK"       # the samples' BUILD; must print BUILD commit OK
        RS=$(grep -v '^#' research/data/suite/board/v34c/PART1.txt); [ -n "$RS" ] && \
        TC=$HOME/dev2/proj/afpga-npnr/tc/m13 BD_NPNR_REQUIRE=a21 BQ_OUT=$HOME/runs/bq_v34c_p1 BQ_NRUNS=64 \
          BQ_VEC_DIR=research/data/suite/board/v34c/vec BQ_SAMPLE=collatz_s2 \
          research/tools/suite/board_suite.sh research/data/suite/board/v34c $RS \
          2>&1 | tee ~/board_suite_v34c_p1.log; echo "exit ${PIPESTATUS[0]}"

    **Rings, in the same session, before and after the run:** as item 79.
    - The August ring route (`ring`, RO_FORCE=1).
    - Item 78's `F()` on the FCLK0 ring route: `ring before; F p<n>a`, the run, `ring after; F p<n>b`.
    - Paste beside the result: the two August ratios, and the two `timebase fclk: ... host / FCLK0 median X` lines.

    **Pass: the last line is `board_suite: N of N kernels PASS`, with N = `grep -vc '^#' PART<n>.txt`; the line before
    it is `board_suite: rebuild sample: REPRODUCED <the part's sample>`; the exit code is 0.**
    - If a part is still running after 14 h, stop it and send what exists. Every route with a judge.txt is a result;
      research re-files the rest.
    - Please send back:
      - ~/board_suite_v34c_p<n>.log;
      - $HOME/runs/bq_v34c_p<n>/*/{rebuild.txt,bitcheck.txt,time.txt,board.log,judge.txt};
      - the ring logs.
    - Other last lines mean what item 79's list says (NOT RUN: shipped bits refused / vectors refused; rebuild sample
      NOT REPRODUCED and its three cases), with this part's sample and BUILD 31767cc1c3.
    - One addition: a sample whose rebuild.txt says the toolchain is not a21 / not m13 means the desk's TC is wrong.
      It is not a silicon result.

**PREDICTION** (written by helper board80; in git at bb53cedbec5, 13:34:07Z 12-25, the commit that filed the ship requests, before any ship or board result):
- **Correctness: every part N of N PASS, 21184 calls x 64 transactions, every answer and array the C's, no
  disagreeing runs, no hang.** Range: 194-196 of 196 PASS.
  - Basis: items 79 / 79b / 79c / 79d passed every route that ran.
  - Each of the 196 passed GLS 2 / 2 at SLOW_MAX and at the measured band, bits EQUIVALENT.
  - The 2 routes of slack are for what is new here: the corner sizer's margins, the u4 / u8 forms and the 14 new
    kernels.
- **Board vs static** (board_vs_static.py, per route, calls with identical inputs on both sides):
  - k-only / kwin_meas: geomean 0.98, routes 0.93-1.01. This is helper boardcmp's v32 figure: 0.979, 0.930-1.008,
    71 routes.
  - k-only / kwin_smax (the table's SLOW_MAX column): geomean 0.50, routes 0.47-0.54. That is 0.979 x this item's GLS
    meas / SLOW_MAX: 0.515, routes 0.502-0.531.
  - No call slower than its SLOW_MAX window (beyond the 12 ns bound) on any route.
  - Memory routes whose first calls re-draw their arrays have fewer common calls (test_memory_12: 2 of the GLS's 3).
- **Time:** each part within 0.8-1.2x its estimate for the measured kernels. The 14 new kernels and video_filter are
  estimates from the access count alone.

**What a FAIL means:** as item 79.
- A wrong answer on a random call is a silicon counterexample on an input the gate never had. On an edge call it is
  the race kind that nruns 64 exists for.
- Send the route's directory. Research runs the measured-band GLS of the shipped route with the same vector file and
  nruns.
- FAILs confined to u4 / u8, or to the corner sizer's smallest margins (the farm task's auto/ sizes), point there
  before the flow.
- A route slower than SLOW_MAX on silicon (board_vs_static.py `slower-than-SLOW_MAX` > 0) means the table's headline
  column is not a bound on that route. That is a model failure even if the route PASSES.

**Reading it (research):** for each part's results dir on claude/board,
`git archive origin/claude/board results/<dir>/kernels | tar -x -C $T`, then

        python3 research/tools/suite/board_vs_static.py research/data/suite/board/v34c/ROUTES.tsv \
          research/data/suite/board/v34c/vec $T/results/<dir1>/kernels [$T/results/<dir2>/kernels ...] --out board_vs_static_v34c.tsv

- It prints one line per route: n common calls, k-only / meas [bound], k-only / SLOW_MAX, bench / meas,
  slower-than-SLOW_MAX. Then a geomean summary.
- Check: test_board_vs_static.sh, ALL PASS. On synthetic logs made from the farm's own GLS numbers the control gives
  exactly 1.0000 / 1.0000, and the NEGs are caught: latmin doubled, op0 changed, another vector file. On item 79 part 1's
  real board logs it equals helper boardcmp's model_error.tsv on 162 of 162 ratios.

**Dry run here (helper board80, b80_st = 98ec5b0f1ee + this item's files):**
- **Ship start test:** ship_v34c task 4 (test_memory_12_s2, x2) and ship_v34cx8 task 3 (lfsrfind_s2, u8) both SHIPPED
  at the farm rows' sdf / fasm. Resume and NEG (FASM one digit off: NOT SHIPPED) behave as specified.
- **Attach:** attach.sh on those two outputs gives 2 ATTACHED and 194 NOT-SHIPPED; PART1.txt holds the 2 routes;
  0 check failures.
  - test_attach.sh: POS + 4 NEG, ALL PASS. The NEGs are a second run, a NOT SHIPPED task, a .b64 changed in transport
    and a changed MD5SUMS.
- **Board side:** BQ_MOCK=1 BQ_SKIP_REBUILD=1 board_suite.sh on PART1.txt with BQ_VEC_DIR gives 2 of 2 PASS (110 / 110,
  103 / 103). Both "run the SHIPPED bits (BITCFG checked)".
- **Real-sample dry run.** Part 1's command exactly (toolchain.sh, vec files OK, BUILD commit OK, board_suite.sh) with
  BQ_MOCK=1 and BQ_SAMPLE=test_memory_12_s2, TC = the farm's m13, an empty rcache:
  - `board_suite: rebuild sample: REPRODUCED test_memory_12_s2` (BITCFG db73d847 = the shipped);
  - `board_suite: 2 of 2 kernels PASS`, exit 0, 147 s.
  - NEG (the sample's SIZES file changed): "NOT RUN (rebuild sample: board_rebuild: REFUSED: SIZES ... md5 93988be3,
    the spec pins f6e748f7 ...)", `rebuild sample: NOT REPRODUCED test_memory_12_s2`, `1 of 2 kernels PASS`, exit 1.
- **Toolchain gate:** `BD_NPNR_REQUIRE=a21 cells/verify/toolchain.sh` gives rc 1 on a18 8eb763d9512916cd (MISSING
  a21) and rc 0 on m13. The desk's x34 (a18) would stop at the first command.
- **All six samples REPRODUCED here** (the table above): collatz_s2, vector_rescale_s4, share_test_1_s4,
  sumi3_mem_s4, single_loop_s4 and loop_path_s1, each at its spec's sdf / trimmed fasm, 148-225 s each.

**Waiting rows:** if v34c1_l_r1 / _r2 / _r3 finish CLEAN, their 3 routes (video_filter s2 / s4, countnegative s4, ~5.3 h)
become a part 7. Steps:
1. Re-run mk_specs.sh into a scratch tree. Copy those 3 src/ specs.
2. Write a one-task list `ship_v34cw_list.txt`. Copy ship_v34c.sh's body with RQ=ship_v34cw and file it.
3. Run attach_bits.py by hand on its output.
4. Make PART7.txt with sample video_filter_s2 (rebuild it here first).

**Order:** after item 79d. Part 1 first.

## 2026-12-25: item 79d -- the 3 routes item 79c left NOT RUN (sumi3_mem s3 / s4, video_filter s2), same bits, vectors and nruns 64: one unattended run of ~3-4 h

**Why:** item 79c (claude/board results/2026-12-24-item79c-seeds234-p2c) was stopped at its 14 h limit with 9 of 12
routes judged PASS; these 3 were not run (sumi3_mem_s3 stopped mid-route, the other two not started). Without them, flow
v32's seeds 2-4 on silicon have 3 holes. FILED 2026-12-25 by research.
- Estimate: 79c's sumi3_mem_s2 took 3356 s, so ~1 h each for s3 / s4; video_filter_s2 ~1.2 h at 5.6 ms per access,
  x1.4-1.9 as 79c's fir / share_test_1 ran over their estimates: ~2 h. Total ~3-4 h, plus 3 x ~15 s of programming.
- Everything as item 79c (its section, just below): the tree's bits (research/data/boardtool/bits/item79/), the vector
  files (vec/MD5SUMS), the C oracle, nruns 64. **The rebuild sample is sumi3_mem_s3** (board_suite.sh's default: the
  first route that ships bits). Research's rebuild of it (board_rebuild.sh at its BUILD 66ac848bb2, npnr a18
  8eb763d9512916cd, toolchain.sh rc 0, empty rcache, 2026-12-25 12:32-12:37Z, 306 s): sdf a78a5715, trimmed fasm 17ab43c6,
  BITCFG d8a5febd = the spec's three values (research/data/suite/board/v32s234/rebuild_sample_sumi3_mem_s3_79d.txt).

**Tree: the commit that adds this item** (`git log -1 --format=%h -- research/data/suite/board/v32s234/PART2D.txt`
prints it; a later claude/research commit that only changes research/BOARD-QUEUE.md or the journal is the same tree for
this item). build/frontend and dynamatic as item 79.

79d. `XRAY_DB` set. From the repo root:

        TC=$HOME/dev2/proj/afpga-npnr/tc/x34 cells/verify/toolchain.sh    # must pass (for the rebuild sample)
        (cd research/data/suite/board/v32s234/vec && md5sum -c --quiet MD5SUMS) && echo "vec files OK"    # must print vec files OK
        git cat-file -e 66ac848bb2d93d45136ba5bc6e6bea9ce4a81509^{commit} && echo "BUILD commit OK"       # sumi3_mem_s3's BUILD; must print BUILD commit OK
        TC=$HOME/dev2/proj/afpga-npnr/tc/x34 BQ_OUT=$HOME/runs/bq_v32s234_p2d BQ_NRUNS=64 \
          BQ_VEC_DIR=research/data/suite/board/v32s234/vec BQ_SAMPLE=sumi3_mem_s3 \
          research/tools/suite/board_suite.sh research/data/suite/board/v32s234 $(grep -v '^#' research/data/suite/board/v32s234/PART2D.txt) \
          2>&1 | tee ~/board_suite_v32s234_p2d.log; echo "exit ${PIPESTATUS[0]}"

    - **Rings, in the same session, before and after the run:** as item 79c (the August ring route, and item 78's F()
      with p2d1 before and p2d2 after).

    **Pass: the last line is `board_suite: 3 of 3 kernels PASS`, the line before it is
    `board_suite: rebuild sample: REPRODUCED sumi3_mem_s3`, and the exit code is 0.**
    - If it is still running after 7 h, stop it and send what exists. Every route with a judge.txt is a result.
    - Please send back: ~/board_suite_v32s234_p2d.log; $HOME/runs/bq_v32s234_p2d/*/{rebuild.txt,bitcheck.txt,time.txt,board.log,judge.txt};
      the ring logs.
    - Other last lines mean what item 79's list says, with sumi3_mem_s3 as the sample.

## 2026-12-23: item 79c -- item 79 part 2, second half: 12 routes of flow v32 seeds 2-4 (single_loop, fir, share_test_1, sumi3_mem, video_filter) from the farm's judged bits, nruns 64, ~100 calls each: one unattended run of ~11 h. Run it AFTER 79b.

**Why:** the other half of item 79's part 2 (79b's section, just below, says why part 2 was split). FILED 2026-12-23T16:00Z.
- Estimate, per kernel (as 79b: calls x words per call from vec/K.why, x 3.0, at 5.6 ms per access):
  - single_loop: 3 routes, 3.7 h;
  - fir: 3 routes, 2.9 h;
  - share_test_1: 2 routes, 1.9 h;
  - sumi3_mem: 3 routes, 1.4 h;
  - video_filter: 1 route, 1.2 h;
  - total: 7.1 M accesses, ~11.1 h, plus 12 x ~15 s of programming.
- Routes: research/data/suite/board/v32s234/PART2C.txt. single_loop s2-4 are a21 routes (v32r_s), programmed from their
  shipped bits as in part 1. share_test_1 s2 and video_filter s3 / s4 are item 79's LEFT_OUT (no judged bits).
  Everything else is as item 79: the tree's bits (research/data/boardtool/bits/item79/), the vector files (vec/MD5SUMS),
  the C oracle, nruns 64, and the BUILD-pinned rebuild sample.
- Vectors unchanged. fir and sumi3_mem start with their GLS call set; share_test_1 and video_filter do not (helper
  boardcmp's amendment, research/data/boardcmp/board_items_DRAFT.md, was not taken: it would regenerate verified vector
  files for 3 extra model-error samples). This item checks correctness first.

An a18 rebuild sample: `TC=$HOME/dev2/proj/afpga-npnr/tc/x34`, as item 79. **Tree: the commit that adds this item**
(`git log -1 --format=%h -- research/data/suite/board/v32s234/PART2C.txt` prints it; a later claude/research commit
that only changes research/BOARD-QUEUE.md or the journal is the same tree for this item). build/frontend and dynamatic
as item 79.

79c. `XRAY_DB` set. From the repo root:

        TC=$HOME/dev2/proj/afpga-npnr/tc/x34 cells/verify/toolchain.sh    # must pass (for the rebuild sample)
        (cd research/data/suite/board/v32s234/vec && md5sum -c --quiet MD5SUMS) && echo "vec files OK"    # must print vec files OK
        git cat-file -e 66ac848bb2d93d45136ba5bc6e6bea9ce4a81509^{commit} && echo "BUILD commit OK"       # fir_s3's BUILD; must print BUILD commit OK
        TC=$HOME/dev2/proj/afpga-npnr/tc/x34 BQ_OUT=$HOME/runs/bq_v32s234_p2c BQ_NRUNS=64 \
          BQ_VEC_DIR=research/data/suite/board/v32s234/vec BQ_SAMPLE=fir_s3 \
          research/tools/suite/board_suite.sh research/data/suite/board/v32s234 $(grep -v '^#' research/data/suite/board/v32s234/PART2C.txt) \
          2>&1 | tee ~/board_suite_v32s234_p2c.log; echo "exit ${PIPESTATUS[0]}"

    - The rebuild sample: fir_s3 (a18), built with the code of its BUILD 66ac848bb2. Its spec gives sdf b3ee9364,
      trimmed fasm 622d048d and BITCFG 50aa1fca. Research's rebuild (board_rebuild.sh, 2026-12-23 15:53-15:59Z, empty rcache, npnr_a18
      8eb763d9512916cd, toolchain.sh rc 0, 332 s) reproduced all three.
    - **Rings, in the same session, before and after the run:** as item 79. The August ring route, and item 78's F()
      with p2c1 before and p2c2 after.

    **Pass: the last line is `board_suite: 12 of 12 kernels PASS`, the line before it is
    `board_suite: rebuild sample: REPRODUCED fir_s3`, and the exit code is 0.**
    - If it is still running after 14 h, stop it and send what exists. Every route with a judge.txt is a result; research
      re-files the rest.
    - Please send back:
      - ~/board_suite_v32s234_p2c.log;
      - $HOME/runs/bq_v32s234_p2c/*/{rebuild.txt,bitcheck.txt,time.txt,board.log,judge.txt};
      - the ring logs.
    - Other last lines mean what item 79's list says, with fir_s3 as the sample.

## 2026-12-23: item 79b -- item 79 part 2, first half: 13 memory-heavy routes of flow v32 seeds 2-4 (nested_loop, iir, loop_path, image_resize, vector_rescale) from the farm's judged bits, nruns 64, ~100 calls each: one unattended run of ~11-12 h

**Why:** item 79's part 2 (its section, just below) puts flow v32's 25 memory-heavy seed-2-4 routes on silicon with
nruns 64 and ~100 random vectors per route. Part 1's measured access time, ~5.6 ms per access (claude/board
results/2026-12-23-item79-seeds234-p1/README.md), puts all 25 at ~22 h, over the 12 h one session allows. So part 2 is
split by kernel into two halves of ~11 h: 79b (this item) and 79c (single_loop, fir, share_test_1, sumi3_mem,
video_filter; research/data/suite/board/v32s234/PART2C.txt, filed once its own rebuild sample is verified).
- Estimate, per kernel: calls x words per call (vec/K.why) x 3.0 (the factor that gives board79's 14.3 M for all 25),
  at 5.6 ms per access:
  - nested_loop: 3 routes, 3.7 h;
  - iir: 3 routes, 2.8 h;
  - loop_path: 2 routes, 2.4 h;
  - image_resize: 3 routes, 1.3 h;
  - vector_rescale: 2 routes, 1.0 h;
  - total: 7.2 M accesses, ~11.2 h, plus 13 x ~15 s of programming.
  The 5.6 ms comes from part 1's small arrays, so large arrays may run faster or slower per access.
- Routes: research/data/suite/board/v32s234/PART2B.txt. nested_loop s2-4 and loop_path s3-4 are a21 routes, programmed
  from their shipped bits as in part 1. Everything else is as item 79: the tree's bits (research/data/boardtool/bits/
  item79/), the vector files (vec/MD5SUMS), the C oracle, nruns 64, and the BUILD-pinned rebuild sample.

An a18 rebuild sample: `TC=$HOME/dev2/proj/afpga-npnr/tc/x34`, as item 79. **Tree: the commit that adds this item**
(`git log -1 --format=%h -- research/data/suite/board/v32s234/PART2B.txt` prints it; a later claude/research commit
that only changes research/BOARD-QUEUE.md or the journal is the same tree for this item). build/frontend and dynamatic
as item 79.

79b. `XRAY_DB` set. From the repo root:

        TC=$HOME/dev2/proj/afpga-npnr/tc/x34 cells/verify/toolchain.sh    # must pass (for the rebuild sample)
        (cd research/data/suite/board/v32s234/vec && md5sum -c --quiet MD5SUMS) && echo "vec files OK"    # must print vec files OK
        git cat-file -e 66ac848bb2d93d45136ba5bc6e6bea9ce4a81509^{commit} && echo "BUILD commit OK"       # iir_s3's BUILD; must print BUILD commit OK
        TC=$HOME/dev2/proj/afpga-npnr/tc/x34 BQ_OUT=$HOME/runs/bq_v32s234_p2b BQ_NRUNS=64 \
          BQ_VEC_DIR=research/data/suite/board/v32s234/vec BQ_SAMPLE=iir_s3 \
          research/tools/suite/board_suite.sh research/data/suite/board/v32s234 $(grep -v '^#' research/data/suite/board/v32s234/PART2B.txt) \
          2>&1 | tee ~/board_suite_v32s234_p2b.log; echo "exit ${PIPESTATUS[0]}"

    - The rebuild sample: iir_s3 (a18), built with the code of its BUILD 66ac848bb2. Its spec gives sdf 066fdc6b,
      trimmed fasm 99a22ca4 and BITCFG 2f190ce9. Helper board79's rebuild through this command (258fcc03cd, empty
      rcache, 1965 s) reproduced BITCFG 2f190ce9.
    - **Rings, in the same session, before and after the run:** as item 79. The August ring route, and item 78's F()
      with p2b1 before and p2b2 after.

    **Pass: the last line is `board_suite: 13 of 13 kernels PASS`, the line before it is
    `board_suite: rebuild sample: REPRODUCED iir_s3`, and the exit code is 0.**
    - If it is still running after 14 h, stop it and send what exists. Every route with a judge.txt is a result; research
      re-files the rest.
    - Please send back:
      - ~/board_suite_v32s234_p2b.log;
      - $HOME/runs/bq_v32s234_p2b/*/{rebuild.txt,bitcheck.txt,time.txt,board.log,judge.txt};
      - the ring logs.
    - Other last lines mean what item 79's list says, with iir_s3 as the sample.

## 2026-12-23: item 79 -- flow v32's routes at seeds 2-4 on silicon, from the bits the farm judged (no re-route), nruns 64 and 100+ random vectors from the C per route: 90 routes in two parts (part 1: 65 routes, one session of 1.5-5 h; part 2: 25 routes, filed after part 1 measures the JTAG access time)

**Why:** one route is a sample, and the board has run the current flow's routes at seed 1 only (item 75, flow v29:
35 / 35). Item 79 puts on silicon flow v32's routes at seeds 2-4 for the 38 headline kernels. **Three of its forms have
never been on the board: p8 (14 routes), x8 (14; item 77, the x8 seed-1 draft, was never filed) and v32's own
store-only / if-converted x2 routes (11).** It is also the first item that (PROGRAM 2026-12-22 23:16 item 7):
- **programs the judged bits instead of re-routing them.** The farm rebuilt every route at its judged sdf with every
  recorded trim and shipped the bits (research/tools/suite/ship_bit.sh). Research checked and attached them
  (attach_bits.py). The desk checks each file's configuration payload (BITCFG) and programs it, and rebuilds ONE route
  per part as the reproducibility sample, with the code of the commit that built that route (the spec's BUILD= /
  PIN=, research/tools/suite/pin_spec.py).
- **runs every route with nruns=64 and 100+ random vectors** (research/tools/suite/randvec.py; the kernel's own edge
  vectors first). Expected values come from the kernel's C, compiled on the desk by board_suite.sh's oracle, never from
  a run. Item 75's 35 / 35 was 277 calls at nruns 2, and its 12 memory routes rested on 1-3 calls each. Every silicon
  failure so far was a loop-exit race seen 1 in 17-34 transactions (items 54 / 55 / 61). Here each route gets ~100 calls
  x 64 transactions.

**Routes** (research/data/suite/board/v32s234/: 90 specs; SHIPPED.tsv, LEFT_OUT.tsv, PART1.txt, PART2.txt, README.txt):
- **In: 90 of the flow's 114 seed-2-4 routes.**
  - 79 routes on nextpnr a18 8eb763d9512916cd: requests ship_v32s234 (65 of 84; tree 9108505565) and ship_v32s234x8
    (14 of 18; f4539ec726).
  - 11 routes on nextpnr a21 e5015ac1c00ecc25: if_convert s2-4, loop_path s3-4, nested_loop s2-4, single_loop s2-4.
    These are v32r_l / v32r_s, SAME-ROUTE, 63b6bca298.
  - By form: x2 59, p8 14, x4 3, x8 14. Each spec's MLIR is its form's IR, checked against
    research/data/headline38/ours_u8m.tsv: x4 cloud/fixtures/frontend_u4/K, p8 frontend_p8/K, x8
    research/data/unroll8/fixtures/K.mlir, x2 build/frontend.
- **Left out: 24 routes** (LEFT_OUT.tsv, one row each with its reason):
  - 22 NOT SHIPPED: the farm's rebuild gave another sdf than the judged one, so there are no bits. These are
    collatz64 s2, digitdiv s3, digitsum s3, fold64 s3 / s4, gather s4, horner s3, if_loop_2 s3, iterative_division
    s2 / s3, iterative_sqrt s2 (x8) / s3, mul_example s2, quadrec s2 / s3 (x8), share_test_1 s2, share_test_2 s4,
    twoloops s4 (x8), vector_rescale s3, video_filter s3 / s4, while_loop_3 s2.
  - loop_path s2: ROUTE-DIFFERS on a21. Request v32b rebuilds it; it belongs to a later item.
  - fold64 s2 (x4): shipped, but FAILS at SLOW_MAX (kwin_ship task 41: 8 / 10), so it is NOT CLEAN. It is left out so
    that this item counts only routes that pass every sign-off check. A board PASS on it would show nothing about the
    corner.
  - So fold64 has no route here, and iterative_sqrt s2 (item 77's runt question) is not here.

**Checks they have passed:**
- 4 / 4 m50 draws rule-CLEAN, bits EQUIVALENT, ffmux-clean on the farm (each spec's header names its part).
- Every route's bits come from a farm rebuild that hit the judged sdf and applied every recorded trim (ship.txt). The
  trimmed fasm in each spec is that rebuild's.
- On 55 of the 90 routes, an independent farm rebuild (kwin_ship / kwin_ship_r30 / kwin_ship_x8) at the same sdf made
  the same trimmed fasm. The other 35 have no second rebuild yet: the x8 and p8 rows of kwin_ship_x8 / r30 are still
  running, and v32's 11 own routes were checked by v32r's own rebuild.
- **SLOW_MAX:** kwin_ship PASS on 55 of the 90 routes, each at the same sdf. Of the other 35 (research, filing
  2026-12-23): the 14 x8 routes PASS in kwin_ship_x8 (complete, 24 / 24); 13 of the 14 p8 routes PASS in kwin_ship_r30,
  with sqrtsub s4 NO-CHECK there; v32's 11 own routes wait for the v32 re-time. fold64 s2, the one SLOW_MAX FAIL among
  these kernels' shipped routes, is left out. (twoloops s1 x8, seed 1 and not in this item, failed SLOW_MAX in
  kwin_ship_x8; helper tlfail reads it so far as a gsplit model artifact: the whole netlist passes.)
- **Not run at seeds 2-4:** the corner, back-pressure and storage-monitor checks (once per flow on seed 1, as for 73b).
- **Sign-off:** the routes were rule-CLEAN under the flow's rules when judged. The sign-off rule code has moved since:
  the gates (61d6c3a6bd), the sign-off set with the station-aware I-capture row (0647ce6577), and A115 (a3cb05fa07).
  rj_ship_a / rj_ship_x8 (filed in 77c406cf8e) re-judge every shipped route under A115; their verdicts are not in yet.
  53 of the 90 are memory routes (28 in part 1, all 25 of part 2), the kind the gates held NOT-CLEAN. This item tests
  the routes on silicon, not their sign-off.
- The random vector files pass veclint.py (every scalar file) and runstable.sh at their nruns (every memory file), plus
  the nondegeneracy rule (image_resize goes to 65 runs). Each file's checks are in vec/K.why. vec/MD5SUMS pins every
  file, and board_suite.sh refuses a vector file that is not as listed.

**Toolchain:** the shipped bits were made by npnr_a18 8eb763d9512916cd (79 routes) and npnr_a21 e5015ac1c00ecc25 (11);
each route's prjxray segbits md5 is d2da37c18c381f99 (ship.txt). The desk needs a toolchain ONLY for the rebuild sample,
an a18 route: `TC=$HOME/dev2/proj/afpga-npnr/tc/x34`, as items 66-75. **Tree: exactly bcbb64264c** (the commit that adds this item; any later claude/research commit that only changes research/BOARD-QUEUE.md or the journal is the same tree for this item),
with `build/frontend` copied from THAT checkout's `cloud/fixtures/frontend` and dynamatic linked, as item 67 (the
shipped routes do not need them). **The bits are in the tree:**
research/data/boardtool/bits/item79/K_sS.bit.xz (90 files, 12782888 bytes); no other branch is needed.
- The sample is rebuilt by its spec's BUILD commit's code, in a code-only worktree that board_rebuild.sh makes under
  `$BQ_RUNS/src/` (default `$HOME/runs/bq/src/`). The clone must hold those commits, which are on claude/research:
  collatz_s4's is ad0d044d93 and iir_s3's is 66ac848bb2; the commands below check that the clone has them.
- The specs' PIN names the MLIR, SIZES and TRIMS by md5, but NOT the nextpnr binary. x34's sha256 is 21819bff7136bf7c
  (items 70-75's toolchain.txt); the farm's a18 binary is 8eb763d9512916cd. They come from the same patch set, and
  x34's rebuilds of farm a18 routes hit their sdfs in items 70, 73, 73b and 75. With an npnr pin, board_rebuild.sh
  would refuse x34 before building. The sample's sdf, trimmed fasm and BITCFG checks are what compare the two binaries.

79. **Part 1: flow v32's seed-2-4 routes from shipped bits, the 65 routes of the 27 kernels with <= 400 array words per
    call** -- one unattended run of about 1.5-5 h:
    - JTAG time: 1.15 M accesses, i.e. 0.3 h at 1 ms per access and 3.2 h at 10 ms (research/data/boardtool/
      est_board.py). The access time is not recorded anywhere; this part's K_sS/time.txt files measure it.
    - Programming: 0.3 h (15 s per route).
    - The rebuild sample: collatz_s4 (p8, a18), built with the code of its BUILD ad0d044d93, 5-30 min (6 min on the
      farm). A rebuild of it through this exact command (helper board79, 258fcc03cd + this item's files, empty rcache,
      1802 s on 2 loaded CPUs) made the shipped BITCFG 180c2c68.
      - Why BUILD: without it, a rebuild runs the HEAD's code, and the head re-sizes routes. That happened twice today:
        - share_test_2_s2, the draft's sample, rebuilt to sdf 1ff9f4c4 at 0d67f4aebb, not the judged a81ebe28. The cause
          is the sign-off gates, 61d6c3a6bd (bisected, below).
        - iir_s3 reproduced at 0d67f4aebb but gave sdf 3f3044cc at 3ee5ec8232 (sign-off set 0647ce6577).
      - With its BUILD's code, iir_s3 reproduced at 258fcc03cd. The spec pins (BUILD= / PIN=; board_rebuild.sh reads
        them since f3eef7a4bb, helper repro) make the sample independent of the item's commit.
    - Two ring pairs (below).

    `XRAY_DB` set. From the repo root:

        TC=$HOME/dev2/proj/afpga-npnr/tc/x34 cells/verify/toolchain.sh    # must pass (for the rebuild sample)
        (cd research/data/suite/board/v32s234/vec && md5sum -c --quiet MD5SUMS) && echo "vec files OK"    # must print vec files OK
        git cat-file -e ad0d044d9356e85d565e47c1b337e2dadbe9b2ae^{commit} && echo "BUILD commit OK"       # collatz_s4's BUILD; must print BUILD commit OK
        TC=$HOME/dev2/proj/afpga-npnr/tc/x34 BQ_OUT=$HOME/runs/bq_v32s234_p1 BQ_NRUNS=64 \
          BQ_VEC_DIR=research/data/suite/board/v32s234/vec BQ_SAMPLE=collatz_s4 \
          research/tools/suite/board_suite.sh research/data/suite/board/v32s234 $(grep -v '^#' research/data/suite/board/v32s234/PART1.txt) \
          2>&1 | tee ~/board_suite_v32s234_p1.log; echo "exit ${PIPESTATUS[0]}"

    **Rings, in the same session, before and after the run:**
    - The August ring route (`ring`, RO_FORCE=1, as every session).
    - The FCLK0 ring route exactly as item 78 ran it. From cells/, once:
      `mkdir -p build/hw/ro_many_fclk_top && cp ../research/board/ro_many_fclk/{ro_many_fclk_top.bit,ro_many_fclk_top.sdf,toolchain.txt} build/hw/ro_many_fclk_top/`,
      with md5 906aa521e9472e3d27617fe4aa657561 checked, and item 78's `F()`.
    - Order: `ring before; F p1a`, then the run, then `ring after; F p1b`.
    - Paste beside the result: the two August ratios, and the two `timebase fclk: ... host / FCLK0 median X` lines.

    **Pass: the last line is `board_suite: 65 of 65 kernels PASS`, the line before it is
    `board_suite: rebuild sample: REPRODUCED collatz_s4`, and the exit code is 0.**
    Please send back:
    - ~/board_suite_v32s234_p1.log;
    - $HOME/runs/bq_v32s234_p1/*/{rebuild.txt,bitcheck.txt,time.txt,board.log,judge.txt};
    - the ring logs (item 78's list, with p1a / p1b in place of a / b).

    **What other last lines mean:**
    - **`K_sS: NOT RUN (shipped bits refused: ...)`**: that file is not the one the farm made (BITCFG). Send its
      bitcheck.txt. It says nothing about silicon.
    - **`K_sS: NOT RUN (vectors refused: ...)`**: the checkout's vector file is not the filed one (MD5SUMS). Send
      `md5sum research/data/suite/board/v32s234/vec/K.*`. It says nothing about silicon.
    - **`rebuild sample: NOT REPRODUCED collatz_s4`** (collatz_s4 NOT RUN), not a board result. Send its rebuild.txt.
      Every other route of the run still ran the farm's bits, but the part does not pass. The rebuild.txt says which
      case it is:
      - "bits BITCFG ..., not the shipped ...": the desk's toolchain or prjxray database makes other bits than the
        farm's from the same fasm.
      - "sdf ..., not b628dd1b": the route came out different. The build ran BUILD ad0d044d93's code on the pinned
        inputs, and here it reproduced, so this would be a desk difference too (nextpnr binary, yosys, OS).
      - "REFUSED: ...: NOT the route judged (nothing built)": an input is not the one PIN names (SIZES / TRIMS / the
        MLIR at BUILD), or the clone lacks BUILD. Nothing was built.

    **PREDICTION (written 2026-12-23 07:18 UTC by helper board79, before any board result):**
    - **65 of 65 PASS: 7187 calls x 64 transactions = 459968, every answer the C's, no disagreeing runs, no hang.**
      - Items 75 (35 / 35), 73b s2 (38 / 38) and 70 (60 / 60) passed every route at nruns 2.
      - Every route passed 4 / 4 draws on the farm, and 55 of them passed SLOW_MAX (kwin_ship).
      - The random vectors stay inside each kernel's declared domain.
    - **Per call, board / measured-band GLS 0.95-1.01** on the calls that ARE the gate's vectors: the first lines of a
      scalar file are its kernel's own vector file. A memory file's first calls have the gate file's specs but re-drawn
      arrays, so they have no GLS figure. Source: helper boardtool's board-vs-model table over items 67-75, geomean
      0.983, range 0.950-1.010, 228 routes. Latmin is now the minimum over 64 runs, not 2.
    - The p8 and x8 forms (14 + 14 routes) and if_convert s2-4 (v32's own) are on silicon for the first time. The
      prediction for them is the same.

    **What a FAIL means:** a FAIL is `odata X, the C says Y` on call j, an array that differs, `the runs disagreed
    (mism_st odd)`, or a hang.
    - **On a random call** (j past the kernel's edge vectors; vec/K.why gives the edge count): a silicon
      counterexample on an input the gate never had.
    - **On an edge call:** a failure the gate's 2 transactions did not reach. That is the 1-in-17-34 race kind, the case
      nruns 64 exists for.
    - Either way, send that route's $HOME/runs/bq_v32s234_p1/K_sS directory. Research runs its measured-band GLS on the
      shipped bits' route with the same vector file and nruns. A FAIL that the GLS does not reproduce is a SIM-VS-BOARD
      gap (rows 9 / 14).
    - If the FAILs are confined to one form (p8 / x8 / v32's own), that form is the suspect before the flow.

**Part 2 (2026-12-23 14:29 UTC: SPLIT into item 79b, PART2B.txt, filed, and 79c, PART2C.txt, filed 16:00 UTC; see their sections) -- as first written: the 25 routes of fir, iir, image_resize, loop_path,
nested_loop, share_test_1, single_loop, sumi3_mem, vector_rescale, video_filter.**
- Size: 900-3000 array words per call, 2423 calls x 64 (image_resize 65) = 155378 transactions. Every array word is
  written and read back over JTAG: 14.3 M accesses, i.e. 4.0 h at 1 ms per access and 39.9 h at 10 ms, + 0.1 h
  programming.
- Part 1's access time is
  `awk '{s+=$2} END {print s}' $HOME/runs/bq_v32s234_p1/*/time.txt` seconds, less 65 x ~15 s programming, over
  1145657 accesses.
- With it, research files part 2 whole if it fits ~12 h. Otherwise it is split by kernel, or given fewer calls
  (randvec.py --n, linear in the count; the files then change and MD5SUMS with them).
- Its command is part 1's with `PART2.txt`, `BQ_OUT=$HOME/runs/bq_v32s234_p2`,
  `~/board_suite_v32s234_p2.log`, `BQ_SAMPLE=iir_s3`, and the BUILD check on 66ac848bb2d93d45136ba5bc6e6bea9ce4a81509. iir_s3 is an a18 route, built with the code of its BUILD
  66ac848bb2. A rebuild of it through this command (helper board79, 258fcc03cd + this item's files, empty rcache,
  1965 s) reproduced the shipped BITCFG 2f190ce9, and kwin_ship task 66's rebuild made the same trimmed fasm. Unpinned,
  at 3ee5ec8232, it did not (above).
- **Pass: `board_suite: 25 of 25 kernels PASS`, the line before it `board_suite: rebuild sample: REPRODUCED iir_s3`,
  exit 0.** The rings go before and after, as in part 1.
- **Prediction (written 2026-12-23 07:18 UTC): 25 of 25 PASS, 2423 calls, every array word the C's at every call.**
  Items 73, 73b s2 and 75 ran these kernels' seed-1 / seed-2 routes (flows v28 / v29), on 1-3 calls each at nruns 2.
  - A wrong array on vector_rescale or video_filter with the others passing points first at the RAMB18 read path. That
    path is untimed in the GLS, and the RAM / line-y split is the item-75 "worst" finding (research/data/tripfuse/
    stagemon/memfix/).

**Dry run here (helper board79; research/data/boardtool/item79_dryrun.txt).** The specs as filed (BUILD= / PIN=) were
checked at 258fcc03cd + this item's files. The first runs were at 0d67f4aebb. Each part's command was run with BQ_MOCK=1
BQ_SKIP_REBUILD=1 (cells/hw/mock_xsdb_vec.tcl answers with the C's own values):
- Part 1: 65 of 65 PASS, 7187 calls, exit 0 (146 s). Part 2: 25 of 25 PASS, 2423 calls, exit 0 (244 s). Same at
  0d67f4aebb and at 3ee5ec8232.
- Every route reached "runs the SHIPPED bits ... (BITCFG checked)", with both BITCFG checks OK (the file, then the copy
  where xsdb reads it). Every route loaded vec/K.hex at vec/K.nruns and wrote its time.txt.
- **The rebuild samples for real**: board_suite.sh with BQ_MOCK=1 and BQ_SAMPLE=K_sS on that one route, a18
  8eb763d9512916cd (toolchain.sh rc 0), an empty rcache (as the desk has), 2 shared CPUs.
  - **Pinned, at 258fcc03cd:**
    - **collatz_s4 REPRODUCED** with BUILD ad0d044d93's code (BITCFG 180c2c68 = the shipped; sdf b628dd1b, fasm
      3ceb03f8; 1802 s).
    - **iir_s3 REPRODUCED** with BUILD 66ac848bb2's code (2f190ce9, sdf 066fdc6b; 1965 s).
    - test_board_rebuild_pin.sh on collatz_s4.spec: ALL PASS (control + 6 refusals). NEG 4, a spec pinning another
      nextpnr, is refused before anything is built; that is why the filed PINs carry no npnr (Toolchain, above).
  - **Unpinned (HEAD's code):**
    - At 0d67f4aebb: collatz_s4 (1403 s), iir_s3 (1755 s) and if_loop_2_s4 (1433 s) REPRODUCED.
    - **share_test_2_s2 NOT REPRODUCED:** "sdf 1ff9f4c4, not a81ebe28" (2883 s). Bisected with the same rebuild:
      - at ec1908c88c (61d6c3a6bd^): a81ebe28 / BITCFG 9d396d9c (2400 s; sizer round 1 short 15, clean at round 4);
      - at 61d6c3a6bd (the sign-off gates landed): 1ff9f4c4 (4376 s; round 1 short 19, round 5 final with 4 short).
    - At 3ee5ec8232: collatz_s4 REPRODUCED (1215 s). **iir_s3 NOT REPRODUCED: sdf 3f3044cc, not 066fdc6b** (1163 s).
      Between the two trees the only build-code change that can move an sdf is the sign-off set 0647ce6577. Not
      bisected.
- **Negatives** (at 0d67f4aebb, and again at 258fcc03cd with the pinned specs: the same lines):
  - one bit file replaced by another route's (collatz_s3 <- collatz_s4's; fir_s2 <- iir_s2's): each `NOT RUN
    (shipped bits refused: ... BITCFG <the other's>, not the spec's ...)`; the untouched routes PASS; exit 1.
  - one hex digit of one scalar vector changed (collatz.hex), and one array word of one memory call changed
    (memsum.hex): each `NOT RUN (vectors refused: K.hex md5 ..., MD5SUMS ...)`.
  - image_resize.nruns changed 65 -> 64, or removed, and MD5SUMS removed: each refused. (At HEAD's board_suite.sh,
    before this item's patch, the changed collatz.hex PASSES: the vector check is new.)
  - MOCK_CORRUPT=53 on collatz_s3 and MOCK_CORRUPT_MEM=41 on fir_s2 (the judge on shipped bits): each FAILS exactly
    that call; exit 1.

**Order:** after item 78 (done). Part 2 (79b) after part 1's result. Item 77 (x8 seed 1) is still a draft; this item
does not wait for it.

## 2026-12-23: item 78 -- the ring thermometer on the crystal's clock: ro_many_fclk_top (FCLK0 counted inside the ring window) beside the August ring route, one session of ~25 min

**Why:** the ring "thermometer" times its window with the host's wall clock (cells/hw/ro_many_measure.py: `clock
microseconds` around `after 4000` between the run / stop JTAG writes; ro_many_top has no on-chip time reference), while
the kernels count FCLK0 cycles on the chip. So the August -> 2026-11-29 move (0.9229, uniform at every ring length,
while item 48's on-chip-timed August kernel did not move, R 1.0005) is the die OR the host clock: open (JOURNAL
2026-11-29 20:50; owner PROGRAM 2026-12-22 23:16 item 7). Every session since has read 0.9229-0.9257 on the board
agent's desktop. ro_many_fclk_top is ro_many_top's 128 rings plus one counter clocked by FCLK0 in the SAME window (same
run / clear bits and synchronisers, address 14). Its rings are then timed by the crystal, and every window prints the
host's clock against the crystal. Research data: research/data/boardtool/d_fclk0_design.txt.
- New route (its rings are not the August rings), built by helper boardtool 2026-12-23 00:37-00:39 UTC and rebuilt
  identically (sdf / fasm / routed json / bit payload): research/board/ro_many_fclk/ (bit 906aa521e9472e3d27617fe4aa657561,
  payload b18e8252cb5e171faa081035cf10c81d, sdf d6136b187f0e09beedf06d10875409ca, fasm 8bd14a8f62855b26f06fb0bd1dfe54d3;
  nextpnr a18 8eb763d9512916cd, NEXTPNR_FREQ=200, seed 1; Fmax slot counters 232-266 MHz, fclk0 208 MHz; ffmux clean;
  research/data/boardtool/d_ro_many_fclk_route.txt). (committed 2026-12-23 with README.md and toolchain.txt; routed json not committed: rebuild, 2 min)
- Checked without the board: the measure script's default path is unchanged (the TCL it writes is byte-identical, and
  August's raw logs give measured.tsv 5b0eee1c as committed). Fed August's raw logs with a host clock made 7.7 % fast,
  the FCLK timebase returns the August periods exactly and prints host / FCLK0 1.077000; the host timebase gives them
  x 1.077 (the negative control). A poisoned or zero FCLK read, no PS clock readback, or a bypassed IO PLL each exit 1.
  An RTL simulation of the new top (iverilog, the TCL's scan protocol) counts FCLK0 over exactly the run window, and
  fails when the counter is forced ungated.

78. **The ring thermometer on FCLK0** -- one session. `XRAY_DB` is not needed (no rebuild). From cells/:

        mkdir -p build/hw/ro_many_fclk_top && cp ../research/board/ro_many_fclk/{ro_many_fclk_top.bit,ro_many_fclk_top.sdf,toolchain.txt} build/hw/ro_many_fclk_top/
        md5sum build/hw/ro_many_fclk_top/ro_many_fclk_top.bit      # must print 906aa521e9472e3d27617fe4aa657561 (else stop)
        F() { RO_DESIGN=ro_many_fclk_top RO_FORCE=1 RO_MEAS_TSV=$PWD/build/hw/ro_many_fclk_top/measured_$1.tsv \
                hw/board.sh python3 hw/ro_many_measure.py > build/hw/ro_many_fclk_top/ring_$1.log 2>&1; echo "fclk $1 exit $?"; }
        # order: August ring (as every session: common_n.sh's ring()), F a, August ring, F b
        ring before; F a; ring mid; F b

   (`ring` = the board agent's August-route function, RO_FORCE=1, ratio to August by tools/ring_ratio.py, unchanged.)
   The first group of each F session catches CPU0 in the BootROM (`rst -system`, as every bench run does), programs
   the bit, sets FCLK0 = IO PLL / 10 and the level shifters, and reads the PS clock registers back (PSCLK line).
   **Pass:** both F runs exit 0, and each log has a line
   `timebase    fclk: periods from the FCLK0 count (the crystal); host / FCLK0 median X (range A-B) over 32 windows`.
   Please paste those two lines, the PSCLK line of raw/g00.log, the two August ratios, and send
   build/hw/ro_many_fclk_top/{ring_a.log,ring_b.log,measured_a.tsv,measured_b.tsv} and raw/ back.
   **PREDICTION (written 2026-12-23, before any build or run):**
   - PSCLK: io_pll_ctrl 0x0001e008 (FDIV 30), fpga0_clk_ctrl 0x00100a00, pll_status 0x3f: f_FCLK0 = 100.000 MHz
     (hw-docs/02-zynq-ebaz4205.md).
   - host / FCLK0: median 1.0000 +- 0.0010, range within +- 0.002 of it (an NTP-disciplined desktop; JTAG latency
     enters both ends of a 4 s window alike: ~1e-4).
   - The two F runs' median FCLK-timed ring periods agree to 0.2 %, as the August route's two readings do (they span
     0.3 % over 25 days).
   **What a result means:**
   - host / FCLK0 inside 1.000 +- 0.002: the desktop's clock is right. Every August-route ratio since 2026-11-29
     (0.9229-0.9257) is then a crystal-true ratio, and August's own window stays the only open term.
   - Outside: every ring ratio since 11-29 carries the desktop's clock error. Correct them by that factor (the same
     session's August ratio x host / FCLK0), and from then on the FCLK route is the thermometer.
   - Exit 1 with "FCLK0 count 00000000" or a PSCLK refusal is FCLK0 not reaching the PL (level shifters, clock off),
     and exit 2 with "could not catch CPU0" is the PS setup. Neither is a measurement: send raw/g00.log. Liveness /
     order / constants failures mean what they mean for the August route.
   **Optional, owner (the only way to touch August itself):** if the machine that ran the August session still exists,
   run `F owner` once FROM IT. host / FCLK0 near 1.077 there makes "August's 7.7 % was the host clock" likely. It is
   not proven, because a VM / WSL guest's drift need not reproduce. Near 1.000 points at the die, or at a host state
   that is gone.
   **Does not show:** anything about August's host clock (except the optional step); temperature or supply (the XADC
   reads 0 on this board); the new route's rings against the August rings ring for ring (different routes).

## 2026-12-22: item 76 -- which pulse widths the fabric passes: the GLS's transport wires against inertial ones, on silicon (pulse_top, two routes, one session of ~15 min)
The flow's GLS passes any pulse through a routed wire (transport, prims.v ICBUF -DGLS_TRANSPORT_IC); on the x8 add
chains that keeps ~30 ps glitch storms alive and they are > 98 % of the simulation time. The inertial build (a pulse
narrower than a wire's delay dies) is 15-60x faster but moves a Dynamatic edge (fold64 / quadrec;
research/data/speed/vvp/README.md, "What follows" 3), so the choice is the owner's and needs board evidence. This item
measures, on silicon, the narrowest pulse that reaches a flop through one routed wire, 1 / 2 / 8 LUTs, 4 / 16 CARRY4
(an adder's propagate chain) and a 20 / 40-column wire, with every pulse width measured on the board by the cell's own
rings, and says which model the board matches. Simulation and construction checks only so far (both routes' bits
EQUIVALENT to the routed JSON; both wire models run on the decoded bits; the judge separates them on simulated boards,
its negative controls give no verdict; the board script's parser and rig checks tested on synthetic logs). Research
data: research/data/pulsewidth/README.md.

76. **Pulse widths through the fabric (pulse_top): transport or inertial wires** -- research/board/pulsewidth/ (two
   routes: s1 bit a7f42d46538062a4353787c918e27d0f / sdf 3fcc8bd97071b73482511e2365b82763, s2 bit
   3849b9cebac39cb5c05eacac33dc9a47 / sdf bc6348d9b18062078afc9133424ba17a; nextpnr 8eb763d9512916cd; predicted.tsv
   committed before any run; cells/hw/pulse_width/). ro_many's JTAG harness. 128 cells per bitstream (16 groups x 8):
   a fork, two LUT arms, an XOR generator (one high pulse per launch edge, width = the arms' skew), the path under test,
   a toggle flop counted per pulse launched. Per group, twice: ring through arm A, ring through arm B (their period
   difference / 2 IS the pulse width, measured here), PULSE (~10^6 pulses), NEG (generator off: must count 0). Only the
   selected group runs; power-up and the end of the script leave everything parked. From cells/:

       for s in s1 s2; do
         hw/board.sh python3 hw/pulse_width/pulse_measure.py ../research/board/pulsewidth/$s/pulse_top.bit \
           ../research/board/pulsewidth/$s/predicted.tsv build/hw/pulse_top_$s; echo "measure $s exit $?"
       done

   plus the August ring route in the same session (RO_FORCE=1), its median ratio pasted beside the result. (xsdb /
   hw_server from VIVADO_LAB as for item 5; the script programs the device itself on the first group; RO_WINDOW_MS
   default 1000, ~5 min per route.)
   **Pass:** exit 0 and a `=== BOARD: ... ===` verdict line on both routes, the same verdict on both. Exit 2 = RIG FAIL:
   the readback failed its own checks (constants, group echo, poison, a dead or overflowed ring, a dead launch ring),
   ANY pulse counted in NEG, the LONG one-wire cell (w ~ 2.5 ns) below f = 0.99, or a ring period > 30 % off the
   median board / GLS ratio (a slot counter that cannot follow its ring): nothing is a measurement. Exit 1 = fewer
   than 8 cells where the models differ and the board decided: the run does not separate them. Please paste the lines
   from `launch ring` to the verdict (the per-kind table: kind, board threshold bracket, cells |w|:f) for both routes,
   and build/hw/pulse_top_s*/measured.tsv + raw/ back.
   **PREDICTION** (GLS of the decoded bits at x 0.23 / CARRY4 0.37, the board's 2026-11-29 point; the two iverilog
   builds differ only in the wires; each model's rule is applied to the widths the BOARD measures):
   - TRANSPORT (the flow): every cell with |w| > 90 ps counts every pulse (f = 1), whatever the path; |w| < 50 ps
     counts none (the flop's ASSUMED 70 ps minimum pulse width is the only filter). Per-kind thresholds all inside
     50-90 ps, flat from one wire to 16 CARRY4 and a 40-column wire. Verdict `BOARD: TRANSPORT-LIKE`.
   - INERTIAL: a cell passes only if |w| exceeds the longest single routed wire on its path, D = 326-2452 ps at
     x 0.23 on s1, 299-2607 on s2 (s1 / s2 median per kind: one wire 653 / 570, L1 552 / 563, L2 440 / 482,
     L8 500 / 481, C4 791 / 785, C16 1080 / 938, 20 columns 892 / 874, 40 columns + 50 rows 2293 / 2342 ps).
     Thresholds track the longest wire, not the number of stages. Verdict `BOARD: INERTIAL-LIKE`.
   - The two differ on 59 cells of s1 and 70 of s2 (4-14 per kind). Fed a board table made from each GLS, the judge
     says TRANSPORT-LIKE / INERTIAL-LIKE on all of them (both routes; also with s1 simulated at x 0.50, rings 1.35x
     slower, judged against these x 0.23 predictions); with f shuffled or inverted it gives no verdict.
   - `BOARD: NEITHER` is a real outcome, not a failure: thresholds between the two (silicon is expected to filter
     below a wire's whole delay but above nothing). Then the per-kind bracket table is the answer: the pulse width a
     minimum-pulse-width wire model would need, and whether it grows with path delay.
   NEG: 0 in every cell (both models). LONG group (arms 1 / 9): f = 1 in every cell (both models).
   **What it decides:** TRANSPORT-LIKE keeps the flow's wire model (the inertial speed-up is not admissible as it is);
   INERTIAL-LIKE supports the inertial build; NEITHER gives the filter width to put on the wires instead, to be checked
   against the Dynamatic edges it moves. **Does not show:** low pulses (only high ones are generated), LUTs with
   several inputs moving at once, a carry chain other than its propagate path; "did not arrive" includes "arrived
   narrower than the flop's real minimum pulse width" (kind W, one wire into the flop, is the floor to compare with);
   one die, one operating point per run.

## 2026-12-14: item 75 -- the flow v29 candidate composition on silicon: its 35 seed-1 routes (fused trip regions, the lap cut, the sink-class split, x4 by measurement), one unattended run

**Why:** the flow v29 candidate is flow v28 + BDC_TRIP_FUSE=1 + BD_SKEW_GATE_LAPS_OFF=1 + BDC_TRIP_SPLIT=3 + X4_ALWAYS=1
(research/data/tripfuse/README.md, "The flow v29 candidate composition, final").
- BDC_TRIP_FUSE=1: an unrolled trip's datapath is ONE fused region with one matched delay.
- BD_SKEW_GATE_LAPS_OFF=1 (the lap cut): rule E's request walk may not leave the checked bd_steer.
- BDC_TRIP_SPLIT=3: no fused region mixes members whose results end in different kinds of sink.
- X4_ALWAYS=1: suite_x4.sh tries x4 after every passing x2 route and ships it only if it measures faster.
- Item 74 puts 9 of the candidate's routes on silicon (collatz / collatz64 s1-4, sqrtsub s1). This item is the
  candidate's whole seed 1: 35 kernels, the same kernels and seed as item 73 (flow v28), so 73 against 75 is the A/B.
  collatz / collatz64 / sqrtsub s1 are item 74's routes (same specs, same sdfs); the other 32 trimmed fasms are in no
  earlier item.
- Latency summed over the calls, routed GLS, composition / v28 at seed 1: geomean 0.864 (0.56 while_loop_3 to 1.15
  memsum); over seeds 1-4, 140 / 140 PASS-clean, 0.866 (research/data/tripfuse/comp_ab_final.txt). At the GLS edge
  (research/tools/ouredge, delay lines trimmed until the GLS fails): 0.904 of v28 over 35 kernels
  (research/data/tripfuse/edge_comp_partial_0456.txt).

**Audits:** T263 (the lap cut SOUND, every bd_steer) and T264 (claude/audit, audit/REPORT.md: =3 and X4_ALWAYS, no
correctness problem; it asked for a bundling check at every storage stage and for lfsrfind s2's late changes to be
explained before a board item -- both below).

**Checks they have passed:**
- 4 / 4 m50 draws rule-CLEAN, bits EQUIVALENT, ffmux-clean on the farm (tripcut_a / tripsplit3_a / x4all_a / x4all_b,
  nextpnr a18 8eb763d9512916cd, in place).
- The corner check (sc_v29s1, splitcorner.sh, sc_v28s1's points): 32 / 32 PASS at fast and at slow, the slow point on
  the whole netlist, runts 0, 96 EQUIVALENT (research/data/tripfuse/checks_v29s1/sc_rows.tsv); item 74's 3 in
  research/data/tripfuse/board_cut/checks/.
- The back-pressure check (bp_v29s1, output held 4 us at fast and mid): 32 / 32 PASS, lost 0 (checks_v29s1/bp_rows.tsv).
- **Every spec has the trimmed fasm md5 of a rebuild that hit its sdf**, and sc_v29s1's and bp_v29s1's independent
  rebuilds agree on all 32, so board_rebuild.sh refuses any route that is not the one judged.
- **A bundling check at every storage stage (audit T264 Q2; research/data/tripfuse/README.md "The composition's checks
  before a board item").** research/tools/regionmon/gen_stage_mon.py watches the first latch of every bd_link / bd_pipe
  in the routed GLS (request at the controller's pin, data and enable at the latch's pins), on all 35 routes at
  bench_gate's max / min / worst (farm sm_v29s1; v28's 38 seed-1 routes as the control, sm_v28s1; tables
  research/data/tripfuse/stagemon/). 278 stages are fed by a fused region, 1140 by anything else.
  - The latch's own conditions hold on every stage at every corner: data stable at the close >= 2906 ps, and from the
    close to the next change >= 507 ps (v28's routes: 2044 / 336).
  - Region-fed stages: no bit moves while the latch is open at max or min (0 of 278); at worst 8 stages, <= 380 ps,
    against 18 stages, <= 881 ps on v28's routes.
  - The negative control fires: the same bits against the region's request taken BEFORE its line are late on 272-274 of
    278 stages.
  - lfsrfind s2 (audit T264's other question; not a route of this item): its late changes are mid-run tokens on 1-bit
    region results, each stable >= 5.3 ns before its latch closes (stagemon/lfsrfind_s2_x4).
  - **Bench answers at max / min / worst** (the farm runs printed the monitor in the bench's output and corrupted the
    memory dumps; fixed and rerun locally): every route right at max and min. At worst, vector_rescale s1 and
    video_filter s1 return wrong arrays, on v28's routes (item 73) as on these. It is the RAM: worst runs the RAMB18
    at y 1.0 of prjxray's SLOW_MAX against delay lines at 0.21; with only the RAM moved to y 0.8 both PASS
    (vector_rescale also at 0.5 / 0.65; research/data/tripfuse/stagemon/memfix/). Item 50 measured the RAM's CLK -> DO at
    y 0.30 on silicon, on the write-first path; the READ path has never been timed.

**Toolchain: as items 66-74, `TC=$HOME/dev2/proj/afpga-npnr/tc/x34`.** If x34 refuses a route for an sdf mismatch, stop
after the first two and send their rebuild.txt: a binary difference, not a board result.

**Tree: exactly 3d9e578be3** (the commit that adds this item; any later tree with the same bdc/, cells/ and
research/tools/ rebuilds the same), with `build/frontend` copied from THAT checkout's `cloud/fixtures/frontend`,
dynamatic linked, as item 67. countloop / fold64 / horner / iterative_sqrt / quadrec / twoloops / varshift / xorshift s1
are x4: their specs' MLIR= names cloud/fixtures/frontend_u4/K (in the tree). Each spec's ENV carries the knobs of the
request that built its route, so board_rebuild.sh's in-nextpnr sizer runs the same rules: the 8 composition-own routes
(research/data/tripfuse/board_comp: 6 x4 with X4_ALWAYS=1, image_resize / share_test_2 under =3) all four knobs; the
other 27 are the arm + cut's own routes (BDC_TRIP_FUSE=1 BD_SKEW_GATE_LAPS_OFF=1), which =3 and X4_ALWAYS do not change
(audit T264 reproduced that emission identity).

75. **The v29 candidate's seed-1 routes on the board** -- one unattended run, about 9 h (35 in-place rebuilds of
    ~15 min; the calls take seconds). `XRAY_DB` set. From the repo root:

        TC=$HOME/dev2/proj/afpga-npnr/tc/x34 cells/verify/toolchain.sh    # must pass
        TC=$HOME/dev2/proj/afpga-npnr/tc/x34 BQ_OUT=$HOME/runs/bq_v29s1 research/tools/suite/board_suite.sh research/data/suite/board/v29 2>&1 | tee ~/board_suite_v29s1.log; echo "exit ${PIPESTATUS[0]}"

    plus the August ring route in the same session (RO_FORCE=1), its median ratio pasted beside the result.
    **Pass: the last line is `board_suite: 35 of 35 kernels PASS`, and the exit code is 0.** Please send
    ~/board_suite_v29s1.log and $HOME/runs/bq_v29s1/*/{rebuild.txt,board.log,judge.txt} back.
    **Prediction, written 2026-12-14 before any run: 35 of 35 PASS, 277 of 277 calls; per call 0.93-0.98 x the routed
    GLS** (item 67: 0.950 / 0.955 geomean over seeds 1 / 2); **with item 73 run, the board's latency sum v29 / v28 per
    kernel within 0.05 of the GLS's** (0.864 geomean at seed 1).
    **A FAIL** ("odata X, the C says Y", or an array) is the first silicon counterexample to the composition: send that
    kernel's $HOME/runs/bq_v29s1/K_s1 directory and its cells/build/hw/K_bench_gen/; research runs its measured-band
    GLS on the decoded bits. A vector_rescale_s1 or video_filter_s1 FAIL
    with an array wrong and the others passing points first at the RAM's read path (above), and item 73's same two
    kernels tell whether it is v29's.

**Dry run here (BQ_MOCK=1 BQ_SKIP_REBUILD=1, the 35 specs, at 44345957cf + the v29 dir):** 35 / 35 PASS, 277 calls,
exit 0 (research/data/suite/board/v29/dry_run.txt). Negative: MOCK_CORRUPT=1 on memsum_s1 + xorshift_s1: 0 of 2
("odata ffff359b, the C says ffff359a"; "odata 2b1f4d62, the C says 2b1f4d63"), exit 1.

**Order:** after items 73 (the A/B's control) and 74 (9 of these routes, a short run). Before 73b.

## 2026-12-13: item 74 -- trip fusion + the rule-E lap cut on silicon: collatz s1-4, collatz64 s1-4, sqrtsub s1 (9 routes), one unattended run

**Why:** this is the flow v29 candidate: flow v28 + BDC_TRIP_FUSE=1 + BD_SKEW_GATE_LAPS_OFF=1.
- BDC_TRIP_FUSE=1 makes an unrolled trip's datapath ONE fused region with one matched delay
  (research/data/tripfuse).
- BD_SKEW_GATE_LAPS_OFF=1 is the lap cut: rule E's request walk may not leave the checked bd_steer, nor take any
  bd_steer's select -> output arc (cells/verify/skew.py --gate-laps-off).
- Neither a fused trip region nor a route sized under the cut has been on silicon. None of these 9 trimmed fasms is in
  any earlier item.
- These are the candidate's fastest routes against v28. Latency summed over the calls, same seed, routed GLS:
  - collatz: 0.677-0.751 of v28 (geomean 0.713);
  - collatz64: 0.583-0.614 (0.600);
  - sqrtsub s1: 0.74.
  The fusion alone was 1.21 / 1.07 / 2.93 of v28 on them: its losses on these kernels were lap-driven pads.

**Audit:** T263 (claude/audit ab8d8c55e8, audit/REPORT.md).
- The bd_steer lap cut is SOUND, for every bd_steer.
- The audit rebuilt collatz s1 and sqrtsub s1 from clean, byte-identical to these specs' routes.
- Its own GLS and select monitor: right at 5 corners, RISK 0.
  - Least select-stable time at a steer join rise: 285-1887 ps, thinnest sqrtsub br9 422 ps at FAST_MIN.
  - At a bd_mux ctl_req rise: 285 ps (collatz umux0, FAST_MIN).

**Checks they have passed:**
- 4 / 4 m50 draws, rule-CLEAN under the cut, bits EQUIVALENT, ffmux-clean. These ran locally under
  research/cluster/requests/tripcut_a.sh's body (792507b05b; sqrtsub s1 at 66f1082df3), nextpnr a18
  8eb763d9512916cd, in place.
- The corner check (splitcorner.sh, sc_v28s1's points): 9 / 9 PASS at fast and at slow, the slow point on the whole
  netlist at 24 ns, runts 0.
- The back-pressure check (bpcheck.sh, output held 4 us at fast and mid): 9 / 9 PASS, lost 0.
- Rows: research/data/tripfuse/board_cut/checks/.
- **Every spec has the trimmed fasm md5 of a rebuild that hit its sdf.** Two independent rebuilds per route (the two
  checks') agree on all 9, so board_rebuild.sh refuses any route that is not the one judged.
- **The fused regions' own lines (audit T263 Q4 iii; research/tools/regionmon, research/data/tripfuse/board_cut/regionmon/).**
  - The measure: at each fork-output link, the least time the region's bits had been stable when the link's request
    rose. GLS at bench_gate's worst / min / draw:1 / draw:2 / max corners.
  - Late changes (bits moving while the request is high): 0 on every route and corner, 45 runs (9 routes x 5 corners).
    **Coverage caveat (audit T264, 2026-12-14):** this is on the fork-output links regionmon watches. Region outputs
    taken by a bd_pipe stage-0, or through a fork alias, were not watched; the audit counts 198 such stages over the v29
    composition's netlists. These 9 routes' regionmon claim stands for the watched links only.
  - The monitor's negative control (the same bits against the request BEFORE the region's line) shows 193,379.
  - Thinnest per route:
    - collatz s1-4: 1243 ps (s3, worst); 2036 ps or more on every other route and corner;
    - collatz64 s1-4: 2139 ps (s2, min); 3356 ps or more on every other route and corner;
    - sqrtsub s1: 41 ps (n72, worst) and 204 ps at its exit select n77; 1509 ps or more at min and the draws.
  - bench_gate's worst corner puts CARRY4 at 1.0 against the measured 0.37 (item 36). sqrtsub's region ends in a
    carry chain, so 41 ps is that corner's margin, not the board's expected one.
  - n72 feeds a steer's data, captured behind that steer's own link.

**Toolchain: as items 66-73, `TC=$HOME/dev2/proj/afpga-npnr/tc/x34`.** If x34 refuses a route for an sdf mismatch, stop
after the first two and send their rebuild.txt: a binary difference, not a board result.

**Tree: exactly a5c4f9fda4** (the commit that adds this item; any later tree with the same bdc/, cells/ and research/tools/
rebuilds the same). Copy `build/frontend` from THAT checkout's `cloud/fixtures/frontend`, dynamatic linked, as item 67.
The specs' ENV carries BDC_TRIP_FUSE=1 and BD_SKEW_GATE_LAPS_OFF=1, so board_rebuild.sh's in-nextpnr sizer runs the
flow's rule with the cut.

74. **Trip fusion + the lap cut on the board** -- one unattended run, about 2.5 h (9 in-place rebuilds of ~15 min; the
    calls take seconds). `XRAY_DB` set. From the repo root:

        TC=$HOME/dev2/proj/afpga-npnr/tc/x34 cells/verify/toolchain.sh    # must pass
        TC=$HOME/dev2/proj/afpga-npnr/tc/x34 BQ_OUT=$HOME/runs/bq_cut research/tools/suite/board_suite.sh research/data/tripfuse/board_cut 2>&1 | tee ~/board_suite_cut.log; echo "exit ${PIPESTATUS[0]}"

    Run the August ring route in the same session (RO_FORCE=1) and paste its median ratio beside the result.
    **Pass: the last line is `board_suite: 9 of 9 kernels PASS`, and the exit code is 0.** Please send ~/board_suite_cut.log
    and $HOME/runs/bq_cut/*/{rebuild.txt,board.log,judge.txt} back.
    **Prediction, written 2026-12-13 before any run: 9 of 9 PASS, 153 of 153 calls; per call 0.93-0.98 x the routed
    GLS** (item 67: 0.950 / 0.955 geomean over seeds 1 / 2).
    **A FAIL** ("odata X, the C says Y") is the first silicon counterexample to a fused trip region or to the lap cut.
    - A sqrtsub_s1 FAIL with the other 8 passing points first at its region line (the 41 ps above).
    - Send that route's $HOME/runs/bq_cut/K_sS directory and its cells/build/hw/K_bench_gen/; research runs its
      measured-band GLS on the decoded bits.

**Dry run here (BQ_MOCK=1 BQ_SKIP_REBUILD=1, the 9 specs, at 0457e98118):** 9 / 9 PASS, 153 calls, exit 0.
Negative: MOCK_CORRUPT=1 on collatz64_s1 + sqrtsub_s1: 0 of 2 ("odata 00000001, the C says 00000000"; "odata 00000000,
the C says 00000001"), exit 1.

**Order:** after item 73 (v28's seed-1 routes, the flow this one is measured against). Before 73b if the owner
prefers the new circuit first.

## 2026-12-12: item 73 -- flow v28 on silicon: its 38 seed-1 routes (the split C-element bd_c2n_split on every link, 3 searched routes on folded graphs), one unattended run

**Why:** flow v27 replaced every link's C-element with bd_c2n_split (cells/rtl/bd_ce.v: bd_c2n's function on both halves of
one fractured LUT6_2; O5 = the hold loop, read only by the site's own pin; O6 = q). Flow v28 = v27 + the search on
folded stride-S event graphs (research/data/fold_v28a), which ships faster routes on dot2 s1, memsum s1 and xorshift s1
(x4); the other 35 seed-1 routes are v27's. The split cell's hold half has never been on silicon, and none of these 38
trimmed fasms is in any earlier item (checked against every spec in research/data/suite/board/).

**Checks they have passed:** 4 / 4 m50 draws rule-CLEAN, bits EQUIVALENT, ffmux-clean on the farm (suite_v27 / fold_v28a,
nextpnr a18 8eb763d9512916cd, in place). The corner check sc_v28s1 (research/data/corner/sc_v28s1): 38 / 38 PASS at fast
and at slow, runts 0 on all 76 points -- share_test_1 s1's slow point judged on the whole netlist (gsplit's harness
acknowledged in a state its RTL never reaches; audit T261 Q5 traced it, and its negative control shows the whole netlist
does catch that failure). **Every slow point re-judged on the whole netlist at 24 ns (sc_v28s1w, 2026-12-12,
research/data/corner/sc_v28s1w): 38 / 38 PASS, runts 0, x 0**, every rebuild at its spec's sdf and trimmed fasm. The back-pressure check bp_v28s1 (research/data/bp):
38 / 38 PASS with the output held 4 us at fast and mid (research/tools/bp/README.md; the board's bench is a fast
consumer, so this item cannot repeat that). The C-element return gate with both halves of every split pair read
(1c5cefb765, audit T261 Q4): the 4 routes checked here >= +169 ps guarded, and no seed-1 build of suite_v27 /
fold_v28a is within 12 ps of the gate (audit's farm scan), so none of these 38 flips. **Every spec has
the trimmed fasm md5 of a rebuild that hit its farm sdf** (sc_v28s1 / bp_v28s1's own rebuilds, which agree on every
kernel), so board_rebuild.sh refuses any route the farm did not judge. countloop / twoloops / xorshift s1 are the x4
form: their specs' MLIR= names cloud/fixtures/frontend_u4/K (in the tree). digitdiv and digitsum share one trimmed fasm
(3f08c06f), as in every flow since v16: the same circuit under two names.

**Toolchain: as items 66-72, `TC=$HOME/dev2/proj/afpga-npnr/tc/x34`.** If x34 refuses a route for an sdf mismatch, stop
after the first two and send their rebuild.txt: a binary difference, not a board result.

**Tree: exactly e8e561fb7b** (the commit that adds this item; any later tree with the same bdc/, cells/ and research/tools/
rebuilds the same), with `build/frontend` copied from THAT checkout's `cloud/fixtures/frontend`, dynamatic linked, as
item 67.

73. **Flow v28's seed-1 routes on the board** -- one unattended run, about 10 h (38 in-place rebuilds of ~15 min; the
    calls take seconds). `XRAY_DB` set. From the repo root:

        TC=$HOME/dev2/proj/afpga-npnr/tc/x34 cells/verify/toolchain.sh    # must pass
        TC=$HOME/dev2/proj/afpga-npnr/tc/x34 BQ_OUT=$HOME/runs/bq_v28s1 research/tools/suite/board_suite.sh research/data/suite/board/v28 $(ls research/data/suite/board/v28/*_s1.spec | xargs -n1 basename | sed 's/\.spec$//') 2>&1 | tee ~/board_suite_v28s1.log; echo "exit ${PIPESTATUS[0]}"

    plus the August ring route in the same session (RO_FORCE=1), its median ratio pasted beside the result.
    **Pass: the last line `board_suite: 38 of 38 kernels PASS`, exit 0.** Please send ~/board_suite_v28s1.log and
    $HOME/runs/bq_v28s1/*/{rebuild.txt,board.log,judge.txt} back.
    **Prediction, written 2026-12-12 before any run: 38 of 38 PASS, 314 of 314 calls; per call 0.93-0.98 x the farm GLS**
    (item 67: 0.950 / 0.955 geomean over seeds 1 / 2).
    **A FAIL** ("odata X, the C says Y", or an array) is the first silicon counterexample to the split C-element (or, on
    dot2 / memsum / xorshift, to a searched route): send that kernel's $HOME/runs/bq_v28s1/K_s1 directory and its
    cells/build/hw/K_bench_gen/; research runs its measured-band GLS on the decoded bits.

**Dry run here (BQ_MOCK=1 BQ_SKIP_REBUILD=1, the 38 specs, at 1edae174e0):** 38 / 38 PASS, 314 calls, exit 0. Negative:
MOCK_CORRUPT=1 (the return word of call 1 flipped) on memsum_s1 + xorshift_s1: 0 of 2 ("odata ffff359b, the C says
ffff359a"; "odata 2b1f4d62, the C says 2b1f4d63"), exit 1.
**Audit (T261, 2026-12-12, audit/REPORT.md):** the fold only proposes (CONFIRMED); the fold's math CONFIRMED with
corrections; dot2's optimistic graph is eventgraph's (CONFIRMED); ce_return's twin timing OVERSTATED (minor: the q half,
fixed at 1c5cefb765, not on these routes); share_test_1 s1's slow FAIL is gsplit's (CONFIRMED, traced).
**Supersedes item 72** for the board's time: v28 contains every v26 change item 72 tests, and these are the routes the
flow ships now. Run 73 first; 72 only if there is time after.

## 2026-12-12: item 73b -- flow v28 on silicon at seeds 2-4: 114 more routes, three unattended runs (after item 73)

**Why:** one route is a sample. Item 73 runs v28's seed-1 routes; these are the same 38 kernels' seed-2, -3 and -4
routes, as items 62 / 67 ran earlier flows' (the split C-element bd_c2n_split on every link here too). None of these
114 trimmed fasms is in any earlier item (checked against every spec in research/data/suite/board/); digitdiv and
digitsum share one per seed, as always (the same circuit under two names).

**Checks they have passed:** 4 / 4 m50 draws rule-CLEAN, bits EQUIVALENT, ffmux-clean on the farm (suite_v27 /
fold_v28a, nextpnr a18 8eb763d9512916cd, in place); iterative_sqrt s3 and loop_path s2 are the routes re-placed under
the C-element return gate's q half (research/data/ceret/qhalf, seeds 1003 / 1002), the only builds of either request
within reach of it (audit T261's farm scan). **Not run at seeds 2-4:** the corner check and the back-pressure check (the
owner's corner check is once per flow, on its seed-1 routes: item 73's). **Every spec has the trimmed fasm md5 of a
rebuild that hit its farm sdf** (bqfill_v28 / bqfill_v28b on the farm, 2026-12-12; video_filter s2-s4 from two
agreeing local rebuilds each, their farm tasks having run out of memory or been preempted), so board_rebuild.sh refuses any route the
farm did not judge. countloop / twoloops / xorshift / quadrec (all three seeds each) are the x4 form: their specs'
MLIR= names cloud/fixtures/frontend_u4/K (in the tree).

**Toolchain and tree: as item 73** (`TC=$HOME/dev2/proj/afpga-npnr/tc/x34`; if x34 refuses a route for an sdf mismatch,
stop after the first two and send their rebuild.txt). **Tree: exactly 9e62c53afa** (the commit that adds this item; any later tree with the same
bdc/, cells/ and research/tools/ rebuilds the same), `build/frontend` copied from that checkout's
`cloud/fixtures/frontend`, dynamatic linked.

73b. **Flow v28's seed-2-4 routes on the board** -- three unattended runs, about 10 h each, one per seed (S = 2, 3, 4).
     `XRAY_DB` set. From the repo root, for each S:

        TC=$HOME/dev2/proj/afpga-npnr/tc/x34 cells/verify/toolchain.sh    # must pass
        TC=$HOME/dev2/proj/afpga-npnr/tc/x34 BQ_OUT=$HOME/runs/bq_v28s$S research/tools/suite/board_suite.sh research/data/suite/board/v28 $(ls research/data/suite/board/v28/*_s$S.spec | xargs -n1 basename | sed 's/\.spec$//') 2>&1 | tee ~/board_suite_v28s$S.log

     plus the August ring route in the same session (RO_FORCE=1), its median ratio pasted beside each run's result.
     **Pass: each run's last line `board_suite: 38 of 38 kernels PASS`, exit 0.** Please send ~/board_suite_v28s{2,3,4}.log
     and $HOME/runs/bq_v28s{2,3,4}/*/{rebuild.txt,board.log,judge.txt} back.
     **Prediction, written 2026-12-12 before any run: 114 of 114 PASS, 314 of 314 calls per run; per call 0.93-0.98 x
     the farm GLS** (item 67: 0.950 / 0.955 geomean over seeds 1 / 2).
     **A FAIL** is a silicon counterexample to that route (the split C-element, or on dot2 s3, memsum s3, xorshift s3 /
     s4 a route the folded-graph search picked): send $HOME/runs/bq_v28s$S/K_s$S and cells/build/hw/K_bench_gen/.

**Dry run here (BQ_MOCK=1 BQ_SKIP_REBUILD=1, the 114 specs):** 114 / 114 PASS, 942 calls (314 per seed), exit 0.
Negative: MOCK_CORRUPT=1 on fir_s3 + collatz_s4: 0 of 2 ("odata 09e781d9, the C says 09e781d8"; "odata 00000001, the
C says 00000000"), exit 1.
**Order:** item 73 first; 73b's seed 2 next; 72 only if there is time after.

## 2026-12-11: item 72 -- flow v26 on silicon: its 22 changed seed-1 routes (literal links, the C-element return gate's re-places, quadrec x4), one unattended run

**Why:** flow v26 = v25 + bdc's literal links (a link on a source-fired constant is W=1 on 1'b0) + the C-element return
gate (a fresh build whose guarded internal C-element return is negative is re-placed) + the runt monitor's .ucap.
exclusion. 91 of its 149 judged routes differ from v25's (sdf; research/data/ouredge38/tasks_v26.txt); none has run on
silicon. Seed 1's 22 first, as item 67 did.

**Checks they have passed:** 4 / 4 m50 draws rule-CLEAN, bits EQUIVALENT, on the farm (suite_v26 / v26b, nextpnr a18
8eb763d9512916cd, in place). The corner check sc_v26s1: 21 / 21 PASS at fast and at slow, runts 0 (image_resize s1's slow
point judged on the whole netlist: gsplit's verdict is not valid at x 1.0, research/tools/corner/whole_rejudge.sh). The
back-pressure check bp_v26s1: 36 / 36 seed-1 routes PASS with the output held 4 us (research/tools/bp/README.md; the
board's bench is a fast consumer, so this item cannot repeat that). **Every spec has the trimmed fasm md5 of a rebuild
that hit its farm sdf** (ouredge38_v26a / v26b's rebuilds), so board_rebuild.sh refuses any route the farm did not
judge. quadrec s1 is the x4 form: its spec's MLIR= names cloud/fixtures/frontend_u4/quadrec (in the tree).

**Toolchain: as items 66-71, `TC=$HOME/dev2/proj/afpga-npnr/tc/x34`.** If x34 refuses a route for an sdf mismatch, stop
after the first two and send their rebuild.txt: a binary difference, not a board result.

**Tree: exactly adb91f5247** (the commit that adds this item; any later tree with the same bdc/, cells/ and research/tools/
rebuilds the same), with `build/frontend` copied from THAT checkout's `cloud/fixtures/frontend`, dynamatic linked, as
item 67.

72. **Flow v26's changed seed-1 routes on the board** -- one unattended run, about 6 h (22 in-place rebuilds of ~15 min;
    the calls take seconds). `XRAY_DB` set. From the repo root:

        TC=$HOME/dev2/proj/afpga-npnr/tc/x34 cells/verify/toolchain.sh    # must pass
        TC=$HOME/dev2/proj/afpga-npnr/tc/x34 BQ_OUT=$HOME/runs/bq_v26s1 research/tools/suite/board_suite.sh research/data/suite/board/v26 binary_search_s1 countloop_s1 fill_s1 fir_s1 fold64_s1 horner_s1 if_loop_1_s1 if_loop_2_s1 iir_s1 image_resize_s1 ipow_s1 iterative_division_s1 iterative_sqrt_s1 mul_example_s1 nested_loop_s1 share_test_1_s1 share_test_2_s1 sqrtsub_s1 sumi3_mem_s1 varshift_s1 xorshift_s1 quadrec_s1 2>&1 | tee ~/board_suite_v26s1.log; echo "exit ${PIPESTATUS[0]}"

    plus the August ring route in the same session (RO_FORCE=1), its median ratio pasted beside the result.
    **Pass: the last line `board_suite: 22 of 22 kernels PASS`, exit 0.** Please send ~/board_suite_v26s1.log and
    $HOME/runs/bq_v26s1/*/{rebuild.txt,board.log,judge.txt} back.
    **Prediction, written 2026-12-11 before any run: 22 of 22 PASS, 171 of 171 calls; per call 0.93-0.98 x the farm GLS**
    (item 67: 0.950 / 0.955 geomean over seeds 1 / 2).
    **A FAIL** ("odata X, the C says Y", or an array) is the first silicon counterexample to the literal links or to a
    gate re-place: send that kernel's $HOME/runs/bq_v26s1/K_s1 directory and its cells/build/hw/K_bench_gen/; research
    runs its measured-band GLS on the decoded bits.

**Dry run here (BQ_MOCK=1 BQ_SKIP_REBUILD=1, the 22 specs):** 22 / 22 PASS, 171 calls, exit 0. Negative: MOCK_CORRUPT=1
(the return word of call 1 flipped) on fold64_s1 + image_resize_s1: 0 of 2 ("odata cd573c5d, the C says cd573c5c"; the
void kernel: "void call with no array oracle"), exit 1.

## 2026-12-08: item 71 -- flow v25's x4 loops on silicon: countloop / xorshift / twoloops / quadrec unrolled x4, 16 routes, one unattended run

**Corner sanity check (sc_u4s5, 2026-12-08, research/data/corner/sc_u4s5):** the four seed-5 routes rebuilt to their
spec's sdf and trimmed fasm (4 / 4) and PASS at both points (slow x 1.0 / lines 0.854, fast x 0.046 / lines 0.0),
EQUIVALENT, runts 0 / 0 / 0 on all 8 runs.

**Why:** flow v25 (research/data/unroll4/README.md "FLOW v25 LANDED") unrolls a counted loop x4 instead of x2 where the x2
route's timed critical cycle is mostly per-trip overhead (O share >= 0.5; no kernel list). Today that is these four
kernels, -20.8 .. -36.2 % call latency on the farm, and the v25 headline row (0.982; research/data/headline38/README.md).
No x4 route has run on silicon; the board has run x2 unrolled loops (item 67, v20).

**Routes:** research/data/suite/board/u4/ (16 specs: the 4 kernels x seeds 5-8, v24u4r's x4 arm, which v25 ships; MLIR=
names each kernel's x4 fixture in research/data/unroll4/fixtures). Every route PASSED 4 / 4 m50 draws rule-CLEAN, bits
EQUIVALENT, ffmux-clean on the farm, on nextpnr a18 (8eb763d9512916cd), sized in place (INPLACE=1). **Every spec has the
trimmed fasm md5 of a rebuild that hit its farm sdf** (ouredge38_u4's own rebuilds, countloop s5 also locally), so
board_rebuild.sh refuses any route the farm did not judge. These kernels return a word per call: the judge compares it
with the C's.

**Toolchain: as items 66-70, `TC=$HOME/dev2/proj/afpga-npnr/tc/x34`.** If x34 refuses a route for an sdf mismatch, stop
after the first two and send their rebuild.txt: a binary difference, not a board result.

**Tree: exactly 948b6b313a** (the commit that adds this item; any later tree with the same bdc/, cells/ and research/tools/
rebuilds the same), with `build/frontend` copied from THAT checkout's `cloud/fixtures/frontend`, dynamatic linked, as
item 67.

71. **Flow v25's x4 loops on the board** -- one unattended run, about 4 h (16 in-place rebuilds of ~15 min; the calls take
    seconds). `XRAY_DB` set. From the repo root:

        TC=$HOME/dev2/proj/afpga-npnr/tc/x34 cells/verify/toolchain.sh    # must pass
        TC=$HOME/dev2/proj/afpga-npnr/tc/x34 BQ_OUT=$HOME/runs/bq_u4 research/tools/suite/board_suite.sh research/data/suite/board/u4 $(ls research/data/suite/board/u4/*.spec | xargs -n1 basename | sed 's/\.spec$//') 2>&1 | tee ~/board_suite_u4.log; echo "exit ${PIPESTATUS[0]}"

    plus the August ring route in the same session (RO_FORCE=1), its median ratio pasted beside the result.
    **Pass: the last line `board_suite: 16 of 16 kernels PASS`, exit 0.** Please send ~/board_suite_u4.log and
    $HOME/runs/bq_u4/*/{rebuild.txt,board.log,judge.txt} back.
    **Prediction, written 2026-12-08 before any run: 16 of 16 PASS, 200 of 200 calls (50 per seed); per call 0.93-0.98 x
    the farm GLS** (item 67: 0.950 / 0.955 geomean over seeds 1 / 2).
    **A FAIL** ("odata X, the C says Y") is the first silicon counterexample to x4 unrolling: send that kernel's
    $HOME/runs/bq_u4/K_sS directory and its cells/build/hw/K_bench_gen/; research runs its measured-band GLS on the
    decoded bits.

**Dry run here (BQ_MOCK=1 BQ_SKIP_REBUILD=1, every spec):** 16 / 16 PASS, 200 calls, exit 0. Negative: MOCK_CORRUPT=1 (the
return word of call 1 flipped) on countloop_s7 + quadrec_s8: 0 of 2, "odata ..., the C says ...", exit 1.

## 2026-12-08: item 70b -- the cross-block token's negative control on silicon: au_dw with and without the token, 4 + 4 routes, two short runs

**Why:** item 70 asks whether the cross-block memory-order token is right on silicon. This asks whether it is NEEDED there:
the same kernel built with the token must PASS, and built without it must return wrong values. au_dw is the independent
audit's (T259) do-while shape where only the token orders the exit block's load (research/data/memorder/xblock/README.md
"xblock_neg RESULT"). On the farm: with the token 4 / 4 seeds PASS 4/4 draws, every array right; without it (each block's
first access takes no token, BDC_MEM_XBLOCK_NEG=1) 4 / 4 seeds FAIL in every draw, 2 of 7 calls right, all rule-CLEAN,
bits EQUIVALENT, no runt. A silicon run that agrees says the token is what makes these circuits right on the board, not
the board's own timing.

**Routes:** research/data/suite/board/xbneg/x/ (with the token: the flow's default build) and xbneg/negj/ (without), au_dw
seeds 1-4 each, nextpnr a18 (8eb763d9512916cd), sized in place; every spec's trimmed fasm md5 from a rebuild that hit its
farm sdf (research/data/suite/board/xbneg/README.md). negj/'s specs carry BDC_MEM_XBLOCK_NEG=1 in their ENV.

**Toolchain and tree: as item 70** (`TC=$HOME/dev2/proj/afpga-npnr/tc/x34`; **tree exactly b47b988ccf**, the commit that adds
this item, with build/frontend from that checkout's cloud/fixtures/frontend, dynamatic linked). If x34 refuses a route for
an sdf mismatch, stop and send its rebuild.txt.

70b. **au_dw with and without the token on the board** -- two unattended runs, about 2 h in all (8 small in-place
    rebuilds; 7 calls each). `XRAY_DB` set. From the repo root:

        TC=$HOME/dev2/proj/afpga-npnr/tc/x34 cells/verify/toolchain.sh    # must pass
        TC=$HOME/dev2/proj/afpga-npnr/tc/x34 BQ_OUT=$HOME/runs/bq_xbneg_x research/tools/suite/board_suite.sh research/data/suite/board/xbneg/x au_dw_s1 au_dw_s2 au_dw_s3 au_dw_s4 2>&1 | tee ~/board_suite_xbneg_x.log; echo "exit ${PIPESTATUS[0]}"
        TC=$HOME/dev2/proj/afpga-npnr/tc/x34 BQ_OUT=$HOME/runs/bq_xbneg_negj research/tools/suite/board_suite.sh research/data/suite/board/xbneg/negj au_dw_s1 au_dw_s2 au_dw_s3 au_dw_s4 2>&1 | tee ~/board_suite_xbneg_negj.log; echo "exit ${PIPESTATUS[0]}"
        research/tools/suite/negctl_check.sh ~/board_suite_xbneg_negj.log $HOME/runs/bq_xbneg_negj 4; echo "negctl exit $?"

    **Pass: the first run's last line `board_suite: 4 of 4 kernels PASS`, exit 0; and the check's line `NEGCTL SHOWN: 4
    of 4 routes ran to the end and returned a wrong word or array`, negctl exit 0.** The second board_suite run exits 1:
    that is expected (its routes are built wrong). Please send both logs and $HOME/runs/bq_xbneg_{x,negj}/*/{rebuild.txt,
    board.log,judge.txt}.
    **Prediction, written 2026-12-08 before any run:** with the token 4 of 4 PASS, 28 of 28 calls; without it NEGCTL
    SHOWN, every route wrong on at least one call (the GLS: 5 of 7 wrong on every draw).
    **If the no-token routes PASS on the board**, the board's timing orders that load without the token; the token is
    then belt-and-braces on silicon for this shape, and research needs the board's per-call latencies to see why. **If a
    with-token route FAILS**, it is item 70's counterexample on its simplest shape: send its directory.

**Dry run here (BQ_MOCK=1 BQ_SKIP_REBUILD=1):** x/ 4 / 4 PASS, 28 calls, exit 0. negctl_check.sh on negj/ with a mock
defect (research/data/suite/board/xbneg/mock/negctl_mock.txt): MOCK_CORRUPT=1 and MOCK_CORRUPT_MEM=2 give NEGCTL SHOWN;
MOCK_HANG=1 (a hang prints the same "array differs" line) gives NOT SHOWN, 0 of 4 hang-free; the passing x/ gives NOT
SHOWN. (Without a defect the mock answers with the C, so negj/ PASSES in the mock: the mock cannot show a wrong circuit.)

**70b addendum (2026-12-08 ~12:00 UTC): the second token-only shape, au_it -- two more short runs, same toolchain.** au_it is
the audit's indirect-store shape (b[i] picks the word a later iteration's load reads; research/data/memorder/xblock/README.md
"xblock_neg2 RESULT"). Farm: with the token 4 / 4 seeds PASS 4/4 draws, 5/5 calls each; without it 4 / 4 FAIL, wrong arrays
in every batch; rule-clean, EQUIVALENT, no runt. Specs: xbneg/x/au_it_s1-4 and xbneg/negj/au_it_s1-4, every trimmed fasm from
a local rebuild that hit the farm sdf (xbneg/fill_local_au_it.txt). **This part needs tree exactly a0fee2b37c (the commit that adds this
addendum)** (it carries the filled au_it specs and the run-stable research/data/suite/vec/au_it.hex, md5 0d9f08b5b4b7; the au_dw
runs above may use either tree). After the au_dw runs, from the repo root:

        TC=$HOME/dev2/proj/afpga-npnr/tc/x34 BQ_OUT=$HOME/runs/bq_xbneg_x_it research/tools/suite/board_suite.sh research/data/suite/board/xbneg/x au_it_s1 au_it_s2 au_it_s3 au_it_s4 2>&1 | tee ~/board_suite_xbneg_x_it.log; echo "exit ${PIPESTATUS[0]}"
        TC=$HOME/dev2/proj/afpga-npnr/tc/x34 BQ_OUT=$HOME/runs/bq_xbneg_negj_it research/tools/suite/board_suite.sh research/data/suite/board/xbneg/negj au_it_s1 au_it_s2 au_it_s3 au_it_s4 2>&1 | tee ~/board_suite_xbneg_negj_it.log; echo "exit ${PIPESTATUS[0]}"
        research/tools/suite/negctl_check.sh ~/board_suite_xbneg_negj_it.log $HOME/runs/bq_xbneg_negj_it 4; echo "negctl exit $?"

    **Pass: `board_suite: 4 of 4 kernels PASS`, exit 0, on the first; `NEGCTL SHOWN: 4 of 4 routes ran to the end and
    returned a wrong word or array`, negctl exit 0, on the third.** Send both logs and the two BQ_OUT trees' rebuild.txt,
    board.log and judge.txt.
    **Prediction, written 2026-12-08 before any run:** with the token 4 of 4 PASS, 20 of 20 calls; without it NEGCTL SHOWN,
    every route with a wrong array (the GLS: wrong arrays in all 5 batches on every seed). Readings of a surprise as above.
    Mock here: x/ au_it 4 / 4 PASS; negj/ au_it with MOCK_CORRUPT_MEM=1 gives NEGCTL SHOWN (xbneg/mock/negctl_mock.txt).

## 2026-12-08: item 70 -- the cross-block memory-order token on silicon (BDC_MEM_XBLOCK): 15 Dynamatic tests x 4 seeds = 60 routes, one unattended run

**Corner sanity check (sc_xbs1, 2026-12-08, research/data/corner/sc_xbs1):** all 15 seed-1 routes rebuilt to their
spec's sdf and trimmed fasm (15 / 15) and PASS at both points (slow x 1.0 / lines 0.854, fast x 0.046 / lines 0.0),
EQUIVALENT, every array right. Runts 0 on every run but one: test_memory_7 s1 at the fast point, 26 pulses < 1000 ps
(narrowest 15 ps), all on DATA bits of its two loads' capture latch (`uload0/1.ucap`), 0 on every control net. The
runt monitor excludes latch data bits by the name `.lat.`, which `ucap` escapes; the latch is closed over its
consumer's read window (bdc/mem.py CAPTURE). Reproduced locally with the per-net file. Not a hazard by that argument;
if test_memory_7 FAILS on the board, this is the first place to look.

**Why:** bdc's memory order across basic blocks has never run on silicon. Since 2d1b88e2a7 (on by default) a memory
controller whose Dynamatic `deps` name accessors in different blocks gets one program-order token: it enters with start,
is muxed at each block's entry by that block's control_merge index, passes the controller's stations in program order,
is steered at the block's exit and joins ctrlEnd (research/data/memorder/xblock/README.md). Without it bdc refuses all 15
of these tests ("a token across blocks pairs executions that need not alternate"), so they have no older route: on
silicon they test correctness only. The independent audit (T259, claude/audit audit/REPORT.md, ON CALL 2026-12-08)
CONFIRMED the order and found no deadlock on what it ran; its deadlock check (MIRS) is now a bdc refusal, and every one of
these 15 emits byte for byte as before it (research/data/memorder/xblock/mirs/ident.txt). A routed negative control
fails as it must (au_dw: with each block's first access taking no token, 4 / 4 seeds wrong on the farm; with the token
4 / 4 right; research/data/memorder/xblock/README.md "xblock_neg RESULT").

**Routes:** research/data/suite/board/xblock/ (60 specs: insertion_sort jacobi_1d_imper nested_conditionals_1
nested_conditionals_2 path_profiling test_memory_3 _7 _8 _11 _13 _14 _15 _16 _17 wrap_if, seeds 1-4; MLIR= names each
test's force-mc fixture in research/data/memorder/xblock/fixtures, as for item 68b's tree). Every route PASSED 4 / 4 m50
draws with every array right after every call, rule-CLEAN, bits EQUIVALENT, ffmux-clean on the farm (xblock_cov,
xblock_cov_r1, xblock_cov2), on nextpnr a18 (8eb763d9512916cd), sized in place (INPLACE=1). **Every spec has the trimmed
fasm md5 of a rebuild that hit its farm sdf** (bqfill_xb 58 / 58 on the farm, 2 locally), so board_rebuild.sh refuses
any route the farm did not judge. All 15 kernels return nothing: the judge reads every array back after every call and
compares it with the C's.

**Toolchain: as items 66-69, `TC=$HOME/dev2/proj/afpga-npnr/tc/x34`.** If x34 refuses a route for an sdf mismatch,
stop after the first two and send their rebuild.txt: a binary difference, not a board result.

**Tree: exactly 17bcc39a35** (the commit that adds this item; any later tree with the same bdc/, cells/ and research/tools/
rebuilds the same), with `build/frontend` copied from THAT checkout's `cloud/fixtures/frontend`, dynamatic linked, as
item 67.

70. **The cross-block memory-order token on the board** -- one unattended run, about 15 h at item 66's pace (60 in-place
    rebuilds of ~15 min; the calls take seconds), so overnight; the name list can be split in two runs (seeds 1-2, 3-4)
    with two BQ_OUT dirs. `XRAY_DB` set. From the repo root:

        TC=$HOME/dev2/proj/afpga-npnr/tc/x34 cells/verify/toolchain.sh    # must pass
        TC=$HOME/dev2/proj/afpga-npnr/tc/x34 BQ_OUT=$HOME/runs/bq_xblock research/tools/suite/board_suite.sh research/data/suite/board/xblock $(ls research/data/suite/board/xblock/*.spec | xargs -n1 basename | sed 's/\.spec$//') 2>&1 | tee ~/board_suite_xblock.log; echo "exit ${PIPESTATUS[0]}"

    plus the August ring route in the same session (RO_FORCE=1), its median ratio pasted beside the result.
    **Pass: the last line `board_suite: 60 of 60 kernels PASS`, exit 0.** Please send ~/board_suite_xblock.log and
    $HOME/runs/bq_xblock/*/{rebuild.txt,board.log,judge.txt} back.
    **Prediction, written 2026-12-08 before any run: 60 of 60 PASS, 228 of 228 calls (57 per seed); per call 0.93-0.98 x
    the farm GLS** (item 67: 0.950 / 0.955 geomean over seeds 1 / 2).
    **A FAIL** ("array M after the call differs from the C's") is the first silicon counterexample to the cross-block
    token: send that kernel's $HOME/runs/bq_xblock/K_sS directory and its cells/build/hw/K_bench_gen/; research runs its
    measured-band GLS on the decoded bits.

**Dry run here (BQ_MOCK=1 BQ_SKIP_REBUILD=1, every spec):** 60 / 60 PASS, 228 calls, exit 0. Negatives, each 0 of 2,
exit 1, "array 0 after the call differs from the C's": MOCK_CORRUPT_MEM=0 on insertion_sort_s1 + test_memory_17_s3,
MOCK_CORRUPT_MEM=1 on wrap_if_s2 + nested_conditionals_2_s4. (MOCK_CORRUPT=1, the return word, cannot fail here: none of
the 15 returns anything.)

## 2026-12-08: item 69 -- flow v24's video_filter on silicon: the three arrays' stores in one loop-carried token, 4 routes, one unattended run

**Why:** flow v24 (research/data/suite/board/v24/README.md) changes one kernel, video_filter. BDC_STORE_LOOPTOKEN_MC=1
lets its loop's stores, three arrays on three controllers in one block, complete into loop-carried tokens instead of
the per-block store completion join. Call latency on the farm: -43.5 % geomean over 4 same-seed pairs; at the GLS edge
(ouredge38_v24) 13104-13668 ns per call against v22's 23244-24120. No route on the board has had a store station whose completion is not joined in its
block.

**Routes:** research/data/suite/board/v24/ (4 specs, seeds 1-4: suite13t_s5a_v23mc's knob arm). Every route PASSED 4 / 4
m50 draws rule-CLEAN, bits EQUIVALENT, ffmux-clean on the farm, nextpnr a18 (8eb763d9512916cd), sized in place
(INPLACE=1). **Every spec has the trimmed fasm md5 of a rebuild that hit its farm sdf** (s1 locally and again
on the farm by sc_v24s1; s2-s4 from ouredge38_v24's rebuilds), so board_rebuild.sh refuses any route the farm did not judge.
The corner sanity check on s1 (sc_v24s1) passed at both points, slow and fast, with no runt and no x (research/data/corner/sc_v24s1).

**Toolchain: as items 66-68, `TC=$HOME/dev2/proj/afpga-npnr/tc/x34`.** If x34 refuses a route for an sdf mismatch,
stop after the first and send its rebuild.txt: a binary difference, not a board result.

**Tree: exactly 0f8e12ddef** (the commit that adds this item; any later tree with the same bdc/,
cells/ and research/tools/ rebuilds the same), with `build/frontend` copied from THAT checkout's
`cloud/fixtures/frontend` (video_filter's fixture is v22's unrolled one, c730683e), dynamatic linked, as item 67.

69. **Flow v24's video_filter on the board** -- one unattended run, about 2 h (4 in-place rebuilds of ~25 min; one call
    each). `XRAY_DB` set. From the repo root:

        TC=$HOME/dev2/proj/afpga-npnr/tc/x34 cells/verify/toolchain.sh    # must pass
        TC=$HOME/dev2/proj/afpga-npnr/tc/x34 BQ_OUT=$HOME/runs/bq_v24 research/tools/suite/board_suite.sh research/data/suite/board/v24 video_filter_s1 video_filter_s2 video_filter_s3 video_filter_s4

    plus the August ring route in the same session (RO_FORCE=1), its median ratio pasted beside the result.
    **Pass: the last line `board_suite: 4 of 4 kernels PASS`, exit 0.** Please send the log and
    $HOME/runs/bq_v24/*/{rebuild.txt,board.log,judge.txt} back.
    **Prediction, written before any run: 4 of 4 PASS, 4 of 4 calls; per call 0.93-0.98 x the farm GLS** (item 67:
    0.950 / 0.955 geomean over seeds 1 / 2).
    **A FAIL** is the first silicon counterexample to a loop-carried store token across controllers: send
    $HOME/runs/bq_v24/video_filter_sS and cells/build/hw/video_filter_bench_gen/.

**Dry run here (BQ_MOCK=1 BQ_SKIP_REBUILD=1):** 4 / 4 PASS, exit 0. Negative: MOCK_CORRUPT_MEM=0 (one word of the
arrays read back after call 0 flipped) on s1 + s3: 0 of 2, "array 0 after the call differs from the C's", exit 1.
(MOCK_CORRUPT=1, the return word, cannot fail here: video_filter returns nothing.)

## 2026-12-07: items 68a / 68b -- flow v22's new routes (memory loops unrolled and banked, fill's predicated store) and the arbiter tree on silicon: 52 + 32 routes, two unattended runs

**Why:** two things that have never run on silicon. **68a:** flow v22 (research/data/suite/board/v22/README.md) changes
13 kernels' netlists: fill (the predicated store, storegen) and the 12 memory kernels criterion C now unrolls, with the
banked two-port memory port (fir image_resize mul_example share_test_2 sumi3_mem stencil_2d test_bitint
test_flatten_array sobel test_stdint vector_rescale video_filter). Every other v22 route IS its v20 route (item 67).
**68b:** the arbiter tree (N - 1 `bd_arbiter`s per memory controller with more than 2 accessors, and the deps-list token
chain; research/data/tree/README.md): tree_cov's 8 kernels x 4 seeds, 32 / 32 PASS rule-clean EQUIVALENT on the farm.
No route on the board so far has had more than one arbiter on a port.

**Routes:** research/data/suite/board/v22/ (52 specs) and research/data/suite/board/tree/ (32; MLIR= names the
FORCE-MC fixture in research/data/tree/fixtures where tree_cov used one). Every route PASSED 4 / 4 m50 draws rule-CLEAN,
bits EQUIVALENT, ffmux-clean on the farm, on nextpnr a18 (8eb763d9512916cd), sized in place (INPLACE=1). **Every spec
was rebuilt to its farm sdf and its trimmed fasm md5 is written in** (bqfill_v22 on the farm, 7 locally), so
board_rebuild.sh refuses any route that is not the one the farm judged. The corner sanity check (sc_v22s1 + sc_v22s1r, slow / fast
with a 10 % line derate) passed all 70 seed-1 routes at both points, no runt (two judged locally, the rest on the farm:
video_filter s1, whose farm fast run died with no output, and image_resize s1; research/data/corner/sc_v22s1r_vf).

**Toolchain: the a18 nextpnr with the sizer, as items 66 / 67: `TC=$HOME/dev2/proj/afpga-npnr/tc/x34`.** If x34 refuses
routes for an sdf mismatch, stop after the first two and send their rebuild.txt: a binary difference, not a board result.

**Tree: exactly 4314124f89** (the commit that adds this item) (flow v23 will change research/tools/inplace/, which
rebuilds every INPLACE route to a different sdf), with `build/frontend` copied from THAT checkout's
`cloud/fixtures/frontend` (v22 changed 12 kernels' fixtures: an older build/frontend rebuilds them to a different sdf, and
board_rebuild.sh refuses them), dynamatic linked, as item 67. **sobel s2's md5 landed after filing (ba04ca9c8e, 2026-12-07 06:5x UTC; rebuilt at v22 to its farm sdf
83a34b89, trimmed fasm 2cd69746).** At 4314124f89 its spec still has the placeholder, so add it from that commit:

    git checkout 4314124f89
    git checkout ba04ca9c8e -- research/data/suite/board/v22/sobel_s2.spec

Every other spec of 68a / 68b is filled at 4314124f89. Without the second line, 68a reports sobel_s2 refused and ends 51 of
52, exit 1.

68a. **Flow v22's new routes on the board** -- one unattended run, ~13 h at item 66's pace (52 in-place rebuilds of ~15
    min on the desktop, sobel's longer; the calls take seconds), so overnight. `XRAY_DB` set. From the repo root:

        TC=$HOME/dev2/proj/afpga-npnr/tc/x34 cells/verify/toolchain.sh    # must pass
        TC=$HOME/dev2/proj/afpga-npnr/tc/x34 BQ_OUT=$HOME/runs/bq_v22 research/tools/suite/board_suite.sh research/data/suite/board/v22 $(ls research/data/suite/board/v22/*.spec | xargs -n1 basename | sed 's/\.spec$//') 2>&1 | tee ~/board_suite_v22.log; echo "exit ${PIPESTATUS[0]}"

    plus the August ring route in the same session (RO_FORCE=1), its median ratio pasted beside the result.
    **Pass: the last line `board_suite: 52 of 52 kernels PASS`, exit 0.** Please send ~/board_suite_v22.log and
    $HOME/runs/bq_v22/*/{rebuild.txt,board.log,judge.txt} back.
    **Prediction, written 2026-12-07 before any run: 52 of 52 PASS, 144 of 144 calls (36 per seed); each kernel's
    per-call time 0.93-0.98 x its farm GLS per-call time** (item 67 seed 1: 0.950 geomean, 0.927-0.983 over 55 kernels).
    **A FAIL** in one of the 12 is the first silicon counterexample to memory-loop unrolling with the banked port; in
    fill, to the predicated store. Send that kernel's $HOME/runs/bq_v22/K directory and its cells/build/hw/K_bench_gen/;
    research runs its measured-band GLS on the decoded bits.

68b. **The arbiter tree on the board** -- one unattended run, ~8 h (32 in-place rebuilds of small kernels). From the
    repo root, same tree and TC:

        TC=$HOME/dev2/proj/afpga-npnr/tc/x34 cells/verify/toolchain.sh    # must pass
        TC=$HOME/dev2/proj/afpga-npnr/tc/x34 BQ_OUT=$HOME/runs/bq_tree research/tools/suite/board_suite.sh research/data/suite/board/tree $(ls research/data/suite/board/tree/*.spec | xargs -n1 basename | sed 's/\.spec$//') 2>&1 | tee ~/board_suite_tree.log; echo "exit ${PIPESTATUS[0]}"

    plus the ring route (RO_FORCE=1). **Pass: the last line `board_suite: 32 of 32 kernels PASS`, exit 0.** Send
    ~/board_suite_tree.log and $HOME/runs/bq_tree/*/{rebuild.txt,board.log,judge.txt}.
    **Prediction: 32 of 32 PASS, 132 of 132 calls (33 per seed), per call 0.93-0.98 x the farm GLS.** Most of these
    kernels return nothing: the judge reads every array back after every call against the C.
    **A FAIL** is the first silicon counterexample to the arbiter tree (or the deps-list chain): send the kernel's
    directory as above.

**Dry runs here (BQ_MOCK=1 BQ_SKIP_REBUILD=1, every spec):** 68a 52 / 52 PASS, 144 calls, exit 0; 68b 32 / 32, 132
calls, exit 0. Negatives, each 0 of N, exit 1: MOCK_CORRUPT=1 (a wrong return word) on fill_s1 + sobel_s2 and on pivot_s1
+ test_memory_12_s3; **MOCK_CORRUPT_MEM** (new 2026-12-07 in cells/hw/mock_xsdb_vec.tcl: flips one word of an array read
back after call j -- the void kernels' own negative; the old one only flipped the return word) on pivot_s1 +
test_memory_12_s3 ("array 0 after the call differs from the C's"), sobel_s2 (=1) and stencil_2d_s3 (=0).

## 2026-12-05: item 66 -- the memory-port fix on silicon: flow v18's 32 post-fix memory routes (31 kernels at seed 1, sobel at seed 3), one unattended run -- DONE 2026-12-05 19:28 UTC, 32 of 32 PASS

**Why (PROGRAM 2026-12-05 08:45 UTC, owner):** bdc/mem.py's memory-port fix (4051a2b05b, 12-03 18:31 UTC) changed the
netlist of every memory kernel: the memory port's host split and every memory station's claim became ONE LUT6_2 each
(the kernel's acknowledge O5 = ack & ~hphase shares its LUT with hphase on O6; a station's p_req O5 = joined & ~done
with done on O6), so neither gate can see the derived signal before the direct one. Before it, the isochronic forks
there FAILED test_memory_2 s1 / s2 in the in-place arm's GLS (65 runts) and audit measured 66 ps on the worst station.
No route built with the fix has run on the board: item 63 (v16) finished before it. These routes are also the first on
silicon of flow v18's sizing inside nextpnr (the a18 patch's sizer: research/tools/inplace/size_step.sh run by nextpnr
between routes) and of nextpnr a18 itself.

**Routes:** research/data/suite/board/v18mem/ -- every memory kernel (research/data/hostsplit/fx_changed.txt) at seed 1
from flow v18's farm parts 1a / 1b (suite13t_s5a_v18_1a / _1b), and sobel at seed 3 (its s1 timed out; s3 from the
trim-only resume suite13t_s5a_v18_3b_r1). Every one PASSED 4 / 4 m50 draws rule-CLEAN, bits EQUIVALENT, ffmux-clean on
the farm. Specs by mk_board_specs.py --inplace: INPLACE=1 (board_rebuild.sh synthesises from the iteration's
start_I.vh and runs nextpnr's sizer, as the flow did), ENV = the part's whole export line. while_loop_3_s1 rebuilds from
its pre-v20 fixture (v18mem/while_loop_3_rolled.mlir; v20 changed its frontend). **Every one was rebuilt here at
bc6ae9838d on npnr_a18 (8eb763d9512916cd) to its farm sdf, 32 of 32, and its trimmed fasm md5 is written in**
(board_rebuild.sh refuses any route whose sdf or trimmed fasm differs, so a different nextpnr or tree shows up as a
refusal, never as a wrong route). The owner's examples are in it: test_memory_1_s1, spmv_s1, test_memory_2_s1.

**Toolchain: these routes need an a18 nextpnr with the sizer: `TC=$HOME/dev2/proj/afpga-npnr/tc/x34`** (built from
a18's source, npnr-dev c5000ecf / patch f3cce985b48df28a; the npnr bot found its P1 / P2 / P3 routes equal the farm's
a18 binary 8eb763d9512916cd). If x34 refuses routes for an sdf mismatch, stop after the first two and send their
rebuild.txt: that is a binary difference, not a board result.

**Tree:** a checkout at the commit that adds this item (or later, unless bdc/, cells/ or research/tools/ changed:
your I2 rerun's md5 break is what a later bdc does), set up as your I2 rerun tree (build/frontend = that checkout's
cloud/fixtures/frontend, dynamatic linked).

66. **The post-fix memory routes on the board** -- one unattended session, ~4-5 h (32 in-place rebuilds: here 5-10 min
    each, sobel 25 min, on a loaded 16-core node; the calls take seconds). `XRAY_DB` set. From the repo root:

        TC=$HOME/dev2/proj/afpga-npnr/tc/x34 cells/verify/toolchain.sh    # must pass
        TC=$HOME/dev2/proj/afpga-npnr/tc/x34 BQ_OUT=$HOME/runs/bq_v18mem research/tools/suite/board_suite.sh research/data/suite/board/v18mem 2>&1 | tee ~/board_suite_v18mem.log; echo "exit ${PIPESTATUS[0]}"

    plus the August ring route in the same session (RO_FORCE=1), its median ratio pasted beside the result.
    **Pass: the last line `board_suite: 32 of 32 kernels PASS`, exit 0.** Please send ~/board_suite_v18mem.log and
    $HOME/runs/bq_v18mem/*/{rebuild.txt,board.log,judge.txt} back. **Prediction, written 2026-12-05 before any run: 32
    of 32 PASS, 127 of 127 calls.** Dry run here (BQ_MOCK=1 BQ_SKIP_REBUILD=1, all 32): 32 of 32 PASS, 127 calls, exit 0;
    with a corrupted result (MOCK_CORRUPT=1) on sobel_s3 and spmv_s1: 0 of 2, exit 1 (earlier, on four kernels:
    video_filter, one call, needs MOCK_CORRUPT=0 to be corrupted).
    **A FAIL** is the first silicon counterexample to the memory port as fixed, or to v18's in-place routes: the same
    kernels' pre-fix v16 routes passed in item 63 and v14's in items 53-62. Send that kernel's $HOME/runs/bq_v18mem/K
    directory and its cells/build/hw/K_bench_gen/; research runs its measured-band GLS on the decoded bits.

## 2026-12-05: item 67 -- flow v20 on silicon: the whole suite, 62 kernels x seeds 1-4 (247 judged routes), four unattended runs

**Why (PROGRAM 2026-12-05 08:45 UTC, owner: "The v20 suite on silicon follows when its routes are complete"):** flow v20
is the flow now: v18 (sizing inside nextpnr, the memory-port fix) + v19 (exact speed-ups, counted-loop unrolling on 12
kernels) + v20 (the predicated form on 9). The unrolled and predicated kernels have never run on silicon in this form,
and no v18-sized route has run at seeds 2-4.

**Routes:** research/data/suite/board/v20/ (its README says where each comes from): every (kernel, seed) of flow v20
that PASSED 4 / 4 m50 draws rule-CLEAN, bits EQUIVALENT, ffmux-clean on the farm, on nextpnr a18 (8eb763d9512916cd),
sized in place (INPLACE=1). 62 / 62 / 62 / 61 by seed: sobel s4 is still on the farm (suite13t_s5a_v18_4b_r1_r1); the
command below runs whatever specs the checkout has, so a checkout after it lands runs 62. **Every spec was rebuilt to its
farm sdf and its trimmed fasm md5 is written in** (bqfill_v20 186 / 186, 60 local, twoloops s1 here), so board_rebuild.sh
refuses any route that is not the one the farm judged. 31 of seed 1's routes are item 66's, byte for byte (same sdf and
fasm): a repeat at another operating point, not new information about those routes.

**Toolchain: the a18 nextpnr with the sizer, as item 66: `TC=$HOME/dev2/proj/afpga-npnr/tc/x34`.** If x34 refuses routes
for an sdf mismatch, stop after the first two and send their rebuild.txt: a binary difference, not a board result.

**Tree:** a checkout at the commit that adds this item (or later, unless bdc/, cells/ or research/tools/ changed), with
`build/frontend` copied from THAT checkout's `cloud/fixtures/frontend` (v19 / v20 changed 21 kernels' fixtures: an older
build/frontend rebuilds them to a different sdf, and board_rebuild.sh refuses them), dynamatic linked, as item 66.
**Update 2026-12-06 09:4x UTC: sobel s4 landed; seed 4 now has 62 specs (248 judged routes, predicted 248 / 248, 2108
calls).** bdc/, cells/ and research/tools/ HAVE changed since (flow v21 on), so use exactly 663de931cf and add the one
new route from the branch head:

    git checkout 663de931cf
    git checkout origin/claude/research -- research/data/suite/board/v20/sobel_s4.spec research/data/suite/board/v20/sobel_s4_start.vh

(sobel s4 was rebuilt at 663de931cf here to its farm sdf b761e09b, trimmed fasm 4bddc193.)

67. **Flow v20 on the board** [seed 1 DONE 2026-12-06, 62 / 62 PASS, 527 / 527 calls, as predicted; seeds 2, 3, 4 open] -- four unattended runs, one per seed, in any order, any time the run order has nothing
    else; ~15 h each at item 66's pace (62 in-place rebuilds of ~15 min on the desktop; the calls take seconds), so
    overnight. `XRAY_DB` set. From the repo root, for S in 1, 2, 3, 4:

        TC=$HOME/dev2/proj/afpga-npnr/tc/x34 cells/verify/toolchain.sh    # must pass
        S=1; TC=$HOME/dev2/proj/afpga-npnr/tc/x34 BQ_OUT=$HOME/runs/bq_v20s$S research/tools/suite/board_suite.sh research/data/suite/board/v20 $(ls research/data/suite/board/v20/*_s$S.spec | xargs -n1 basename | sed 's/\.spec$//') 2>&1 | tee ~/board_suite_v20s$S.log; echo "exit ${PIPESTATUS[0]}"

    plus the August ring route in the same session as each run (RO_FORCE=1), its median ratio pasted beside the result.
    **Pass: the last line `board_suite: N of N kernels PASS` with N the number of _sS specs in the checkout (62 / 62 / 62
    / 61 now, 62 for seed 4 once sobel s4 lands), exit 0.** Please send each ~/board_suite_v20s$S.log and
    $HOME/runs/bq_v20s$S/*/{rebuild.txt,board.log,judge.txt} back.
    **Prediction, written 2026-12-05 before any run: 247 of 247 PASS, 2105 of 2105 calls (527 / 527 / 527 / 524).**
    Dry run here (BQ_MOCK=1 BQ_SKIP_REBUILD=1, every spec of each seed): 62 / 62 / 62 / 61 of N PASS, those call counts,
    exit 0; with a corrupted result (MOCK_CORRUPT=1) on xorshift_s1, image_resize_s2, collatz_s3 and fill_s4: 0 of 4,
    exit 1.
    **A FAIL** is the first silicon counterexample to flow v20's routes: if it is an unrolled kernel (brhash countloop
    fold64 horner iterative_sqrt lfsrfind nest3 nested quadrec twoloops varshift xorshift) or a predicated one (gcd isprime
    collatz64 collatz iterative_division sqrtsub ipow branchloop while_loop_3), it is a counterexample to that transform
    on silicon; otherwise to v18's sizing (item 66 passed its seed-1 memory routes). Send that kernel's
    $HOME/runs/bq_v20s$S/K directory and its cells/build/hw/K_bench_gen/; research runs its measured-band GLS on the
    decoded bits.

## 2026-12-03: item 65 -- our collatz at its knife edge on silicon: flow v16's four collatz routes with their delay lines trimmed by LUT INIT down a ladder, against the same routes as shipped (item 64's like-for-like)

Item 64 measured Dynamatic's collatz at its knife edge on this die: right up to 1.32-1.49 x its static frequency. The
headline compares that kind of number (Dynamatic at its static period) with ours AS SHIPPED, lines sized at the rule's
slow corners plus guards. This item measures OUR collatz with its margin taken out, on the same die, the same way: the
four routes item 63 ran (flow v16, seeds 1-4, all PASS there), with the matched delays shortened by LUT INIT only (the
same placement, routing and SDF; research/tools/auto/trim_lines.py, as every flow route's trims), on a ladder of six
rungs per seed (research/data/ouredge/README.md), each run on item 64's 33 calls (col18.hex's 17, as board_suite.sh
runs collatz, then col_wide.hex's 16 on the same bit):
- **ship**: item 63's bits again, in this session (the baseline);
- **ke**: the sizing rule's own knife edge (corner_audit.py at the board's measured band with every guard removed);
- **edge**: the shortest rung the board's measured-band GLS passes on all 33 calls at META seeds 0, 1 and 2 (item 64's
  definition, its vectors);
- **fail**, **fail2**: the next two rungs down (the GLS fails both somewhere: s1's fail passes col18 and fails
  col_wide; s2's passes col18 at META 0 and 1 and fails it at META 2 and on col_wide);
- **all1**: every trimmable line at 1 element -- the negative control (the GLS fails it on most calls).
Specs: research/data/ouredge/specs/ROLE/collatz_sS.spec (flow v16's spec with TRIMS -> research/data/ouredge/trims/,
FASM -> the rung's trimmed fasm md5; SDF unchanged: the same route). Every one was rebuilt here with board_rebuild.sh
to its sdf and trimmed fasm (research/data/ouredge/verify.txt). **These routes need the a13 nextpnr, as item 63:
`TC=$HOME/dev2/proj/afpga-npnr/tc/a13`.**

65. **Our edge on the board** -- one session, ~2.5 h (24 rebuilds of ~5 min; the calls take seconds; a hung call is
    polled ~2 s and the bench reset, then the next call runs). `XRAY_DB` set. At the commit that adds
    research/data/ouredge/ or later, from the repo root:

        TC=$HOME/dev2/proj/afpga-npnr/tc/a13 cells/verify/toolchain.sh    # must pass; sha256 8f2034454667923f
        for ROLE in ship ke edge fail fail2 all1; do TC=$HOME/dev2/proj/afpga-npnr/tc/a13 BQ_OUT=$HOME/runs/oe65/$ROLE research/tools/ouredge/board_wide.sh research/data/ouredge/specs/$ROLE collatz_s1 collatz_s2 collatz_s3 collatz_s4 2>&1 | tee $HOME/runs/oe65_$ROLE.log; echo "$ROLE exit ${PIPESTATUS[0]}"; done
        python3 research/tools/ouredge/item65_read.py $HOME/runs/oe65 | tee $HOME/runs/oe65_read.txt; echo "read exit ${PIPESTATUS[0]}"

    plus the August ring route in the same session (RO_FORCE=1), its median ratio pasted beside the result. Every
    rebuild must print `board_rebuild: collatz seed S OK -- sdf <the spec's SDF>, trimmed fasm <the spec's FASM>` (a
    refusal is printed as `collatz_sS: NOT RUN (rebuild: ...)`: do not program anything else for that line).
    board_wide.sh runs board_suite.sh, unchanged, on one spec at a time (its rebuild, col18.hex, its judge: `collatz_sS:
    ...`), then the same bit -- checked against that rebuild's own md5 first -- on col_wide.hex, expected values from
    the C as board_suite.sh derives them (`collatz_sS_wide: ...`); last line `board_wide: P of 4 col18, Q of 4 col_wide
    PASS`. **Pass: the reader's last line `ITEM65_PASS` (exit 0)**: every ship, ke and edge rung `collatz_sS: PASS
    17/17` and `collatz_sS_wide: PASS 16/16` on all four seeds (those roles' last lines `board_wide: 4 of 4 col18, 4 of 4
    col_wide PASS`, exit 0), **and the negative control FAILS**: role all1 `collatz_sS: FAIL ...` on col18 on every seed.
    `ITEM65_FAIL reason=...` names whatever broke that. The fail / fail2 roles are the measurement, not part of the pass.
    Dry runs here (research/tools/ouredge/test_read.sh; test_read.txt): the six roles through board_wide.sh with
    board_suite.sh's mock (BQ_MOCK=1 BQ_SKIP_REBUILD=1): 4 of 4 and 4 of 4 each; the reader on the mock: ITEM65_FAIL
    naming all1 on all four seeds (a bench that cannot fail fails the item); on the GLS's own logs as board logs:
    ITEM65_PASS; with edge s1's col18 log replaced by a failing rung's: ITEM65_FAIL naming edge s1; with edge s1's
    col_wide log replaced by rung d2's (the GLS fails it on col_wide only): ITEM65_FAIL naming edge s1 col_wide. s1's
    new edge / fail / fail2 specs also went through board_wide.sh with a real rebuild and the mock bench (the bit check
    ran: research/data/ouredge/verify_wide.txt).

    The measurement is each `ITEM65 role= seed= rung= board= ns_iter= iter_vs_ship= ... wide=` line: ns per iteration
    (research/tools/suite/vec_slope.py on the col18 board.log, 16 calls) and its ratio to the same seed's ship in this
    session -- our gain at the knife edge on silicon. **Prediction (written 2026-12-03 before any board run, from the
    measured-band GLS of these exact bits; research/data/ouredge/prediction.tsv):**

    | seed | ship: col18 / col_wide (item 63's board ns_iter) | ke: col18 / col_wide, iter_vs_ship | edge rung: col18 / col_wide, iter_vs_ship (board ns_iter) | fail rung: col18 / col_wide | fail2 rung: col18 | all1: col18 |
    |---|---|---|---|---|---|---|
    | 1 | PASS / PASS (13.78) | PASS / PASS, 0.988 | d1: PASS / PASS, 0.927 (12.77) | d2: PASS at META 0, 1, 2 / FAIL 12/16, its first 4 calls hung | d3: FAIL 13/17 (META 0 and 1) | FAIL 0/17, every batch hung |
    | 2 | PASS / PASS (13.88) | PASS / PASS, 0.948 | d3: PASS / PASS, 0.829 (11.50) | d4: PASS at META 0 and 1 (0.766), FAIL 5/17 at META 2 / FAIL 14/16, 2 wrong answers | d5: FAIL 12/17, 4 hung | FAIL 1/17 |
    | 3 | PASS / PASS (13.52) | PASS / PASS, 0.948 | d2: PASS / PASS, 0.830 (11.22) | d3: FAIL 16/17, 1 hung (META 0 and 1) / not run | d4: FAIL 1/17 | FAIL 2/17 |
    | 4 | PASS / PASS (13.51) | PASS / PASS, 0.914 | d3: PASS / PASS, 0.858 (11.59) | d4: FAIL 14/17, 3 hung (META 0 and 1) / not run | d5: FAIL 14/17, 3 hung | FAIL 2/17 |

    (GLS = the measured-band GLS of these exact bits, META 0 unless stated; the edge rungs pass both files at META 0, 1
    and 2. Board ns_iter at ke / edge = the rung's GLS slope on col18 x that route's item-63 board / GLS-ship factor,
    0.959 / 0.987 / 0.977 / 0.978.)
    **Predicted:** ITEM65_PASS: ship, ke and edge PASS on col18 (17 / 17) and col_wide (16 / 16) on all four seeds,
    all1 FAIL on col18 on all four (mostly hung calls). ke and edge iter_vs_ship within 0.02 of the column above (edge
    mean 0.861; ours / Dynamatic at both knife edges 1.73 +- 0.04). fail: s1 d2 PASS on col18 and FAIL on col_wide with
    its first calls hung (the GLS's out-of-reset failure, the sharpest single test of the GLS here); s2 d4 PASS on col18
    (the GLS's band rung; col_wide either way: the GLS's two runs disagree on 2 calls, no hang); FAIL on col18 on at
    least one of s3 d3 / s4 d4 -- silicon's edge at most one rung below the GLS's. fail2: FAIL on all four seeds (least sure: s1 d3 and s4 d5, where the GLS hangs 1-4 and 3 batches of 17).

    What the results would mean:
    - **edge PASS on all four seeds (both files), fail FAIL:** silicon's edge is the GLS's to one rung; our knife edge
      is iter_vs_ship of the edge rung (predicted 0.861 mean), and like for like with item 64, ours / Dynamatic for
      collatz at both knife edges = (ns_iter of the edge rung, mean of the 4 seeds) / 6.79 ns (Dynamatic's headline 9.45
      ns per iteration / item 64's 1.392; 7.19 ns on item 64's own routes) -- predicted 1.73.
    - **fail PASS on a seed** (expected on some: the GLS is 1-4 % pessimistic per iteration on these routes and 5-20 % on
      Dynamatic's edge): silicon's edge is at least one rung below the GLS's; then fail2 says whether two. Use the
      shortest rung passing BOTH files for that seed in the ratio above (its col18 ns_iter).
    - **s1's fail rung (d2) PASS on col_wide:** silicon does not share the GLS's out-of-reset failure on the 2^k - 1
      calls; s1's edge is then at least d2 (0.914 x ship) -- and the GLS's order-dependent hang is a GLS artefact worth
      chasing (its first call: n = 0x3ffff out of reset, research/data/ouredge/README.md).
    - **edge FAIL on any seed (or ke FAIL):** the measured-band GLS is OPTIMISTIC at our edge -- the first such case on
      this die; the knife edge is then the last passing rung above, and the GLS's no-margin pass is not evidence of a
      pass on silicon. Send that rung's board.log.
    - **all1 PASS on any seed:** the negative control failed: the trims did not reach the bits, or the bench does not
      see timing. Nothing else in the run can be read.
    - **ship FAIL or ns_iter of ship > 2 % from item 63's (13.78 / 13.88 / 13.52 / 13.51 ns):** the session's operating
      point or the bench, not the trims; read the ring ratio first.
    Please send back $HOME/runs/oe65_*.log, oe65_read.txt, $HOME/runs/oe65/*/collatz_s*/{board.log,judge.txt,rebuild.txt}
    (the collatz_sS_wide directories too) and the ring ratio.

## 2026-12-03: item 64 -- Dynamatic's collatz at its edge on silicon: four routes swept in FCLK1 frequency, against the routed GLS's edge on the same bits -- DONE 2026-12-03 13:38 UTC: silicon 1.05-1.20 x the GLS edge
The headline times Dynamatic at its STATIC period (dyn_sta.py at the measured band). In our routed GLS, Dynamatic's
collatz computes right well below that period: 0.80 x STA on these four routes (0.77-0.87), 124.7 MHz mean against
STA's 100 MHz. Whether silicon does too decides which of the two the Dynamatic column should use. The bench
(research/data/dynsil/board/README.md):
- Dynamatic's routed collatz (hw.mlir md5 c51ac076) runs on PS7 FCLK1, which the script sweeps over every
  IO / ARM / DDR PLL integer divisor in 85-170 MHz.
- An AXI-lite slave runs on FCLK0 at a fixed 100 MHz. The two domains cross through synchronizers only.
- A PL counter measures the actual FCLK1.
- Every call's result is checked against the C, and every cycle count against Dynamatic's estimator.
- The same four bitstreams were swept in the routed GLS, so the board says whether the GLS edge is right.
Routes: nextpnr 6e5d224472232d5d (the installed toolchain), `--freq 250`, seeds 1-4. Committed bits are in
research/data/dynsil/board/sS/dynb_top.bit. Their md5 from the sync word on is in sS/md5.txt `bit_from_sync`:
s1 a7755a80, s2 7631d30a, s3 660402af, s4 ee053780.

64. **Dynamatic's edge on the board** -- one session (its length not measured: JTAG-bound, 330 calls per frequency, ~20
    frequencies per seed, ~7 accesses per call). At 1c3b9efa4b (which adds research/data/dynsil/board/) or later,
    from the repo root:

        cells/verify/toolchain.sh                                  # must pass: sha256 6e5d224472232d5d
        research/tools/dynsil/board/test_dynedge.sh | tail -1      # the script against its mock: "test_dynedge: 17 / 17 OK"
        for S in 1 2 3 4; do research/tools/dynsil/board/rebuild.sh $S $HOME/runs/dynb_rb$S | tail -2; done
            # each seed: "BIT OK seed S" (the committed .bit is the GLS'd bits) and "REBUILD OK seed S"
            # (re-routed from research/data/dynsil/board/src/: the same fasm and bits).
            # BIT MISMATCH: do not program that seed.
            # REBUILD MISMATCH / FAILED with BIT OK: program the committed bit anyway, and say so.
        for S in 1 2 3 4; do cells/hw/board.sh ${XSDB:-/home/jayjay/dev2/lib/vivado/2026.1/Vivado_Lab/bin/xsdb} research/tools/dynsil/board/xsdb_dynedge.tcl research/data/dynsil/board/s$S/dynb_top.bit $S research/data/dynsil/board/dynedge_vec.tcl > $HOME/runs/dynb_s$S.log 2>&1; echo "s$S exit $?"; grep '^DYNEDGE' $HOME/runs/dynb_s$S.log; done
        # the script's own negative control, once, after the four runs (reference only, call 5's expected value flipped):
        cells/hw/board.sh ${XSDB:-/home/jayjay/dev2/lib/vivado/2026.1/Vivado_Lab/bin/xsdb} research/tools/dynsil/board/xsdb_dynedge.tcl research/data/dynsil/board/s1/dynb_top.bit 1 research/data/dynsil/board/dynedge_vec.tcl 1 85 85 70 5 > $HOME/runs/dynb_neg.log 2>&1; echo "neg exit $?"; grep -E '^DYN(EDGE|BAD)' $HOME/runs/dynb_neg.log

    Also run the August ring route in the same session (RO_FORCE=1) and paste its median ratio beside the result.
    **Pass: `DYNEDGE_PASS seed=S ...` and exit 0 for each of S = 1..4.** That means the bench works: at the reference
    (66.67 MHz, IO PLL / 15, 0.62-0.70 x the STA frequency, below nextpnr's own 71-78 MHz) all 330 calls are right
    before and after the sweep, and fmeas is within 1 %. **And the negative control must FAIL**: `neg exit 1`,
    `DYNEDGE_FAIL seed=1 reason="reference start 66.6667 MHz: 32/33 right; ...`, with DYNBAD lines for call=5 only.

    The measurement is each seed's `DYNEDGE_SUMMARY seed=S edge_mhz=... lowest_fail_mhz=...` and the per-frequency
    `DYNEDGE` lines. **Prediction (README, written before any run): edge_mhz / lowest_fail_mhz = 121.21 / 125.00 (s1),
    125.00 / 133.33 (s2), 121.21 / 125.00 (s3), 125.00 / 133.33 (s4).** The first failures are hangs, |dev_ppm| <= 5.
    Please send back $HOME/runs/dynb_s{1,2,3,4}.log, dynb_neg.log, the rebuild lines and the ring ratio.

    What the results would mean:
    - **Every seed at the predicted grid point, or one step (2-7 %) lower:** the GLS edge holds on silicon to the
      grid. Dynamatic's collatz runs right at ~0.8 x the static period, and the Dynamatic column can be re-timed with
      the edge.
    - **Two or more steps lower on any seed (s1 / s3 <= 111.11, s2 / s4 <= 118.52 MHz):** the GLS is optimistic for
      these circuits. The static column stays.
    - **Higher than predicted:** the GLS is pessimistic at that operating point; read it against the ring ratio.
    - **The first failures are wrong answers rather than hangs:** silicon fails a different path from the GLS's.
    - **DYNEDGE_FAIL:** the bench, not the kernel. Nothing about the edge can be read from that run.

## 2026-12-02: item 63 -- flow v16 on silicon: all 219 judged routes, four unattended runs (the npnr bot's nextpnr, suite-wide) -- DONE 2026-12-03 13:06 UTC, 219 of 219 PASS
Flow v16 = flow v15 + the npnr bot's adopted nextpnr patch with its five knobs (patches/nextpnr-xilinx-async-timing.patch
as of 11-30, "a13"): on the farm P -11.3 % and call latency -10.1 % against v15 over four seeds, every judged route PASS
4 / 4 m50 draws, rule-CLEAN, EQUIVALENT, ffmux-clean. On silicon so far: two of its kind of routes (items 60 / 60b, both
PASS). This item runs every judged v16 route: 219 (57 / 56 / 55 / 51 by seed). Specs: research/data/suite/board/v16/
(mk_board_specs.py --all --stagefix --part-env: ENV carries the five NEXTPNR_* knobs). Every one was rebuilt on the farm
image with research's copy of the a13 toolchain (bqfill_v16; digitdiv_s1 here) to its recorded sdf, and its trimmed fasm
md5 is written in; the npnr bot's independent rebuild on the desktop (tc/x23) gave the same trimmed fasm on all 217 routes
both have. **These routes need the a13 nextpnr: `TC=$HOME/dev2/proj/afpga-npnr/tc/a13`** (the binary of items 60 / 60b,
sha256 8f2034454667923f; a different build of the same patch from the farm's d1eac53c4368a52a, which item 60 showed routes
identically; board_rebuild.sh refuses any route whose sdf or trimmed fasm differs from the spec, so a mismatch shows up as
a refusal, never as a wrong route). The installed toolchain would route them differently and be refused.

Also in this item, for free: **22 of these routes have a bench clock under 83 MHz on nextpnr's pin-inclusive report**
(npnr/data/benchclock/rebuild_v15_v16.txt; flow v17's bar would have sent them to the next seed): divmods_s1 dot2_s1 horner_s1 if_loop_1_s1 memsum_s1 spmv_s1 while_loop_3_s1 test_divui_s1 countloop_s2 dot2_s2 binary_search_s3 countloop_s3 fill_s3 iir_s3 image_resize_s3 share_test_1_s3 test_loop_free_s3 countloop_s4 horner_s4 iir_s4 ipow_s4 while_loop_3_s4. They pass the
bench at its usual clock on the farm's GLS at every draw; on silicon they say whether the pin-inclusive STA's worst
path is one the bench exercises (flow v14's and v15's routes, 160 of 219 v15 routes under 83 MHz on that report, all
passed on silicon).

63. **Flow v16 on the board** -- four unattended runs, one per seed, in any order, any time the run order has nothing
    else (~2.5 h each at item 62's pace). `XRAY_DB` set. From the repo root, for S in 1, 2, 3, 4:

        TC=$HOME/dev2/proj/afpga-npnr/tc/a13 cells/verify/toolchain.sh    # must pass; sha256 8f2034454667923f
        S=1; TC=$HOME/dev2/proj/afpga-npnr/tc/a13 BQ_OUT=$HOME/runs/bq_v16s$S research/tools/suite/board_suite.sh research/data/suite/board/v16 $(ls research/data/suite/board/v16/*_s$S.spec | xargs -n1 basename | sed 's/\.spec$//') 2>&1 | tee ~/board_suite_v16s$S.log; echo "exit $?"

    plus the August ring route in the same session as each run (RO_FORCE=1), its median ratio pasted beside the result.
    **Pass: the last line `board_suite: 57 of 57 kernels PASS` (seed 1), `56 of 56` (seed 2), `55 of 55` (seed 3),
    `51 of 51` (seed 4), exit 0.** Please send each ~/board_suite_v16s$S.log and $HOME/runs/bq_v16s$S/*/{board.log,
    judge.txt} back. **Prediction, written 2026-12-02 23:52 UTC before any run: 219 of 219 PASS** (490 / 476 / 464 / 417
    calls). Dry run here (BQ_MOCK=1 BQ_SKIP_REBUILD=1, all 219): 219 of 219 PASS; with a corrupted result
    (MOCK_CORRUPT=1) on collatz_s2, spmv_s3, xorshift_s4 and test_stdint_s1: 0 of 4. A FAIL here with its v14 sibling
    passing (item 62 / 53-53d) is the first silicon counterexample to the patched nextpnr's routes: send that route's
    directory. Research compares each route's per-call time with its measured-band GLS afterwards (farm request mb_v16).

## 2026-12-01: item 62 -- flow v14 seeds 2-4 on silicon: 171 more judged routes, three unattended runs (one route is a sample)
Items 53 / 53b / 53c / 53d put every judged seed-1 route of flow v14 on silicon: 55 of 55 PASS. The owner (PROGRAM
2026-11-30): "use the board more", and more than one seed of a route. Seeds 2-4 are the same flow and the same kernels on
other placements: 171 judged routes (56 / 57 / 58 by seed), each PASS 4 / 4 m36 draws on the farm, rule-CLEAN, bits
EQUIVALENT, ffmux-clean. Specs: research/data/suite/board/v14s234/ (mk_board_specs.py --all --stagefix --part-env, from
the farm's v14 parts 2a-4b and their resumes). Every one was rebuilt on the farm image (request bqfill_v14s234,
board_rebuild.sh with BQ_FASM_REPORT=1) to its recorded sdf, and its trimmed fasm md5 is written in. Nothing here is
new code: the same board_suite.sh loop as items 53-53d, only more routes.

62. **Flow v14 seeds 2 / 3 / 4 on the board** -- three unattended runs, one per seed, in any order, any time the run
    order has nothing else (each ~2.5 h by items 53-59's pace: a rebuild of a few minutes and a short run per route).
    `XRAY_DB` set. From the repo root, for S in 2, 3, 4:

        cells/verify/toolchain.sh    # must pass
        S=2; BQ_OUT=$HOME/runs/bq_v14s$S research/tools/suite/board_suite.sh research/data/suite/board/v14s234 $(ls research/data/suite/board/v14s234/*_s$S.spec | xargs -n1 basename | sed 's/\.spec$//') 2>&1 | tee ~/board_suite_v14s$S.log; echo "exit $?"

    plus the August ring route in the same session as each run (RO_FORCE=1), its median ratio pasted beside the result.
    **Pass: the last line `board_suite: 56 of 56 kernels PASS` (seed 2), `57 of 57` (seed 3), `58 of 58` (seed 4), exit
    0.** Please send each ~/board_suite_v14s$S.log and $HOME/runs/bq_v14s$S/*/{board.log,judge.txt} back.
    **Prediction, written 2026-12-01 before any run: 171 of 171 PASS** (472 / 479 / 480 calls). Dry run here
    (BQ_MOCK=1 BQ_SKIP_REBUILD=1, all 171): 171 of 171 PASS; with a corrupted result (MOCK_CORRUPT=1) on collatz_s2,
    fill_s3, xorshift_s4 and gather_s2: 0 of 4. Research compares each route's per-call time with its measured-band GLS
    afterwards (board_lat_cmp.py): four seeds of one kernel on silicon say how much of the model's error is the route
    and how much the kernel.

## 2026-11-30: item 61 -- make it fail on purpose, a third line and a third loop shape: lfsrfind's found test (a search that leaves by `break`), shortened in steps until the board gets answers wrong -- DONE: passes at 7, FAILS at 6 (GLS: the same)
Items 54 and 55 put silicon's edge beside the GLS's on two `while` loops' exit compares: silicon failed one element
before the GLS on collatz v14's 32-bit test (passes 4, fails 3; GLS 3 | 2) and at the GLS's own edge on collatz64 v10's
64-bit test (7 | 6); the idle-time repeat I1 moved neither. This item asks it of a third line on a different loop
shape. **Route: flow v14's lfsrfind s1, item 53c's route** (passed on the board there; spec
research/data/suite/board/v14_1a/lfsrfind.spec, judged bits fasm e45bd3df). lfsrfind steps a 16-bit LFSR until it
equals the key (`break`) or 256 steps pass. **The line: `BD_SZ_BRIDGE_I_UDUT_UCMPI0`**, the matched delay of the found
test `x == k` (a 32-bit equality, cmpi0); the flow shipped 11 elements. **GLS at the board's measured band**
(research/tools/margin/margin_gate.sh, 60 us batch bound; kernels/lfsrfind/vec.hex, 10 calls of 2 runs, every answer
against kernels/lfsrfind/vec.exp from the C; research 2026-11-30): UCMPI0 = 11 / 9 / 8 / 7 PASS 10 / 10; **6 FAIL 2 / 10,
5 / 4 / 3 FAIL 1 / 10, 1 FAIL 0 / 10**. At 6, the calls that leave by `break` return the right value but the loop then
never takes the second run of the call (HANG), the call with seed == key (found before the first step) returns X and
hangs, and the 256-step call that leaves by the bound (seed 0) completes. board_vec_judge.py reads the GLS's run.log of
step 6 as `FAIL 2/10 | 0: 0/2 runs completed, HANG; 1: 1/2 runs completed, HANG; ...` and step 11's as `PASS 10/10`.
The other compare on the loop, the bound `i < 256` (UCMPI2, 9 bits), passes the GLS at 4 / 2 / 1 elements: like gather's
RAM setup line, more slack than the whole line, so no ladder there.

61. **The margin steps** -- from the repo root, `XRAY_DB` set, the August ring route in the same session (RO_FORCE=1):

       cells/verify/toolchain.sh    # must pass
       BQ_RUNS=$HOME/runs/mg_lf research/tools/suite/board_rebuild.sh research/data/suite/board/v14_1a/lfsrfind.spec; echo "base exit $?"   # must be 0: item 53c's route
       for L in 11 9 8 7 6 5 4 3; do
         research/tools/margin/margin_step.sh research/data/suite/board/v14_1a/lfsrfind.spec $HOME/runs/mg_lf BD_SZ_BRIDGE_I_UDUT_UCMPI0 $L $HOME/runs/mg_lf_$L | tail -1
         ( cd cells && hw/board.sh ${XSDB:-/home/jayjay/dev2/lib/vivado/2026.1/Vivado_Lab/bin/xsdb} hw/xsdb_bench_vec.tcl \
             $HOME/runs/mg_lf_$L/hw/bq_lfsrfind_1/lfsrfind_bench_gen.bit ../kernels/lfsrfind/vec.hex ) > $HOME/runs/mg_lf_$L.log 2>&1
         python3 research/tools/suite/board_vec_judge.py kernels/lfsrfind/vec.exp $HOME/runs/mg_lf_$L.log; echo "STEP UCMPI0=$L exit $?"
       done

   Each margin_step.sh line must print the step's fasm md5 as below and "0 not a LUT INIT" (else stop: the step is not
   the bits predicted): UCMPI0=11 e45bd3df (the judged bits; 0 lines differ), 9 66e140a0, 8 82c99afd, 7 25dd9463,
   6 4aa8680d, 5 9403b2c3, 4 a1f09300, 3 8e787f37 (each 2 LUT INIT lines from the judged bits; built here with the same
   commands). A call that does not finish shows as HANG after ~2 s of polling.

   **Pass (the item judges itself): every step runs, the judged bits (11) PASS, and the step marked "must FAIL" (3,
   three elements below the GLS's first failure) FAILS** -- otherwise the experiment could not have shown a failure
   (send the logs). Please paste the "STEP ... exit" lines and the ring ratio. **Prediction, written 2026-11-30 20:37
   UTC before any run:** 11 / 9 / 8 PASS 10 / 10; 6 / 5 / 4 / 3 FAIL, by HANGs after `break` exits; the first failing
   step is 6 (no offset, as item 55) or 7 (one element, as item 54), and the GLS gives no reason to prefer either. A
   PASS at 6 would put silicon above the GLS on this line; a FAIL at 8 or above, two or more elements below it.
   **What it shows:** a third point for "how far is silicon from the measured-band GLS at an edge" (54: one element
   short; 55: none), on an equality compare and a `break` exit, which neither earlier line had.

## 2026-11-30: item 60 -- the npnr bot's nextpnr on silicon: test_stdint's (and, 60b, mul_example's) two-port route rebuilt by the adopted patch, against the installed toolchain's, one session -- DONE, all four PASS: 0.941 / 0.736 per call (predicted 0.91 / 0.73)
The npnr bot's READY patch (patches/nextpnr-xilinx-async-timing.patch, sha256 007a56666e53a509; adopted today, ASK:
image) with arm TFC's five knobs gave flow v14 seed 1 P -6.4 % over 19 kernels on the farm. This item puts one such
route on silicon beside its control. **Route tfc** (npnr's, research/data/suite/board/twoport_tfc/test_stdint.spec,
copied from claude/npnr npnr/data/board/twoport_tfc/): test_stdint s1, flow v14_1b + the two-port knobs, placed and
routed by the patched nextpnr with the knobs (they are in the spec's ENV); sdf 8c64cbf1, trimmed fasm 80185b61. Checked
twice: npnr rebuilt it on the desktop with its binary (sha256 8f2034454667923f), and research rebuilt it here with the
farm's build of the same patch (sha256 d1eac53c4368a52a) -- the same sdf and trimmed fasm, so two builds of the patch
give one route. **Route ref**: item 56's two-port test_stdint route (research/data/suite/board/twoport/test_stdint.spec,
installed toolchain; sdf 08b2f362, fasm afd16cff; 1.813x the in-place arm on silicon).

60. **Both routes, one session** -- from the repo root, `XRAY_DB` set (npnr's binary is
    `$HOME/dev2/proj/afpga-npnr/tc/a13` on the desktop, as the npnr bot wrote it: `~/dev2/proj/afpga-npnr/tc/a13`):

        cells/verify/toolchain.sh                                            # installed toolchain: must pass
        TC=$HOME/dev2/proj/afpga-npnr/tc/a13 cells/verify/toolchain.sh      # must pass; sha256 8f2034454667923f
        BQ_RUNS=$HOME/runs/bq_ref BQ_OUT=$HOME/runs/bqo_ref research/tools/suite/board_suite.sh research/data/suite/board/twoport test_stdint; echo "ref exit $?"
        TC=$HOME/dev2/proj/afpga-npnr/tc/a13 BQ_RUNS=$HOME/runs/bq_tfc BQ_OUT=$HOME/runs/bqo_tfc research/tools/suite/board_suite.sh research/data/suite/board/twoport_tfc test_stdint; echo "tfc exit $?"
        python3 research/tools/suite/lat_ratio.py $HOME/runs/bqo_tfc/test_stdint/board.log $HOME/runs/bqo_ref/test_stdint/board.log

    plus the August ring route in the same session (RO_FORCE=1). **Pass: both board_suite.sh runs print
    `test_stdint: PASS 4/4` and exit 0** (each rebuild checks its sdf and trimmed fasm against the spec first, and
    refuses otherwise). Then paste lat_ratio.py's lines and the ring ratio. **Prediction (the npnr bot's, written before
    any run): per-call time tfc / ref = 0.91 (0.87-0.95)** (GLS at the measured band: 6960 against 7632 ns per call),
    every array right on both. A FAIL of tfc with ref passing is a silicon counterexample to the patched nextpnr's
    route: send both $HOME/runs/bqo_* directories.

60b. **A second pair in the same session (added 2026-11-30 19:44 UTC): mul_example s1**, the same way. Route tfc:
    npnr's (research/data/suite/board/twoport_tfc/mul_example.spec, copied from claude/npnr e465c182d8; flow v14_1b +
    the two-port knobs + the patched nextpnr with arm TFC's knobs; sdf 958c1601, trimmed fasm edbe868f). Checked twice
    like test_stdint's: npnr rebuilt it on the desktop with tc/a13, and research rebuilt it here with the farm's build of
    the patch (sha256 d1eac53c4368a52a): the same sdf and trimmed fasm. Route ref: item 56's two-port mul_example route
    (research/data/suite/board/twoport/mul_example.spec, installed toolchain; sdf 5285cadc, fasm d25a8808; 2.071x flow
    v14's route on silicon). After item 60's commands (or with them, if item 60 has not run yet):

        BQ_RUNS=$HOME/runs/bq_ref BQ_OUT=$HOME/runs/bqo_ref research/tools/suite/board_suite.sh research/data/suite/board/twoport mul_example; echo "ref exit $?"
        TC=$HOME/dev2/proj/afpga-npnr/tc/a13 BQ_RUNS=$HOME/runs/bq_tfc BQ_OUT=$HOME/runs/bqo_tfc research/tools/suite/board_suite.sh research/data/suite/board/twoport_tfc mul_example; echo "tfc exit $?"
        python3 research/tools/suite/lat_ratio.py $HOME/runs/bqo_tfc/mul_example/board.log $HOME/runs/bqo_ref/mul_example/board.log

    **Pass: both print `mul_example: PASS 3/3` and exit 0.** Paste lat_ratio.py's lines beside the ring ratio.
    **Prediction (the npnr bot's, claude/npnr 19:33 UTC, before any run): per-call time tfc / ref = 0.73 (0.68-0.79)**
    (its GLS at the measured band: 5760 against 7884 ns per call), every array right on both. Dry run here
    (BQ_MOCK=1 BQ_SKIP_REBUILD=1): PASS 3/3; with MOCK_CORRUPT=1 FAIL 2/3. One seed per kernel: the suite-wide figure
    comes from flow v16 on the farm; this pair and test_stdint's say whether silicon follows the GLS on the patch's
    routes.

## 2026-11-30: item 59 -- the second RAM port across seeds and kernels: 26 routes of the farm A/B suite13t_s5a_v14tp, one unattended run -- DONE, 26 of 26 PASS
The second RAM port (research/data/twoport/) goes into flow v15 (filed today). On silicon it has run on one route per
kernel: items 56 / 57, test_stdint s1, mul_example s1, image_resize s1, every array right. One route is a sample: this
item runs the farm A/B's other routes -- iir s1 / s2 / s4, mul_example s1-s4, share_test_2 s1-s4, test_memory_1 s1-s4,
test_memory_2 s1-s4, test_stdint s1-s4, vector_rescale s2-s4 (test_stdint s1 and mul_example s1 are item 56's routes,
run again as same-session anchors; image_resize is left out: its 2-per-call array check is blind, audit T243, and the
board agent already ran its two-port route at 1 and 3 per call). On the farm every one is PASS 4 / 4 draws with port
B in the GLS (research/data/twoport/gls_rule_portb.patch), rule-CLEAN including rule B on port B, EQUIVALENT,
ffmux-clean; against flow v14's same seeds the A/B's P is 22 of 22 pairs faster, geomean -50.8 %. Specs:
research/data/suite/board/v14tp/ (mk_board_specs.py --all --stagefix --part-env); **every one rebuilt here to its
recorded sdf, trimmed fasm md5s written in** (2026-11-30, 19:00 UTC).

59. **The two-port routes on the board** -- unattended, as items 53-53d (board_suite.sh now takes per-seed specs,
    K_sS.spec: the kernel's own vectors and oracle). `XRAY_DB` set. From the repo root:

        cells/verify/toolchain.sh    # must pass
        BQ_OUT=$HOME/runs/bq_v14tp research/tools/suite/board_suite.sh research/data/suite/board/v14tp iir_s1 iir_s2 iir_s4 mul_example_s1 mul_example_s2 mul_example_s3 mul_example_s4 share_test_2_s1 share_test_2_s2 share_test_2_s3 share_test_2_s4 test_memory_1_s1 test_memory_1_s2 test_memory_1_s3 test_memory_1_s4 test_memory_2_s1 test_memory_2_s2 test_memory_2_s3 test_memory_2_s4 test_stdint_s1 test_stdint_s2 test_stdint_s3 test_stdint_s4 vector_rescale_s2 vector_rescale_s3 vector_rescale_s4 2>&1 | tee ~/board_suite_v14tp.log; echo "exit $?"

    plus the August ring route in the same session (RO_FORCE=1). **Pass: the last line `board_suite: 26 of 26 kernels
    PASS`, exit 0.** Please send ~/board_suite_v14tp.log and $HOME/runs/bq_v14tp/*/{board.log,judge.txt} back.
    **Prediction, written 2026-11-30 19:00 UTC before any run: 26 of 26 PASS, every array right.** A FAIL on a route
    whose seed-1 sibling passed would be the first silicon counterexample to the two-port construction: send that
    route's directory. Dry run here (BQ_MOCK=1 BQ_SKIP_REBUILD=1): 26 of 26 PASS; with a corrupted result
    (MOCK_CORRUPT=1) 3 of 26 (the three one-call kernels have no call 1 to corrupt). Per-call latency predictions (the
    GLS at the measured band, with port B) are added below as they finish here, each with its time.

## 2026-11-30: item 57 -- the second RAM port on a third kernel: image_resize s1, flow v14's route (item 53b's) against its two-port route, one session -- DONE, both PASS, 1.992x per call (predicted 1.93)
Item 56 put the two-port construction on silicon for test_stdint and mul_example: 1.813x and 2.071x per call, every
array right, the GLS's ratios to 1-2 %. image_resize is the in-place kernel with the largest array: a 32 x 32 image,
`a[i][j] = c - a[i][j]`, two nested loops over one controller. Its two-port route is the flow preview's shipped route.

**Evidence** (research/data/twoport/README.md):
- the local flow preview: PASS 4 / 4 m36 draws, every array right, rule-CLEAN (rule B on port B too), EQUIVALENT,
  ffmux-clean; P 27037 ps (flow v14 54301, the FIFO arm 40497);
- rebuilt from research/data/suite/board/twoport/image_resize.spec on claude/research byte for byte: sdf 40dcb1d6,
  trimmed fasm bfe74bc9;
- port B's setup lines were trimmed to 1 element by the flow's port-line trim. Rule B's port-B check still passes with
  its 400 ps RAM guard at both rule corners. This is the length that failed in the test_stdint negative control on a
  different placement, which is why this route gets the strict gate's corners;
- strict gate on the rebuilt bits, with the GLS that has port B:
  GATE_RUNTS=fail, every call's array against the C: **5 / 5 PASS 2 / 2** (worst, SLOW_MAX, FAST_MIN and 2 m50 draws; the other 6 draws were cut, at ~2.5 h per GLS run of this kernel), every one EQUIVALENT, no pulse under 1000 ps (narrowest 1918 ps, at FAST_MIN); with the flow's own 4 m36 draws, 9 judged runs.

57. **image_resize s1, flow v14 (item 53b's route) and the two-port route, in the same session** -- from the repo
   root, `XRAY_DB` set:

       cells/verify/toolchain.sh    # must pass
       BQ_OUT=$HOME/runs/bq_tp_irv14 research/tools/suite/board_suite.sh research/data/suite/board/v14_1b_r1 image_resize; echo "exit $?"
       BQ_OUT=$HOME/runs/bq_tp_irtp research/tools/suite/board_suite.sh research/data/suite/board/twoport image_resize; echo "exit $?"
       python3 research/tools/suite/lat_ratio.py $HOME/runs/bq_tp_irv14/image_resize/board.log $HOME/runs/bq_tp_irtp/image_resize/board.log

   plus the August ring route in the same session (RO_FORCE=1). **Pass: both board_suite.sh runs print
   `image_resize: PASS 2/2` and exit 0** (image_resize returns nothing: the check is the 32 x 32 array after every
   call against the C). Then paste lat_ratio.py's three lines and the ring ratio. **Prediction, written 2026-11-30
   before any run:** both PASS; per-call ratio v14 / tp = **1.93** (3977 / 2062 bench cycles per call at the measured
   band), within 1.81-2.06. A FAIL of the two-port route with its control passing is a silicon counterexample to the
   two-port construction: send both $HOME/runs/bq_tp_ir*/ directories.

## 2026-11-30: item 53d -- flow v14 part 1a's resumed routes: 8 more loop kernels of seed 1 on silicon, one unattended run -- DONE, 8 of 8 PASS
Items 53 / 53b / 53c put 47 judged seed-1 routes of flow v14 on silicon: every one PASS. Part 1a's resume
(suite13t_s5a_v14_1a_r1, the tasks that ran out of the old 240-min limit) has finished 8 more: branchloop, countloop,
divmods, factorial, fold64, isprime, iterative_division, nest3. Each is PASS 4 / 4 m36 draws, rule-CLEAN, EQUIVALENT,
ffmux-clean, and its corner runs' answers are right at the measured band and at SLOW_MAX (196 calls, 0 wrong). gcd,
digitsum and digitdiv are on a second resume. Specs: research/data/suite/board/v14_1a_r1/ (mk_board_specs.py --stagefix
--part-env, the proved rewrites from cache_v11.tsv as the flow used them). Every one was rebuilt here to its recorded
sdf, with the trimmed fasm md5s written in.

53d. **The v14_1a resumed routes on the board** -- unattended, as items 53 / 53b / 53c. `XRAY_DB` set. From the repo root:

        cells/verify/toolchain.sh    # must pass
        BQ_OUT=$HOME/runs/bq_v14_1a_r1 research/tools/suite/board_suite.sh research/data/suite/board/v14_1a_r1 2>&1 | tee ~/board_suite_v14_1a_r1.log; echo "exit $?"

    plus the August ring route in the same session (RO_FORCE=1). **Pass: the last line `board_suite: 8 of 8 kernels
    PASS`, exit 0.** Please send ~/board_suite_v14_1a_r1.log and $HOME/runs/bq_v14_1a_r1/*/{board.log,judge.txt} back.
    **Prediction, written 2026-11-30 before any run: 8 of 8 PASS.** Dry run here (BQ_MOCK=1 BQ_SKIP_REBUILD=1): 8 of 8
    PASS; with a corrupted result (MOCK_CORRUPT=1), 0 of 8.

## 2026-11-30: item 56 -- a second RAM port on silicon: test_stdint s1, the in-place arm (item 52's ip route) against the two-port route, one session -- DONE, all four PASS: 1.813x / 2.071x per call (predicted 1.85 / 2.09)
Item 52 put the in-place store token on silicon: test_stdint s1 1.394x per call over flow v14, every array right. The
token still left one RAM port doing the load and the store of every iteration in turn. **The two-port design**
(research/data/twoport/README.md; all opt-in) changes that:
- the store goes to the RAMB18's port B (cells/rtl/optin/bd_mem2p.v, BDC_MEM_2PORT), with no arbiter between load
  and store;
- the store's address / data operands get two latch stages (BDC_STORE_OPLINK=2);
- the load may run two iterations ahead of its store (BDC_MEM_TOKLINK_DEPTH=2);
- the ring's reads of the loop are buffered (BDC_STORE_LOOPTOKEN_FIFO=3).

The order those give up -- a load of a later iteration reaching the RAM before a store of an earlier one, on another
port -- is what Dynamatic's dependence analysis vouches for when it marks both accesses MC with no deps (formal asked,
FOR-FORMAL 2026-11-30). The question: does the loop compute right on silicon, every array read back against the C,
and is it as much faster as simulated?

**Evidence** (research/data/twoport/):
- the local flow previews (flow v14 1b's body, seed 1, the knobs above), each PASS 4 / 4 m36 draws with arrays right,
  rule-CLEAN (rule B on port B too), EQUIVALENT, ffmux-clean:
  - test_stdint P 18252 ps (the in-place arm 34947, flow v14 47616);
  - mul_example P 25547 (the in-place arm 45156, flow v14 55289);
- each rebuilt from its spec on claude/research byte for byte:
  - test_stdint: sdf 08b2f362, trimmed fasm afd16cff;
  - mul_example: sdf 5285cadc, trimmed fasm d25a8808;
- the strict gate on the rebuilt route, with the GLS that has port B (research/data/twoport/gls_rule_portb.patch):
  worst, SLOW_MAX, FAST_MIN and 8 m50 draws, GATE_RUNTS=fail, every call's array against the C: **test_stdint 11 / 11 PASS 4 / 4, mul_example 11 / 11 PASS 3 / 3**, every one EQUIVALENT, no pulse under 1000 ps (narrowest 1596 / 1457 ps, at FAST_MIN). Run on the rebuilt trimmed bits; a first run of this gate on an untrimmed bit was voided, see research/JOURNAL.md 2026-11-30;
- negative controls that fail as they must:
  - kernels/rawdep2 (a read-after-write across iterations, deps list stripped) gives wrong arrays under the same
    decoupling with port B slowed (RTL);
  - port B's setup line trimmed to 1 element gives 2113 port-B setup violations and wrong arrays (GLS).

56. **test_stdint s1, the in-place arm (ip, item 52's route) and the two-port route (tp); mul_example s1, flow v14's
   route (item 53's) and its two-port route; one session** -- from
   the repo root, `XRAY_DB` set:

       cells/verify/toolchain.sh    # must pass
       BQ_OUT=$HOME/runs/bq_tp_ip research/tools/suite/board_suite.sh research/data/suite/board/inplace/ip test_stdint; echo "exit $?"
       BQ_OUT=$HOME/runs/bq_tp_tp research/tools/suite/board_suite.sh research/data/suite/board/twoport test_stdint; echo "exit $?"
       python3 research/tools/suite/lat_ratio.py $HOME/runs/bq_tp_ip/test_stdint/board.log $HOME/runs/bq_tp_tp/test_stdint/board.log
       BQ_OUT=$HOME/runs/bq_tp_mev14 research/tools/suite/board_suite.sh research/data/suite/board/v14_1b mul_example; echo "exit $?"
       BQ_OUT=$HOME/runs/bq_tp_metp research/tools/suite/board_suite.sh research/data/suite/board/twoport mul_example; echo "exit $?"
       python3 research/tools/suite/lat_ratio.py $HOME/runs/bq_tp_mev14/mul_example/board.log $HOME/runs/bq_tp_metp/mul_example/board.log

   plus the August ring route in the same session (RO_FORCE=1). **Pass: all four board_suite.sh runs print
   `test_stdint: PASS 4/4` / `mul_example: PASS 3/3` and exit 0** (test_stdint returns nothing: the check is every array after every call
   against the C). Then paste lat_ratio.py's three lines and the ring ratio. **Prediction, written 2026-11-30 before any
   run:** both PASS; per-call ratio ip / tp = **1.85** (both simulated on these calls at the measured band: 3477 /
   1884 ns per call), within 1.73-1.98 (silicon's -5.0 .. +1.5 % per route around the model, on each side). And mul_example (a second in-place kernel,
   its flow v14 route from item 53 as the control): both PASS; per-call ratio v14 / tp = **2.09** (456 / 218 bench
   cycles per call at the measured band), within 1.96-2.23. A FAIL of a two-port route with its control passing is
   the first silicon counterexample to the two-port construction: send all four $HOME/runs/bq_tp_*/ directories.

## 2026-11-30: item 55 -- make it fail on purpose, the second route: collatz64's loop-exit compare line, shortened in steps until the board gets answers wrong -- DONE: passes at 7, FAILS at 6 (GLS: the same)
Item 54 found the first failure on silicon (flow v14 collatz's exit compare line: passes at 4 elements, fails at 3; the
GLS at the measured band put the edge one element lower, at 2). This item asks the same question of a second route and
a second line, so that "silicon is one element short of the GLS at an edge" is either seen twice or not.
**Route B: flow v10's collatz64 s1, item 44's route** (passed on the board in item 44; spec
research/data/suite/board/suite_v10/collatz64.spec, its judged bits fasm 9b93469d). The line: `BD_SZ_BRIDGE_I_UDUT_UCMPI2`,
the loop-exit compare's matched delay, whose output steers the loop (formal B30: this route's thinnest steer, structural
slack +29 ps at the fast corner). The flow shipped 13 elements. **GLS at the board's measured band**
(research/tools/margin/margin_gate.sh, 60 us batch bound; every answer against the C, vectors c6419): UCMPI2 = 13 / 12 / 11 / 10 / 9 / 7 PASS 18 / 18 (8 not simulated; it lies between two passing steps); **6, 5, 3, 2 and 1 FAIL** -- at 6 most calls return the C's value on their first run and hang on the second (the item-54 signature), and call 0 returns 0x63 where the C gives 0x6f. So the model puts this line's edge between 7 and 6: of the shipped 13 elements, 6 can go. Item 54 / formal A94 found the GLS at the measured band 44-211 ps optimistic at its edge (silicon failed one step above the GLS's first failure); one element of this line is ~0.3-0.4 ns.

55. **The margin steps** -- from the repo root, `XRAY_DB` set, the August ring route in the same session (RO_FORCE=1):

       cells/verify/toolchain.sh    # must pass
       BQ_RUNS=$HOME/runs/mg_c64 research/tools/suite/board_rebuild.sh research/data/suite/board/suite_v10/collatz64.spec; echo "base exit $?"   # must be 0: item 44's route
       for L in 13 11 9 8 7 6 5 3; do
         research/tools/margin/margin_step.sh research/data/suite/board/suite_v10/collatz64.spec $HOME/runs/mg_c64 BD_SZ_BRIDGE_I_UDUT_UCMPI2 $L $HOME/runs/mg_c64_$L | tail -1
         ( cd cells && hw/board.sh ${XSDB:-/home/jayjay/dev2/lib/vivado/2026.1/Vivado_Lab/bin/xsdb} hw/xsdb_bench_vec.tcl \
             $HOME/runs/mg_c64_$L/hw/bq_collatz64_1/collatz64_bench_gen.bit ../research/data/eventgraph/gate/c6419.hex ) > $HOME/runs/mg_c64_$L.log 2>&1
         python3 research/tools/suite/board_vec_judge.py research/data/eventgraph/gate/c6419.exp $HOME/runs/mg_c64_$L.log; echo "STEP UCMPI2=$L exit $?"
       done

   Each margin_step.sh line must print the step's fasm md5 as below and "0 not a LUT INIT" (else stop: the step is not
   the bits predicted): UCMPI2=13 9b93469d (the judged bits), 11 35c85f56, 9 f21d9a46, 8 5c7e31d9, 7 c528cdfc,
   6 f657630f, 5 87e23aae, 3 96cad263. A call that does not finish shows as HANG after ~2 s of polling.

   **Pass (the item judges itself): every step runs, the judged bits (13) PASS, and the step marked "must FAIL" (3, three
   elements below the GLS's first failure) FAILS** -- otherwise the experiment could not have shown a failure (send the
   logs). Please paste the "STEP ... exit" lines and the ring ratio. **Prediction, written 2026-11-30 before any run:**
   13 / 11 / 9 / 8 PASS 18 / 18; 5 and 3 FAIL; 6 FAILS (the GLS fails it). Step 7 is the one in question: the GLS passes
   it, and if silicon sits about one element short of the GLS at an edge, as in item 54, it FAILS here. That makes the
   board's first failing step 7 (a repeat of item 54's offset) or 6 (no offset on this route). A PASS at 6 would put
   silicon above the GLS here. A FAIL at 9 or above would put silicon much below it.

## 2026-11-29: item 53c -- flow v14 part 1a on silicon: the loop kernels of seed 1 (18 routes), one unattended run -- DONE, 18 of 18 PASS
Items 53 / 53b put all 29 judged routes of flow v14's part 1b (seed 1, the suite's kernels 32-62, mostly memory
kernels) on silicon: every one PASS. Part 1a is the suite's first 31 kernels on the same seed -- the loop kernels the
headline leans on (xorshift, collatz, collatz64, ipow, quadrec, varshift, sqrtsub, lfsrfind, twoloops, fold64 ... and
the memory loops dot2, gather, memsum, fill). 18 of its routes are judged (PASS 4 / 4 m36 draws, rule-CLEAN,
EQUIVALENT, ffmux-clean; their corner runs' answers right at the measured band and at SLOW_MAX): brhash, collatz,
collatz64, divmodu, dot2, fill, gather, horner, ipow, lfsrfind, memsum, nested, quadrec, sqrtsub, straight, twoloops,
varshift, xorshift; 11 more are on the farm's resume part (v14_1a_r1) and test_divui's route is not rule-CLEAN. Specs:
research/data/suite/board/v14_1a/ (mk_board_specs.py --stagefix --part-env, the proved rewrites from cache_v11.tsv as
the flow used them), every one rebuilt here: the recorded sdf on all 18, trimmed fasm md5s written in (collatz's 90341a4b = item 49's judged bits).

53c. **The v14_1a routes on the board** -- unattended, as items 53 / 53b. `XRAY_DB` set. From the repo root:

        cells/verify/toolchain.sh    # must pass
        BQ_OUT=$HOME/runs/bq_v14_1a research/tools/suite/board_suite.sh research/data/suite/board/v14_1a 2>&1 | tee ~/board_suite_v14_1a.log; echo "exit $?"

    plus the August ring route in the same session (RO_FORCE=1). **Pass: the last line `board_suite: 18 of 18 kernels
    PASS`, exit 0.** Please send ~/board_suite_v14_1a.log and $HOME/runs/bq_v14_1a/*/{board.log,judge.txt} back.
    **Prediction, written 2026-11-29 before any run: 18 of 18 PASS.** Dry run here (BQ_MOCK=1 BQ_SKIP_REBUILD=1): 18 of 18 PASS; with a
    corrupted result (MOCK_CORRUPT=1) collatz FAILS. The thin spots formal's screens name on
    this part (A87): the RAM setup races of fill / dot2 and the steers formal's adversary can break over the whole band
    -- every one positive at the measured band.

## 2026-11-29: item 54 -- make it fail on purpose: one thin line shortened in steps until the board gets answers wrong -- DONE: passes at 4, FAILS at 3 (GLS: at 2)
Owner, PROGRAM.md 2026-11-29 20:40 UTC: "looks like nothing ever fails". Every board item so far has passed, so no
measurement has shown where this die's edge is. This item takes a route the board has already passed and a matched-delay
line formal calls thin, and shortens ONLY that line in steps -- the trim step moves the line's entry by LUT INITs, nothing
is placed or routed again (research/tools/margin/margin_step.sh; each step's fasm md5 is listed below and differs from
the judged bits in that line's LUT INITs only) -- until the answers go wrong. The first failing step is that line's real
margin on this die; it tests formal's prediction (wrong answers at 6-10 % delay error) and calibrates the draw model's
tails.
**Route A (this item): flow v14's collatz s1, item 49's route** (passed on the board tonight, 17 / 17; spec
research/data/suite/board/v14p/collatz.spec). The line: `BD_SZ_BRIDGE_I_UDUT_UCMPI2`, the matched delay of the loop's
exit compare ucmpi2, whose output steers the loop (formal A55: this route's weakest steer, ucmpi2 -> ucond_br7, kappa
0.151 at the measured band; Lean +733 ps at kappa 1/20). The flow built it with 16 elements and its trim step shipped
9. **GLS at the board's measured band** (research/tools/margin/margin_gate.sh: the bits decoded from each step's
bitstream, LUT / routing / chains 0.2305, CARRY4 0.365, F7 0.32, RAMB 0.30, FF 0.40; every answer against the C):
UCMPI2 = 9 / 7 / 5 / 3 PASS 17 / 17; 4 lies between two passing steps; **2 and 1 never finish the first call**
(collatz(27): the loop no longer exits -- a hang). So the model puts this line's edge between 3 and 2 elements, i.e.
the shipped 9 has ~6 elements of margin at this band. (The route's add lines UADDI0 / UADDI1, 5 elements, pass down to
1 in GLS: those stages are held by the latch staying open, formal A60, so they are not a margin a line can show.)


54. **The margin steps** -- from the repo root, `XRAY_DB` set, the August ring route in the same session (RO_FORCE=1):

       cells/verify/toolchain.sh    # must pass
       BQ_RUNS=$HOME/runs/mg_col research/tools/suite/board_rebuild.sh research/data/suite/board/v14p/collatz.spec; echo "base exit $?"   # must be 0: item 49's route
       for L in 9 7 5 4 3 2 1; do
         research/tools/margin/margin_step.sh research/data/suite/board/v14p/collatz.spec $HOME/runs/mg_col BD_SZ_BRIDGE_I_UDUT_UCMPI2 $L $HOME/runs/mg_col_$L | tail -1
         ( cd cells && hw/board.sh ${XSDB:-/home/jayjay/dev2/lib/vivado/2026.1/Vivado_Lab/bin/xsdb} hw/xsdb_bench_vec.tcl \
             $HOME/runs/mg_col_$L/hw/bq_collatz_1/collatz_bench_gen.bit ../research/data/eventgraph/gate/col18.hex ) > $HOME/runs/mg_col_$L.log 2>&1
         python3 research/tools/suite/board_vec_judge.py research/data/eventgraph/gate/col18.exp $HOME/runs/mg_col_$L.log; echo "STEP UCMPI2=$L exit $?"
       done

   Each margin_step.sh line must print the step's fasm md5 as below and "0 not a LUT INIT" (else stop: the step is not
   the bits predicted): UCMPI2=9 90341a4b (the judged bits), 7 3e3743a6, 5 d9cf5439, 4 84777eb8, 3 7d8d47f0, 2 d2fb5452,
   1 631fdbf0. A call that does not finish shows as HANG after ~2 s of polling, so a failing step costs well under a
   minute.

   **Pass (the item judges itself): every step the GLS passes (below) is run, and the step marked "must FAIL" FAILS**
   -- otherwise the experiment could not have shown a failure, and nothing is learned (send the logs). The result is
   the first failing step per line: please paste the "STEP ... exit" lines and the ring ratio. **Prediction, written
   2026-11-29 before any run:** UCMPI2 = 9 / 7 / 5 / 4 / 3 PASS 17 / 17, 2 and 1 FAIL (calls that
   never finish). Silicon has sat -5.0 .. +1.5 % around the model per route, about a third of one element of this
   line, so the board's first failing step should be 2 (3 if its compare path is a little slower than modelled). A
   PASS at 2 would say this die has more margin than the model gives it; a FAIL at 4 or above, much less.

## 2026-11-29: item 53b -- flow v14 part 1b's resumed routes: 11 more kernels on silicon, one unattended run -- DONE, 11 of 11 PASS
Item 53 put flow v14's 18 first-finished routes of farm part v14_1b on silicon: 18 of 18 PASS. Eleven more of that
part's kernels finished in its resume part (suite13t_s5a_v14_1b_r1, the tasks that hit the old 240-min limit): fir,
if_loop_1, iir, image_resize (an in-place memory kernel with a load and a store per iteration), loop_path, nested_loop,
share_test_1, single_loop, spmv, stencil_2d, vector_rescale (seed 1 each; PASS 4 / 4 m36 draws, rule-CLEAN,
EQUIVALENT, ffmux-clean; their corner runs' answers right at the measured band and at SLOW_MAX). Specs
research/data/suite/board/v14_1b_r1/ (mk_board_specs.py --stagefix --part-env), every one rebuilt here: the recorded
sdf on all 11, trimmed fasm md5s written in.

53b. **The v14_1b resumed routes on the board** -- unattended, as item 53. `XRAY_DB` set. From the repo root:

        cells/verify/toolchain.sh    # must pass
        BQ_OUT=$HOME/runs/bq_v14_1b_r1 research/tools/suite/board_suite.sh research/data/suite/board/v14_1b_r1 2>&1 | tee ~/board_suite_v14_1b_r1.log; echo "exit $?"

    plus the August ring route in the same session (RO_FORCE=1). **Pass: the last line `board_suite: 11 of 11 kernels
    PASS`, exit 0.** Please send ~/board_suite_v14_1b_r1.log and $HOME/runs/bq_v14_1b_r1/*/{board.log,judge.txt} back.
    **Prediction, written 2026-11-29 before any run: 11 of 11 PASS.** Dry run here (BQ_MOCK=1 BQ_SKIP_REBUILD=1): 11 of
    11 PASS; with a corrupted result (MOCK_CORRUPT=1) fir FAILS. stencil_2d is the largest (its route's P 470 ns per
    iteration at the flow column, 105 trims) and spmv the one with no period (latency only).

## 2026-11-29: item 52 -- the IN-PLACE store token on silicon: test_stdint under flow v14, with and without BDC_STORE_LOOPTOKEN=2 BDC_MEM_TOKLINK=1, one session -- DONE 21:22-21:26 UTC, both PASS 4 / 4, ratio 1.394
Item 51 put the store token on silicon for a store-only loop (fill, 1.270x). The in-place form is the one that lets a
later iteration's LOAD go before an earlier iteration's STORE on the same RAM (formal A71: correct when no
read-after-write crosses iterations, which Dynamatic's own dependence analysis says for these kernels): the store no
longer holds the load's token (BDC_MEM_TOKLINK) and the per-block completion join leaves the loop (=2). test_stdint
(`a[i] = a[i]^3 + b` over 100 bytes, in place, one controller with a load then a store) is where it gained most
(-26.6 % in the flow, one seed). The question: does an in-place loop whose RAM sees loads and stores reordered compute
right on silicon -- every array read back against the C -- and is it as much faster as simulated?
Evidence (research/JOURNAL.md 2026-11-29): control = farm part v14_1b's route (suite13t_s5a_v14_1b/19), in-place = the
local run of the same flow with the two knobs; both PASS 4 / 4 m36 draws, rule-CLEAN, EQUIVALENT, ffmux-clean; both
rebuilt from their specs byte for byte (ctl sdf 2abf2543 / trimmed fasm fd629d68; ip 9a735907 / b4722d50), P at the
flow column = the recorded 47616 / 34947 ps, at that night's measured band 46321 / 34210; the strict gate on both
rebuilt routes, run here (GLS_MODEL=fid on the netlist decoded from the bits): worst, SLOW_MAX, FAST_MIN and 8 draws
of the m50 model (every class the board measured at its band: CARRY4 / F7 from item 36, chains with the rest (item
48), RAMB / FF from item 50; per-route strata), GATE_RUNTS=fail, every call's array against the C: **22 / 22 PASS 4 /
4** (11 per route), all EQUIVALENT, no pulse under 1000 ps (narrowest 3422 ps ctl, 1281 ps ip). Formal was asked for
its A80 treatment (FOR-FORMAL, 2026-11-29).

52. **test_stdint s1, flow v14 (ctl) and flow v14 + BDC_STORE_LOOPTOKEN=2 BDC_MEM_TOKLINK=1 (ip), in the same session**
   -- from the repo root, `XRAY_DB` set:

       cells/verify/toolchain.sh    # must pass
       BQ_OUT=$HOME/runs/bq_ip_ctl research/tools/suite/board_suite.sh research/data/suite/board/inplace/ctl test_stdint; echo "exit $?"
       BQ_OUT=$HOME/runs/bq_ip_ip research/tools/suite/board_suite.sh research/data/suite/board/inplace/ip test_stdint; echo "exit $?"
       python3 research/tools/suite/lat_ratio.py $HOME/runs/bq_ip_ctl/test_stdint/board.log $HOME/runs/bq_ip_ip/test_stdint/board.log

   plus the August ring route in the same session (RO_FORCE=1). **Pass: both board_suite.sh runs print
   `test_stdint: PASS 4/4` and exit 0** (the gate's 4 calls; test_stdint returns nothing, so the check is the array
   after every call against the C). Then paste lat_ratio.py's three lines (every call runs the same 100 trips, so the
   figure is latency per call, not a slope) and the ring ratio. **Prediction, written 2026-11-29 before any run:** both
   PASS; per-call ratio ctl / ip = **1.34** (both simulated on these calls at that night's measured band: 4668 / 3477
   ns), within 1.25-1.43 (silicon's -5.0 .. +1.5 % per route around the model, on each side). A FAIL of ip with ctl
   passing is the first silicon counterexample to the in-place reordering: send both $HOME/runs/bq_ip_*/test_stdint/.

## 2026-11-29: item 53 -- flow v14 on silicon: the farm part v14_1b (seed 1, the suite's kernels 32-62, mostly memory kernels), one unattended run -- DONE 20:15-20:59 UTC, 18 of 18 PASS
Flow v14 (= v13's memory-port fast fall BDC_MEM_FASTFALL=2 with the port trims, BDC_SHIFT_MASK, the search's keep-depth,
plus CA_CELL_BAND=m36: matched delays sized at item 36's carry band) has had two kernels on silicon: collatz s1 (item
49, PASS) and fill s1 (item 51's control, PASS). Its memory kernels -- bd_mem_ff on every port, the arbitrated in-place
ports, the port trims -- have one route on silicon between them. These are the 18 routes of farm part
suite13t_s5a_v14_1b that the flow judged (PASS 4 / 4 m36 draws, rule-CLEAN, EQUIVALENT, ffmux-clean): binary_search,
if_convert, if_loop_2, iterative_sqrt, mul_example, share_test_2, simple_example_1, sumi3_mem, test_bitint,
test_bool_array, test_flatten_array, test_int16, test_loop_free, test_memory_1, test_memory_2, test_stdint,
unused_arg, while_loop_3 (seed 1 each; specs research/data/suite/board/v14_1b/, made by mk_board_specs.py --stagefix
--part-env from the part's results and its request's exports; every one rebuilt here byte for byte: the recorded sdf on all 18, and each trimmed fasm's md5 written into its spec; if_convert's 88d07333 is also
claude/audit T205's own rebuild).

53. **The v14_1b suite on the board** -- unattended, as item 44: the rebuilds take ~5-10 min per kernel (no board
    needed); the board is locked only for each kernel's vector run. `XRAY_DB` set. From the repo root:

        cells/verify/toolchain.sh    # must pass
        BQ_OUT=$HOME/runs/bq_v14_1b research/tools/suite/board_suite.sh research/data/suite/board/v14_1b 2>&1 | tee ~/board_suite_v14_1b.log; echo "exit $?"

    plus the August ring route in the same session (the standing request at the top, RO_FORCE=1). **Pass: the last line
    `board_suite: 18 of 18 kernels PASS`, exit 0.** Each kernel's line says PASS k/n, FAIL (which call, what the C says
    against what the board said, arrays included), or NOT RUN (why: a rebuild that did not reproduce the route, an
    oracle that did not run). Please send ~/board_suite_v14_1b.log and $HOME/runs/bq_v14_1b/*/{board.log,judge.txt}
    back. **Prediction, written 2026-11-29 before any run: 18 of 18 PASS.** Dry run here (BQ_MOCK=1 BQ_SKIP_REBUILD=1:
    the mock bench answers with the C's results and arrays): 18 of 18 PASS; with one result corrupted (MOCK_CORRUPT=1)
    binary_search and test_stdint FAIL.
    **Where a failure would point (the routes' thinnest spots, all checked before the run):** if_convert s1's loop steer
    (formal A68: a latch-held condition through a six-input join, kappa 0.047 at the measured band; B's adversary
    breaks it at 0.20; claude/audit T205's GLS at FAST_MIN / measured band / SLOW_MAX: right, ucond_br1 667 / 943 /
    1867 ps); the RAM setup races of binary_search, if_loop_2, if_convert (formal A77: Lean at kappa 1/20 at prjxray's
    widest checks, +173 / +170 / +140 ps); share_test_2's arbitrated port (formal A82: the grant race, +89 ps on the
    host's race, Lean); bd_mem_ff on every port (formal A42; the auditor measured ram_clk widths on if_convert: >= 4.5
    ns high, >= 26 ns low at FAST_MIN). Every route's out0 was also right at the measured band and at SLOW_MAX in the
    flow's corner runs (research/data/corner/answers/). A FAIL on one of these routes, with the others passing, says
    which margin the die does not have.

## 2026-11-29: item 51 -- the store token on silicon: flow v14's fill and its BDC_STORE_LOOPTOKEN=1 sibling, one session -- DONE 18:47-18:52 UTC, both PASS 5 / 5, ratio 1.270
fill (kernels/fill: a loop that writes memory) under flow v14, with and without one bdc knob: BDC_STORE_LOOPTOKEN=1, a
store's completion carried round the loop as its own token instead of joined into the loop's control
(research/data/storetoken/; formal A70 / A71: memEnd after every store completion, at the token level). Same kernel,
seed, flow and search structure; only the knob differs. The question: does the token route compute right on silicon
(every array read back against the C), and is it as much faster as the simulation says?
Evidence (research/JOURNAL.md 2026-11-29): both routes PASS 4 / 4 m36 draws in the flow, rule-CLEAN, EQUIVALENT,
ffmux-clean; rebuilt from their specs byte for byte, P at the flow column = the recorded 28772 / 22239 ps, at that
night's measured band 28264 / 21899; the strict gate on both rebuilt routes, run here (GLS_MODEL=fid on the netlist
decoded from the bits): worst, SLOW_MAX, FAST_MIN and 8 draws of the measured-band model (m36, draws 51101-51108:
chains 0.21-0.30, rest 0.20-0.30, FF / RAMB 0.28-0.84, CARRY4 0.31-0.46, F7 0.31-0.42), GATE_RUNTS=fail, out0 and the
array after every call checked against the C: **22 / 22 PASS 5 / 5** (11 per route), all EQUIVALENT, no pulse under
1000 ps (narrowest 2987 ps ctl, 1234 ps slt). Checked by the other agents before any run: claude/audit T210 (own
rebuilds = spec, own GLS at FAST_MIN / measured band / SLOW_MAX with its own C oracle: every call right, per-iteration
ratio 1.266 at the measured band) and claude/formal A80 (both routes rebuild SAME; every on-chip race class formal
bounds positive at the measured band; RAM setup, steers, holds and captures in Lean at kappa 1/20 at every corner; the
token's own steer and muxes +801 .. +2248 ps: it adds no thin race).

51. **fill s1, flow v14 (ctl: sdf a3f199c9, trimmed fasm 1af00e60) and flow v14 + BDC_STORE_LOOPTOKEN=1 (slt: sdf
   060c05df, trimmed fasm b958eca2), in the same session** -- from the repo root:

       cells/verify/toolchain.sh    # must pass (sha256 6e5d224472232d5d)
       BQ_OUT=$HOME/runs/bq_st_ctl research/tools/suite/board_suite.sh research/data/suite/board/storetoken/ctl fill; echo "exit $?"
       BQ_OUT=$HOME/runs/bq_st_slt research/tools/suite/board_suite.sh research/data/suite/board/storetoken/slt fill; echo "exit $?"
       python3 research/tools/suite/vec_slope.py $HOME/runs/bq_st_ctl/fill/board.log $HOME/runs/bq_st_slt/fill/board.log \
         --trips research/data/suite/board/storetoken/fill_trips.txt --min-trips 1

   plus the August ring route in the same session (the standing request at the top). **Pass: both board_suite.sh runs
   print `fill: PASS 5/5` and exit 0** (the gate's 5 calls, out0 and the array after every call against the C). Then
   paste vec_slope.py's three lines and the ring ratio. **Prediction, written 2026-11-29 before any run:** both PASS;
   per-iteration ratio ctl / slt = **1.28** (both routes simulated on these calls at that night's measured band: 28.31 /
   22.12 ns per iteration), within 1.20-1.36 (the night's per-route spread of silicon around the model, -5.0 .. +1.5 %,
   on each side); the slt route ~25 ns slower per call outside the loop (54.7 -> 79.5 ns fixed: the call ends only after
   its last stores). A FAIL of slt with ctl passing would be the first silicon counterexample to the token
   construction: send both $HOME/runs/bq_st_*/fill/ directories.

## 2026-11-29: item 50 -- the RAMB18 clock-to-out and slice flip-flop band: item 36's method for the two cells every memory port runs through -- DONE 18:01-18:04 UTC, PASS (RAM y 0.30 / 0.30, FF 0.36 / 0.46; the second build)
Item 36 put CARRY4 / MUXF7 in their band; flow v14 sizes with it. Two cell types every memory kernel's cycle runs
through were never measured: the RAMB18E1 (rule C sizes each port's clock-to-out line against prjxray's SLOW_MAX
2454 ps at every corner, rule B its setup line against 566 / 737 / 532 ps; at the LUT band of 2026-11-29 the RAM's
clock-to-out would be ~1.0 ns) and the slice flip-flop (bd_mem_ff under BDC_MEM_FASTFALL=2). The draws spread both
over [0.20, 1.0]. No kernel latency can place them (the acknowledge comes from the matched line, not from the RAM);
a ring through them can. What it would buy (research/JOURNAL.md 2026-11-29): on memsum s1 (flow v10's route, timed
at that night's band) the port lines a RAM-band rule would give take the cycle 21.6 -> 20.4 ns (-5.7 %) on top of v13's
port fast fall, until the loop's own cycle binds; and the draws would test the band the board has instead of all of it.

50. **The RAM / flop band (toggle_ro_top): 64 rings per bitstream on item 36's JTAG harness** --
   cells/hw/toggle_ring/ (README there), two routes: research/board/toggle/s1/ (bit 68bffb4b, predicted.tsv b97cf799)
   and s2/ (bit 654b896f, predicted.tsv dc05f1ce), committed before any run (third build, 18:21 UTC; withdrawn: the
   first pair de0e9346 / 7c9e9628, T1 flop clock low -443 .. +1038 ps, claude/audit T201; the second 63f90db4 /
   1cd9e70e, start race +44 ps at FAST_MIN, claude/audit T211).
   Kinds L8 / L16 (LUT rings: pin x again), B1 / B2 / B4 (1 / 2 / 4 RAM toggle stages: RAMB18E1 in bd_mem's
   configuration, write-first, CLKARDCLK -> DOADO once per stage) and T1 / T4 / T8 (flop toggle stages, C -> Q), 8
   placements each; the one-stage rings (B1, T1) have 17 lead-in LUTs, the others 5; each group's rings take its enable
   through 6 LUT1s, its hold latches directly. About 2-3 minutes per bitstream, as
   item 36. From cells/:

       for s in s1 s2; do
         hw/board.sh python3 hw/toggle_ring/toggle_measure.py ../research/board/toggle/$s/toggle_ro_top.bit \
           ../research/board/toggle/$s/predicted.tsv build/hw/toggle_ro_top_$s; echo "measure $s exit $?"
       done

   (xsdb / hw_server from VIVADO_LAB as for item 36; the script programs the device itself on the first group.)
   **Pass: exit 0 and `=== PASS ===` on both routes.** Exit 2 = the readback failed its own checks or a ring is not
   the ring asked for: nothing is a measurement. Exit 1 = the band model does not explain these arcs (residual > 3 %,
   B2 vs B4 or T4 vs T8 disagree, or the slope fit disagrees with the absolute fit); the line says which. The answer is
   the three lines before the verdict: `RAM_BAND y=... +-...`, `FF_BAND y=... +-...`, `LUT_BAND x=...`; please paste
   them (and build/hw/toggle_ro_top_s*/measured.tsv + raw/) back, with the August ring route's ratio that session.
   Checks before the run: both routes fasm_audit PASS, decoded bits EQUIVALENT to the routed netlist, every ring's
   stages present and every RAM in bd_mem's configuration in the decoded bits (check_toggles.py, which fails on item
   36's netlist and on the first pair), every toggle stage's clock high and low for >= 1250 ps and every RAM clocked
   at a period >= 2576 ps, and every stage's hold latch closed >= 500 ps before the group's first edge reaches it, at
   the band's four corners (toggle_pulse.py: minimum high 1415, low 2771, period 5046, start 2943 ps; it FAILS the
   first pair, 9 / 8 stages, and the second's s1, start +44 / +230 ps), the walk equal to gen.py's reading and to the event GLS of the decoded
   netlist, ALL EIGHT groups at eight band points (FAST_MIN / SLOW_MAX to the ps; no ring dead; the first pair's
   s1 grp[5].ro[5] is dead in the same bench), the fit recovering a synthetic band and failing its negative
   control (an unmodelled 650 ps or more on every B ring FAILS; 600 ps passes with RAM y +0.06: a fixed cost up to
   ~600 ps per B ring is not seen), and the board script end to end offline on item 36's raw logs.
   **What a B ring times is the RAM's WRITE-FIRST clock-to-out** (prjxray has one CLK -> DO arc for reads and writes;
   a read toggle needs RAM contents, which neither the bitstream decoder nor the GLS RAM model handles yet). A rule
   that prices loads on it will say so. Nor does it measure the RAM's setup checks (formal A73, 2026-11-29: the thin
   RAM-port races are setup races), so a rule using it prices only the clock-to-out (T_CO) at this band and keeps T_SU
   at prjxray's widest. **Prediction, written 2026-11-29 before any run:** both PASS; x as that
   night's LUT band (0.23 if the die sits where it did on 2026-11-29); RAM y between 0.25 and 0.50 (CARRY4 and F7 sat
   0.09-0.14 above the LUT band); flop y between 0.2 and 0.6 (its rings resolve it to about +-0.04).

## 2026-11-29: item 49 -- matched delays sized for the board's own carry band: flow v14's collatz beside item 42, one session -- DONE 18:12-18:16 UTC, both PASS 17 / 17, ratio 1.078
Flow v14 = flow v13 + one knob, CA_CELL_BAND=m36: the sizing rule prices CARRY4 / MUXF7 at item 36's measured band
(CARRY4 y 0.37 / 0.36, F7 0.32 that night) carried to each rule corner, where it priced them at SLOW_MAX. Same kernel,
same seed as item 42 (which PASSED that night at 14.33 ns per iteration on its 17 calls): the only question is whether
a route sized for the board's measured carry band still gets every answer right on the board, and how much faster it
is. Both routes in ONE session, so the die's operating point cancels in the ratio.
Evidence (research/JOURNAL.md 2026-11-29): rule-CLEAN, EQUIVALENT, ffmux-clean; **strict gate 39 / 39** (farm
strict_v14c, GATE_RUNTS=fail: worst, SLOW_MAX, FAST_MIN, 32 draws of the m36 model, and 4 draws of the OLD model with
CARRY4 / F7 / FF at 0.84-0.98 -- twice the carry band the sizing now assumes -- all 17 / 17, no pulse under 1 ns,
narrowest 2.1 ns); 4 more old-model draws here 4 / 4; **die-shift** (the whole die at x 0.15 and 0.40, two scatter seeds)
4 / 4; **formal A57-A59 (claude/formal 63c51fbad4): every steer and the add stages' matched-delay races bounded --
the shortened adds keep about half item 42's room (kappa_lo 0.125-0.154 against 0.27-0.36, above formal's 0.10 line),
the tightest latch bit of each add stage proved in Lean at kappa 1/20 (408-679 ps), the tightest holds 507 / 605 / 706 ps
(item 42: 458 / 489)**. P 13808 ps at the flow column (item 42: 14483).

49. **collatz, flow v14 seed 1 (sdf 2a5c5247, trimmed fasm 90341a4b), and item 42's route, in the same session** --
   from the repo root:

       cells/verify/toolchain.sh    # must pass (sha256 6e5d224472232d5d)
       research/tools/suite/board_rebuild.sh research/data/suite/board/collatz_v10_s1.spec; echo "exit $?"   # item 42: must be 0
       cd cells
       hw/board.sh ${XSDB:-/home/jayjay/dev2/lib/vivado/2026.1/Vivado_Lab/bin/xsdb} hw/xsdb_bench_vec.tcl \
         build/hw/collatz_bench_gen/collatz_bench_gen.bit ../research/data/eventgraph/gate/col18.hex > build/hw/vec_col_i42.log 2>&1
       python3 ../research/tools/suite/board_vec_judge.py ../research/data/eventgraph/gate/col18.exp build/hw/vec_col_i42.log; echo "exit $?"
       cd ..
       research/tools/suite/board_rebuild.sh research/data/suite/board/v14p/collatz.spec; echo "exit $?"     # item 49: must be 0
       cd cells
       hw/board.sh ${XSDB:-/home/jayjay/dev2/lib/vivado/2026.1/Vivado_Lab/bin/xsdb} hw/xsdb_bench_vec.tcl \
         build/hw/collatz_bench_gen/collatz_bench_gen.bit ../research/data/eventgraph/gate/col18.hex > build/hw/vec_col_v14.log 2>&1
       python3 ../research/tools/suite/board_vec_judge.py ../research/data/eventgraph/gate/col18.exp build/hw/vec_col_v14.log; echo "exit $?"
       python3 ../research/tools/suite/vec_slope.py build/hw/vec_col_i42.log build/hw/vec_col_v14.log

   plus the August ring route in the same session (the standing request at the top). **Pass: both board_vec_judge.py
   runs `PASS 17/17`, exit 0** (the gate's 17 vectors against the C). Then paste vec_slope.py's three lines (ns per
   iteration of each build from its 17 calls, and the ratio) and the ring ratio. **Prediction, written 2026-11-29
   09:35 UTC before the run:** both PASS; ratio item 42 / item 49 = **1.057** (both routes simulated on these vectors at
   that night's measured band: 14.131 / 13.365 ns per iteration), within 1.02-1.09 (the four builds of 2026-11-29 sat
   -3.7 .. +1.5 % off the model, and the two builds here are judged against the same model); item 49 at ~13.55 ns if
   item 42 repeats its 14.33. A FAIL of item 49 with item 42 passing is the first silicon counterexample to sizing for
   the measured carry band (a band slower than item 36's would have to exceed 0.98 of prjxray's to explain it from the
   model): send both build/hw/vec_col_*.log files.

## 2026-11-29: item 48 -- the August collatz bitstream re-measured beside the August ring route: does a kernel move with the die? -- DONE 18:09-18:12 UTC, PASS 19 / 19: no (R 1.0005, ring 0.9238)
In August the 128 rings sat at x = 0.288 of the prjxray band and the five kernel builds at 0.211-0.227 (research/
SIM-VS-BOARD.md row 1): a gap no model explains. On 2026-11-29 the August ring route ran 7.7 % faster (0.9229) and item
36's LUT-only rings sat at x 0.228-0.233. Every speed number and every draw range depends on where KERNELS sit tonight:
if the kernel moved by the rings' factor, the August gap is a property of the circuits (kernels then sit near x 0.16
tonight, below the draws' 0.20); if it did not move, August's rings and kernels were measured at different operating
points and the gap was temperature. The bitstream, the script and the August result file are all August's own
(collatz_bench_gen bit 6f62bf4a, cells/hw/collatz_branch.sh, research/board/aug/logs/collatz_branch_collatz.tsv; the
scripts' only change since 2026-08-24 is comments). About 2 minutes of board time.

48. **The August collatz bench build with the August branch-cost sweep (19 points, FIXED N = 200, 3 batches each),
   in the same session as the August ring route** -- from cells/:

       mkdir -p build/hw/collatz_bench_gen && cd build/hw/collatz_bench_gen && \
         { [ ! -f collatz_bench_gen.bit ] || mv collatz_bench_gen.bit collatz_bench_gen.bit.before48; } && cd ../../..
       xz -dc ../research/board/aug/builds/collatz_bench_gen/collatz_bench_gen.bit.xz > build/hw/collatz_bench_gen/collatz_bench_gen.bit
       md5sum build/hw/collatz_bench_gen/collatz_bench_gen.bit        # must be 6f62bf4a50fa8c5aeb28d6b35d0108e1
       K=collatz CLK=0x00100A00 hw/collatz_branch.sh 2>&1 | tee build/hw/cbranch48.log
       python3 ../research/tools/aug_rerun_judge.py ../research/board/aug/logs/collatz_branch_collatz.tsv \
         build/hw/collatz_branch_collatz.tsv RING; echo "exit $?"

   RING = the August ring route's median tonight / August from the same session (as in results/2026-11-29-ring128-aug-rerun;
   run it right before or after). Pass: exit 0 and `=== PASS: all 19 points right both nights; kernel loop tonight /
   August R ===`. Exit 1 = a point that was right in August gave a wrong answer or hung tonight (collatz_branch.sh
   asserts every point's result derived from the C): send build/hw/cbranch48.log and build/hw/_cbranch_collatz_*.log.
   Paste back R, RING and the two fit lines. Prediction: R = RING = 0.92 +- 0.01 if a kernel moves with the die
   (checked on the August file itself: identity gives 1.0000, the file scaled by 0.9229 gives 0.9229, a dropped point
   gives FAIL, exit 1).
   **Second prediction, written 2026-11-29 06:07 UTC before the run (research/JOURNAL.md, progress 05:36 and 06:07):** if August's
   rings and kernels sat at different operating points (the rings were measured on 2026-08-23 21:15-21:31, the kernels
   the next day), a kernel sits at the rings' band within one session, as items 39 / 41 / 42 did that night. This
   bitstream simulated at that night's measured band (LUT / routing 0.2305, CARRY4 0.365; research/data/bandfit/logs/
   collatz_x02305_y0365.log, 8 / 8 right) runs 93.61 ns per iteration against August's 92.76 on the same vectors, so
   then **R = 1.01, within 0.97-1.02** (that night's board / model spread over three builds), while RING stays ~0.92.
   R near 0.92 says a kernel moves with the die; R near 1.0 says August's gap was the sessions'.

## 2026-11-22: item 47 -- the compiler's storage search, built as it modelled: quadrec at 22.4 ns beside flow v10's 41.0 ns on the same seed

quadrec rotates four values each iteration. Flow v10's storage search predicted ~20 ns for three latches on fork outputs
but built ~41 ns: bdc's token floor counted the new latches and lowered the three rotation pipes the search had kept
(research/data/keepdepth/README.md). With AUTO_SEARCH_KEEPDEPTH (the base depths kept) and AUTO_SEARCH_OVERBUILD (the
search's structure, when it does not converge, built overbuilt with BD_SYMTRIM and trimmed back), seed 3 ships at
22.43 ns, rule CLEAN, PASS 4 / 4; both knobs are in flow v13. **Strict gate here (GATE_RUNTS=fail, any x fails): worst,
SLOW_MAX, FAST_MIN and 32 draws (K 45301-45332): 35 / 35 PASS, 0 pulses under 1 ns, narrowest 2.9 ns**
(research/data/keepdepth/quadrec_s3_v13local/strict_gate.txt, trimmed fasm 61902cb9). Formal C74 / C81: that token structure is live (Lean
certificates). Both specs rebuild byte for byte (research/data/keepdepth/board/).

47. **quadrec, the search built as modelled, beside flow v10's same seed** -- any time after item 36; two rebuilds
    (~5 min each) and two short board runs. From the repo root:

        cells/verify/toolchain.sh    # must pass (sha256 6e5d224472232d5d)
        BQ_RUNS=~/runs/bq_qr BQ_OUT=~/runs/bq_qr_v10 research/tools/suite/board_suite.sh research/data/keepdepth/board/v10 2>&1 | tee ~/board_qr_v10.log; echo "exit $?"
        BQ_RUNS=~/runs/bq_qr BQ_OUT=~/runs/bq_qr_v13 research/tools/suite/board_suite.sh research/data/keepdepth/board/v13local 2>&1 | tee ~/board_qr_v13.log; echo "exit $?"
        python3 research/tools/suite/board_lat_cmp.py ~/runs/bq_qr_v10/quadrec/board.log ~/runs/bq_qr_v13/quadrec/board.log 0.75; echo "exit $?"

    Pass: each `board_suite: 1 of 1 kernels PASS` (the gate's 10 vectors, every answer the C's), exit 0; and
    board_lat_cmp `PASS` (the new route's summed per-call latency <= 0.75 x v10's), exit 0. In GLS on the same draw point
    the ratio is 0.588 (9288 / 15792 ns); expect 0.55-0.65 on the board. **Reading it:** both correct and the ratio
    holds -- the search's gain is real on silicon. Correct but ratio > 0.75 -- the event-graph model over-credits the
    new latches on silicon (send both board.log files). The new route FAILS -- a defect in the new structure or in
    BD_SYMTRIM's lines that GLS did not see: send both logs (our strict gate passed these bits 35 / 35; formal checked
    the token structure's liveness (C74 / C81), not these bits).

## 2026-11-22: item 46 -- the latch-fed steer race on silicon: formal's thinnest one (+1 ps), beside the same kernel and seed rebuilt with the check that removes it
Formal B36: flow v11's test_flatten_array s2 (rule CLEAN, PASS 4 / 4 in our draws) carries a latch-fed steer race at
ucond_br14 with a split-corner slack of +1 / +72 ps; formal's race-only adversary gets a wrong answer at kappa 0.03 (our
draw model: 263 +- 56 ps). The same kernel and seed under flow v11 + AUTO_RACE_KAPPA=0.13 (flow v13's race check) pads
that race (kappa 0.000 -> 0.241) and ships a late-phase route, rule CLEAN, PASS 4 / 4. research/data/suite/board/
race_pair/ holds both specs (each rebuilt here byte for byte; its README has the details).

46. **The latch-fed race pair** -- any time after item 36; two rebuilds (~5 min each) and two short board runs (a memory
    kernel: its arrays go over JTAG word by word). From the repo root:

        cells/verify/toolchain.sh    # must pass (sha256 6e5d224472232d5d)
        BQ_RUNS=~/runs/bq_race_routes BQ_OUT=~/runs/bq_race_unpadded research/tools/suite/board_suite.sh research/data/suite/board/race_pair/unpadded 2>&1 | tee ~/board_race_unpadded.log; echo "exit $?"
        BQ_RUNS=~/runs/bq_race_routes BQ_OUT=~/runs/bq_race_padded research/tools/suite/board_suite.sh research/data/suite/board/race_pair/padded 2>&1 | tee ~/board_race_padded.log; echo "exit $?"

    Pass: each `board_suite: 1 of 1 kernels PASS`, exit 0. **Reading the pair:** both PASS -- the +1 ps split slack did
    not bite on this die (formal's adversary pessimistic here, or the die not at its corner; no evidence for the check
    from this board). Unpadded FAIL, padded PASS -- the strongest evidence for AUTO_RACE_KAPPA this project can get.
    A padded FAIL -- a defect the check does not address: send both logs.

## 2026-11-21: item 45 -- the steer guard on silicon: three guarded routes whose unguarded partners are in item 44
Formal B30 found that three of flow v10's rule-CLEAN routes -- collatz64, sqrtsub, lfsrfind, seed 1 each, all in item 44
-- fail its race-only adversary at kappa 0.06-0.10 at the loop's exit steer, where our draw model and GLS pass them.
The same three kernels and seeds rebuilt with rule E's guard at 10 % (research/tools/auto/auto_size.sh
AUTO_GUARD_E=0.90,1.10, otherwise flow v10) are clean by formal's own screen (research/data/guardx/README.md). Run with
item 44, this is a paired silicon test of the guard: each unguarded route next to its guarded partner, same kernel,
same vectors, same judge. research/data/suite/board/guard_g10/ holds the three specs (each route rebuilt here byte for
byte: the run's sdf and its trimmed fasm).

45. **The guard pair** -- after (or with) item 44; three rebuilds (~5-10 min each) and three short board runs. From the
    repo root:

        cells/verify/toolchain.sh    # must pass (sha256 6e5d224472232d5d)
        BQ_RUNS=~/runs/bq_guard_routes BQ_OUT=~/runs/bq_guard research/tools/suite/board_suite.sh research/data/suite/board/guard_g10 2>&1 | tee ~/board_guard.log; echo "exit $?"

    **Run before item 44 (2026-11-29 order):** the three unguarded partners alone, from item 44's own specs:

        BQ_RUNS=~/runs/bq_guard_partner_routes BQ_OUT=~/runs/bq_guard_partners research/tools/suite/board_suite.sh research/data/suite/board/suite_v10 collatz64 sqrtsub lfsrfind 2>&1 | tee ~/board_guard_partners.log; echo "exit $?"

    Pass: `board_suite: 3 of 3 kernels PASS`, exit 0 (each run). **Reading it with item 44:** item 44's collatz64 / sqrtsub /
    lfsrfind lines (or the partner run above) are the unguarded partners. Both pass: the 3 % guard sufficed on this die and the adversary's corner
    was not reached (no evidence for the wider guard from this board). Unguarded FAIL, guarded PASS: the strongest
    evidence for AUTO_GUARD_E this project can get. A guarded FAIL: a defect the guard does not address -- send the log.
    Strict gate here (GATE_RUNTS=fail, worst / SLOW_MAX / FAST_MIN + 16 draws each, the kernels' own suite vectors):
    **57 / 57 PASS** (sqrtsub, lfsrfind, collatz64: 19 / 19 each), 0 pulses under 1 ns, narrowest 2.2 ns
    (research/data/guardx/gate/guarded_gate.txt). The unguarded partners (item 44's routes), same gate: also 57 / 57, narrowest 2.2 ns
    (thin_v10_gate.txt) -- our GLS separates neither pair; only formal's adversary and the board do. Formal's screen on
    the guarded routes: min kappa_lo 0.139 / 0.171 / 0.070, race-only adversary none / none / kappa 0.15 (unguarded:
    0.003 / 0.045 / -0.008 and kappa 0.10 / 0.10 / 0.06). P, ns: collatz64 21.97 (unguarded 21.53), sqrtsub 20.12
    (32.24), lfsrfind 21.05 (21.14); one seed each, local runs (research/data/guardx/README.md).

## 2026-11-21: item 44 -- the automatic flow's whole suite on the board: 50 kernels, one route each, one self-judging loop
**2026-11-29: DONE that night, 50 of 50 kernels PASS (claude/board results/2026-11-29-item44-suite-v10; auditor T195
confirmed all 416 calls against its own oracle). Margin beyond the die's move (research, simulation):** the three routes
formal's adversary breaks at kappa 0.06-0.10 -- collatz64 s1 (sdf de88e329 / fasm 9b93469d), lfsrfind s1 (7d3fde12 /
4e3ef6be), sqrtsub s1 (9c9da593 / bd1eb34e), rebuilt byte for byte -- with the whole die at x 0.15 and 0.40
(research/tools/corner/dieshift.sh, two scatter seeds each): **PASS at all 12 points, EQUIVALENT, no pulse under 1 ns**.
A uniform shift is not the adversary's split between two paths of one race; that case stays with formal and a warm board.
Flow v10 (BDC_AUTO=1, nothing set per kernel) judged 50 of the 62 suite kernels PASS on rule-CLEAN routes in
simulation (draws of the delay model, the runt monitor, the C's answers). This item puts one route of each of those
kernels on the board, with the SAME vectors and the SAME judging rules as the simulation gate: a silicon check of the
whole automatic column at once. research/data/suite/board/suite_v10/ holds one spec per kernel (its lowest-seed clean
route; every spec's route rebuilt here byte for byte: the farm's sdf reproduced, the trimmed fasm pinned).
research/tools/suite/board_suite.sh runs, per kernel: board_rebuild.sh (exit 1 on any mismatch) -> the expected
results from the C exactly as suite_one.sh derives them for the gate (its own vector / oracle choice, read from
suite_one.sh) -> cells/hw/xsdb_bench_vec.tcl (the gate's host program, register for register: FIXED mode, 2 runs per
call, FCLK0 83.33 MHz, arrays filled through the host port and read back after each call) -> board_vec_judge.py (the
gate's rules: every call's result = the C's, the runs agreed, every run completed, every array = the C's).

44. **The suite on the board** -- unattended: the rebuilds take ~5-10 min per kernel (several hours in all, no board
    needed); the board is locked (hw/board.sh) only for each kernel's vector run (seconds to a few minutes: memory
    kernels fill their arrays word by word over JTAG). From the repo root:

        cells/verify/toolchain.sh    # must pass (sha256 6e5d224472232d5d)
        research/tools/suite/board_suite.sh research/data/suite/board/suite_v10 2>&1 | tee ~/board_suite_v10.log; echo "exit $?"

    Pass: the last line `board_suite: 50 of 50 kernels PASS`, exit 0. Each kernel's line says PASS k/n, FAIL (which call,
    what the C says against what the board said), or NOT RUN (why: a rebuild that did not reproduce the route, an
    oracle that did not run). Please send ~/board_suite_v10.log and ~/runs/bq_suite/*/board.log back. Prediction: 50 of 50
    PASS. Two routes to watch: collatz64 (formal's steer screen puts its loop-exit steer's tolerance at a path error of
    8 %: research/data/suite/board/screen_v10/), and the memory kernels' RAM setup lines (formal C's draws pass them
    all, min RAM setup >= 442 ps). xsdb_bench_vec.tcl has run against a mock bench only (cells/hw/test_bench_vec.sh): an
    ERROR line, a LAYOUT MISMATCH or "NOTHING TO JUDGE" on every kernel is the script's failure, not the kernels' --
    stop and send the first log. Dry run here without a board (BQ_MOCK=1 BQ_SKIP_REBUILD=1: the mock bench answers with
    the C's own results and arrays): 50 of 50 PASS -- every kernel's vector file (both formats, 0-2 operand words, 8- and
    32-bit arrays), its C oracle and the judge work end to end; the same run with one result corrupted, or with an
    array-writing kernel left unchanged, FAILS.
    **What a failure would mean:** the routes span a steer path-error tolerance of x = 0.045-0.42 (research/data/suite/
    board/screen_v10/census.md; the flow guards 3 %, formal's guide asks 10 %). The thinnest: fill, collatz64, twoloops,
    if_loop_2, dot2, sqrtsub, lfsrfind (x < 0.07 by rule E; collatz64 / sqrtsub / lfsrfind thin in formal's simulation
    too). Failures concentrated there say the steers need the wider guard; a failure elsewhere is a different defect.
    **Formal B30 (2026-11-21), on three of these routes:** its race-only adversary (each arc anywhere in its prjxray
    range at the fast corner, condition late, request early) gets a WRONG ANSWER at kappa 0.06 on lfsrfind (structural
    slack -59 ps), 0.10 on collatz64 (+29 ps) and sqrtsub (+346 ps) -- all three at the loop's exit test, the condition
    side mostly routing. Our GLS passes all three at the uniform corners and on 16 more draws each (research/JOURNAL.md
    2026-11-21 08:49). So these three are where the board decides between formal's adversary and our draw model.
    **Formal B32 / B38 (2026-11-21), three more steers to read the result by:** collatz64 s1 `ucond_br7` and lfsrfind s1
    `ucond_br4` lose the adversary at kappa 0.10 on a *feeder* race (the compare's data through the condition link's
    latch, D -> Q, against the request through a sibling link: neither rule A, rule E nor the latch-fed race check
    compares that pair), and test_bitint s1 `ucond_br1` (feeder kappa_lo 0.028) at 0.10 too. collatz s1 (item 42) and
    twoloops s1 carry a latch-fed race that fails at 0.15. So a FAIL on collatz64 / lfsrfind / test_bitint does not by
    itself say which race lost -- send the log; a PASS on all of them says formal's adversary is pessimistic on this die
    at kappa 0.10 for both race kinds.

## 2026-11-21: item 43 -- flow v10's xorshift (formal's proved plain loop-test move, the post-route trim): 16.35 ns, one command to rebuild
**2026-11-29 (DONE on the board that night, PASS, 16.00 ns). Margin beyond the die's move (research, simulation):** the
same route (sdf fd959b30, trimmed fasm 78aa6ac3, rebuilt byte for byte) with the whole die at x 0.15 and at x 0.40
(research/tools/corner/dieshift.sh; CARRY4 / F7 carried from item 36's point, setting M scatter, two scatter seeds each):
**PASS 19 / 19 at all four points, EQUIVALENT, no pulse under 1 ns.**
Flow v10 on 4 seeds, every route rule-CLEAN and PASS 4 / 4 draws: **xorshift P 16.35 / 15.22 / 16.36 / 15.07 ns (seeds
1-4, mean 15.75)**; item 41 (flow v3) is 20.11, the hand recipe (item 37) 16.49. Rebuilt as item 42 (board_rebuild.sh,
see there); nextpnr 6e5d224472232d5d.

43. **xorshift at ~16.4 ns per iteration, flow v10 seed 1 (formal's plain loop-test move; A35: the exact graph this build
   uses, research/data/autorw/xorshift.mlir under the spec's knobs, is PROVED to compute xorshift's C, one theorem)** --
   farm suite13t_s5a_v10_1a task 1, rebuilt here byte for byte: sdf fd959b30, trimmed fasm 78aa6ac3, P 16.35 ns
   (untrimmed 17.12), EQUIVALENT, ffmux-clean; the slower of its two middle seeds. **Strict gate here (GATE_RUNTS=fail,
   any x / RAMB18 event fails): worst, SLOW_MAX, FAST_MIN 19/19 each and 32 / 32 draws (K 42201-42232, xor19): 35 / 35
   PASS, 0 pulses under 1 ns, narrowest 1.4 ns.** Formal's B24 steer screen (run here; research/data/suite/board/
   screen_v10/): 16 / 16 steers bounded, min kappa_lo 0.091; its latch-fed steer race (ucond_br7, the kind B28 found on
   an earlier xorshift route) at +597 / +1492 ps, the race-only adversary finds no failure to kappa 0.20 (the flow's
   race check: 17.07 sd); no pulses below a path error of x = 0.25. From the repo root:

       cells/verify/toolchain.sh    # must pass (sha256 6e5d224472232d5d)
       research/tools/suite/board_rebuild.sh research/data/suite/board/xorshift_v10_s1.spec; echo "exit $?"   # must be 0
       cd cells
       hw/board.sh ${XSDB:-/home/jayjay/dev2/lib/vivado/2026.1/Vivado_Lab/bin/xsdb} hw/xsdb_bench_vec.tcl \
         build/hw/xorshift_bench_gen/xorshift_bench_gen.bit ../research/data/eventgraph/gate/xor19.hex > build/hw/vec_xor_v10.log 2>&1
       python3 ../research/tools/suite/board_vec_judge.py ../research/data/eventgraph/gate/xor19.exp build/hw/vec_xor_v10.log; echo "exit $?"
       CLK=0x00100C00 hw/loop_cost.sh xorshift && cp build/hw/loop_cost_xorshift.tsv build/hw/lc_xor_v10.tsv
       (item 41's commands for build/hw/lc_xor_auto.tsv, if not already run; AFTER the line above: item 41's build_bench.sh
        writes the same cells/build/hw/xorshift_bench_gen/)
       python3 ../research/tools/loop_cost_judge.py xorshift build/hw/lc_xor_v10.tsv build/hw/lc_xor_auto.tsv; echo "exit $?"

   Pass: board_vec_judge.py `PASS 19/19`, exit 0 (the gate's own 19 vectors against the C; an ERROR line or exit 2 is the
   new script's failure, not the kernel's: send the log) AND loop_cost_judge.py `=== PASS ... ===`, exit 0. Predicted
   ratio over item 41 ~1.23 (20.11 -> 16.35 ns in simulation); expect ~15.0 ns on the board (sim ~8 % slow), about the
   hand recipe's. A FAIL with item 41 passing: send both logs and build/hw/_loop_xorshift_*.log.

## 2026-11-21: item 42 -- flow v10's collatz (formal's proved n == 2 exit test, the post-route trim): 14.5 ns, one command to rebuild
**2026-11-29 (DONE on the board that night, PASS, 14.34 ns: see the run order above). Margin beyond the die's move
(research, simulation):** the same route (sdf 0f050078, trimmed fasm 6ef8e077) with the WHOLE die outside the draws'
range -- every LUT / routing / chain arc at x 0.15 (7.7 % faster than the draws' fastest; that night's die moved 7.7 %)
and at x 0.40 (~10 % slower than their slowest), CARRY4 / F7 carried there from item 36's point, setting M scatter, two
scatter seeds each (research/tools/corner/dieshift.sh): **PASS 17 / 17 at all four points, EQUIVALENT, no pulse under
1 ns** (narrowest 2.4 ns). A uniform shift keeps every bundled race's sign on this route.
Flow v10 (BDC_AUTO=1, the loop's own sizes, formal's PROVED loop-test rewrites applied from a memo, the post-route trim,
the latch-fed race check; nothing set per kernel) on 4 seeds, every route rule-CLEAN and PASS 4 / 4 draws: **collatz
P 14.48 / 15.58 / 15.84 / 16.42 ns (seeds 1-4, mean 15.58)**; item 39 (flow v3) is 18.99. The route is TRIMMED after
routing (LUT INITs only), so build_bench.sh alone does not make its bits: research/tools/suite/board_rebuild.sh SPEC
runs the flow's own build (research/tools/fifteen/lane2.sh: the proved MLIR, the loop's sizes / seed / search knobs),
checks the route's sdf, applies the recorded trims, checks the trimmed fasm, writes the bitstream and puts it where
loop_cost.sh reads it; any mismatch exits 1 and copies nothing (a wrong-seed spec is refused: checked). The .bit md5
varies by build (its header carries a path), so the check is on the fasm. nextpnr 6e5d224472232d5d.

42. **collatz at ~14.5 ns per iteration, flow v10 seed 1 (formal's n == 2 exit test; A31 checked these very bits: only
   the recorded trims differ)** -- [corrected 2026-11-22 for auditor T183: the item said "A24 / A26 / A31: the chain
   from the C to this build's token graph is proved". Those three do not compose as cited (A24 is about the fixture's
   unfused import, A26 about its ring-fused one). The auditor composed the missing link in its own Lean (T183,
   `Chain.build_computes`: for every input where the C returns r, this build's graph has a complete run ending with [r],
   and every complete run ends with [r]; standard axioms). That result does NOT carry A26's bounded-runs part: no proof
   here excludes a livelock. Token level only; the bits and the timing rest on the simulation below.] -- farm
   suite13t_s5a_v10_1a task 2, rebuilt here byte for byte: sdf 0f050078, trimmed fasm 6ef8e077, P 14.48 ns (untrimmed
   15.83), EQUIVALENT, ffmux-clean. The fastest of its four seeds (seed 1 is the one formal proved). **Strict gate here
   (GATE_RUNTS=fail, any x / RAMB18 event fails): worst, SLOW_MAX, FAST_MIN 17/17 each and 32 / 32 draws (K
   42101-42132, col18): 35 / 35 PASS, 0 pulses under 1 ns on any kernel handshake net, narrowest 1.9 ns.** Formal's
   B24 steer screen (claude/formal 36ba04ea34, run here; research/data/suite/board/screen_v10/): no latch-fed race, no
   pulses up to a path error of x = 0.25 (first failure at 0.25); **formal B29 (07:27): all 12 steers bounded** (their
   tool fixed for ucond_br7's latch-fed condition: kappa_lo 0.110; the weakest stays ucond_br6 at 0.061), and **formal
   rebuilt this route with board_rebuild.sh independently: the same sdf, trimmed fasm and bit**. From the repo root:

       cells/verify/toolchain.sh    # must pass (sha256 6e5d224472232d5d)
       research/tools/suite/board_rebuild.sh research/data/suite/board/collatz_v10_s1.spec; echo "exit $?"   # must be 0
       cd cells
       hw/board.sh ${XSDB:-/home/jayjay/dev2/lib/vivado/2026.1/Vivado_Lab/bin/xsdb} hw/xsdb_bench_vec.tcl \
         build/hw/collatz_bench_gen/collatz_bench_gen.bit ../research/data/eventgraph/gate/col18.hex > build/hw/vec_col_v10.log 2>&1
       python3 ../research/tools/suite/board_vec_judge.py ../research/data/eventgraph/gate/col18.exp build/hw/vec_col_v10.log; echo "exit $?"
       CLK=0x00100C00 hw/loop_cost.sh collatz && cp build/hw/loop_cost_collatz.tsv build/hw/lc_col_v10.tsv
       (item 39's commands for build/hw/lc_col_auto.tsv, if not already run; run them AFTER the line above has been
        copied aside: item 39's build_bench.sh writes the same cells/build/hw/collatz_bench_gen/)
       python3 ../research/tools/loop_cost_judge.py collatz build/hw/lc_col_v10.tsv build/hw/lc_col_auto.tsv; echo "exit $?"

   Pass: board_vec_judge.py `PASS 17/17`, exit 0 (the gate's own 17 vectors, judged by the gate's rules against the
   C: the same stimulus the 35 simulated runs above passed; added 05:28 with cells/hw/xsdb_bench_vec.tcl, tested on a
   mock bench only -- an ERROR line or exit 2 from it is the script's failure, not the kernel's: send the log) AND
   loop_cost_judge.py `=== PASS ... ===`, exit 0 (every point's oracle derived from the C, on both builds). Predicted ratio over item
   39 ~1.31 (18.99 -> 14.48 ns in simulation); the simulation runs ~8 % slow per iteration against the August board
   (research/SIM-VS-BOARD.md), so expect ~13.3 ns. A FAIL with item 39 passing is the first silicon counterexample to
   the proved-rewrite + trim flow: send both logs and build/hw/_loop_collatz_*.log.

## 2026-11-18: items 40 and 41 -- automatic collatz64 and xorshift (BDC_AUTO=1, the loop's own sizes)

40. **collatz64 at ~23.7 ns per iteration, automatic (BDC_AUTO=1, sizes from auto_size.sh flow v3, seed 5)** -- farm
   suite4: 5 automatic collatz64 routes, 40 / 40 draws, P median 23.71 ns (21.50-27.86); this rule-CLEAN route (loop
   clean at it 7) is the median: sdf 9585dde4, P 23.71 ns, EQUIVALENT, ffmux-clean; SLOW_MAX / FAST_MIN / worst 18/18
   each and **32 / 32 draws** (K 30501-30532, c6419). bdc/auto.py applies the proven n == 2 exit test (pre_eq2, formal
   A6) by itself. Sizes: research/data/suite/board/collatz64_v3_s5_sizes.vh (the loop's sizes_final.vh, nothing
   edited). Hand: item 32, 31.4 ns; item 26 (full range), 36.2. Built on the farm with nextpnr 9c732bc6303458df; rebuilt
   on the cluster with 6e5d224472232d5d, the same sdf. From cells/:

       BDC_AUTO=1 BDC_AUTO_REWRITES=1 BDC_RING_FUSE=0 NEXTPNR_SEED=5 BD_DSP=1 BD_NO_TIGHTEN=1 BD_SIZES_GATE=0 BD_SIZES=../research/data/suite/board/collatz64_v3_s5_sizes.vh ./hw/build_bench.sh collatz64
       md5sum build/hw/collatz64_bench_gen/collatz64_bench_gen.sdf    # 9585dde4 = the route judged here
       python3 ../research/tools/ffmux_scan.py build/hw/collatz64_bench_gen/collatz64_bench_gen.fasm; echo "exit $?"   # must be 0
       CLK=0x00100C00 hw/loop_cost.sh collatz64 && cp build/hw/loop_cost_collatz64.tsv build/hw/lc_c64_auto.tsv
       (item 26: #27's commands for lc_c64_eq.tsv, if not already run)
       python3 ../research/tools/loop_cost_judge.py collatz64 build/hw/lc_c64_auto.tsv build/hw/lc_c64_eq.tsv; echo "exit $?"

   Pass: `=== PASS ... ===`, exit 0 (every point's derived oracle). Predicted ratio over item 26 ~1.53 (36.27 ns on its
   board route vs 23.71 here); the simulation runs ~8 % slow per iteration against the August board, so expect ~21.8 ns.
   A FAIL with item 26 passing is the automatic flow's silicon counterexample: send both logs.

41. **xorshift at ~20.1 ns per iteration, automatic (BDC_AUTO=1, sizes from auto_size.sh flow v3, seed 8)** -- farm
   suite4: 7 automatic xorshift routes, 56 / 56 draws, P median 20.11 ns (18.87-20.49); this rule-CLEAN route (loop clean
   at it 6) is the median, on the seed where flow v1 failed a draw (the zero-trip call; v3's entry compare is longer):
   sdf 3497ca67, P 20.11 ns, EQUIVALENT, ffmux-clean; SLOW_MAX / FAST_MIN / worst 19/19 each, **32 / 32 draws** (K
   30801-30832, xor19) and **8 / 8 slow-carry draws** (K 30851-30858, CARRY4 / F7F8 / FF at 0.8-1.0 of the band).
   bdc/auto.py applies the proven loop-test rewrite (pre_dec, formal A6) by itself. Sizes:
   research/data/suite/board/xorshift_v3_s8_sizes.vh (nothing edited). The hand recipe is faster on xorshift (item 37,
   16.49 ns): this item is here as the automatic flow's own xorshift, not as the fastest one. nextpnr as item 40. From cells/:

       BDC_AUTO=1 BDC_AUTO_REWRITES=1 BDC_RING_FUSE=0 NEXTPNR_SEED=8 BD_DSP=1 BD_NO_TIGHTEN=1 BD_SIZES_GATE=0 BD_SIZES=../research/data/suite/board/xorshift_v3_s8_sizes.vh ./hw/build_bench.sh xorshift
       md5sum build/hw/xorshift_bench_gen/xorshift_bench_gen.sdf    # 3497ca67 = the route judged here
       python3 ../research/tools/ffmux_scan.py build/hw/xorshift_bench_gen/xorshift_bench_gen.fasm; echo "exit $?"   # must be 0
       CLK=0x00100C00 hw/loop_cost.sh xorshift && cp build/hw/loop_cost_xorshift.tsv build/hw/lc_xor_auto.tsv
       (item 33: #34's commands for lc_xor_a.tsv, if not already run)
       python3 ../research/tools/loop_cost_judge.py xorshift build/hw/lc_xor_auto.tsv build/hw/lc_xor_a.tsv; echo "exit $?"

   Pass: `=== PASS ... ===`, exit 0. Predicted ratio over item 33 ~0.93 (18.71 ns on its board route vs 20.11 here: the
   automatic xorshift is slower than the hand recipe); expect ~18.5 ns on the board. A FAIL with item 33 passing is the
   automatic flow's silicon counterexample: send both logs.

## 2026-11-18: item 39 -- automatic collatz (BDC_AUTO=1, the loop's own sizes): 18.99 ns, faster than every hand collatz item

39. **collatz at ~19.0 ns per iteration, automatic (BDC_AUTO=1, sizes from auto_size.sh flow v3, seed 6)** -- farm suite4:
   7 automatic collatz routes, 56 / 56 draws, P median 18.98 ns (17.71-20.60); this rule-CLEAN route is the median:
   sdf c56def07, P 18.99 ns, EQUIVALENT, ffmux-clean; SLOW_MAX / FAST_MIN / worst 17/17 each and **32 / 32 draws**
   (K 30601-30632, col18). bdc/auto.py applies the proven n == 2 exit test (pre_eq2, formal A6) by itself. Sizes:
   research/data/suite/board/collatz_v3_s6_sizes.vh (the loop's sizes_final.vh, nothing edited). Hand: item 31, 21.5 ns.
   Built on the farm with nextpnr 9c732bc6303458df; rebuilt here with 6e5d224472232d5d, identical. From cells/:

       BDC_AUTO=1 BDC_AUTO_REWRITES=1 BDC_RING_FUSE=0 NEXTPNR_SEED=6 BD_DSP=1 BD_NO_TIGHTEN=1 BD_SIZES_GATE=0 BD_SIZES=../research/data/suite/board/collatz_v3_s6_sizes.vh ./hw/build_bench.sh collatz
       md5sum build/hw/collatz_bench_gen/collatz_bench_gen.sdf    # c56def07 = the route judged here
       python3 ../research/tools/ffmux_scan.py build/hw/collatz_bench_gen/collatz_bench_gen.fasm; echo "exit $?"   # must be 0
       CLK=0x00100C00 hw/loop_cost.sh collatz && cp build/hw/loop_cost_collatz.tsv build/hw/lc_col_auto.tsv
       (item 25: #26's commands for lc_col_eq.tsv, if not already run)
       python3 ../research/tools/loop_cost_judge.py collatz build/hw/lc_col_auto.tsv build/hw/lc_col_eq.tsv; echo "exit $?"

   Pass: `=== PASS ... ===`, exit 0. Predicted ratio over item 25 ~1.89 (35.92 ns on its route vs 18.99 here; the
   simulation runs ~8 % slow per iteration against the August board, so expect ~17.5 ns). A FAIL with item 25 passing is
   the automatic flow's silicon counterexample: send both logs.

## 2026-11-18: item 38 -- the FIRST AUTOMATIC build: ipow with BDC_AUTO=1 and the flow's own sizes (nothing set by hand)
PROGRAM "General first": one switch, no sizes chosen per kernel. This route came out of the automatic sizing loop
(research/tools/auto/auto_size.sh, flow v3) on the farm (suite4) and was rebuilt here byte for byte. It is faster than
every hand ipow item (item 29: 36.2 ns median; item 30's route 35.54).

38. **ipow at ~22.7 ns per iteration, automatic (BDC_AUTO=1, sizes from auto_size.sh flow v3, seed 2)** -- farm suite4:
   8 automatic ipow routes, 64 / 64 draws, P median 24.10 ns (21.47-25.00); this one is a rule-CLEAN route near the
   median: sdf 81bbe268, P 22.71 ns, EQUIVALENT, ffmux-clean; SLOW_MAX / FAST_MIN / worst 17/17 each and **32 / 32
   draws** (K 30201-30232, ipow17). Sizes: research/data/suite/board/ipow_v3_s2_sizes.vh (the loop's sizes_final.vh;
   nothing edited). nextpnr: built on the farm with 9c732bc6303458df; the rebuild with 6e5d224472232d5d is identical
   (no missed GND pin on this route). From cells/:

       BDC_AUTO=1 BDC_RING_FUSE=0 NEXTPNR_SEED=2 BD_DSP=1 BD_NO_TIGHTEN=1 BD_SIZES_GATE=0 BD_SIZES=../research/data/suite/board/ipow_v3_s2_sizes.vh ./hw/build_bench.sh ipow
       md5sum build/hw/ipow_bench_gen/ipow_bench_gen.sdf    # 81bbe268 = the route judged here
       python3 ../research/tools/ffmux_scan.py build/hw/ipow_bench_gen/ipow_bench_gen.fasm; echo "exit $?"   # must be 0
       CLK=0x00100C00 hw/loop_cost.sh ipow && cp build/hw/loop_cost_ipow.tsv build/hw/lc_ipow_auto.tsv
       (item 19: #20's commands for lc_ipow_r.tsv, if not already run)
       python3 ../research/tools/loop_cost_judge.py ipow build/hw/lc_ipow_auto.tsv build/hw/lc_ipow_r.tsv; echo "exit $?"

   Pass: `=== PASS ... ===`, exit 0 (every point's derived oracle). Predicted ratio over item 19 ~1.75 (39.78 ns on its
   route vs 22.71 here); the simulation runs ~8 % slow per iteration against the August board, so expect ~21 ns. A FAIL
   with item 19 passing is the automatic flow's first silicon counterexample: send both logs -- it is the most useful
   thing this list can return.

## 2026-11-18: item 37 -- xorshift x55a10 (item 35 with formal's entry-compare fix), the hand recipe's best; the automatic builds come next
Under PROGRAM "General first" this is the HAND column (per-kernel sizes chosen by draws). The automatic builds (BDC_AUTO=1,
sizes from the flow's own loop, research/data/suite/) are being judged on 8 seeds each (farm suite4 / suite5 / suite3);
the first of them goes here when its route has the same depth of evidence as this one (32 draws + 3 corners).

37. **xorshift x55a10 at ~16.5 ns per iteration: item 35's sizes with the entry compare UCMPI0 6 -> 10** (formal C41: at
   the slow end of the CARRY / F7 band item 35's loop-entry steer keeps ~0.2 ns; UCMPI0 10 keeps >= 0.9 ns, C48 / C49).
   research/data/xorshift_sizes_T3s50_fr4a_x55a10_bench.vh; flags as item 35; NEXTPNR_SEED=21; nextpnr 9c732bc6303458df.
   Farm cand3b: 28 EQUIVALENT routes, 200 / 200 draws (incl. 96 with CARRY / F7 / FF at 0.8-1.0), P median 16.76 ns
   (15.73-18.55). This route (rebuilt on the cluster = the farm's route 21 byte for byte): sdf 42b4fb4c, P 16.49 ns,
   EQUIVALENT, ffmux-clean; SLOW_MAX / FAST_MIN / worst 19/19 each and **32 / 32 draws** (K 2101-2132, xor19). Formal on
   this route (RC arcs): entry / loop-test settle >= 1425 / 923 ps at chains 0.20, rest 0.31, CARRY 1.0, no runts (C48);
   full-range runs with the counter preloaded pass (B5). From cells/:

       cp ../build/frontend/xorshift/comp/handshake_transformed.mlir /tmp/xor_hs_orig.mlir
       cp ../research/data/fifteen/xorshift_predec.mlir ../build/frontend/xorshift/comp/handshake_transformed.mlir
       BDC_LINK_DEPTHS=ulink_n_trueResult_8=2 BDC_LINK_FASTFALL=1 BDC_MERGE_RES_LINK=ucontrol_merge0 BDC_RING_COUNT_OLINKS=1 BDC_FORK_OUT_LINK=n11__0 BDC_MERGE_OUT_LINK=ucontrol_merge0 NEXTPNR_SEED=21 BD_DSP=1 BD_NO_TIGHTEN=1 BD_SIZES_GATE=0 BD_SIZES=../research/data/xorshift_sizes_T3s50_fr4a_x55a10_bench.vh ./hw/build_bench.sh xorshift
       cp /tmp/xor_hs_orig.mlir ../build/frontend/xorshift/comp/handshake_transformed.mlir
       md5sum build/hw/xorshift_bench_gen/xorshift_bench_gen.sdf    # 42b4fb4c = the route judged here (the .bit md5 varies by build time)
       python3 ../research/tools/ffmux_scan.py build/hw/xorshift_bench_gen/xorshift_bench_gen.fasm; echo "exit $?"   # must be 0
       CLK=0x00100C00 hw/loop_cost.sh xorshift && cp build/hw/loop_cost_xorshift.tsv build/hw/lc_xor_x55a10.tsv
       (item 33: #34's commands for lc_xor_a.tsv, if not already run)
       python3 ../research/tools/loop_cost_judge.py xorshift build/hw/lc_xor_x55a10.tsv build/hw/lc_xor_a.tsv; echo "exit $?"

   Pass: `=== PASS ... ===`, exit 0 (every point's derived oracle). Predicted ratio over item 33 ~1.13 (18.71 -> 16.49 on
   their board routes); the simulation runs ~8 % slow per iteration against the August board (SIM-VS-BOARD.md), so the
   board should show ~15.2 ns. Run it INSTEAD of item 35 (same structure, the entry compare made safe). A FAIL with
   item 33 passing means the draws' model is too generous on this die: send both logs.

## 2026-11-17: (withdrawn) hold on items 28, 31, 30, 32
A hold placed at 05:2x UTC is WITHDRAWN: the "wrong step counts" came from vectors above the bench's input mask
(collatz n is masked to 16 bits by gen_bench.py; the kernel returned collatz(n & 0xFFFF), which is right). Item 31's route
on the out-of-domain vectors returned exactly collatz(n & 0xFFFF) for all three. Farm regate3 re-gates the four families
with the highest-peak inputs INSIDE the mask (col18, c6419); the items stand on their earlier evidence meanwhile.

## 2026-11-16 (night): the board candidates judged by draws (PROGRAM "The board decides")
Each candidate's board route simulated over draws of the parametric delay model (bench_gate.sh draw:K: delay chains and
everything else each at a band drawn uniformly in [0.20, 0.31], CARRY4 / F7F8 / FF in [0.20, 1.0], setting M within-die
scatter), the bits-decoded netlist, the fixed verdict (every run of every batch right). Model error on the August
builds: the simulation at the ring band 0.288 runs 8-10% slower per iteration than the board (collatz, collatz64, ipow,
gcd; research/SIM-VS-BOARD.md), so the ns below are likely ~8% high. The model fails its known-bad build (a steer
condition 8 ns late) on 16 / 16 draws.

| item | kernel | ns / iteration (median of farm routes, sim at 0.288) | draws passing on the board route |
|---|---|---|---|
| 33 (fxa s27) | xorshift | 18.9 | 32 / 32 |
| 27 (fxd s2) | xorshift | 19.4 | 32 / 32 |
| 31 (fcsel3a s20) | collatz | 21.5 | 32 / 32 |
| 28 (fcsel3m s20) | collatz | 25.8 | 32 / 32 |
| 29 (fisel3m s19) | ipow | 36.2 | 24 / 24 |
| 30 (fc64sel3 s10) | collatz64 | 35 | 32 / 32 |
| 32 (fc64sel3p s22) | collatz64 | 31.4 | 32 / 32 |

| 35 (fr4a_x55a s21) | xorshift | 16.85 (32 routes, all draws passing: 128 / 128) | 32 / 32 + 6 / 6 corner gates |
| 37 (x55a10 s21) | xorshift | 16.76 (28 EQUIVALENT routes, 200 / 200 draws incl. 96 slow-carry) | 32 / 32 + 3 / 3 corners |
| 38 (AUTOMATIC, v3 s2) | ipow | 24.10 (8 automatic routes, 64 / 64 draws); this route 22.71 | 32 / 32 + 3 / 3 corners |
| 39 (AUTOMATIC, v3 s6) | collatz | 18.98 (7 automatic routes, 56 / 56 draws); this route 18.99 | 32 / 32 + 3 / 3 corners |

Item 35 is the first chosen by the draws (sizes shortened while every draw passes; first failure at x0.40a).

## 2026-11-16 (evening): the GLS gate checked only the LAST run of each batch -- every "gate N/N" before today is partial
bench_gate.sh judged a batch by its last run's odata and its completion count. The bench also latches whether the
batch's runs disagreed (mism_st bit 0, FIXED-mode repeatability); the gate never read it. A build whose result stream
falls one call behind (a stray token from a mis-steer) returns the previous call's answer on each batch's first run and
the right one on its second, and passed. Seen: a constructed late entry condition on xorshift (16 of 19 batches), and 5
farm steerneg runs judged PASS. Fixed (a disagreeing batch fails). The board script (xsdb_bench_gen.tcl) always
asserted it, so no board judge is affected. Re-gated with the fixed verdict: items 27 / 29 / 33 families (farm
regate1: fxa 168, fxd 168, fisel3m >= 78 gate runs, all PASS), items 28 / 31 / 30 / 32 (farm zt1): no mismatch on any
clean route. Items before 23 were judged by other harness scripts; not re-checked.

## 2026-11-16 (evening): the collatz / collatz64 gates never ran n = 1 (zero-trip) -- items 28, 31, 30, 32 re-gating
The gate vectors col13 / c6414 have no n = 1, so on every call the loop-entry test came out the same and the gate never
judged the loop-ENTRY steers (a late entry condition passed every gate on the farm, steerneg). collatz(1) = 0 is in the
full input range. New vectors col14 / c6415 (n = 1 second; oracle compiled from kernels/*.c, kernel_oracle.sh). Farm zt1
re-gated the four families (32 routes x 3 corners): **every clean route PASSES with n = 1, no run-to-run mismatch**
(the one failure is fcsel3a seed 10, the known 5FF-D defect route). The entry-steer control passes on the old vectors
and fails with n = 1 on items 28, 30, 32's board seeds: the gap was real, and is closed. xorshift
and ipow vectors do contain a zero-trip call (rounds 0 / e 0), but only as the FIRST call (see JOURNAL: an entry-steer
glitch at a loop-entering call leaves a stray token on the skip path that only a LATER zero-trip call would read).

## 2026-11-16: rule M (new) -- the bd_mux data outputs were never checked; items 27, 29, 30, 32 have misses
corner_audit now checks every bd_mux's 32 / 64 data outputs against its output request (rule M, the A rows marked
"peers no common source reaches"; JOURNAL 2026-11-16). Before, tighten's rule A paired the request with a trivial peer
and never measured the data outputs, so the mux delays (BD_SZ_*_UMUXn) were sized to nothing. On each board family's
32 routes: **collatz item 31: no miss** (28 too). **xorshift item 27**: umux0/1/2 on 23/29 routes, to -734 ps (board
seed 2: umux1 -13 nom / -117 worst). **ipow item 29**: umux2 on 15/19, to -780 (its first board seed 19: -279 / -382) -- FIXED 2026-11-16: item 29 is now fisel3m (mux delays sized by M), static-clean on 27/27.
**collatz64 items 30 / 32**: umux0 on 32/32, -0.6 to -2.4 ns (item 30's seed 10: -1231 / -1321). Every gate passes.
Measured in simulation on item 30's route (FAST_MIN): the data changes after the request on 352 of 458 tokens, by up to
155 ps; consumers are link latches, so the cost is a later Q downstream, which no check accounts for. Treat items
30, 32 (and 27 at its small margin) as provisional until either the downstream margins are shown to absorb the
measured lateness or the mux delay is padded (farm fc64sel3m: collatz64 with umux0 padded to M, running).
At the worst corner the same route shows 300 of 458 tokens late by up to 60 ps; item 31's route (M clean) shows none
(data leads z_req by >= 1.6 ns). Rule M's known-bad builds: SDF injections on the select -> data-LUT arcs give wrong
values / no completion at FAST_MIN on collatz, xorshift and ipow with M < 0 and rule E clean (farm mneg, JOURNAL).
Items 1-26 were never checked by rule M either; their mux delays mostly come from the same unchecked rounds.

## Full-input-range status (owner rule 2026-11-14; research/JOURNAL.md 2026-11-14)

**2026-11-15 (evening) CORRECTION: rule E rows on muxes and steers were never read.** eval_task.sh's static summary
matched the instance in field 3 of each report row; rule E rows put the cell type there (`E -255 bd_mux <inst>`), so
no E row of a bd_mux or bd_steer ever reached eval.txt since 2026-11-14. Every "static A / A' / E clean" below for
items 22-27 means A and A' only. Found on a select-shortened collatz route (umux0/1/2 E -87..-255 ps at worst).
Re-check of every item family's routes running on the farm (requests *S, report_rows_*.txt keep every row); until it
is back, the E status of items 19 and 22-27 is UNKNOWN.
Back so far: item 26 (fc64eq family) -- its board seed 25 has no E row; 2 of 30 routes have steer E rows (-191, -250 ps
worst). Item 24 (fc64nl family): no E row on 29 routes.
Item 25 (fceq family, nl4): no E row on 28 routes; nl6 (fceq2): none on 30; collatz64 h4 (fc64eq3): none on 32; item 22
(fcolsz2): none on 29. 
**2026-11-16: the re-check is complete.** Item 23 (fxf4 family): no E row on 29 routes. Item 27 (fxd family): one E row
on 32 routes (seed 27, steer ucond_br8 -118 ps at worst); its board seed 2 has none. Item 19 (ipowrh family): no E row
on 28 routes (its rule A rows are umux3's traced false path, as recorded); ipow h4: none on 32. So no board item's own
route has a rule E row; the E status of items 19 and 22-27 is now KNOWN and clean on each board seed.

**2026-11-15 (later): the hold rows are being closed by pad rounds on 32 routes per family.** Every route clean of H / I
rows (non-defect routes): collatz n == 2 with nl6 (fceq2, 30/30), ipow with h4 (fipowh4, 23/23), xorshift lever 8 with
fr6d (fxd3, 28/28; one uxori1 A -240 ps row on seed 22), collatz64 n == 2 with h4 (fc64eq3, 28/28, umux2's traced
false-path row aside; +0.42 ns vs h2). Board seeds of
items 25-27 are clean on their own routes already, and were re-checked locally with the default OR-join model.

**2026-11-15: hold / capture (rules H / I) NOT checked until now -- items 19, 22, 23, 24 are not statically clean.**
Rule H flagged the xf2_1 corruption (H ulink_n7 -439 ps at FAST_MIN) but no gate or summary read H / I rows. On item
23's own route (xorshift seed 10, worst corner): H -274 (ulink_n7), -107, -103, -1, I -85; similar rows on the
collatz64 and ipow routes. Their gates pass (the data has to move inside the window to corrupt), so they are not known
to fail; they are not shown safe. Re-gating with the pads (research/tools/fifteen/hold_pads.py): xorshift sizes fr4,
farm fxf5 / fxs5. Until then load these items only as "gate-clean, hold margin negative at nominal / worst".

A gate pass does not cover paths the vectors cannot reach (loop counters and their compares). The static check: rules
A / A' / E at nominal (uniform 0.288) and at the gate's worst corner, measured-residual guards (corner_audit.py).
- **Bench range only (fail the static check on the counter):** every x0.5 xorshift item -- list items 4, 11, 14, 17 (and
  18, on hold). On item 17's route the counter's i+1 (uaddi0, 6 elements) needs 13 at the worst corner (A' -752 ps on
  s1). They are correct for the board bench (rounds masked to 12 bits) as far as the gate shows, not for every rounds.
  The full-range version of item 17 is item 23 (#24).
- **ipow item 19 (route a6a2951b):** the loop variable e is spanned by the gate's vectors (e up to 2^31-1); the static
  check finds only umux3 (the result mux) rule A -1.7 ns at both corners, on data the gate toggles. Full range by the
  rule. The 1.7 ns is a false path, shown with a trace (JOURNAL 2026-11-14): the select latch's data is timed against a
  request that waits for the select link's own request (3.4 ns later); traced on 12 transactions with the select
  flipping, the output request rises >= 3.6 ns after the last data change. Hold check (2026-11-14): no violation once the tool measures a pipe stage's
  close at its C node (seed 8, the worst of the earlier readings: +782 ps; the earlier -1..-247 ps flags were the
  tool's error, JOURNAL).
- **collatz64 (6, 12, 16, 21) and the lever-5 candidate:** umux2 misses rule A by 1.3-2.5 ns at nominal on every
  route; shown to be the same select-latch false path by trace (JOURNAL 2026-11-14). Lever-5 candidate (fc64nl, farm):
  30 routes, median 45.21 ns, gate 90/90; otherwise statically clean. Not yet a board item (gcd's counters next).
- **gcd (#5's route, 2026-11-14):** rules A' / E clean at nominal; at worst only ushrsi4 A' -359 ps, a shift of a / b,
  which the 1000 random 32-bit vectors span; no counter in gcd. Full range by the rule (items 1-3 share the structure).
- **Not yet checked:** ipow (7, 13), collatz (9, 15, 20) -- older items superseded by 19 and 22. Collatz item 22 (#23) is full
  range (static clean on 27/27 routes). Until checked,
  read each as bench range only.

## Board list, in order (owner, 2026-11-04: best first; each item judges itself)
1. **gcd_ps with the 1000 vectors** (item #4 below): `hw/board.sh xsdb hw/xsdb_gcd.tcl ../research/board/gcd_ps_e6bb4aec.bit
   ../research/board/gcd_ps_vec1000.hex; echo "exit $?"`. Pass: `=== PASS 1000/1000 ===` and exit 0. Also gives
   per-call latency directly comparable with the full stack's (research/data/gcd_ps/cost_model_vs_board.tsv).
2. **The short-pulse C-element test (H_RUNT)**: research/board/runt/ (runt_top, bit 08529a39; predictions committed
   before any run; README there). 96 C-element loops forced by episodes of routed width -427..+1542 ps against their own
   211-633 ps loops, plus NEG/LONG/PULSE controls. From cells/:

       mkdir -p build/hw/runt_top && cp ../research/board/runt/runt_top.bit ../research/board/runt/instances.tsv build/hw/runt_top/ && \
         xz -dc ../research/board/runt/runt_top_routed.json.xz > build/hw/runt_top/runt_top_routed.json && \
         python3 hw/runt_measure.py; echo "measure exit $?"
       python3 ../research/tools/runt_judge.py build/hw/runt_top/runt_measured.tsv ../research/board/runt/predicted.tsv; echo "judge exit $?"

   Pass: measure prints `=== RIG OK ===` and exits 0 (every control in every trial: NEG never captures, LONG always,
   PULSE k=3 counts an edge every trial), and the judge prints `=== PASS: ... ===`, exit 0 (a capture threshold w* can
   be named). The answer is in the lines after: `=== RUNT CIRCULATES ===` (any TEST cell with >= 2 rising edges in a
   trial) or not, and w* - loop. RIG FAIL means the rig, not the fabric, and nothing else is read.
   **What it decides now (2026-11-20):** the races our routes lose in simulation put 19-60 ps pulses into C-elements
   (formal B21 replayed here: 271 pulses of 19 ps; formal C68's spmv route: 72-420 pulses of >= 56 ps in 4 of 8 of our
   draws). Our GLS absorbs them and answers right; formal's simulator lets them through and hangs. A capture threshold
   w* below ~60 ps means such routes hang on silicon. Every route counted as passing has none (research/data/fifteen/
   README.md top), so the answer changes no claim, only which simulator is the board's.
   **Also decides (2026-12-09):** whether the flow's C-element return gate stays (auto_size.sh build(), adopted from
   request ceretgate; research/data/ceret/srcfork/README.md). It re-places any fresh route where an input of a C-element
   can change before the cell's own feedback holds (guarded margin < 0 at FAST_MIN; 3 of 32 routes before it, worst raw
   -21 ps). Routes on this list built before 2026-12-09 were not gated: a TEST cell row with w - loop in -270 .. 0 ps
   is the case those routes may carry. A capture threshold w* above the loop (a reversal shorter than the loop is never
   captured) means the gate costs only its re-seeds and can go; below it, the gate stays.
3. **The fastest gcd the sim accepts**: #5 below (gcd_hw R5 sizes x0.75 + link fast fall, PROGRAM item 3): the
   combined worst-case gate (matched-delay chains 0.21, CARRY4/F7F8/FF SLOW_MAX, the rest 0.288, + the measured residual
   as scatter) 8/8 routes, and SLOW_MAX and FAST_MIN 16/16 runs, every run 16/16 errs=0 (research/data/item3/
   s75ff_worstcase.tsv, s75ff_corners.tsv). Worst-case laps 1.13x #2's on the same 8 routes, 1.08x #3's. Fallback: #3
   (BQ#3), then #2. Commands and criteria under #5.
4. **xorshift with every matched delay halved (x0.5), on the kernel bench**: #6 below. Both builds (x0.5 and its T3
   base) through the full stack on the bench top itself (netlist from each .bit, PS7 host model): 48/48 runs pass,
   8 routes x SLOW_MAX/FAST_MIN/worst case each, 17/17 vectors every run. Predicted 1.28-1.52x per round (1.47-1.49
   on the route the board builds). One judge:
   `python3 ../research/tools/xorshift_bench_judge.py build/hw/xorshift_cost_s50.tsv build/hw/xorshift_cost_t3.tsv`.
5. **A ring set on a second route (band transfer)**: research/board/ro_many_2/ (today's ro_many_top, bit 8dc4f1ac,
   predictions committed before any run). From cells/:

       mkdir -p build/hw/ro_many_top && cp ../research/board/ro_many_2/ro_many_top.bit build/hw/ro_many_top/ && \
         for f in ro_many_top_routed.json ro_many_top.sdf; do xz -dc ../research/board/ro_many_2/$f.xz > build/hw/ro_many_top/$f; done && \
         RO_MEAS_TSV=build/hw/ro_many_top/measured.tsv python3 hw/ro_many_measure.py; echo "measure exit $?"
       python3 ../research/tools/ring2_judge.py build/hw/ro_many_top/measured.tsv ../research/board/ro_many_2/predicted.tsv; echo "judge exit $?"

   Pass: measure exit 0 (the readback's own checks) and the judge's `=== PASS ===`, exit 0 (median and per-length
   median error of the 0.288 prediction within +/-5%, every ring inside its FAST_MIN..SLOW_MAX). The judge was
   checked on the first route's data: 0.288 PASS, 0.38 FAIL. A FAIL with every ring inside the corners means the band
   does not transfer between routes (the judge prints this route's own x).
6. **collatz64 with every matched delay at x0.75, on the kernel bench**: #7 below. 24/24 full-stack runs on 8 bench
   routes (3 corners, 14/14 vectors), predicted 1.17x per iteration (1.07-1.22 over 7 paired routes; 1.17-1.19 on the
   route the board builds). One judge: `python3 ../research/tools/loop_cost_judge.py collatz64 build/hw/lc_s75.tsv
   build/hw/lc_t4.tsv`.
7. **ipow with every matched delay at x0.75, on the kernel bench**: #8 below. 48/48 full-stack runs (both builds, 8 good
   routes x 3 corners, 17/17 vectors; 2 of 18 routes carry the F7-select defect), predicted 1.16-1.18x per iteration
   (1.08-1.26). Judge: `python3 ../research/tools/
   loop_cost_judge.py ipow build/hw/lc_ipow_s75.tsv build/hw/lc_ipow_t9.tsv`.
8. **[ON HOLD 2026-11-11: its per-cell sizes shorten umux1/umux0 select paths (ulink_n14__0 18->11, ulink_n14__1 36->18, umux0 6->1), the class that failed collatz64; item 9 replaces it]** **collatz with per-cell sizes, on the kernel bench**: #9 below. 48/48 full-stack runs (both builds, 8 routes x 3
   corners, 13/13 vectors), predicted 1.19-1.21x per iteration (1.12-1.33). Judge: `python3 ../research/tools/
   loop_cost_judge.py collatz build/hw/lc_collatz_cs.tsv build/hw/lc_collatz_t3.tsv`.
9. **collatz with the shift-by-one read as a literal (BDC_CONST_DATA=1), select-safe per-cell sizes, on the kernel bench**:
   #10 below. 24/24 full-stack runs (8 routes x 3 corners, 13/13 vectors), predicted 1.17-1.19x per iteration over
   T3 (1.13-1.25). Replaces the earlier T3cd version (held: shortened select links). Judge: `python3 ../research/tools/
   loop_cost_judge.py collatz build/hw/lc_collatz_cd.tsv build/hw/lc_collatz_t3.tsv`.
10. **[WITHDRAWN 2026-11-11: the select-safe re-gate (24/24, research/data/ipow_cde_bench) is 1.16-1.19x over T9 but 0.99-1.02x of item 7, so it adds nothing to the list]** **ipow with the shift-by-one read as a literal (BDC_CONST_DATA=1) + its per-cell sizes, on the kernel bench**:
   #11 below. 24/24 full-stack runs (8 routes x 3 corners, 17/17 vectors), predicted 1.24-1.27x per iteration over
   T9 (1.20-1.31) and 1.06-1.10x over item 7. Judge: `python3 ../research/tools/loop_cost_judge.py ipow
   build/hw/lc_ipow_cd.tsv build/hw/lc_ipow_t9.tsv`.
11. **xorshift x0.5 with a second latch at umux1's and the merge's handshake couplings, on the kernel bench**: #12
   below. Full gate: soak top 24/24 on 8 routes; bench top 23/24 + the 24th traced to the harness at 100 MHz and
   passing at 83.3. Predicted 1.25-1.27x per round over item 4's x0.5 (1.18-1.36). Judge: `python3 ../research/tools/
   loop_cost_judge.py xorshift build/hw/lc_xor_p8mo.tsv build/hw/lc_xor_s50.tsv`.
12. **collatz64 with the shift-by-one read as a literal (BDC_CONST_DATA=1), select-safe per-cell sizes, on the kernel
   bench**: #13 below. 24/24 full-stack runs, predicted 1.22-1.23x per iteration over T4 (1.14-1.35) and 1.03-1.05x
   over item 6. Judge: `python3 ../research/tools/loop_cost_judge.py collatz64 build/hw/lc_cd.tsv build/hw/lc_t4.tsv`.
13. **ipow x0.75 + link fast fall + a latch on the merge's output (BDC_LINK_FASTFALL=1, BDC_MERGE_OUT_LINK=ucontrol_merge0),
   chosen by the event graph (research/data/eventgraph), on the kernel bench**: #14 below. Full gate 24/24 on 8 good
   bench routes. Predicted 1.18-1.19x per iteration over item 7 on this route (1.15-1.20 over 4). Judge: `python3
   ../research/tools/loop_cost_judge.py ipow build/hw/lc_ipow_fm.tsv build/hw/lc_ipow_s75.tsv`.
14. **xorshift x0.5 + the second latch (item 11's knobs) + link fast fall (BDC_LINK_FASTFALL=1), chosen by the event
   graph, on the kernel bench**: #15 below. Full gate 24/24 on 8 good bench routes. Predicted 1.34x per round over item
   4's x0.5 on this route (1.22-1.45 over 8 routes) and ~1.07x over item 11. Judge: `python3 ../research/tools/
   loop_cost_judge.py xorshift build/hw/lc_xor_pmf.tsv build/hw/lc_xor_s50.tsv`.
15. **collatz with the shift read as a literal + select-safe per-cell sizes (item 9) + link fast fall + a latch on the
   merge's output (BDC_LINK_FASTFALL=1, BDC_MERGE_OUT_LINK=ucontrol_merge0), chosen by the event graph, on the kernel
   bench**: #16 below. Full gate 24/24 on 8 bench routes. Predicted 1.13x per iteration over item 9 on this route
   (1.13-1.23 over 8). Judge: `python3 ../research/tools/loop_cost_judge.py collatz build/hw/lc_col_fm.tsv
   build/hw/lc_col_cdb.tsv`.
16. **collatz64 item 12 + link fast fall + a latch on the merge's output (BDC_LINK_FASTFALL=1, BDC_MERGE_OUT_LINK=
   ucontrol_merge0), chosen by the event graph, on the kernel bench**: #17 below. Full gate 24/24 on 8 bench routes.
   Predicted 1.20x per iteration over item 12 on this route (1.13-1.21 over 8). Judge: `python3 ../research/tools/
   loop_cost_judge.py collatz64 build/hw/lc_c64_fm.tsv build/hw/lc_cd.tsv`.
17. **xorshift at ~20.6 ns per iteration: item 14 + three new opt-in bdc knobs (BDC_MERGE_RES_LINK, BDC_RING_COUNT_OLINKS,
   BDC_FORK_OUT_LINK), the 15 ns lead's levers 1-3 (research/data/fifteen), on the kernel bench**: #18 below. Full gate
   24/24 on 8 bench routes. Predicted 1.47x per round over item 14 on this route (1.33-1.55 over 8), 1.97x over item 4.
   Judge: `python3 ../research/tools/loop_cost_judge.py xorshift build/hw/lc_xor_l3.tsv build/hw/lc_xor_s50.tsv`.
18. **[ON HOLD 2026-11-13: static bundling violation the gate cannot exercise -- rule E at the loop-exit steer ucond_br6 is
   -4.65 ns RAW at the nominal nextpnr SDF (item 17's route: +1.70), -3.2 ns at the worst corner with the measured-residual
   guards (corner_audit). Without ulink_n30__1 the steer's select is the add+compare carry path from ulink_n7, longer than
   the matched add+compare delay when the counter carries far; the gate's vectors run <= 1000 rounds (carries <= 10 bits).
   rounds above ~1024 are not covered by any check. Do not run until fixed; item 17 is the xorshift board candidate.]**
   **xorshift at ~18.7 ns per iteration: item 17 + the rule-1 link between the loop increment and the compare dropped
   (BDC_NO_LINK=ulink_n30__1), the 15 ns lead's lever 5, on the kernel bench**: #19 below. Full gate 24/24 on 8 bench
   routes. Predicted 2.12x per round over item 4 on this route (1.92-2.25 over 8), ~1.08x over item 17. Judge: `python3
   ../research/tools/loop_cost_judge.py xorshift build/hw/lc_xor_l5.tsv build/hw/lc_xor_s50.tsv`.
19. **ipow item 13 + a latch on the merge fork's result branch (BDC_MERGE_RES_LINK=ucontrol_merge0), the 15 ns lead's
   lever 1 carried to ipow by the event-graph search, on the kernel bench**: #20 below. Full gate 24/24 on 8 bench routes.
   Predicted 1.18x per iteration over item 13 on this route (1.13-1.21 over 8). Judge: `python3 ../research/tools/
   loop_cost_judge.py ipow build/hw/lc_ipow_r.tsv build/hw/lc_ipow_fm.tsv`.
20. **collatz item 15 + a latch on the merge fork's result branch (BDC_MERGE_RES_LINK=ucontrol_merge0), the 15 ns
   lead's lever 1 carried to collatz by the event-graph search, on the kernel bench**: #21 below. Full gate 24/24 on 8
   bench routes. Predicted 1.25x per iteration over item 15 on this route (1.18-1.25 over 8). Judge: `python3 ../research/
   tools/loop_cost_judge.py collatz build/hw/lc_col_r.tsv build/hw/lc_col_fm.tsv`.
21. **collatz64 item 16 + a latch on the merge fork's result branch (BDC_MERGE_RES_LINK=ucontrol_merge0), lever 1
   carried to collatz64, on the kernel bench**: #22 below. Full gate 24/24 on 8 bench routes. Predicted 1.17x per
   iteration over item 16 on this route (1.11-1.21 over 8). Judge: `python3 ../research/tools/loop_cost_judge.py
   collatz64 build/hw/lc_c64_r.tsv build/hw/lc_c64_fm.tsv`.
22. **collatz at ~41 ns per iteration, FULL INPUT RANGE: item 20 + the rule-1 link between uselect0 and the compare dropped
   (BDC_NO_LINK=ulink_n28__1) + per-cell sizes from 8 routes at both corners (collatz_sizes_T3cdb_nl2_bench.vh)**: #23
   below. Farm, 32 seeds (fcolsz2): median 41.15 ns (38.85-43.26) vs item 20 48.86; gate 81/81; static check (rules A /
   A' / E at nominal and worst) CLEAN on every evaluated route. Board seed 26 (sdf bc2fe0c8, 41.10 ns, the median).
23. **xorshift at ~23.5 ns per iteration, FULL INPUT RANGE: item 17's structure + a latch on the adder's steer branch
   (BDC_FORK_OUT_LINK=n11__0,n30__0) + full-range sizes (xorshift_sizes_T3s50_fr3_bench.vh)**: #24 below. Farm, 32 seeds
   (fxf4): median 23.49 ns (21.00-24.75); gate 87/87; static check clean on 28/30 (one spanned datapath miss, one
   incomplete); trace-measured hold check clean. Board seed 10 (sdf 2f825834, 23.31 ns). Item 17 (20.60 ns) holds only
   for the bench's 12-bit rounds.
24. **collatz64 at ~45 ns per iteration, FULL INPUT RANGE: item 21 + the rule-1 link between uselect0 and the compare dropped
   (BDC_NO_LINK=ulink_n30__1)**: #25 below. Farm, 32 seeds (fc64nl / fc64nlh): median 45.23 ns (42.46-47.09) vs item 21
   47.64; gate 90/90; static check: only umux2's rule-A row, shown by trace to be a false path; hold check clean.
   Board seed 17 (sdf 3a370768, 45.19 ns).
25. **collatz at ~36 ns per iteration, FULL INPUT RANGE, hold-checked: the exit test n' == 1 rewritten to n == 2
   (research/tools/fifteen/pre_eq2.py, exact on every input) on item 22's structure with round-2 hold pads (nl4)**: #26
   below. Farm, 32 seeds (fceq): median 35.82 ns (33.38-38.51) vs 41.24 for the same sizes without the rewrite (fcol4,
   paired on 31 seeds: -5.28 ns, 31/31 faster, 1.15x); gate 96/96; static A / A' / E clean 32/32 at both corners;
   rules H / I clean on 31/32 (seed 5: I -12 ps); trace hold checks clean on all 32. Board seed 24 (sdf e001dc27,
   35.92 ns, every row clean). Dynamatic 14.05.
26. **collatz64 at ~36 ns per iteration, FULL INPUT RANGE: the same n == 2 exit test (pre_eq2.py) on item 24's
   structure with round-2 hold pads (h2)**: #27 below. Farm, 32 seeds (fc64eq): 30 routes, median 36.23 ns
   (34.38-38.15) vs 45.28 for the same sizes without the rewrite (fc64h2, paired on 31 seeds: -9.02 ns, 31/31
   faster, 1.25x); gate 90/90 on every route but seed 32 (an ffmux-gap route, excluded with seed 5). Static: umux2's traced
   false-path row on every route as for item 24; besides it umux0 rule A -45..-135 ps on 3 routes and ucmpi2 -29 on one
   (sizes h3 pad both, farm fc64eq2 running); H / I clean on 29/30. Board seed 25 (sdf 6982a9d5, 36.27 ns): every
   row clean but umux2's. Dynamatic 17.84.
27. **xorshift at ~19.4 ns per iteration, FULL INPUT RANGE: the loop test reads i against n-1 (pre_dec.py, n-1 computed
   once before the loop; exact on every reachable state) on item 23's structure with fr4 sizes**: #28 below. Farm, 32
   seeds (fxd): 31 routes, period median 19.39 ns (18.98-21.16) vs 23.47 for fr4 without it (fxf5; latency paired on
   28 seeds: -3.76 ns per iteration, 27/28 faster, ~1.21x); gate 93/93; static A / A' / E clean on 29/31 (seeds 6, 27:
   -12 / -13 ps at worst); H / I / F rows on 11/31 (to -355 ps; pad round fr5d / farm fxd2 running); trace hold checks
   clean on all. Board seed 2 (sdf a9bdac53, latency 417 = the median): every row clean. Dynamatic 12.73.

28. **collatz at ~25.8 ns per iteration, FULL INPUT RANGE, select links sized by their checks (the select rule withdrawn)**:
   #29 below. Item 25's structure with nl6 sizes, the three select links (ulink_n14__0, ulink_n14__1, ulink_n_index_11)
   at 3 elements instead of 18 / 36 / 15, and ULINK_N10__4_UACK at 0 (the line was missing from sizes.vh). Farm fcsel3m:
   28 of 32 routes back, period median 25.81 ns (24.63-27.55) vs 36.60 (fceq2); latency paired on 26 seeds -10.94 ns per
   iteration (26/26 faster, ~1.42x). On EVERY route: gate 13/13 at SLOW_MAX / FAST_MIN / worst+M, static A / A' / E clean
   at nominal and worst (corrected summary: E rows read), H / I clean, hold_bits clean, TSE clean at FAST_MIN and worst.
   Board seed 20 (sdf d86bdde5, latency 566 = the median). Dynamatic 14.05.
   2026-11-16: audit T117 CONFIRMED the board seed (own build, 3 corners, its pin-level select-arrival monitor 0 late,
   own rules E / H clean); fcsel3m_la's 30 routes are all static-clean. Select negative controls: JOURNAL 2026-11-16.

29. **ipow at ~36 ns per iteration, select links sized by rule E and mux delays by rule M -- every static row clean**:
   #30 below. ipow h4 (item 19's knobs, T9s75 sizes + h4 hold pads) with the four select links (ulink_n17__0/1/2,
   ulink_n_index_15) at 3 instead of 15 / 8 / 23 / 9 (rule E), and the mux delays umux0 / 1 / 2 / 3 at 6 / 8 / 7 / 4
   instead of 8 / 9 / 2 / 3 (rule M, the mux data outputs, new 2026-11-16; A' at umux3, whose old -1.4 ns rule-A row
   was the traced false path). Farm fisel3m, 32 seeds: 27 routes (5 with the known ffmux / F7 bitstream defects),
   period median 36.20 ns; latency paired vs fipowh4 on 19 seeds -2.71 ns per iteration (17/19 faster), the same as the
   first version (fisel3, without the mux sizing). Gate 81/81; rule A / A' / E / M clean at nominal and worst on
   27/27 -- the first ipow family with no static row; TSE / hold_bits clean; H rows on 2 routes (-25, -83).
   Board seed 19 (sdf b521630f, latency 97 = the median): every row clean. (2026-11-16 first version: h4s3, sdf
   4a92cdf3, superseded because rule M found umux2 -382 ps there.)
30. **collatz64 at ~35 ns per iteration, select links sized by rule E**: #31 below. collatz64 h4 (item 26's structure
   with the h4 pads) with the select links ulink_n14__0 / ulink_n14__1 / ulink_n_index_11 at 3 / 6 / 3 instead of
   15 / 19 / 14 (at 0, E was -850 / -1761 / -511 ps). Farm fc64sel3: 29 routes (24 with no known defect for the
   pairing), period median 34.94 ns; latency paired vs fc64eq3 (h4) on 27 seeds -1.56 ns per iteration (25/27 faster).
   On every route: gate 3 x 14/14, rule E clean, H / I clean, hold_bits clean; TSE -120 ps on one route (seed 1);
   umux2's traced false-path A row. Board seed 10 (sdf 637ff02e, latency 763 = the median): every row clean but umux2's.
31. **collatz at ~21.5 ns per iteration, FULL INPUT RANGE: item 28 + uselect0 16 -> 7 and uaddi0 12 -> 9**: #32
   below. The uselect0 line had been sized by tighten's bundled pairing because corner_audit refused the
   upstream-link measurement (A') there: the cell's own request-join C nodes were counted as data, so the reset flop
   and the folded constant's request into the join looked like foreign data launches (a tool bug, fixed 2026-11-16).
   With A', the line needs 7. Farm fcsel3a, 32 seeds: 31 routes (one ffmux-flagged), period median 21.48 ns
   (20.43-23.05) vs 25.81 (item 28); latency paired vs fcsel3m on 30 seeds -3.93 ns per iteration (30/30 faster, ~1.18x).
   On every route: gate 13/13 at SLOW_MAX / FAST_MIN / worst+M, rule A / A' / E clean at nominal and worst, TSE and
   hold_bits clean; two routes carry one hold-side row each (F -213 ucontrol_merge1 flush on s2, I -236 falseResult_9 on
   s3). Board seed 20 (sdf 7aefc4bd, latency 468, near the median 471; item 28's seed, so the two are a minimal pair by
   sizes): every row clean, re-checked locally. Dynamatic 14.05.
32. **collatz64 at ~31.4 ns per iteration: item 30 + corner_audit's proposal round with the A' fix (uselect0 18 -> 12,
   uaddi0 25 -> 23, ack lines trimmed)**: #33 below. Farm fc64sel3p, 32 seeds: 30 routes, period median 31.39 ns
   (29.00-34.10) vs 34.94 (item 30); latency paired vs fc64sel3 on 30 seeds -3.52 ns per iteration (30/30 faster).
   Gate 90/90; rule E clean everywhere; rule A rows only umux2's traced false path; TSE hold rows at ulink_n28 on 9/30
   routes (to -295 ps at FAST_MIN; the round trimmed ULINK_N28_UACK 3 -> 1; fc64sel3q restores it, running) and small H
   rows on 3. Board seed 22 (sdf 842dd4d7, latency 685, near the median 687): every row clean but umux2's, TSE / hold
   clean. Dynamatic 17.84.
33. **xorshift at ~18.9 ns per iteration, FULL INPUT RANGE: item 27 + seed 2's own corner_audit proposal on the datapath
   lines (uxori1 / uxori2 7 -> 5, umux3 14 -> 9, ucmpi0 12 -> 10, uaddi0 13 -> 12)**: #34 below. Farm fxa, 32 seeds: 31
   routes, period median 18.91 ns (17.97-20.86) vs 19.39 (item 27); latency paired vs fxd on 30 seeds -0.40 ns per
   iteration (22/30 faster). Gate 93/93. Static: rule M rows at umux0 / umux1 on most routes (as on item 27's own
   family under the same corner_audit), H rows on a few, steer E rows on 2. Board seed 27 (sdf 7f0c0592, latency 404 =
   the median): its only rows are rule M, umux1 -113 nom / -192 worst and umux0 -71 worst; in simulation (mux_settle.py,
   512 loop tokens) the mux data LEADS z_req by >= 1042 ps (FAST_MIN) / >= 1469 ps (worst) on every token, so these
   rows are the check's pessimism on this route. Everything else clean (TSE, hold_bits, E, A'). Dynamatic 12.73.

## 1. gcd_hw, fusion on, cloud toolchain, v4 placement, converged select pads -- 16/16 in routed GLS on 8 seeds
**Rule J (verify/arb_fork.py, added 2026-10-26) on this route: pass, worst guarded +463 ps**
(8 seeds: worst +272, raw >= +718). That counts the part of A0's route its branches share as
common, and that part is an ESTIMATE (pip-count fraction; the routed JSON has no per-pip delays).
Without that credit, 3 of 8 routes came out short. See JOURNAL 2026-10-25 "rule J".

Branch claude/research. Bitstream: `research/board/gcd_hw_03e82630.bit`
(sha256 03e82630dcf5c453b40121cdaf86eae0cc79c6c65a69ba1bfa0c83e402141196; the route with
build_hw.sh's default seed; sdf md5 6f8b99e6 (routed.json 1c6a1fb9 on the original build only: it embeds
absolute paths and does not reproduce, audit bq1-repro.md -- compare the sdf); toolchain in the
`.toolchain.txt` beside it: nextpnr 9c732bc6303458df, patches 789a7120c912d393, yosys v0.62,
fasm via prjxray's textX parser).

Use the committed bitstream, not a local rebuild: the local yosys may map a different netlist
(it did for soak_top, see JOURNAL 2026-10-25 19:21), and this bitstream is the one that was
GLS'd. To rebuild the same route in the cloud: `cd cells && BDC_SELECT_PADS=$PWD/hw/gcd_hw_pads.json
BD_RLOC=v4 ./hw/build_hw.sh gcd_hw`.

    cd cells
    mkdir -p ../build/hw/gcd_hw && cp ../research/board/gcd_hw_03e82630.bit ../build/hw/gcd_hw/gcd_hw.bit
    hw/board.sh python3 hw/gcd_measure.py --program
    sleep 60
    hw/board.sh python3 hw/gcd_measure.py; echo "exit $?"

Pass (self-reporting): the second command prints `PASS -- all vectors correct,
err_sticky=0x0000, ok_sticky=0xFFFF.` and exits 0. Anything else is a FAIL. It also refuses to
judge a die that is not running gcd_hw (scan-alignment check).

What it would mean:
- PASS: the first compiled kernel built entirely in the cloud (fusion on) is correct on silicon,
  including vectors 5/6/7/8/11/12/13 that the August builds failed. It also validates the cloud
  bitstream path end to end (yosys 0.62 + textX fasm parser), which nothing has checked yet.
- FAIL with err bits set: a wrong answer that routed GLS on 4 routes did not show. Send
  `gcd_measure.py`'s full output (errv/absn/abss); GLS of this exact route is reproducible from
  the md5s above.
- FAIL "never checked" on some vectors: a livelock or deadlock on silicon, the August failure
  shape. Compare the mask with 5, 6, 7, 8, 11, 12, 13.
- Refused / scan misaligned: a bitstream generation problem (the fasm or frames path), not the
  design.

Evidence update 2026-10-26: same pads on seeds d and 2-8, rules A/E/H/I/J clean and routed GLS
16/16 errs=0 on all 8; x0.9 and x1.1 corners 16/16 on seeds d, 5, 6, 7, 8 (JOURNAL 2026-10-26 04:13).

Evidence (all in JOURNAL 2026-10-25 19:21): rule E 0/118 violated on all 4 routes; tighten rules
A/H/I 0 violations (rule D 38 = the documented screen); GLS gate ANNOTATE_DONE with 0 SDF
warnings/errors on each; 16/16 vectors, errs=0, laps 19-2719 per 150 us window on each.

Board-fidelity full stack, 8 seeds x 2 corners (2026-10-31, resolver 055edd7; research/data/fid/bq1_fullstack_8seed.tsv;
default-seed sdf 6f8b99e6 reproduced): 16/16 errs=0 and bits EQUIVALENT on all 16 runs; laps vec 6 SLOW_MAX mean
15.9 (15-16), FAST_MIN 45.9 (44-48). #2 on the same stack: SLOW_MAX ~32, FAST_MIN ~88 (the ~1.9-2x of the
nominal GLS holds at both corners). Within-die scatter 1x (band 0.38 + region 0.16 + wire 0.126, draw 1): 8/8 seeds
PASS (vec 6 laps 23-29).
Log-normal (bounded) within-die scatter 1.5x (region 0.24 + wire 0.189), draw 2: 8/8 seeds PASS (vec 6 laps 24-32).
Log-normal 3x (region 0.48 + wire 0.378), draw 2, all 8 seeds: 8/8 PASS 16/16 errs 0 (vec 6 laps 20-32;
research/data/fid/bq1_logn3x_draw2.tsv); draw 3, all 8 seeds: 8/8 PASS 16/16 errs 0 (vec 6 laps 20-30;
research/data/fid/bq1_logn3x_draw3.tsv). The default lengths carry far more scatter margin than R5 (#2/#3 fail at 1.5-2x).

## 2. gcd_hw with route-measured matched-delay sizes (R5) -- ~1.9x laps in routed GLS; every audit and routed GLS (nominal + corners) clean on 8 routes
Same rig, pads and placement as #1, plus per-cell matched-delay sizes `research/data/gcd_hw_sizes_R5.vh`
(220 sizes). History: R2 passed every audit on 8 seeds until rule E learned to launch from the select's
feeding-link C node (69ee32b), which flagged R2 on 2 seeds; R3/R4 padded the asks route by route; R5 adds
`skew.py --slack 500` asks over R4's 8 routes, i.e. every select link with less than +500 ps guarded on any
route was padded to reach it.
Branch claude/research. No bitstream is committed (owner, 2026-10-25); build it in the cloud toolchain
(nextpnr 9c732bc6303458df, patches 789a7120c912d393, yosys v0.62). The default-seed build's sdf md5 is
a9c4e265; check yours with md5sum before trusting the run. Compare the SDF only: the .bit md5 is not reproducible
(header date bytes), and the routed.json md5 recorded earlier (7be3c1cf) was not reproduced by the independent
audit's clean rebuild (b398103e, same sdf) -- a different routed.json md5 is NOT a reason to distrust the build:

    cd cells
    BD_SIZES=../research/data/gcd_hw_sizes_R5.vh BDC_SELECT_PADS=$PWD/hw/gcd_hw_pads.json BD_RLOC=v4 ./hw/build_hw.sh gcd_hw
    md5sum build/hw/gcd_hw/gcd_hw.bit build/hw/gcd_hw/gcd_hw_routed.json build/hw/gcd_hw/gcd_hw.sdf
    hw/board.sh python3 hw/gcd_measure.py --program
    sleep 60
    hw/board.sh python3 hw/gcd_measure.py; echo "exit $?"

Pass (self-reporting): `PASS -- all vectors correct, err_sticky=0x0000, ok_sticky=0xFFFF.` and exit 0.
Speed (secondary, only meaningful after a PASS): gcd_measure.py's per-vector latency in housekeeping
cycles per completed gcd; run #1's bitstream the same way and compare. Routed GLS predicts R5 at about
0.5x of #1's latency on the loop vectors (6, 12, 13). The housekeeping ring is placed per route, so
compare ratios across vectors, not absolute cycles.

What it would mean:
- PASS and ~2x: route-measured sizing of a compiled kernel's matched delays is safe and pays on silicon.
- PASS with no speedup: the matched delays are not on silicon's critical cycle; still safe.
- FAIL while #1 passes: a too-short delay that rules A/E/H/I/J and corner GLS did not see -- the most
  important possible result; send the full gcd_measure.py output.

Evidence (JOURNAL 2026-10-26 04:13 session): rules E (with C-node launches)/A/H/I/J 0 violations on
seeds d, 3, 4, 5, 6, 7, 8, 9 (seed 2 did not place: nextpnr post-placement validity check); routed GLS
16/16 errs=0 at nominal, x0.9 and x1.1 on ALL 8 placed routes d, 3-9 (vec 6 nominal: 47 / 42 / 45 / 49 /
50 / 48 / 49 / 48 laps, mean 47.3, vs 24-26 unsized), gate clean on each. Per-arc scatter on R5 seeds 3 and 4: 8.5%
(seed 4), 17%, 25% x2 all 16/16. Its predecessor R2 (same compute sizes, fewer select pads) passed
nominal/corner GLS on 8 seeds and per-arc scatter to 25% (wire mode to 35%) on two routes.

Board-fidelity full stack (bits-decoded netlist + prjxray SDF + fid primitives), 8 seeds x 2 corners: seeds
d,3,4,5 (2026-10-29 early session, old resolver) and 6,7,8,9 (2026-10-29 14:41 session, resolver 055edd7;
research/data/fid/bq2_fullstack_s6-9.tsv): 16/16 errs=0 and bits EQUIVALENT on all 16 runs. Laps vec 6 SLOW_MAX
28-33 (6-9: 31-33), FAST_MIN 77-93 (6-9: 86-93). The resolver change reproduced seed 6 SLOW_MAX exactly (33/27/39).
Arbiter near-tie round trips (research/data/fid/arbtie.md): 0 of 18 ack C-elements below the model's requirement on
seeds 6-9, worst margin 878 ps.
Within-die scatter (band 0.38, draw 1, 2026-10-30/31): 1x (region 0.16 + wire 0.126) PASS on seeds 6, 7, 8, 9; 2x
(0.32 + 0.252) PASS on seeds 7, 8, 9 and FAILS on seed 6 (vectors 7, 8, 12: one lap with an x compare, then stall).
Cause, confirmed by intervention: uori3's matched delay (chain X12-13 Y53-55, region factor 0.49 in this draw)
tracks a datapath at X0-5 Y56-76 (factors 1.56/1.54); with only that chain's arcs and wires scaled back x2.03,
all three vectors pass (39/175/146 laps, errs 0). Same mechanism as #3's seed-9 uori2 failure, beyond what the
ring data supports, so #2 stays queued; if the board fails vectors 7, 8, 12 with the rest passing, suspect uori3.
Log-normal within-die scatter (GLS_SCATTER_LOGN=1, bounded speed-ups, 2026-11-01): 1.5x (region 0.24 + wire 0.189),
draw 2: PASS on seeds 6, 7, 8, 9 (the routes on disk). Seed 6's failing scale on draw 1: between 1.5x and 1.75x.
Fresh seeds (2026-11-03): R5 on seeds 10, 11, 14 every audit clean; seed 13 rule E 6 violations, all one link
(ulink_n106__1 feeding ucond_br34/35/36: raw +3837 ps, guarded -119 ps, fix +1 element); seed 12 does not place (nextpnr
"post-placement validity check failed ... A5FF (no cell)", third time seen). So build #2 with the default seed as
written (that route is the one audited and simulated); another seed can come out rule-E short by one element.

## 3. gcd_hw R5 sizes + link fast fall (BDC_LINK_FASTFALL=1) -- ~6% more laps than #2 (same 8 routes), every audit and routed GLS clean on 8 routes
Run only after #2 passes: it is #2 plus one opt-in change (bd_link's request delay and bd_mux's output delay fall
in one hop; cells/rtl/bd_link.v RFAST, bd_mux.v FASTFALL, committed fdfe098 with tighten.py rule F, which audits
that a fast-fall line drains before its input can rise again). Same rig, pads, placement, sizes.
Toolchain as #2. Default-seed md5s: sdf 61e14755 (compare this one), routed.json f9c4597d (reproduced by the audit, but routed.json
md5s are not portable in general), bit f9fb4b19 (not reproducible):

    cd cells
    BD_SIZES=../research/data/gcd_hw_sizes_R5.vh BDC_SELECT_PADS=$PWD/hw/gcd_hw_pads.json BD_RLOC=v4 BDC_LINK_FASTFALL=1 ./hw/build_hw.sh gcd_hw
    md5sum build/hw/gcd_hw/gcd_hw_routed.json build/hw/gcd_hw/gcd_hw.sdf
    hw/board.sh python3 hw/gcd_measure.py --program
    sleep 60
    hw/board.sh python3 hw/gcd_measure.py; echo "exit $?"

Pass: the same PASS line and exit 0 as #1/#2. Speed: compare gcd_measure.py's per-vector latency with #2's; routed
GLS predicts ~0.92x of #2 on the loop vectors.
What it would mean: PASS = the fast request fall is safe on silicon; FAIL while #2 passes = a fall-path hazard that
rules A/E/F/H/I/J and corner/scatter GLS did not see (send the full output).
Evidence (JOURNAL 2026-10-26/27): seeds d, 3-9: rules A/E/F/H/I/J 0, fasm_audit PASS, gate clean, routed GLS 16/16
errs=0 at nominal on all 8 and at x0.9/x1.1 on d, 3, 6, 7, 8, 9; 17% scatter on d and 3. Laps vec 6 mean 50.0
(46-52, 8 routes) vs #2's 47.25 on the same 8 routes (+5.8%; vec 12 +6.0%, vec 13 +5.8%; the earlier "~9%" compared
8 routes with #2's 4, corrected per audit research-stats.md); vec 12 40.4, vec 13 58.6. Rule F worst +888 ps (an existing line).
Reproduction (2026-10-27): an independent rebuild of the default-seed route gives the same routed.json
(f9c4597d) and sdf (61e14755) md5s; on it rules A/E/H/I/J 0, gate clean, GLS 16/16 at nominal, x0.9, x1.1 and
wire scatter 25% (1 draw) and 35% (2 draws).
Board-fidelity full stack (2026-10-27 session 10:12; research/data/fid/fullstack.md): this route, simulated from the
netlist decoded from its own .bit, with prjxray RC-tree delays and the fid primitives: 16/16 errs=0 at FAST_MIN,
SLOW_MAX and band 0.38 (laps vec 6 91 / 33 / 55). At band 0.38 (where the five measured rings sit) the stack predicts
vec 6 ~55 laps per 150 us window. The same stack fails the unpatched lut-pinmap bitstream on an August-shaped route
(vectors 5-8, 11-13 never complete), so it can fail. 
8 seeds (2026-10-29, research/data/fid/bq3_fullstack_8seed.tsv): seeds d,3-9, each simulated from its own .bit
(fid model 78de9c2 + decoder fix 54f2ce6): 16/16 errs=0 at FAST_MIN on 8/8 (laps vec 6 mean 89.6, 83-94) and at
SLOW_MAX on 8/8 (vec 6 mean 32.8, worst seed 4: 31); band 0.38 with region 0.16 + wire 0.126 scatter (the measured
8.5% median ring scatter): 8/8 seeds pass, vec 6 47-54; with 2x that: 7/8 pass, and seed 9 FAILS (draw 1: six
vectors give one lap with an X in the result compare, then stall). Root cause (JOURNAL 2026-10-29): uori2's matched
delay sits ~30 slice rows from the comparator it tracks; the failing draw makes their regions differ ~2.8x in
speed at its threshold (~1.33x the calibrated scatter). Beyond what the ring data supports, so #3 stays queued;
if the board fails vectors 2,3,9,11,13,15 with the rest passing, suspect this bundle first.
Re-run on the 055edd7 resolver (2026-10-30, research/data/fid/bq3_fullstack_newresolver.tsv; audit r16's
follow-pulse fix): all 16 corner runs PASS 16/16, EQUIVALENT, every laps triple identical to the old-resolver
table (vec 6 SLOW_MAX mean 32.75, FAST_MIN 89.6); the seed-9 2x-scatter failure reproduces exactly (same six
vectors). Arbiter near-tie round trips (research/data/fid/arbtie.md): 0 of 18 ack C-elements below the model's
requirement on all 8 routes, worst margin 691 ps (seed d).
Log-normal within-die scatter (GLS_SCATTER_LOGN=1, bounded speed-ups, 2026-11-01): 1.5x the calibrated scatter
(region 0.24 + wire 0.189), draw 2: PASS on all 8 seeds (vec 6 laps 44-56). Seed 9's failing scale on draw 1:
between 1.75x and 2x (linear factors: ~1.33x).
The board's vec 6 should land between the FAST_MIN and SLOW_MAX numbers; ~50-55 laps per 150 us is the band
prediction.

## 4. gcd_ps: the same kernel, 32-bit operands from the PS (no vector table), P1 pad-only sizes -- every audit and the full-stack fid GLS (24/24, both corners) clean on 8 seeds
The owner's lead of 690f156. The kernel, bdc flags, pads (`gcd_hw_pads.json`) and placement (v4) are BQ#1's; the
harness is `cells/hw/gcd_ps.v` (AXI3 register slave on M_AXI_GP0, operands from the host, no vector table). With
full-width operands one bundle needs more delay than BQ#1's: `bridge_i.udut.umux21` violated rule A on 3 of 4 unsized
seeds (-1567/-154/-464 ps), so P1 lengthens it alone, 12 -> 16 links (`research/data/gcd_ps/gcd_ps_sizes_P1.vh`,
research/tools/pad_sizes.py: only rule-A violators lengthened, nothing shortened).

**Formal target**: seed `d` (build_hw.sh's default seed) of this build.
- `research/board/gcd_ps_e6bb4aec.bit`: md5 aa83c8b7a5e6b68e69729131e984c0f4,
  sha256 e6bb4aec70f31fa7579a482d94ec168162656dabf74e833ed57d1a516b809798
- `research/board/gcd_ps_e6bb4aec.fasm.gz`: the .fasm, gzip -n; md5 of the uncompressed .fasm
  2dbf962dbcf01dcd9bd6ad6f7870ca27
- `research/board/gcd_ps_e6bb4aec.boundary.tsv`: the kernel's boundary in this route (the kernel has no pins in
  the bitstream; its ports are internal nets), from research/tools/boundary_map.py on the routed JSON: in =
  a_data[31:0] (bridge_i.a_data_reg FF Q), b_data[31:0] (b_data_reg), rst (SLICE_X2Y29/DFF/Q, ctrl_rst), the ONE
  request net a_req = b_req = start_req (SLICE_X3Y30/C5FF/Q, the req_core FDCE; yosys named it bridge_i.p_end_req),
  out0_ack (SLICE_X4Y34/A6LUT/O6 = ctrl_o_ack & o_req, named n_index_97_ack), p_end_ack; out = a_ack, b_ack,
  start_ack, out0_req (SLICE_X5Y31/C6LUT/O6, core_o_req), out0_data[31:0] (o_data_pl).
- same route: sdf md5 cbdbea3a7416b56010e8ef0aec0331d4, prjxray SDF (xray_delay.py) 8afd5cce25bbc4187cb11808fae1d5a4;
  toolchain in `gcd_ps_e6bb4aec.toolchain.txt` (nextpnr 9c732bc6303458df, all patches ok, yosys 0.62, textX fasm
  parser). Branch claude/research.
Use the committed bitstream (as for #1). To rebuild the same route in the cloud:

    cd cells && BDC_SELECT_PADS=$PWD/hw/gcd_hw_pads.json BD_RLOC=v4 \
        BD_SIZES=../research/data/gcd_ps/gcd_ps_sizes_P1.vh ./hw/build_hw.sh gcd_ps

Board run (from cells/; the first is the 16 golden vectors, the second 1000 vectors outside them):

    hw/board.sh xsdb hw/xsdb_gcd.tcl ../research/board/gcd_ps_e6bb4aec.bit; echo "exit $?"
    hw/board.sh xsdb hw/xsdb_gcd.tcl ../research/board/gcd_ps_e6bb4aec.bit ../research/board/gcd_ps_vec1000.hex; echo "exit $?"

`gcd_ps_vec1000.hex` comes from `cells/gls/ps/gen_vectors.py --n 1000 --seed 1`: operands in [0, 2^31), none of
gcd_rig's 16 pairs, expected from bdc/simcheck.py's `ref_gcd` (the transcription of gcd.c) and asserted equal to
math.gcd; none is 0. Its first 24 lines are the vectors the GLS below ran.

Pass (self-reporting): each run prints `liveness pre-check PASS`, then `=== PASS 16/16 ===` (first) and
`=== PASS 1000/1000 ===` (second), and exits 0. Any `MISMATCH`, `TIMEOUT`, a `FAIL:` line or a non-zero exit is a
FAIL. The script programs the PL and re-runs the SLCR bring-up itself (FCLK0 100 MHz).
The script's verdict was checked offline (`tclsh cells/hw/mock_xsdb_gcd.tcl FAULT -- <bit> [vecfile]`, a fake
board with gcd_ps's register map and an independent Euclid gcd): clean, PASS 16/16 and 1000/1000, exit 0 (so the
vector file's ref_gcd answers agree with Euclid on all 1000); one wrong answer or one missing o_req, `PASS 999/1000`
plus `FAIL: 1/1000`, exit 1; A_DATA reading back 0, the liveness pre-check refuses, exit 1. Note `=== PASS k/n ===`
is printed on a failing run too: only `n/n` with exit 0 is a pass.

What it would mean:
- PASS: the compiled kernel computes gcd on full 32-bit operands from outside the die, on 1000 vectors nobody
  chose to suit the route, on silicon. That is the claim the formal work's target is about.
- MISMATCH on some vectors: a wrong answer the full-stack GLS did not show. Send the full output (a, b, got).
- TIMEOUT "o_req rise": a missing answer (livelock or deadlock), the August shape. Note which vectors.
- `A_DATA readback FAILED` or a TIMEOUT on "i_ack rise" for every vector: the AXI bridge or the PS bring-up, not
  the kernel.
- The harness is sequential on purpose (one call completes before the next is offered). formal/FOR-RESEARCH.md
  section 2: the kernel reorders overlapped calls, so a host that overlaps them is not testing this.

Evidence (JOURNAL 2026-11-01 17:31-19:57):
- Audits, P1 seeds d,3-9 (`research/data/gcd_ps/p1_audit_8seed.tsv`): rule A 0 on all 8 (umux21 margin mean 1456 ps,
  range 358-1889, guardband applied), rule D 38 (the screen, as on #1), E 0, J ok, build_hw PASS incl. fasm_audit.
  nextpnr's fclk0 estimate 343-447 MHz against the 100 MHz FCLK0 (build_hw.sh passes no --freq for gcd_ps, so its
  "PASS at 12.00 MHz" line means nothing; the estimate is the number).
- Full stack (`research/data/gcd_ps/p1_fullstack.tsv`): each seed's netlist decoded from its own .bit with the PS7
  (fasm2net --ps7), prjxray SDF, fid primitives, a behavioural PS7 running the host sequence above over the 24
  vectors: seeds d,3-9 x SLOW_MAX/FAST_MIN: 24/24 ok, 0 err, 0 hang, fasm_equiv EQUIVALENT on all 16 runs; gate
  ANNOTATE_DONE with 0 SDF warnings on all 16. (0x7fffffff, 0x7ffffffe), the longest vector: 15.0 us mean
  (14.6-15.4) from i_ack to o_req at SLOW_MAX, 5.3 us (5.2-5.45) at FAST_MIN.
- Within-die scatter 1x (band 0.38 + region 0.16 + wire 0.126, the measured 8.5% median ring scatter; draw 1):
  8/8 seeds 24/24, EQUIVALENT (`research/data/gcd_ps/p1_scatter1x.tsv`; out0 margin on 6-9 +5.96..+7.41 ns).
  Log-normal 1.5x (region 0.24 + wire 0.189, draw 2), all 8 seeds: 24/24, EQUIVALENT, out0 margin +5.93..+9.07
  ns, no late change (`research/data/gcd_ps/p1_logn15.tsv`); draw 3, all 8 seeds: 24/24, out0 margin +6.19..+9.95 ns
  (`p1_logn15_draw3.tsv`). BQ#4 now has BQ#1's scatter coverage. Beyond it (draw 2): log-normal 2x 8/8 and 3x 8/8
  seeds 24/24 (out0 margin >= +5.07 ns), 5x on seed d 24/24 (`p1_logn2x.tsv`, `p1_logn3x.tsv`): no scatter level tried
  breaks this design (P1 keeps default lengths; the tightened R5 of #2/#3 fails at 1.5-2x).
- **Every vector the board run uses, pre-simulated on the formal target itself**: all 1000 of gcd_ps_vec1000.hex on
  the netlist decoded from gcd_ps_e6bb4aec.bit, full stack, SLOW_MAX and FAST_MIN: 1000/1000 ok, 0 err, 0 hang at
  both corners, out0 margin >= +12.0 / +4.1 ns, no late change; and at band 0.38 + 1x within-die scatter (the
  board-like point) 1000/1000, margin >= +7.3 ns (`research/data/gcd_ps/p1_vec1000_target.tsv`).
  So a board MISMATCH or TIMEOUT on any of them is a disagreement with this model, vector by vector.
- The harness can fail: the same netlist with two expected values corrupted gives ok=1 err=2.
- umux21 drives out0, and the PS reads O_DATA >= 2 synchronizer clocks after out0_req, so this harness cannot see
  an out0 bundling violation (umux21 cut to 1 link: still 24/24). Measured instead at the kernel boundary with an
  out0 bundling monitor (`research/data/gcd_ps/p1_out0_bundle_8seed.tsv`): P1 on all 8 seeds, SLOW_MAX mean +12.3 ns
  (worst +11.3, seed 5), FAST_MIN mean +4.2 ns (worst +3.98, seed 5) between the last out0_data change and out0_req,
  no late change; seed d with 64 vectors 64/64 at both corners, same margins; the monitor's negative control
  (umux21's data LUTs 20x slower) shows 23-24 late changes up to 10 ns after the request while the harness still
  says 24/24. On this bundle rule A over-charges: even 1 link measures +0.57 ns at FAST_MIN where rule A asks
  for 13. P1 is kept (a delay that is too long only costs time; this one is on the exit path, once per call).
- CDC (read in gcd_ps.v): STATUS.i_ack and STATUS.o_req reach the PS clock through 2-flop synchronizers; the
  kernel-facing request is a flop cleared asynchronously by the kernel's own i_ack (the pulse adapter), so a host
  holding CTRL.i_req for milliseconds over JTAG cannot wedge the kernel; A/B are written before the CTRL write that
  raises the request and stay unchanged until the result is read.

## 5. gcd_hw R5 sizes x0.75 + link fast fall -- the PROGRAM item 3 step; every full-stack run clean on 8 routes
Run after #3 passes (it is #3 with every matched delay ceil(0.75*n) links: research/data/gcd_hw_sizes_R5s75.vh, made
by research/tools/shrink_sizes.py from gcd_hw_sizes_R5.vh). Same rig, pads, v4 placement, BDC_LINK_FASTFALL=1.
Toolchain: nextpnr 9c732bc6303458df (cells/verify/toolchain.sh must pass). The gated routes are NEXTPNR_SEED 6, 7, 8, 9,
10, 11, 13, 14; build seed 6 (its md5s here: gcd_hw.sdf 39d30709, routed.json 72d6256d (not portable in general),
bit c1d9b764 (not reproducible)):

    cd cells
    NEXTPNR_SEED=6 BD_SIZES=../research/data/gcd_hw_sizes_R5s75.vh BDC_SELECT_PADS=$PWD/hw/gcd_hw_pads.json BD_RLOC=v4 BDC_LINK_FASTFALL=1 ./hw/build_hw.sh gcd_hw
    md5sum build/hw/gcd_hw/gcd_hw.sdf
    hw/board.sh python3 hw/gcd_measure.py --program
    sleep 60
    hw/board.sh python3 hw/gcd_measure.py; echo "exit $?"

Pass: the same PASS line and exit 0 as #1-#3. If the sdf md5 differs from 39d30709 the route is not the one gated here:
still a valid test of the recipe (8/8 seeds pass), but say so. Speed: gcd_measure.py's per-vector latency against #3's.
Full stack seed 6: vec 6 laps 35 (SLOW_MAX) / 95 (FAST_MIN) / 67 (combined worst case); the board's should fall
between the two corners.
What it would mean: PASS = the shrunk delays (25% off every matched delay) hold on silicon at this route; FAIL while #3
passes = a bundling margin the full stack mis-predicts at x0.75: send the full output; the first suspects are the
vectors whose loops run longest (6, 12, 13).
Evidence: research/data/item3/README.md, JOURNAL 2026-11-06/07. Rules A/E are informational under PROGRAM item 1 (the
sim is the gate). Seed 10's bits-vs-JSON check reads NOT_EQUIVALENT: four F7 inputs fed by $PACKER_GND_NET buffer LUTs
(constant 0 on both sides), the benign class seen on BQ#1 seed 8.

## 6. xorshift x0.5 on the kernel bench -- every matched delay ceil(0.5*n); 48/48 full-stack runs on 8 bench routes
PROGRAM item 3's xorshift step (8/8 soak routes, 1.42x worst case) rebuilt on the board's own top (cells/hw/
build_bench.sh, hw/gen_bench.py) and run through the full stack there, with its T3 base on the same seeds for the
speed comparison (research/data/xorshift_bench/results.tsv). The sizes are the soak files re-keyed for the bench
(research/data/xorshift_sizes_T3{,s50}_bench.vh: BD_SZ_UUT_ -> BD_SZ_BRIDGE_I_UDUT_; the unkeyed files are now refused
by build_bench.sh). Rule A fails 12-23 cells on every bench route of BOTH builds (the base too); under PROGRAM item 1
it is informational, so the build sets BD_SIZES_GATE=0 -- the full stack is the gate here. Toolchain: nextpnr
9c732bc6303458df (cells/verify/toolchain.sh must pass). From cells/:

    NEXTPNR_SEED=1 BD_DSP=1 BD_NO_TIGHTEN=1 BD_SIZES_GATE=0 BD_SIZES=../research/data/xorshift_sizes_T3s50_bench.vh ./hw/build_bench.sh xorshift
    md5sum build/hw/xorshift_bench_gen/xorshift_bench_gen.sdf      # c5b8ca02 = the route gated here
    cp build/hw/xorshift_bench_gen/xorshift_bench_gen.bit build/hw/xorshift_s50.bit
    NEXTPNR_SEED=1 BD_DSP=1 BD_NO_TIGHTEN=1 BD_SIZES_GATE=0 BD_SIZES=../research/data/xorshift_sizes_T3_bench.vh ./hw/build_bench.sh xorshift
    md5sum build/hw/xorshift_bench_gen/xorshift_bench_gen.sdf      # e3024283
    cp build/hw/xorshift_bench_gen/xorshift_bench_gen.bit build/hw/xorshift_t3.bit
    CLK=0x00100C00 BIT=build/hw/xorshift_s50.bit OUT=build/hw/xorshift_cost_s50.tsv hw/xorshift_cost.sh
    CLK=0x00100C00 BIT=build/hw/xorshift_t3.bit  OUT=build/hw/xorshift_cost_t3.tsv  hw/xorshift_cost.sh
    python3 ../research/tools/xorshift_bench_judge.py build/hw/xorshift_cost_s50.tsv build/hw/xorshift_cost_t3.tsv; echo "exit $?"

CLK=0x00100C00 (83.3 MHz) is the clock build_bench.sh closes the harness for; xorshift_cost.sh's default 0x00100A00
(100 MHz) is above it, and the full stack at 100 MHz SLOW_MAX showed the harness's latency register capturing a wrong
value (bit 7 dropped, 2 of 748 readings, one route) -- the kernel's answers were right. The judge reports ns.
Pass: the judge prints `=== PASS ... ===` and exits 0: both builds give the oracle's answer at all 17 round counts
(xorshift_cost.sh asserts each one and drops a point that fails). Checked both ways on synthetic files (a missing
point -> FAIL, exit 1). If an sdf md5 differs, the route is not the one gated here; still a test of the recipe, but say so.
Then the speed lines: per-round cost of each build, its place between the full stack's corners (the August kernels
sat at x = 0.21-0.23), and the ratio (predicted 1.47-1.49 on this route, 1.28-1.52 over 8; ~37 vs ~55 ns/round at
x = 0.21).
What it would mean: PASS = halving every matched delay is safe on silicon for this kernel and buys ~1.5x; x0.5 FAIL
with T3 PASS = a bundling margin the full stack mis-predicts at x0.5 (send both logs); both FAIL = the rig or the
re-keyed sizes, not x0.5.
Evidence: research/data/xorshift_bench/results.tsv (48 rows: bits vs JSON EQUIVALENT except 5 routes' single benign
GND-buffer F7/CARRY4 input, gate clean, 17/17 every run); research/data/item3/README.md (8 soak routes); JOURNAL 2026-11-07.

## 7. collatz64 x0.75 on the kernel bench -- every matched delay ceil(0.75*n); 24/24 full-stack runs on 8 bench routes
PROGRAM item 3's collatz64 step (8/8 soak routes, 1.18x) on the board's own top, with its T4 base on the same seeds
(research/data/collatz64_bench/results.tsv). Sizes re-keyed for the bench (research/data/collatz64_sizes_T4{,s75}
_bench.vh). Rule A fails 12-17 cells on every bench route of both builds (informational, PROGRAM item 1:
BD_SIZES_GATE=0). nextpnr 9c732bc6303458df. The T4 base on seed 4 could not be simulated: its bits leave a 5FF D mux
unconfigured (a nextpnr gap, JOURNAL 2026-11-08) -- any board build must show EQUIVALENT in fasm_equiv. From cells/:

    NEXTPNR_SEED=1 BD_DSP=1 BD_NO_TIGHTEN=1 BD_SIZES_GATE=0 BD_SIZES=../research/data/collatz64_sizes_T4s75_bench.vh ./hw/build_bench.sh collatz64
    md5sum build/hw/collatz64_bench_gen/collatz64_bench_gen.sdf    # 412bd505 = the route gated here
    CLK=0x00100C00 hw/loop_cost.sh collatz64 && cp build/hw/loop_cost_collatz64.tsv build/hw/lc_s75.tsv
    NEXTPNR_SEED=1 BD_DSP=1 BD_NO_TIGHTEN=1 BD_SIZES_GATE=0 BD_SIZES=../research/data/collatz64_sizes_T4_bench.vh ./hw/build_bench.sh collatz64
    md5sum build/hw/collatz64_bench_gen/collatz64_bench_gen.sdf    # ebb49f83
    CLK=0x00100C00 hw/loop_cost.sh collatz64 && cp build/hw/loop_cost_collatz64.tsv build/hw/lc_t4.tsv
    python3 ../research/tools/loop_cost_judge.py collatz64 build/hw/lc_s75.tsv build/hw/lc_t4.tsv; echo "exit $?"

Pass: `=== PASS ... ===`, exit 0 (both builds answered all 10 of loop_cost.sh's points; it asserts each and drops a
failing one). Checked both ways on synthetic files. Then the per-iteration ratio, predicted 1.17-1.19 on this route.
What it would mean: as #6 (xorshift), at a gentler shrink.

## 8. ipow x0.75 on the kernel bench -- every matched delay ceil(0.75*n); 48/48 full-stack runs on 8 good bench routes per build
PROGRAM item 3's ipow step (8/8 soak routes, 1.13x) on the board's own top, with its T9 base on the same seeds
(research/data/ipow_bench/results.tsv, NEXTPNR_SEED 1-9; sizes research/data/ipow_dsp1_sizes_T9{,s75}_bench.vh; rule A
6-17 cells per route on both builds, informational). Base seed 7 and x0.75 seed 9 are the F7-select bitstream defect
(wrong answers at every corner; the header's md5 rule keeps them off the board); the other 16 routes pass 17/17 at
max, min and worst. nextpnr 9c732bc6303458df. From cells/:

    NEXTPNR_SEED=1 BD_DSP=1 BD_NO_TIGHTEN=1 BD_SIZES_GATE=0 BD_SIZES=../research/data/ipow_dsp1_sizes_T9s75_bench.vh ./hw/build_bench.sh ipow
    md5sum build/hw/ipow_bench_gen/ipow_bench_gen.sdf    # 95a362ff = the route gated here
    CLK=0x00100C00 hw/loop_cost.sh ipow && cp build/hw/loop_cost_ipow.tsv build/hw/lc_ipow_s75.tsv
    NEXTPNR_SEED=1 BD_DSP=1 BD_NO_TIGHTEN=1 BD_SIZES_GATE=0 BD_SIZES=../research/data/ipow_dsp1_sizes_T9_bench.vh ./hw/build_bench.sh ipow
    md5sum build/hw/ipow_bench_gen/ipow_bench_gen.sdf    # b6f11872
    CLK=0x00100C00 hw/loop_cost.sh ipow && cp build/hw/loop_cost_ipow.tsv build/hw/lc_ipow_t9.tsv
    python3 ../research/tools/loop_cost_judge.py ipow build/hw/lc_ipow_s75.tsv build/hw/lc_ipow_t9.tsv; echo "exit $?"

Pass: `=== PASS ... ===`, exit 0 (all 11 of loop_cost.sh's ipow points answered by both builds). The ratio is
information: predicted 1.08-1.13 on this route (1.08-1.26 over 7 pairs; mean 1.16-1.18 by corner). Same meaning as #6/#7.

## 9. collatz per-cell sizes on the kernel bench -- 48/48 full-stack runs on 8 bench routes
**ON HOLD (2026-11-11).** These per-cell sizes shorten umux1/umux0 select paths: ulink_n14__0 18->11, ulink_n14__1 36->18 with SDELAY 3->1, and umux0 6->1. That is the class that failed collatz64 on one route at FAST_MIN (traced). Item 9 (#10) replaces it. This section's T3 build is still the base for #10.

PROGRAM item 3's collatz step (per-cell corner_audit sizes, 8/8 soak routes, 1.155x) on the board's own top, with its
T3 base on the same seeds (research/data/collatz_bench/results.tsv; sizes research/data/collatz_sizes_T3{,cs}_bench.vh;
rule A 4-9 cells per route on both builds, informational). nextpnr 9c732bc6303458df. From cells/:

    NEXTPNR_SEED=1 BD_DSP=1 BD_NO_TIGHTEN=1 BD_SIZES_GATE=0 BD_SIZES=../research/data/collatz_sizes_T3cs_bench.vh ./hw/build_bench.sh collatz
    md5sum build/hw/collatz_bench_gen/collatz_bench_gen.sdf    # 1ab39716 = the route gated here
    CLK=0x00100C00 hw/loop_cost.sh collatz && cp build/hw/loop_cost_collatz.tsv build/hw/lc_collatz_cs.tsv
    NEXTPNR_SEED=1 BD_DSP=1 BD_NO_TIGHTEN=1 BD_SIZES_GATE=0 BD_SIZES=../research/data/collatz_sizes_T3_bench.vh ./hw/build_bench.sh collatz
    md5sum build/hw/collatz_bench_gen/collatz_bench_gen.sdf    # 6134880a
    CLK=0x00100C00 hw/loop_cost.sh collatz && cp build/hw/loop_cost_collatz.tsv build/hw/lc_collatz_t3.tsv
    python3 ../research/tools/loop_cost_judge.py collatz build/hw/lc_collatz_cs.tsv build/hw/lc_collatz_t3.tsv; echo "exit $?"

Pass: `=== PASS ... ===`, exit 0 (all 9 of loop_cost.sh's collatz points on both builds). Ratio predicted 1.12-1.15 on
this route (1.12-1.33 over 8; mean 1.19-1.21 by corner).

## 10. collatz BDC_CONST_DATA=1 + select-safe per-cell sizes on the kernel bench -- 24/24 full-stack runs on 8 bench routes
collatz's 3n+1 and n>>1 shifted by a constant that arrived as a data channel, which made them barrel shifters.
bdc/emit.py BDC_CONST_DATA=1 reads that channel's data as the literal it always carries; the channel, its link and
its handshake stay. Sizes are research/data/collatz_sizes_T3cdb.vh: corner_audit's per-cell proposal, with every mux
delay and every linked select channel (ulink_n14__0, ulink_n14__1, ulink_n_index_11) at max(proposal, T3). The
first version (T3cd) shortened those, the class that failed collatz64 on one route (JOURNAL 2026-11-11); it was
withdrawn. Bench top: research/data/collatz_cdb_bench/results.tsv, 24/24, decodes EQUIVALENT except seeds 4 and 8
(benign GND-buffer kind, checked). The T3 base is #9's second build. nextpnr 9c732bc6303458df. From cells/, on a
checkout with BDC_CONST_DATA (83cd6c77 or later):

    BDC_CONST_DATA=1 NEXTPNR_SEED=1 BD_DSP=1 BD_NO_TIGHTEN=1 BD_SIZES_GATE=0 BD_SIZES=../research/data/collatz_sizes_T3cdb_bench.vh ./hw/build_bench.sh collatz
    grep -c "<< 32'h1" build/gen/collatz_kernel_bench.v    # must be >= 1: the flag took effect
    md5sum build/hw/collatz_bench_gen/collatz_bench_gen.sdf    # a7882dfa = the route gated here
    CLK=0x00100C00 hw/loop_cost.sh collatz && cp build/hw/loop_cost_collatz.tsv build/hw/lc_collatz_cd.tsv
    (T3 base: #9's commands for lc_collatz_t3.tsv, sdf 6134880a, if not already run)
    python3 ../research/tools/loop_cost_judge.py collatz build/hw/lc_collatz_cd.tsv build/hw/lc_collatz_t3.tsv; echo "exit $?"

Pass: `=== PASS ... ===`, exit 0 (all 9 of loop_cost.sh's collatz points on both builds). Ratio predicted 1.15-1.17 on
this route (1.13-1.25 over 8).

## 11. ipow BDC_CONST_DATA=1 + per-cell sizes on the kernel bench -- 24/24 full-stack runs on 8 bench routes
**WITHDRAWN (2026-11-11).** The commands below are the held T9cdd version. They shorten ipow's select links (ulink_n17__*, ulink_n_index_15) and its mux delays. Re-gated select-safe (ipow_dsp1_sizes_T9cde, max(candidate, T9)), the build passes 24/24 on 8 bench routes, all EQUIVALENT. But it is no faster than item 7 (x0.75): 0.99-1.02x by corner. Kept for the record; not to be run.

**ON HOLD (2026-11-11).** The collatz64 build made the same way (BDC_CONST_DATA + corner_audit sizes) failed one bench route at FAST_MIN. The cause, traced: umux1's select link, shortened by corner_audit from 19 to 10 links, let a new token into the step counter inside its hold window. This item's sizes shorten the same select links: ulink_n14__0/n14__1/n_index_11 here, ulink_n17__*/n_index_15 for ipow. It passed 8 routes, but that hazard is route-dependent. It is being re-gated with every select link and mux delay kept at max(candidate, base) (`*_T3cdb` / `*_T9cde`). Do not run it until it is replaced.

ipow's ushrsi0 (`e >>= 1`) shifted by a constant 1 that arrived as a data channel, so it was a 32-bit barrel shifter
(and the home of the 76 constant-select F7 muxes behind the F7-select bitstream defect; the flag's routes have none).
Soak top: ipow_dsp1_sizes_T9cdd.vh 24/24 on 8 routes, 8/8 EQUIVALENT, 1.26-1.29x over T9. corner_audit's own
candidate (T9cd, umux3 1) FAILS: once the exit decision is fast, umux3's select arrives before the result and 1 link
does not cover the result's latch-to-mux path (traced, JOURNAL 2026-11-09); T9cdd keeps umux3 at T9's 4. Bench top:
research/data/ipow_cd_bench/results.tsv (sizes research/data/ipow_dsp1_sizes_T9cdd_bench.vh; rule A 12-19 cells per
route, informational; seeds 1 and 5 decode NOT_EQUIVALENT of the benign GND-buffer kind only). The T9 base is #8's
second build. nextpnr 9c732bc6303458df. From cells/, on a checkout with BDC_CONST_DATA (83cd6c77 or later):

    BDC_CONST_DATA=1 NEXTPNR_SEED=1 BD_DSP=1 BD_NO_TIGHTEN=1 BD_SIZES_GATE=0 BD_SIZES=../research/data/ipow_dsp1_sizes_T9cdd_bench.vh ./hw/build_bench.sh ipow
    grep -c ">>> 32'h1" build/gen/ipow_kernel_bench.v    # must be >= 1: the flag took effect
    md5sum build/hw/ipow_bench_gen/ipow_bench_gen.sdf    # f0af6ff8 = the route gated here
    CLK=0x00100C00 hw/loop_cost.sh ipow && cp build/hw/loop_cost_ipow.tsv build/hw/lc_ipow_cd.tsv
    (T9 base: #8's commands for lc_ipow_t9.tsv, sdf b6f11872, if not already run)
    python3 ../research/tools/loop_cost_judge.py ipow build/hw/lc_ipow_cd.tsv build/hw/lc_ipow_t9.tsv; echo "exit $?"

Pass: `=== PASS ... ===`, exit 0 (all 11 of loop_cost.sh's ipow points on both builds). Ratio predicted 1.20-1.22 on
this route (1.20-1.31 over 7 pairs; mean 1.24-1.27 by corner).

## 12. xorshift x0.5 + second latch (BDC_LINK_DEPTHS=ulink_n_trueResult_8=2, BDC_MERGE_OUT_LINK=ucontrol_merge0)
The owner's second-latch lead (research/data/itercost/second_latch): an extra latch at the two handshake couplings
that set the iteration's critical cycle. Measured on the full stack: 1.25-1.27x per round over x0.5 on 8 bench
routes; soak-top gate 24/24, 8/8 EQUIVALENT. Both knobs are measurement options in bdc/emit.py (off by default); the
two new stages keep bdc's default delays (unsized, long side). nextpnr 9c732bc6303458df. From cells/, on a checkout
with BDC_MERGE_OUT_LINK (5a4176cd or later):

    BDC_LINK_DEPTHS=ulink_n_trueResult_8=2 BDC_MERGE_OUT_LINK=ucontrol_merge0 NEXTPNR_SEED=1 BD_DSP=1 BD_NO_TIGHTEN=1 BD_SIZES_GATE=0 BD_SIZES=../research/data/xorshift_sizes_T3s50_bench.vh ./hw/build_bench.sh xorshift
    grep -c ucontrol_merge0_olink build/gen/xorshift_kernel_bench.v    # must be 1: the knobs took effect
    md5sum build/hw/xorshift_bench_gen/xorshift_bench_gen.sdf    # 1e51be7e = the route gated here
    CLK=0x00100C00 hw/loop_cost.sh xorshift && cp build/hw/loop_cost_xorshift.tsv build/hw/lc_xor_p8mo.tsv
    NEXTPNR_SEED=1 BD_DSP=1 BD_NO_TIGHTEN=1 BD_SIZES_GATE=0 BD_SIZES=../research/data/xorshift_sizes_T3s50_bench.vh ./hw/build_bench.sh xorshift
    md5sum build/hw/xorshift_bench_gen/xorshift_bench_gen.sdf    # c5b8ca02 (item 4's x0.5 route)
    CLK=0x00100C00 hw/loop_cost.sh xorshift && cp build/hw/loop_cost_xorshift.tsv build/hw/lc_xor_s50.tsv
    python3 ../research/tools/loop_cost_judge.py xorshift build/hw/lc_xor_p8mo.tsv build/hw/lc_xor_s50.tsv; echo "exit $?"

Pass: `=== PASS ... ===`, exit 0 (all 9 of loop_cost.sh's xorshift points on both builds). CLK=0x00100C00 (83.3 MHz)
matters here: at 100 MHz this route's harness operand register misses timing at the slow corner (traced, JOURNAL
2026-11-10). Ratio predicted 1.23-1.27 on this route (1.18-1.36 over 8).

## 13. collatz64 BDC_CONST_DATA=1 + select-safe per-cell sizes on the kernel bench -- 24/24 on 8 bench routes
The same change as #10 on the 64-bit kernel: two 64-bit barrel shifters removed. Sizes are research/data/collatz64_sizes_T4cdb.vh: corner_audit's per-cell proposal over 4 soak routes, with every mux delay and select link (ulink_n14__0/n14__1/n_index_11) at max(proposal, T4).
- Soak top: T4cd 24/24 and 8/8 EQUIVALENT, 1.23-1.24x.
- Bench top: T4cd was 23/24, and the failure traced to umux1's shortened select link; T4cdb is 24/24.
- Results: research/data/collatz64_cdb_bench/results.tsv. Seed 5 decodes NOT_EQUIVALENT of the benign GND-buffer kind (checked).
- The T4 base is #7's second build. nextpnr 9c732bc6303458df.

From cells/:

    BDC_CONST_DATA=1 NEXTPNR_SEED=1 BD_DSP=1 BD_NO_TIGHTEN=1 BD_SIZES_GATE=0 BD_SIZES=../research/data/collatz64_sizes_T4cdb_bench.vh ./hw/build_bench.sh collatz64
    grep -c "<< 64'h1" build/gen/collatz64_kernel_bench.v    # must be >= 1
    md5sum build/hw/collatz64_bench_gen/collatz64_bench_gen.sdf    # b883dcb5 = the route gated here
    CLK=0x00100C00 hw/loop_cost.sh collatz64 && cp build/hw/loop_cost_collatz64.tsv build/hw/lc_cd.tsv
    (T4 base: #7's commands for lc_t4.tsv, sdf ebb49f83, if not already run)
    python3 ../research/tools/loop_cost_judge.py collatz64 build/hw/lc_cd.tsv build/hw/lc_t4.tsv; echo "exit $?"

Pass: `=== PASS ... ===`, exit 0 (all 10 of loop_cost.sh's collatz64 points on both builds). Ratio predicted 1.15-1.17
on this route (1.14-1.35 over 7 pairs).


## 14. ipow x0.75 + BDC_LINK_FASTFALL=1 + BDC_MERGE_OUT_LINK=ucontrol_merge0 on the kernel bench -- 24/24 on 8 bench routes
The PROGRAM FIRST item's step 4 for ipow: research/tools/eventgraph/search.py, run on the timed event graph of item 7's
routes, picked these two existing bdc knobs on every seed (predicted 46.09 / 44.92 / 45.06 / 44.08 ns per iteration;
measured on the itercost stack 46.84 / 45.02 / 46.04 / 45.24, i.e. 1.185 / 1.152 / 1.179 / 1.199x over x0.75).
- Full gate (research/tools/eventgraph/bench_gate.sh; research/data/eventgraph/gate/): seeds 1-6, 8, 9 x SLOW_MAX /
  FAST_MIN / worst (chains 0.21, CARRY4/F7F8/FF 1, rest 0.288, + M) -> 24/24 PASS 17/17 (b = 3 at e = 2^k-1 for 11 k, and
  6 mixed-sign vectors; oracle from kernels/ipow/ipow.c). Seeds 5, 6, 9 decode NOT_EQUIVALENT of the benign GND-buffer
  F7/CARRY4 kinds (checked). Seed 7 excluded: its bitstream leaves a constant-D harness flop without BFFMUX (the nextpnr
  gap; research/tools/ffmux_scan.py).
- Sizes are item 7's (ipow_dsp1_sizes_T9s75_bench.vh); the new link keeps bdc's defaults (SELECT_PAD 4 / ACK_PAD 6).
  nextpnr 9c732bc6303458df. From cells/:

    BDC_LINK_FASTFALL=1 BDC_MERGE_OUT_LINK=ucontrol_merge0 NEXTPNR_SEED=1 BD_DSP=1 BD_NO_TIGHTEN=1 BD_SIZES_GATE=0 BD_SIZES=../research/data/ipow_dsp1_sizes_T9s75_bench.vh ./hw/build_bench.sh ipow
    grep -c ucontrol_merge0_olink build/gen/ipow_kernel_bench.v    # must be 1: the knob took effect
    md5sum build/hw/ipow_bench_gen/ipow_bench_gen.sdf    # e5000e23 = the route gated here
    python3 ../research/tools/ffmux_scan.py build/hw/ipow_bench_gen/ipow_bench_gen.fasm; echo "exit $?"   # must be 0
    CLK=0x00100C00 hw/loop_cost.sh ipow && cp build/hw/loop_cost_ipow.tsv build/hw/lc_ipow_fm.tsv
    NEXTPNR_SEED=1 BD_DSP=1 BD_NO_TIGHTEN=1 BD_SIZES_GATE=0 BD_SIZES=../research/data/ipow_dsp1_sizes_T9s75_bench.vh ./hw/build_bench.sh ipow
    md5sum build/hw/ipow_bench_gen/ipow_bench_gen.sdf    # 95a362ff (item 7's route)
    CLK=0x00100C00 hw/loop_cost.sh ipow && cp build/hw/loop_cost_ipow.tsv build/hw/lc_ipow_s75.tsv
    python3 ../research/tools/loop_cost_judge.py ipow build/hw/lc_ipow_fm.tsv build/hw/lc_ipow_s75.tsv; echo "exit $?"

Pass: `=== PASS ... ===`, exit 0 (all 11 of loop_cost.sh's ipow points on both builds give the oracle's answer). Ratio
predicted 1.18-1.19 on this route. What it would mean: PASS with the ratio = fast fall and the merge-output latch are
safe on silicon and the event graph's choice carries; FAIL of the new build only = fast fall (RFAST) or the extra
latch has a margin the full stack does not see (send both logs).


## 15. xorshift x0.5 + BDC_LINK_DEPTHS=ulink_n_trueResult_8=2 + BDC_MERGE_OUT_LINK=ucontrol_merge0 + BDC_LINK_FASTFALL=1 -- 24/24 on 8 bench routes
Item 11's two latches plus link fast fall: the set research/tools/eventgraph/search.py picks on all five x0.5 base
graphs (research/data/eventgraph). Itercost-stack period per iteration, seeds 1, 3-9: 29.14 / 29.54 / 32.42 / 28.46 /
29.14 / 30.28 / 31.10 / 29.86 ns (mean 30.0; x0.5 39.5, item 11's p8mo 31.8 on seeds 1-4).
- Full gate (bench_gate.sh, 17 vectors, oracle from kernels/xorshift/xorshift.c incl. 200 and 1000 rounds): seeds 1, 3-9
  x SLOW_MAX / FAST_MIN / worst+M -> 24/24 PASS 17/17; 7/8 EQUIVALENT, seed 1 the benign GND-buffer F7 kind (checked).
  Seed 2 excluded: AFF without AFFMUX (the nextpnr constant-D flop gap; ffmux_scan.py).
- New stages keep bdc's defaults (inner SDELAY 3, merge link SELECT_PAD 4 / ACK_PAD 6). nextpnr 9c732bc6303458df.
  From cells/:

    BDC_LINK_DEPTHS=ulink_n_trueResult_8=2 BDC_MERGE_OUT_LINK=ucontrol_merge0 BDC_LINK_FASTFALL=1 NEXTPNR_SEED=1 BD_DSP=1 BD_NO_TIGHTEN=1 BD_SIZES_GATE=0 BD_SIZES=../research/data/xorshift_sizes_T3s50_bench.vh ./hw/build_bench.sh xorshift
    grep -c ucontrol_merge0_olink build/gen/xorshift_kernel_bench.v    # must be 1
    grep -c "RFAST(1)" build/gen/xorshift_kernel_bench.v               # must be 8: fast fall took effect
    md5sum build/hw/xorshift_bench_gen/xorshift_bench_gen.sdf    # 169ce4d6 = the route gated here
    python3 ../research/tools/ffmux_scan.py build/hw/xorshift_bench_gen/xorshift_bench_gen.fasm; echo "exit $?"   # must be 0
    CLK=0x00100C00 hw/loop_cost.sh xorshift && cp build/hw/loop_cost_xorshift.tsv build/hw/lc_xor_pmf.tsv
    (x0.5 base: #12's commands for lc_xor_s50.tsv, sdf c5b8ca02, if not already run)
    python3 ../research/tools/loop_cost_judge.py xorshift build/hw/lc_xor_pmf.tsv build/hw/lc_xor_s50.tsv; echo "exit $?"

Pass: `=== PASS ... ===`, exit 0. Ratio predicted 1.33-1.35 on this route. Run item 11 (#12) too if the board time
allows: pmf / p8mo isolates fast fall (predicted 1.07 on seed 1).


## 16. collatz BDC_CONST_DATA=1 + T3cdb sizes + BDC_LINK_FASTFALL=1 + BDC_MERGE_OUT_LINK=ucontrol_merge0 -- 24/24 on 8 bench routes
Item 9's design with the two knobs research/tools/eventgraph/search.py picks on all four of its base graphs (predicted
1.19x; measured on the itercost stack, seeds 1-8: 1.132 / 1.164 / 1.231 / 1.150 / 1.174 / 1.210 / 1.157 / 1.126, mean
1.17x; periods 56.3-60.7 ns against 67.1-69.5).
- Full gate (bench_gate.sh, 13 vectors: n = 27, 97, 871, 6171, 703 and 2^k; oracle from kernels/collatz/collatz.c):
  seeds 1-8 x SLOW_MAX / FAST_MIN / worst+M -> 24/24 PASS 13/13; 7/8 EQUIVALENT, seed 8 the benign GND-buffer F7 kind
  (checked); ffmux_scan.py clean on all 8. The select paths keep item 9's (select-safe) sizes; fast fall acts on link
  rdlys and 2-input mux udlys only (the rising edges keep the full matched delays).
- nextpnr 9c732bc6303458df. From cells/:

    BDC_CONST_DATA=1 BDC_LINK_FASTFALL=1 BDC_MERGE_OUT_LINK=ucontrol_merge0 NEXTPNR_SEED=1 BD_DSP=1 BD_NO_TIGHTEN=1 BD_SIZES_GATE=0 BD_SIZES=../research/data/collatz_sizes_T3cdb_bench.vh ./hw/build_bench.sh collatz
    grep -c ucontrol_merge0_olink build/gen/collatz_kernel_bench.v    # must be 1
    md5sum build/hw/collatz_bench_gen/collatz_bench_gen.sdf    # e20325f3 = the route gated here
    python3 ../research/tools/ffmux_scan.py build/hw/collatz_bench_gen/collatz_bench_gen.fasm; echo "exit $?"   # must be 0
    CLK=0x00100C00 hw/loop_cost.sh collatz && cp build/hw/loop_cost_collatz.tsv build/hw/lc_col_fm.tsv
    BDC_CONST_DATA=1 NEXTPNR_SEED=1 BD_DSP=1 BD_NO_TIGHTEN=1 BD_SIZES_GATE=0 BD_SIZES=../research/data/collatz_sizes_T3cdb_bench.vh ./hw/build_bench.sh collatz
    md5sum build/hw/collatz_bench_gen/collatz_bench_gen.sdf    # a7882dfa (item 9's route)
    CLK=0x00100C00 hw/loop_cost.sh collatz && cp build/hw/loop_cost_collatz.tsv build/hw/lc_col_cdb.tsv
    python3 ../research/tools/loop_cost_judge.py collatz build/hw/lc_col_fm.tsv build/hw/lc_col_cdb.tsv; echo "exit $?"

Pass: `=== PASS ... ===`, exit 0. Ratio predicted 1.13 on this route (1.13-1.23 over 8).


## 17. collatz64 BDC_CONST_DATA=1 + T4cdb + BDC_LINK_FASTFALL=1 + BDC_MERGE_OUT_LINK=ucontrol_merge0 -- 24/24 on 8 bench routes
Item 12's design with the two knobs research/tools/eventgraph/search.py picks on its base graphs (predicted 1.15-1.17x;
itercost periods seeds 1, 2, 4-9: 54.85 / 56.16 / 57.54 / 57.33 / 54.99 / 57.14 / 55.65 / 58.05 ns against item 12's
60.8-66.1).
- Full gate (bench_gate.sh, 14 vectors, n up to 63728127 = 949 steps, oracle from kernels/collatz/collatz.c): seeds 1,
  2, 4-9 x SLOW_MAX / FAST_MIN / worst+M -> 24/24 PASS 14/14; 6/8 EQUIVALENT, seeds 5 and 9 the benign GND-buffer F7
  kind (checked). Seed 3 excluded: C5FF without C5FFMUX (the nextpnr constant-D flop gap; ffmux_scan.py).
- nextpnr 9c732bc6303458df. From cells/:

    BDC_CONST_DATA=1 BDC_LINK_FASTFALL=1 BDC_MERGE_OUT_LINK=ucontrol_merge0 NEXTPNR_SEED=1 BD_DSP=1 BD_NO_TIGHTEN=1 BD_SIZES_GATE=0 BD_SIZES=../research/data/collatz64_sizes_T4cdb_bench.vh ./hw/build_bench.sh collatz64
    grep -c ucontrol_merge0_olink build/gen/collatz64_kernel_bench.v    # must be 1
    md5sum build/hw/collatz64_bench_gen/collatz64_bench_gen.sdf    # 2c06cd36 = the route gated here
    python3 ../research/tools/ffmux_scan.py build/hw/collatz64_bench_gen/collatz64_bench_gen.fasm; echo "exit $?"   # must be 0
    CLK=0x00100C00 hw/loop_cost.sh collatz64 && cp build/hw/loop_cost_collatz64.tsv build/hw/lc_c64_fm.tsv
    (item 12's base: #13's commands for lc_cd.tsv, sdf b883dcb5, if not already run)
    python3 ../research/tools/loop_cost_judge.py collatz64 build/hw/lc_c64_fm.tsv build/hw/lc_cd.tsv; echo "exit $?"

Pass: `=== PASS ... ===`, exit 0. Ratio predicted ~1.20 on this route.

## 18. xorshift item 14 + BDC_MERGE_RES_LINK + BDC_RING_COUNT_OLINKS + BDC_FORK_OUT_LINK=n11__0 -- 24/24 on 8 bench routes
The 15 ns lead's levers 1-3 (research/data/fifteen/README.md): a latch on the result branch of the merge-output fork, the
ring floor counting the merge's new latches (the counter ring's 3-stage pipe becomes one stage), and a latch on the
rounds fork's steer branch. Each found by the timed event graph: both rings closed through a fork whose acknowledge waited
on a loop steer that waits for the loop compare. Itercost periods seeds 1, 3-9: 19.86 / 20.64 / 20.91 / 21.36 / 19.58 /
21.36 / 20.39 / 20.70 ns (mean 20.60; item 14 30.0, x0.5 39.5).
- Full gate (bench_gate.sh, 17 vectors incl. 200 and 1000 rounds, oracle from kernels/xorshift/xorshift.c): seeds 1, 3-9
  x SLOW_MAX / FAST_MIN / worst+M -> 24/24 PASS 17/17; 7/8 EQUIVALENT, seed 6 the benign GND-buffer F7 kind (checked);
  ffmux_scan clean on all 8. The three knobs are opt-in (default output byte-identical on all six kernels).
- nextpnr 9c732bc6303458df. From cells/, on a checkout with the three knobs (922fca2b and later):

    BDC_LINK_DEPTHS=ulink_n_trueResult_8=2 BDC_MERGE_OUT_LINK=ucontrol_merge0 BDC_LINK_FASTFALL=1 BDC_MERGE_RES_LINK=ucontrol_merge0 BDC_RING_COUNT_OLINKS=1 BDC_FORK_OUT_LINK=n11__0 NEXTPNR_SEED=1 BD_DSP=1 BD_NO_TIGHTEN=1 BD_SIZES_GATE=0 BD_SIZES=../research/data/xorshift_sizes_T3s50_bench.vh ./hw/build_bench.sh xorshift
    grep -c "ucontrol_merge0_rlink\|ulink_n11__0_folink" build/gen/xorshift_kernel_bench.v    # must be 2 (instances)
    md5sum build/hw/xorshift_bench_gen/xorshift_bench_gen.sdf    # e88b0712 = the route gated here
    python3 ../research/tools/ffmux_scan.py build/hw/xorshift_bench_gen/xorshift_bench_gen.fasm; echo "exit $?"   # must be 0
    CLK=0x00100C00 hw/loop_cost.sh xorshift && cp build/hw/loop_cost_xorshift.tsv build/hw/lc_xor_l3.tsv
    (x0.5 base: #12's commands for lc_xor_s50.tsv, sdf c5b8ca02, if not already run)
    python3 ../research/tools/loop_cost_judge.py xorshift build/hw/lc_xor_l3.tsv build/hw/lc_xor_s50.tsv; echo "exit $?"

Pass: `=== PASS ... ===`, exit 0. Ratio predicted ~1.97 over x0.5 on this route (1.85-1.97 over 8). If board time
allows, also run item 14 (#15): l3 / item 14 isolates the three new latches (predicted 1.47 on seed 1).


## 19. xorshift item 17 + BDC_NO_LINK=ulink_n30__1 -- 24/24 on 8 bench routes
**ON HOLD 2026-11-13** (see list item 18): rule E -4.65 ns raw at ucond_br6 on this route (sdf c6519c91) at the nominal
SDF; the gate cannot exercise long counter carries. Kept for the record.
Lever 5 of research/data/fifteen: without the rule-1 (measurability) link between the i+1 adder and the compare, the
compare reads the adder's output directly. ring_depths() still enforces every ring's floor (nothing else changed in the
emitted kernel). tighten.py loses that start point; the full gate decided correctness instead. Itercost periods seeds 1,
3-9: 18.45 / 17.64 / 18.71 / 20.15 / 18.72 / 17.37 / 17.95 / 20.53 ns (mean 18.69; item 17 20.60, item 14 30.0).
- Full gate (bench_gate.sh, 17 vectors incl. 200 and 1000 rounds): seeds 1, 3-9 x SLOW_MAX / FAST_MIN / worst+M ->
  24/24 PASS 17/17; 6/8 EQUIVALENT, seeds 3 and 6 the benign GND-buffer F7 kind (checked); ffmux_scan clean.
- nextpnr 9c732bc6303458df. From cells/, on a checkout with BDC_NO_LINK (7d9af285 or later):

    BDC_LINK_DEPTHS=ulink_n_trueResult_8=2 BDC_MERGE_OUT_LINK=ucontrol_merge0 BDC_LINK_FASTFALL=1 BDC_MERGE_RES_LINK=ucontrol_merge0 BDC_RING_COUNT_OLINKS=1 BDC_FORK_OUT_LINK=n11__0 BDC_NO_LINK=ulink_n30__1 NEXTPNR_SEED=1 BD_DSP=1 BD_NO_TIGHTEN=1 BD_SIZES_GATE=0 BD_SIZES=../research/data/xorshift_sizes_T3s50_bench.vh ./hw/build_bench.sh xorshift
    grep -c "ulink_n30__1 (" build/gen/xorshift_kernel_bench.v    # must be 0: the link is gone
    md5sum build/hw/xorshift_bench_gen/xorshift_bench_gen.sdf    # c6519c91 = the route gated here
    python3 ../research/tools/ffmux_scan.py build/hw/xorshift_bench_gen/xorshift_bench_gen.fasm; echo "exit $?"   # must be 0
    CLK=0x00100C00 hw/loop_cost.sh xorshift && cp build/hw/loop_cost_xorshift.tsv build/hw/lc_xor_l5.tsv
    (x0.5 base: #12's commands for lc_xor_s50.tsv, sdf c5b8ca02, if not already run)
    python3 ../research/tools/loop_cost_judge.py xorshift build/hw/lc_xor_l5.tsv build/hw/lc_xor_s50.tsv; echo "exit $?"

Pass: `=== PASS ... ===`, exit 0. Ratio predicted ~2.12 over x0.5 on this route. What it would mean: PASS = the
measurability link is not needed for correctness on silicon either; FAIL with item 17 passing = it was (send both logs).


## 20. ipow x0.75 + BDC_LINK_FASTFALL=1 + BDC_MERGE_OUT_LINK + BDC_MERGE_RES_LINK=ucontrol_merge0 -- 24/24 on 8 bench routes
Item 13 plus the result-branch latch (research/data/fifteen, lever 1): the merge-output fork's acknowledge no longer
waits for the loop-control join. Itercost periods seeds 1-8: 39.78 / 39.97 / 38.78 / 38.07 / 37.96 / 39.74 / 38.22 /
40.62 ns, mean 39.14 (item 13 ~45.8: 1.17x; predicted 1.16-1.21x per seed).
- Full gate (bench_gate.sh, 17 vectors, oracle from kernels/ipow/ipow.c): seeds 1-8 x SLOW_MAX / FAST_MIN / worst+M ->
  24/24 PASS 17/17; 4/8 EQUIVALENT, seeds 3, 4, 6, 7 the benign GND-buffer F7/CARRY4 kinds; ffmux_scan clean.
- nextpnr 9c732bc6303458df. From cells/, on a checkout with BDC_MERGE_RES_LINK (922fca2b or later):

    BDC_MERGE_OUT_LINK=ucontrol_merge0 BDC_LINK_FASTFALL=1 BDC_MERGE_RES_LINK=ucontrol_merge0 NEXTPNR_SEED=1 BD_DSP=1 BD_NO_TIGHTEN=1 BD_SIZES_GATE=0 BD_SIZES=../research/data/ipow_dsp1_sizes_T9s75_bench.vh ./hw/build_bench.sh ipow
    grep -c "ucontrol_merge0_rlink (" build/gen/ipow_kernel_bench.v    # must be 1
    md5sum build/hw/ipow_bench_gen/ipow_bench_gen.sdf    # a6a2951b = the route gated here
    python3 ../research/tools/ffmux_scan.py build/hw/ipow_bench_gen/ipow_bench_gen.fasm; echo "exit $?"   # must be 0
    CLK=0x00100C00 hw/loop_cost.sh ipow && cp build/hw/loop_cost_ipow.tsv build/hw/lc_ipow_r.tsv
    (item 13: #14's commands for lc_ipow_fm.tsv, sdf e5000e23, if not already run)
    python3 ../research/tools/loop_cost_judge.py ipow build/hw/lc_ipow_r.tsv build/hw/lc_ipow_fm.tsv; echo "exit $?"

Pass: `=== PASS ... ===`, exit 0. Ratio predicted ~1.18 on this route.


## 21. collatz item 15 + BDC_MERGE_RES_LINK=ucontrol_merge0 -- 24/24 on 8 bench routes
Item 15 plus the result-branch latch (research/data/fifteen, lever 1). Itercost periods seeds 1-8: 47.56 / 47.84 /
48.10 / 48.47 / 49.08 / 49.17 / 49.17 / 51.46 ns, mean 48.86 (item 15 58.49: 1.20x). Dynamatic 14.05.
- Full gate (bench_gate.sh, 13 vectors, oracle from kernels/collatz/collatz.c): seeds 1-8 x SLOW_MAX / FAST_MIN /
  worst+M -> 24/24 PASS 13/13; 5/8 EQUIVALENT, seeds 3, 7, 8 the benign GND-buffer F7 kind; ffmux_scan clean.
- nextpnr 9c732bc6303458df. From cells/, on a checkout with BDC_MERGE_RES_LINK (922fca2b or later):

    BDC_CONST_DATA=1 BDC_MERGE_OUT_LINK=ucontrol_merge0 BDC_LINK_FASTFALL=1 BDC_MERGE_RES_LINK=ucontrol_merge0 NEXTPNR_SEED=1 BD_DSP=1 BD_NO_TIGHTEN=1 BD_SIZES_GATE=0 BD_SIZES=../research/data/collatz_sizes_T3cdb_bench.vh ./hw/build_bench.sh collatz
    grep -c "ucontrol_merge0_rlink (" build/gen/collatz_kernel_bench.v    # must be 1
    md5sum build/hw/collatz_bench_gen/collatz_bench_gen.sdf    # 44536c3c = the route gated here
    python3 ../research/tools/ffmux_scan.py build/hw/collatz_bench_gen/collatz_bench_gen.fasm; echo "exit $?"   # must be 0
    CLK=0x00100C00 hw/loop_cost.sh collatz && cp build/hw/loop_cost_collatz.tsv build/hw/lc_col_r.tsv
    (item 15: #16's commands for lc_col_fm.tsv, sdf e20325f3, if not already run)
    python3 ../research/tools/loop_cost_judge.py collatz build/hw/lc_col_r.tsv build/hw/lc_col_fm.tsv; echo "exit $?"

Pass: `=== PASS ... ===`, exit 0. Ratio predicted ~1.25 on this route.


## 22. collatz64 item 16 + BDC_MERGE_RES_LINK=ucontrol_merge0 -- 24/24 on 8 bench routes
Item 16 plus the result-branch latch (research/data/fifteen, lever 1). Itercost periods seeds 1, 2, 4-9: 46.95 / 46.37 /
46.01 / 47.75 / 46.88 / 51.23 / 47.98 / 47.95 ns, mean 47.64 (item 16 56.46: 1.19x). Dynamatic 17.84.
- Full gate (bench_gate.sh, 14 vectors up to 949 steps): seeds 1, 2, 4-9 x SLOW_MAX / FAST_MIN / worst+M -> 24/24 PASS
  14/14; 6/8 EQUIVALENT, seeds 5 and 9 the benign GND-buffer CARRY4/F7 kinds; ffmux_scan clean. (Seed 3 is excluded for
  every collatz64 build of this family: item 16's seed 3 route had the C5FF gap.)
- nextpnr 9c732bc6303458df. From cells/, on a checkout with BDC_MERGE_RES_LINK (922fca2b or later):

    BDC_CONST_DATA=1 BDC_MERGE_OUT_LINK=ucontrol_merge0 BDC_LINK_FASTFALL=1 BDC_MERGE_RES_LINK=ucontrol_merge0 NEXTPNR_SEED=1 BD_DSP=1 BD_NO_TIGHTEN=1 BD_SIZES_GATE=0 BD_SIZES=../research/data/collatz64_sizes_T4cdb_bench.vh ./hw/build_bench.sh collatz64
    grep -c "ucontrol_merge0_rlink (" build/gen/collatz64_kernel_bench.v    # must be 1
    md5sum build/hw/collatz64_bench_gen/collatz64_bench_gen.sdf    # 29655e86 = the route gated here
    python3 ../research/tools/ffmux_scan.py build/hw/collatz64_bench_gen/collatz64_bench_gen.fasm; echo "exit $?"   # must be 0
    CLK=0x00100C00 hw/loop_cost.sh collatz64 && cp build/hw/loop_cost_collatz64.tsv build/hw/lc_c64_r.tsv
    (item 16: #17's commands for lc_c64_fm.tsv, sdf 2c06cd36, if not already run)
    python3 ../research/tools/loop_cost_judge.py collatz64 build/hw/lc_c64_r.tsv build/hw/lc_c64_fm.tsv; echo "exit $?"

Pass: `=== PASS ... ===`, exit 0. Ratio predicted ~1.17 on this route.

## 23. collatz item 20 + BDC_NO_LINK=ulink_n28__1 + per-cell full-range sizes (T3cdb_nl2) -- 81/81 gate, static clean, 28 routes
research/data/fifteen (2026-11-14). The rule-1 link between uselect0 and ucmpi2 removed (lever 5; statically checked,
rule E raw +1.9..+2.3 ns at nominal on the collatz routes); then corner_audit at nominal and worst on 8 routes, per-cell
max, select paths never shortened, merges kept at 2 (at 1 they missed rule A on 7 of 31 fresh routes). Farm request
fcolsz2: 28 routes built, period median 41.15 ns, mean 41.22, 38.85-43.26 (item 20: 48.86, 1.19x); gate 81/81 PASS
(SLOW_MAX / FAST_MIN / worst+M, 13/13 each); static CLEAN at both corners on all 27 evaluated routes. Full input range
under the owner's rule. Dynamatic 14.05. Hold check (trace-measured, FAST_MIN, select-flipping vectors; farm fcolsz2h,
31 routes): no violation (the two old-tool flags re-measured clean, ulink_n_index_11 +1047 ps on seed 6).
- nextpnr 9c732bc6303458df. From cells/:

    BDC_CONST_DATA=1 BDC_MERGE_OUT_LINK=ucontrol_merge0 BDC_LINK_FASTFALL=1 BDC_MERGE_RES_LINK=ucontrol_merge0 BDC_NO_LINK=ulink_n28__1 NEXTPNR_SEED=26 BD_DSP=1 BD_NO_TIGHTEN=1 BD_SIZES_GATE=0 BD_SIZES=../research/data/collatz_sizes_T3cdb_nl2_bench.vh ./hw/build_bench.sh collatz
    grep -c "ulink_n28__1 (" build/gen/collatz_kernel_bench.v    # must be 0
    md5sum build/hw/collatz_bench_gen/collatz_bench_gen.sdf    # bc2fe0c8 = the route gated here
    python3 ../research/tools/ffmux_scan.py build/hw/collatz_bench_gen/collatz_bench_gen.fasm; echo "exit $?"   # must be 0
    CLK=0x00100C00 hw/loop_cost.sh collatz && cp build/hw/loop_cost_collatz.tsv build/hw/lc_col_sz.tsv
    (item 20: #21's commands for lc_col_r.tsv, if not already run)
    python3 ../research/tools/loop_cost_judge.py collatz build/hw/lc_col_sz.tsv build/hw/lc_col_r.tsv; echo "exit $?"

Pass: `=== PASS ... ===`, exit 0. Ratio predicted ~1.19 over item 20 on this route.

## 24. xorshift item 17 + latch on the adder's steer branch + full-range sizes (fr3) -- 87/87 gate, static and hold checked, 30 routes
research/data/fifteen (2026-11-14). The full-range re-baseline of item 17 under the owner's rule: the counter's add and
the datapath sized by the static check at nominal and worst on 5 + 8 routes (uaddi0 6 -> 13, umux0 / umux2 1 -> 2,
uxori1 2 -> 7, uxori2 3 -> 7, umux3 1 -> 14, merges 2). The latch on the adder fork's steer branch removes the hold race
that failed xf2 seed 1 at FAST_MIN (the counter's loop-back pipe was fed by the adder through a steer; JOURNAL). Farm
fxf4: 30 routes built (30: harness < 83 MHz; 9: ffmux_scan flag, excluded); period median 23.49 ns, mean 23.30,
21.00-24.75; gate 87/87 (SLOW_MAX / FAST_MIN / worst+M, 17/17 each); static check CLEAN at both corners on 28 (seed 18:
uxori1 -81 ps at worst, the datapath, spanned by the vectors; seed 13 incomplete); hold check (hold_trace, FAST_MIN,
rounds 3 / 4 / 8 / 5 in sequence) no violation on any route; locally re-checked seeds 1, 4, 7 with the corrected tool,
tightest +715 ps. Correct for any 32-bit rounds as far as the static check and the gate show. Dynamatic 12.73.
- nextpnr 9c732bc6303458df. From cells/:

    BDC_LINK_DEPTHS=ulink_n_trueResult_8=2 BDC_LINK_FASTFALL=1 BDC_MERGE_RES_LINK=ucontrol_merge0 BDC_RING_COUNT_OLINKS=1 BDC_FORK_OUT_LINK=n11__0,n30__0 BDC_MERGE_OUT_LINK=ucontrol_merge0 NEXTPNR_SEED=10 BD_DSP=1 BD_NO_TIGHTEN=1 BD_SIZES_GATE=0 BD_SIZES=../research/data/xorshift_sizes_T3s50_fr3_bench.vh ./hw/build_bench.sh xorshift
    grep -c "ulink_n30__0_folink (" build/gen/xorshift_kernel_bench.v    # must be 1
    md5sum build/hw/xorshift_bench_gen/xorshift_bench_gen.sdf    # 2f825834 = the route gated here
    python3 ../research/tools/ffmux_scan.py build/hw/xorshift_bench_gen/xorshift_bench_gen.fasm; echo "exit $?"   # must be 0
    CLK=0x00100C00 hw/loop_cost.sh xorshift && cp build/hw/loop_cost_xorshift.tsv build/hw/lc_xor_fr.tsv
    (x0.5 base: #12's commands for lc_xor_s50.tsv, sdf c5b8ca02, if not already run)
    python3 ../research/tools/loop_cost_judge.py xorshift build/hw/lc_xor_fr.tsv build/hw/lc_xor_s50.tsv; echo "exit $?"

Pass: `=== PASS ... ===`, exit 0. Ratio predicted ~1.66 over x0.5 on this route (39.06 / 23.5).

## 25. collatz64 item 21 + BDC_NO_LINK=ulink_n30__1 -- 90/90 gate, static and hold checked, 30 routes
research/data/fifteen (2026-11-14). Lever 5 on collatz64: the rule-1 link between uselect0 and ucmpi2 removed; rule E
from the removed link's source checked statically (raw +1.5..+1.8 ns at nominal), so the full-range rule's concern on
xorshift's lever 5 does not apply here. Farm fc64nl / fc64nlh: 30 routes built (7: farm task gave no
eval; 11: no build); period median 45.23 ns, mean 45.23, 42.46-47.09 (item 21: 47.64 over 8 routes);
gate 90/90 (SLOW_MAX / FAST_MIN / worst+M, 14/14 each). Static check: on every route only umux2's tighten row (-1.3 to
-2.5 ns at nominal), the select-latch pairing shown by trace to be a false path (JOURNAL 2026-11-14: select data
settles >= 5.9 ns before the request on 12 transactions with 7 select flips). Hold check (trace, FAST_MIN): clean
(seed 3, the worst old-tool reading, re-measured +734 ps). Dynamatic 17.84.
- nextpnr 9c732bc6303458df. From cells/:

    BDC_CONST_DATA=1 BDC_MERGE_OUT_LINK=ucontrol_merge0 BDC_LINK_FASTFALL=1 BDC_MERGE_RES_LINK=ucontrol_merge0 BDC_NO_LINK=ulink_n30__1 NEXTPNR_SEED=17 BD_DSP=1 BD_NO_TIGHTEN=1 BD_SIZES_GATE=0 BD_SIZES=../research/data/collatz64_sizes_T4cdb_bench.vh ./hw/build_bench.sh collatz64
    grep -c "ulink_n30__1 (" build/gen/collatz64_kernel_bench.v    # must be 0
    md5sum build/hw/collatz64_bench_gen/collatz64_bench_gen.sdf    # 3a370768 = the route gated here
    python3 ../research/tools/ffmux_scan.py build/hw/collatz64_bench_gen/collatz64_bench_gen.fasm; echo "exit $?"   # must be 0
    CLK=0x00100C00 hw/loop_cost.sh collatz64 && cp build/hw/loop_cost_collatz64.tsv build/hw/lc_c64_nl.tsv
    (item 21: #22's commands for lc_c64_r.tsv, if not already run)
    python3 ../research/tools/loop_cost_judge.py collatz64 build/hw/lc_c64_nl.tsv build/hw/lc_c64_r.tsv; echo "exit $?"

Pass: `=== PASS ... ===`, exit 0. Ratio predicted ~1.05 over item 21 on this route.

## 26. collatz item 22's structure + pre_eq2 (exit test n == 2) + nl4 hold pads -- 96/96 gate, static and hold clean, 32 routes
research/JOURNAL.md 2026-11-15. collatz's loop computes n' = even ? n >> 1 : 3n + 1 and exits when n' == 1. In w-bit
two's complement that is n == 2 (n even: n >> 1 == 1 iff n == 2; n odd: 3n + 1 == 1 iff 3n == 0 mod 2^w iff n == 0, not
odd). pre_eq2.py rewrites the handshake MLIR's cmpi2 to read the loop's n against a constant 2, so the compare runs with
the update instead of after it (bdc unchanged; simcheck PASS incl. n = 1, 2, 3). The rule-1 link between the select
and the compare that item 22 dropped no longer exists (the select's fork is gone). Farm fceq: 32 routes, period
median 35.82 ns, mean 35.84, 33.38-38.51; gate 96/96 (SLOW_MAX / FAST_MIN / worst+M, 13/13 each); static check
(corner_audit, nominal and worst, measured-residual guards, C-element joins) A / A' / E clean on 32/32; hold / close
(H / I) clean on 31/32 (seed 5 I -12 ps); hold_trace and hold_bits (FAST_MIN, select-flipping vectors) clean on 32/32;
fasm_equiv EQUIVALENT on 29, the benign constant-LUT -> F7 kind on 3 (10, 27, 29); ffmux clean on 32. Board seed 24:
every check clean.
- nextpnr 9c732bc6303458df. From cells/, on claude/research at or after this commit:

    cp ../build/frontend/collatz/comp/handshake_transformed.mlir /tmp/collatz_hs_orig.mlir
    cp ../research/data/fifteen/collatz_preeq2.mlir ../build/frontend/collatz/comp/handshake_transformed.mlir
    BDC_CONST_DATA=1 BDC_MERGE_OUT_LINK=ucontrol_merge0 BDC_LINK_FASTFALL=1 BDC_MERGE_RES_LINK=ucontrol_merge0 NEXTPNR_SEED=24 BD_DSP=1 BD_NO_TIGHTEN=1 BD_SIZES_GATE=0 BD_SIZES=../research/data/collatz_sizes_T3cdb_nl4_bench.vh ./hw/build_bench.sh collatz
    cp /tmp/collatz_hs_orig.mlir ../build/frontend/collatz/comp/handshake_transformed.mlir
    grep -c "usinkeq2" build/gen/collatz_kernel_bench.v    # must be 1: the rewrite is in (the freed constant-1 output's sink)
    md5sum build/hw/collatz_bench_gen/collatz_bench_gen.sdf    # e001dc27 = the route gated here
    python3 ../research/tools/ffmux_scan.py build/hw/collatz_bench_gen/collatz_bench_gen.fasm; echo "exit $?"   # must be 0
    CLK=0x00100C00 hw/loop_cost.sh collatz && cp build/hw/loop_cost_collatz.tsv build/hw/lc_col_eq.tsv
    (item 22: #23's commands for lc_col_sz.tsv, if not already run)
    python3 ../research/tools/loop_cost_judge.py collatz build/hw/lc_col_eq.tsv build/hw/lc_col_sz.tsv; echo "exit $?"

Pass: `=== PASS ... ===`, exit 0. Ratio predicted ~1.14 over item 22 (41.10 ns on its route vs 35.92 here). A FAIL with
item 22 passing would mean the rewrite or its sizes do not hold on silicon (send both logs).

## 27. collatz64 item 24's structure + pre_eq2 (exit test n == 2) + h2 hold pads -- 90/90 gate on 30 routes
research/JOURNAL.md 2026-11-15. The same rewrite as #26 at 64 bits (n == 2 iff n' == 1 in 64-bit two's complement;
simcheck PASS incl. n = 1, 27, 113383). Farm fc64eq: 30 routes built, median 36.23 ns, mean 36.15, 34.38-38.15;
paired with fc64h (round-1 pads, same knobs otherwise) -9.0 ns on 30/30. Gate 14/14 at SLOW_MAX / FAST_MIN / worst+M
on 29 routes; seed 32 fails 0/14 at SLOW_MAX and worst on the bits-decoded netlist and is flagged by ffmux_scan and by
fasm_equiv ("cell in routed JSON, not configured by the bits": a dfflegalize flop, the nextpnr FASM gap of
2026-11-08) -- excluded, like seed 5 (same flag). Static check (corner_audit, C-element joins): umux2 rule A -1.7..-2.1 ns
at both corners on every route, the select-latch false path traced 2026-11-14 for items 21 / 24; umux0 A -45..-135 on
seeds 4, 7, 15; ucmpi2 A -29 at worst on seed 31; H / I clean but seed 13 (H -305). hold_trace / hold_bits clean on 30.
fasm_equiv: EQUIVALENT or the benign constant-LUT -> F7 / CARRY4-DI kind on the 28 others. Board seed 25: EQUIVALENT,
ffmux clean, gate 3 x 14/14, only umux2's row, hold checks clean.
- nextpnr 9c732bc6303458df. From cells/:

    cp ../build/frontend/collatz64/comp/handshake_transformed.mlir /tmp/c64_hs_orig.mlir
    cp ../research/data/fifteen/collatz64_preeq2.mlir ../build/frontend/collatz64/comp/handshake_transformed.mlir
    BDC_CONST_DATA=1 BDC_MERGE_OUT_LINK=ucontrol_merge0 BDC_LINK_FASTFALL=1 BDC_MERGE_RES_LINK=ucontrol_merge0 NEXTPNR_SEED=25 BD_DSP=1 BD_NO_TIGHTEN=1 BD_SIZES_GATE=0 BD_SIZES=../research/data/collatz64_sizes_T4cdb_h2_bench.vh ./hw/build_bench.sh collatz64
    cp /tmp/c64_hs_orig.mlir ../build/frontend/collatz64/comp/handshake_transformed.mlir
    grep -c "usinkeq2" build/gen/collatz64_kernel_bench.v    # must be 1: the rewrite is in
    md5sum build/hw/collatz64_bench_gen/collatz64_bench_gen.sdf    # 6982a9d5 = the route gated here
    python3 ../research/tools/ffmux_scan.py build/hw/collatz64_bench_gen/collatz64_bench_gen.fasm; echo "exit $?"   # must be 0
    CLK=0x00100C00 hw/loop_cost.sh collatz64 && cp build/hw/loop_cost_collatz64.tsv build/hw/lc_c64_eq.tsv
    (item 24: #25's commands for its loop_cost tsv, if not already run)
    python3 ../research/tools/loop_cost_judge.py collatz64 build/hw/lc_c64_eq.tsv build/hw/lc_c64_nl.tsv; echo "exit $?"

Pass: `=== PASS ... ===`, exit 0. Ratio predicted ~1.25 over item 24 (45.19 ns on its route vs 36.27 here).

## 28. xorshift item 23's structure + pre_dec (loop test i < n-1) + fr4 sizes -- 93/93 gate, 31 routes
research/JOURNAL.md 2026-11-15. The loop test `i + 1 < n` (n round the rounds ring) becomes `i < m`, m = n - 1 computed
once before the loop and carried round the ring instead of n. Exact on every reachable state: the loop is entered only
when n > 0 (cmpi0), so m does not wrap; inside, i + 1 <= n <= INT_MAX. The compare starts with the add instead of after
it (simcheck PASS incl. rounds 0, 1, -1, INT_MIN). Farm fxd: 31 routes; the itercost period alternates between two
values on many routes (seed 10: 18924 / 19382 ps), so the single-period P exists on some routes only: median 19.39 ns
over those; latency median 417 cycles (394-457) vs fxf5 499-class. Gate 93/93 (17/17 x 3 corners); static A / A' / E
clean at nominal and worst (C-element joins) on 29/31; tighten's unsized bundled "a" row on ucmpi1 as on every
xorshift route; H / I / F rows on 11 routes (falseResult_9, ulink_n25, trueResult_8 stage rows, -6..-355 ps; uxori1.udly
F -109 on seed 11); hold_trace / hold_bits clean on 31; ffmux clean on 31; fasm_equiv EQUIVALENT or the benign
constant-LUT -> F7 / CARRY4-DI kind on 8. Board seed 2: every row clean.
- nextpnr 9c732bc6303458df. From cells/:

    cp ../build/frontend/xorshift/comp/handshake_transformed.mlir /tmp/xor_hs_orig.mlir
    cp ../research/data/fifteen/xorshift_predec.mlir ../build/frontend/xorshift/comp/handshake_transformed.mlir
    BDC_LINK_DEPTHS=ulink_n_trueResult_8=2 BDC_LINK_FASTFALL=1 BDC_MERGE_RES_LINK=ucontrol_merge0 BDC_RING_COUNT_OLINKS=1 BDC_FORK_OUT_LINK=n11__0 BDC_MERGE_OUT_LINK=ucontrol_merge0 NEXTPNR_SEED=2 BD_DSP=1 BD_NO_TIGHTEN=1 BD_SIZES_GATE=0 BD_SIZES=../research/data/xorshift_sizes_T3s50_fr4_bench.vh ./hw/build_bench.sh xorshift
    cp /tmp/xor_hs_orig.mlir ../build/frontend/xorshift/comp/handshake_transformed.mlir
    grep -c "uforkdec0 (" build/gen/xorshift_kernel_bench.v    # must be 1: the rewrite is in
    md5sum build/hw/xorshift_bench_gen/xorshift_bench_gen.sdf    # a9bdac53 = the route gated here
    python3 ../research/tools/ffmux_scan.py build/hw/xorshift_bench_gen/xorshift_bench_gen.fasm; echo "exit $?"   # must be 0
    CLK=0x00100C00 hw/loop_cost.sh xorshift && cp build/hw/loop_cost_xorshift.tsv build/hw/lc_xor_dec.tsv
    (item 23: #24's commands for lc_xor_fr.tsv, if not already run)
    python3 ../research/tools/loop_cost_judge.py xorshift build/hw/lc_xor_dec.tsv build/hw/lc_xor_fr.tsv; echo "exit $?"

Pass: `=== PASS ... ===`, exit 0. Ratio predicted ~1.2 over item 23 (23.31 ns on its route). The bench masks rounds to 12
bits; the full range rests on the static check (pre_dec's identity holds for every rounds the C allows).

## 29. collatz item 25's structure + select links at 3 (fcsel3m) -- 28 routes, every check clean on every route
research/JOURNAL.md 2026-11-15 (evening). The select links were 18 / 36 / 15 elements under the withdrawn select rule;
line_account.py showed ulink_n14__1's 36 elements were 27.4 of item 25's 35.9 ns iteration. At 0 the gate passes but
rule E fails at the muxes (to -393 ps at 1); at 2 on 2 of 29 routes; at 3 on none of 28. Farm fcsel3m, nextpnr
9c732bc6303458df. fasm_equiv: EQUIVALENT on 25, the benign constant-LUT -> F7 / CARRY4-DI kind on 3 (12, 14, 19).
- From cells/, on claude/research at or after this commit:

    cp ../build/frontend/collatz/comp/handshake_transformed.mlir /tmp/collatz_hs_orig.mlir
    cp ../research/data/fifteen/collatz_preeq2.mlir ../build/frontend/collatz/comp/handshake_transformed.mlir
    BDC_CONST_DATA=1 BDC_MERGE_OUT_LINK=ucontrol_merge0 BDC_LINK_FASTFALL=1 BDC_MERGE_RES_LINK=ucontrol_merge0 NEXTPNR_SEED=20 BD_DSP=1 BD_NO_TIGHTEN=1 BD_SIZES_GATE=0 BD_SIZES=../research/data/collatz_sizes_T3cdb_nl6s3m_bench.vh ./hw/build_bench.sh collatz
    cp /tmp/collatz_hs_orig.mlir ../build/frontend/collatz/comp/handshake_transformed.mlir
    grep -c "usinkeq2" build/gen/collatz_kernel_bench.v    # must be 1: the rewrite is in
    md5sum build/hw/collatz_bench_gen/collatz_bench_gen.sdf    # d86bdde5 = the route gated here
    python3 ../research/tools/ffmux_scan.py build/hw/collatz_bench_gen/collatz_bench_gen.fasm; echo "exit $?"   # must be 0
    CLK=0x00100C00 hw/loop_cost.sh collatz && cp build/hw/loop_cost_collatz.tsv build/hw/lc_col_sel3.tsv
    (item 25: #26's commands for lc_col_eq.tsv, if not already run)
    python3 ../research/tools/loop_cost_judge.py collatz build/hw/lc_col_sel3.tsv build/hw/lc_col_eq.tsv; echo "exit $?"

Pass: `=== PASS ... ===`, exit 0. Ratio predicted ~1.39 over item 25 (35.92 ns on its route vs 25.81 here). A FAIL with
item 25 passing is a select race on silicon that the checks missed: send both logs.

## 30. ipow h4 + select links at 3 + mux delays by rule M (fisel3m) -- 27 routes, gate 81/81, every static row clean
research/JOURNAL.md 2026-11-16. nextpnr 9c732bc6303458df. From cells/, on claude/research at or after this commit:

    BDC_MERGE_OUT_LINK=ucontrol_merge0 BDC_LINK_FASTFALL=1 BDC_MERGE_RES_LINK=ucontrol_merge0 NEXTPNR_SEED=19 BD_DSP=1 BD_NO_TIGHTEN=1 BD_SIZES_GATE=0 BD_SIZES=../research/data/ipow_dsp1_sizes_T9s75_h4s3m_bench.vh ./hw/build_bench.sh ipow
    md5sum build/hw/ipow_bench_gen/ipow_bench_gen.sdf    # b521630f = the route gated here
    python3 ../research/tools/ffmux_scan.py build/hw/ipow_bench_gen/ipow_bench_gen.fasm; echo "exit $?"   # must be 0
    CLK=0x00100C00 hw/loop_cost.sh ipow && cp build/hw/loop_cost_ipow.tsv build/hw/lc_ipow_sel3m.tsv
    (item 19: #20's commands for lc_ipow_r.tsv, if not already run)
    python3 ../research/tools/loop_cost_judge.py ipow build/hw/lc_ipow_sel3m.tsv build/hw/lc_ipow_r.tsv; echo "exit $?"

Pass: `=== PASS ... ===`, exit 0. Ratio predicted ~1.12 over item 19 (39.78 ns on its route vs 35.54 here). A FAIL with
item 19 passing is a select or mux race the checks missed: send both logs.

## 31. collatz64 h4 + select links at 3 / 6 / 3 (fc64sel3) -- 29 routes, gate 87/87, rule E clean on every route
research/JOURNAL.md 2026-11-16. nextpnr 9c732bc6303458df. From cells/:

    cp ../build/frontend/collatz64/comp/handshake_transformed.mlir /tmp/c64_hs_orig.mlir
    cp ../research/data/fifteen/collatz64_preeq2.mlir ../build/frontend/collatz64/comp/handshake_transformed.mlir
    BDC_CONST_DATA=1 BDC_MERGE_OUT_LINK=ucontrol_merge0 BDC_LINK_FASTFALL=1 BDC_MERGE_RES_LINK=ucontrol_merge0 NEXTPNR_SEED=10 BD_DSP=1 BD_NO_TIGHTEN=1 BD_SIZES_GATE=0 BD_SIZES=../research/data/collatz64_sizes_T4cdb_h4s3_bench.vh ./hw/build_bench.sh collatz64
    cp /tmp/c64_hs_orig.mlir ../build/frontend/collatz64/comp/handshake_transformed.mlir
    grep -c "usinkeq2" build/gen/collatz64_kernel_bench.v    # must be 1: the rewrite is in
    md5sum build/hw/collatz64_bench_gen/collatz64_bench_gen.sdf    # 637ff02e = the route gated here
    python3 ../research/tools/ffmux_scan.py build/hw/collatz64_bench_gen/collatz64_bench_gen.fasm; echo "exit $?"   # must be 0
    CLK=0x00100C00 hw/loop_cost.sh collatz64 && cp build/hw/loop_cost_collatz64.tsv build/hw/lc_c64_sel3.tsv
    (item 26: #27's commands for lc_c64_eq.tsv, if not already run)
    python3 ../research/tools/loop_cost_judge.py collatz64 build/hw/lc_c64_sel3.tsv build/hw/lc_c64_eq.tsv; echo "exit $?"

Pass: `=== PASS ... ===`, exit 0. Ratio predicted ~1.04 over item 26 (36.27 ns on its route vs 34.94 here).

## 32. collatz item 28 + uselect0 7 / uaddi0 9 (fcsel3a) -- 31 routes, gate 93/93, every static row clean on every route
research/JOURNAL.md 2026-11-16. nextpnr 9c732bc6303458df. From cells/, on claude/research at or after this commit:

    cp ../build/frontend/collatz/comp/handshake_transformed.mlir /tmp/collatz_hs_orig.mlir
    cp ../research/data/fifteen/collatz_preeq2.mlir ../build/frontend/collatz/comp/handshake_transformed.mlir
    BDC_CONST_DATA=1 BDC_MERGE_OUT_LINK=ucontrol_merge0 BDC_LINK_FASTFALL=1 BDC_MERGE_RES_LINK=ucontrol_merge0 NEXTPNR_SEED=20 BD_DSP=1 BD_NO_TIGHTEN=1 BD_SIZES_GATE=0 BD_SIZES=../research/data/collatz_sizes_T3cdb_nl6s3a_bench.vh ./hw/build_bench.sh collatz
    cp /tmp/collatz_hs_orig.mlir ../build/frontend/collatz/comp/handshake_transformed.mlir
    grep -c "usinkeq2" build/gen/collatz_kernel_bench.v    # must be 1: the rewrite is in
    md5sum build/hw/collatz_bench_gen/collatz_bench_gen.sdf    # 7aefc4bd = the route gated here
    python3 ../research/tools/ffmux_scan.py build/hw/collatz_bench_gen/collatz_bench_gen.fasm; echo "exit $?"   # must be 0
    CLK=0x00100C00 hw/loop_cost.sh collatz && cp build/hw/loop_cost_collatz.tsv build/hw/lc_col_sel3a.tsv
    (item 28: #29's commands for lc_col_sel3.tsv, if not already run)
    python3 ../research/tools/loop_cost_judge.py collatz build/hw/lc_col_sel3a.tsv build/hw/lc_col_sel3.tsv; echo "exit $?"

Pass: `=== PASS ... ===`, exit 0. Ratio predicted ~1.21 over item 28 (25.81 ns vs 21.27 on seed 20). A FAIL with item 28
passing is a uselect0 bundling race the checks missed (its line is the only large change): send both logs.

## 33. collatz64 item 30 + proposal round (fc64sel3p, sizes h4s3p) -- 30 routes, gate 90/90
research/JOURNAL.md 2026-11-16. nextpnr 9c732bc6303458df. From cells/:

    cp ../build/frontend/collatz64/comp/handshake_transformed.mlir /tmp/c64_hs_orig.mlir
    cp ../research/data/fifteen/collatz64_preeq2.mlir ../build/frontend/collatz64/comp/handshake_transformed.mlir
    BDC_CONST_DATA=1 BDC_MERGE_OUT_LINK=ucontrol_merge0 BDC_LINK_FASTFALL=1 BDC_MERGE_RES_LINK=ucontrol_merge0 NEXTPNR_SEED=22 BD_DSP=1 BD_NO_TIGHTEN=1 BD_SIZES_GATE=0 BD_SIZES=../research/data/collatz64_sizes_T4cdb_h4s3p_bench.vh ./hw/build_bench.sh collatz64
    cp /tmp/c64_hs_orig.mlir ../build/frontend/collatz64/comp/handshake_transformed.mlir
    grep -c "usinkeq2" build/gen/collatz64_kernel_bench.v    # must be 1: the rewrite is in
    md5sum build/hw/collatz64_bench_gen/collatz64_bench_gen.sdf    # 842dd4d7 = the route gated here
    python3 ../research/tools/ffmux_scan.py build/hw/collatz64_bench_gen/collatz64_bench_gen.fasm; echo "exit $?"   # must be 0
    CLK=0x00100C00 hw/loop_cost.sh collatz64 && cp build/hw/loop_cost_collatz64.tsv build/hw/lc_c64_sel3p.tsv
    (item 30: #31's commands for lc_c64_sel3.tsv, if not already run)
    python3 ../research/tools/loop_cost_judge.py collatz64 build/hw/lc_c64_sel3p.tsv build/hw/lc_c64_sel3.tsv; echo "exit $?"

Pass: `=== PASS ... ===`, exit 0. Ratio predicted ~1.11 over item 30 (34.94 ns vs 31.32 on seed 22's route).

## 34. xorshift item 27 + seed 2's datapath proposal (fxa, sizes fr4a) -- 31 routes, gate 93/93
research/JOURNAL.md 2026-11-16. nextpnr 9c732bc6303458df. From cells/:

    cp ../build/frontend/xorshift/comp/handshake_transformed.mlir /tmp/xor_hs_orig.mlir
    cp ../research/data/fifteen/xorshift_predec.mlir ../build/frontend/xorshift/comp/handshake_transformed.mlir
    BDC_LINK_DEPTHS=ulink_n_trueResult_8=2 BDC_LINK_FASTFALL=1 BDC_MERGE_RES_LINK=ucontrol_merge0 BDC_RING_COUNT_OLINKS=1 BDC_FORK_OUT_LINK=n11__0 BDC_MERGE_OUT_LINK=ucontrol_merge0 NEXTPNR_SEED=27 BD_DSP=1 BD_NO_TIGHTEN=1 BD_SIZES_GATE=0 BD_SIZES=../research/data/xorshift_sizes_T3s50_fr4a_bench.vh ./hw/build_bench.sh xorshift
    cp /tmp/xor_hs_orig.mlir ../build/frontend/xorshift/comp/handshake_transformed.mlir
    grep -c "uforkdec0 (" build/gen/xorshift_kernel_bench.v    # must be 1: the rewrite is in
    md5sum build/hw/xorshift_bench_gen/xorshift_bench_gen.sdf    # 7f0c0592 = the route gated here
    python3 ../research/tools/ffmux_scan.py build/hw/xorshift_bench_gen/xorshift_bench_gen.fasm; echo "exit $?"   # must be 0
    CLK=0x00100C00 hw/loop_cost.sh xorshift && cp build/hw/loop_cost_xorshift.tsv build/hw/lc_xor_a.tsv
    (item 27: #28's commands for lc_xor_dec.tsv, if not already run)
    python3 ../research/tools/loop_cost_judge.py xorshift build/hw/lc_xor_a.tsv build/hw/lc_xor_dec.tsv; echo "exit $?"

Pass: `=== PASS ... ===`, exit 0. Ratio predicted ~1.03 over item 27 (19.32 ns on its route vs 18.71 here). A FAIL with
item 27 passing points at the shortened datapath lines or at rule M's umux0 / umux1 (send both logs).

## 35. xorshift item 33's sizes x0.55 except the incrementer (fr4a_x55a), chosen by the delay-model draws -- 16.85 ns, 128 / 128 draws on 32 routes
research/JOURNAL.md 2026-11-16 / 17 (PROGRAM "The board decides"). nextpnr 9c732bc6303458df. Board route seed 21 (P 16.84 ns =
the median of 32 routes, 15.93-18.19; item 33 is 18.91). Its route: 32 / 32 draws (farm draws2) and the gate at SLOW_MAX,
FAST_MIN and worst on xor17 and xor19, 6 / 6 PASS with every run of every batch right. The draws first fail at x0.40a (4 of
16 routes); x0.50a ties with this at 16.74 and the longer was taken. Model error on the August builds: the simulation runs
~8% slow per iteration (SIM-VS-BOARD.md), so the board should show ~15.5 ns. From cells/:

    cp ../build/frontend/xorshift/comp/handshake_transformed.mlir /tmp/xor_hs_orig.mlir
    cp ../research/data/fifteen/xorshift_predec.mlir ../build/frontend/xorshift/comp/handshake_transformed.mlir
    BDC_LINK_DEPTHS=ulink_n_trueResult_8=2 BDC_LINK_FASTFALL=1 BDC_MERGE_RES_LINK=ucontrol_merge0 BDC_RING_COUNT_OLINKS=1 BDC_FORK_OUT_LINK=n11__0 BDC_MERGE_OUT_LINK=ucontrol_merge0 NEXTPNR_SEED=21 BD_DSP=1 BD_NO_TIGHTEN=1 BD_SIZES_GATE=0 BD_SIZES=../research/data/xorshift_sizes_T3s50_fr4a_x55a_bench.vh ./hw/build_bench.sh xorshift
    cp /tmp/xor_hs_orig.mlir ../build/frontend/xorshift/comp/handshake_transformed.mlir
    md5sum build/hw/xorshift_bench_gen/xorshift_bench_gen.sdf    # 9145cd49 = the route judged here (the .bit md5 varies by build time)
    python3 ../research/tools/ffmux_scan.py build/hw/xorshift_bench_gen/xorshift_bench_gen.fasm; echo "exit $?"   # must be 0
    CLK=0x00100C00 hw/loop_cost.sh xorshift && cp build/hw/loop_cost_xorshift.tsv build/hw/lc_xor_x55a.tsv
    (item 33: #34's commands for lc_xor_a.tsv, if not already run)
    python3 ../research/tools/loop_cost_judge.py xorshift build/hw/lc_xor_x55a.tsv build/hw/lc_xor_a.tsv; echo "exit $?"

Pass: `=== PASS ... ===`, exit 0 (every point's derived oracle). Predicted ratio over item 33 ~1.11 (18.71 -> 16.84 on
their board routes). A FAIL here with item 33 passing means the draws' delay model is too generous on this die: that is
the most useful result this item can give, so send both logs.

## Owner-side check, not a board experiment (cheap, still useful)
ANSWERED in the cloud on 2026-10-25: the failure was the netlist, not the patch or the chipdb.
yosys 0.62 maps soak_top's two 8-input functions to MUXF7/MUXF8, and rloc_stamp gave their LUTs
slots no placement can honour (fixed in 77b20a8). The check below still tells whether the local
yosys makes MUXF7/F8 here (`grep -c MUXF build/pnr/synth.log`); if it does not, the two
toolchains produce different netlists from the same source, which is worth knowing.
On the owner's machine, with the local toolchain rebuilt from this branch's
patches/ (the local one has only main's patches, see the first journal entry):

    cd cells && BD_NO_TIGHTEN=1 ./flow.sh; echo "exit $?"

Pass: `flow.sh PASS`, exit 0. If it passes there and fails in the cloud
(`Unable to find legal placement ... rdly_chain`), the difference is the chipdb
or the build, not the patch. If it fails there too, the committed
nextpnr-xilinx-rloc-group.patch is not the one PR #1's routed numbers came from.

## Owner-side data request (no board needed): the August n=128 ring raw data -- DONE (owner, db3c299b; result 2026-11-03)
**Delivered and used.** `research/board/ro_many_aug/` (bit, fasm, routed JSON, SDF, toolchain, measured.tsv). Result in
`research/data/fid/ring128/README.md`: on the measured route, all 128 periods lie between the full stack's FAST_MIN and
SLOW_MAX; the band model at 0.38 misses by +11.5% (MISMATCH), and one global x = 0.288 predicts every ring within 3%
(held-out splits all pass). The request text below is kept for the record.

The board-fidelity GLS (PROGRAM.md, "THE priority") has to be validated ring by ring. The repo has the ring
summary (76/128 slower than the SDF, offset ~+988 ps) but not the per-ring board periods, nor the August
`ro_many_top` routed.json/SDF/bit they were measured on (that route predates the lut-perm-sink patch and cannot be
rebuilt). If they still exist on the owner's machine, commit them under `research/board/ro_many_aug/`:
the raw `g*.log` (or whatever ro_many_measure.py read), `ro_many_top_routed.json`, `ro_many_top.sdf`, the `.bit`,
and its toolchain.txt. Self-check: `python3 cells/gls/fid/ring_predict.py --help` names the inputs it needs;
`md5sum` of the .bit should match any md5 recorded in the JOURNAL for that build.
Simplest form (no board needed, reads the cached raw logs in `build/hw/ro_many_top/raw`):

    cd cells && RO_OFFLINE=1 RO_MEAS_TSV=measured.tsv python3 hw/ro_many_measure.py; echo "exit $?"

Pass: exit 0 and `measured.tsv` has 128 rows (`g b links measured_ps spread predicted_ps`). Commit it with the
routed.json + SDF of that build; the cloud side runs `cells/gls/fid/acceptance.py --ro-many-data ...` on it.
