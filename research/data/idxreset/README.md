# idxreset: a mux select's storage defined at reset (BDC_SEL_RST)

Helper idxreset, 2026-12-22 (goal 1, correctness). Worktree commit 2ca34d46ea on d8b4c087c4 (= idxreset.patch).
Lead: research/JOURNAL.md 2026-12-22 03:03 / 03:08 -- iterative_sqrt s4 x8 (u8b_v30 task 17, sdf fb9daeec) FAILS draw
10403 because umux3's select decode sees ulink_n_index_179's never-written data latch (x) for ~0.2-0.3 ns after the
index request on the first call; +META_INIT=0 / 1 pass 12 / 12.

## 1. The class (emission census, keep: emission_census.tsv)

HEAD's bdc with the flow's emission env (BDC_AUTO=1 and the u8b_v30 / vbuild ENV's BDC_ knobs, after the
cache_val.tsv proved-rewrite memo) on 231 fixtures: cloud/fixtures/frontend{,_exitcond,_p8,_u4,_unroll2},
research/data/validation/fixtures/frontend{,_p8,_u4,_u8}, research/data/unroll8/fixtures. 188 compile (43 do not, at
HEAD as with the patch: lsq / memory sizes / handshake.ram).

- **Every mux select channel has its own link**: 1702 mux selects in 177 of the 188 fixtures, each read straight from a
  bd_link (W1: 2-input muxes) or bd_pipe (N 2-3, W1-W5: the N-input index muxes of x2 / x4 / x8 / p8 forms). Checked
  twice: bdc's graph walk (select_storage) and a Verilog-only trace of each mux's `.s` net through `assign`s
  (scripts/sel_trace.py): 1702 / 1702 agree. The other 11 fixtures have no mux.
- Width / depth of the 1702: W1 N1 904, W1 N2 659, W1 N3 33, W2 N1 37, W2 N2 63, W3-5 N2 6.
- Shared with a steer's condition: 0. Fed from memory: 0. A select with no link of its own (forked from a loop header's
  out link, or an arbiter's index) occurs in no fixture; the walk handles both (tests, via BDC_NO_LINK).
- x8 iterative_sqrt: 4 (umux0-2's ulink_n14__0..2, W1; umux3's ulink_n_index_179, W5 N2).

Steer conditions (cond_br) are NOT in the class on purpose: a stale condition mis-steers (rule E at a steer has a failing
build, journal session 2026-11-16, progress 14:15), and X start-up is the gate's one window on that race (research/data/suite/hangs.md,
SIM-VS-BOARD row 6). At a mux JOIN a stale select only delays (formal C17; selneg3 44 / 44 with a defined start-up): the
stale index's input request is low, so its j does not fire. So resetting mux selects turns this FAIL class into the
delay it is on silicon, and resetting steer conditions would hide a real race. BDC_LINK_RST (2026-11-18, every link) is
the knob hangs.md left off for that reason; BDC_SEL_RST is its mux-select-only subset.

## 2. The change (keep: idxreset.patch; opt-in knob, unset byte-identical)

- bdc/emit.py: `BDC_SEL_RST=1` -- select_storage() walks each mux's operand 0 back over channels with no storage (forks,
  casts, arithmetic, fused regions, a steer's / mux's / merge's data) to the first storage on each path (a linked
  channel's bd_link / bd_pipe; a fork-output or ring-fused result link; a loop header's olink / rlink); _sel_rst() turns
  exactly those instances into bdc_link_rst / bdc_pipe_rst (BDC_LINK_RST's units: bd_latch_rst RESET_VALUE 0, the same
  frozen cells and instance names ctl / rdly / uack, so every BD_SZ key and rule chain keeps its name). A name the walk
  gives that the emitter did not write raises. cells/rtl/ is not touched: bd_latch_rst is the frozen reset polarity.
- Cost: a W1 select latch is one LUT6 either way (lat.odd.u -> lat.gbit[0].u); W2-W5 take one LUT per bit instead of
  one per two (bd_latch packs a pair; a pair LUT6_2 has no sixth input for the reset). One more rst fan-out per bit.
- **The rules had to learn the new cells** (cells/verify/tighten.py, research/tools/corner_audit.py): bd_latch_rst's bits
  are `<link>.lat.gbit[i].u`, which RE_BD_LATCH / RE_LATCH_STOP / RE_UPSTREAM_BD_LINK and corner_audit's 1-bit-link
  extension did not match. Unmatched, rule H reads each gbit LUT as a CONTROLLER whose "enables" are the next link's
  data pins (the ucap failure tighten.py records), and its reset pin as "outside" data timed against the latch's close.
  Now gbit is a latch everywhere pair / odd is, and latch_data_pins drops the pin whose driver also drives the link's own
  controller (the reset; found from the graph, not from a pin name the packer permutes). No design without a gbit cell
  changes. This also applies to BDC_LINK_RST's routes, whose sizing hangs.md says was never audited.
- Tests: bdc/test_sel_rst.py (11; 7 FAIL on HEAD's bdc), cells/verify/test_rst_latch.py (4; 4 FAIL on HEAD's tighten).
  `python3 -m pytest -q bdc/`: 138 passed; `cells/verify/`: 116 passed.

## 3. Emission diff (keep: emission_census.tsv)

Knob unset (patched bdc) == HEAD's bdc, byte for byte, on 188 / 188. Knob on: 177 differ, 11 identical (no mux). In
every differing file the only changed lines are the select links' module names (bd_link -> bdc_link_rst, bd_pipe ->
bdc_pipe_rst; parameters and instance names unchanged) plus the two generated units (test_only_the_select_links_change).

## 4. Evidence on a route: NONE YET (stopped 2026-12-22T23:42Z, helpers capped at 10; keep/evidence/)

Toolchain: TC=$SHARED/research_tc/npnr_a18, cells/verify/toolchain.sh passed before every build (nextpnr 8eb763d9512916cd).
Harness: board_rebuild.sh (INPLACE=1, the flow's in-place sizer) on u8b 17's start sizes, from the worktree commit.

- **B (the knob, x8 iterative_sqrt) never reached a draw.** Placer seed 4 (the flow's) and 104: nextpnr "Unable to find
  legal placement for cell ...ucmpi1.$mul...sliceA[0].mul...sliceB[0].mul" (a DSP48E1 cascade of a split wide multiply,
  48 / 80 DSPs), the error u8b's own control s1 had (journal 12-22 09:28; s3 BUILD-FAILED "PNR FAILED on attempt 1/1",
  cause not read). build() does not re-seed it. Seed 204 placed; nextpnr's in-process re-place (seeds S + 100 k)
  missed the bench clock at 204 / 304 (80.9 / 78.6 < 83 MHz), seed 404 was in sizer round 1 when stopped (~40 min in;
  the original took 5 rounds, ~2.3 h). evidence/B_seed*_*.
- **Netlist level (MEASURED, evidence/init_check_r1.txt):** on B's round-1 routed.json (seed 404), the 4 select links
  (ulink_n14__0/1/2, ulink_n_index_179) are bd_latch_rst bits: 1 / 1 / 1 / 10 gbit LUTs, each INIT (logical pins, nextpnr's
  X_ORIG_PORT map beside it) computes rst ? 0 : en ? d : q; 0 plain latch cells on them; no other link has a gbit cell
  (155 plain). The control (A's round-1 routed.json): 0 gbit, plain 1 / 1 / 1 / 10. NOT shown: the bits after FASM /
  bitstream (the GLS netlist decoded from the bitstream), start-up values in GLS, any draw.
- **A (the control rebuild, must be sdf fb9daeec) was refused: sdf 94137f4e.** Its sizer's round-1 rule at 0.31 was
  killed ("CA_FAST run failed: status 9"; the job cgroup's task_0 oom_kill rose, max usage 64 G) while B's sizer ran
  beside it: two x8 in-place sizers (~20 G each) plus the other helpers exceed the job's 64 GB. Up to the kill it was
  the original (round 1 bench_clock 80.6062, re-place to 83.75 MHz, as u8b 17's sizer_0.txt). evidence/A_oom_*.
  The sdf check caught the OOM, as the memory note says it must. Lesson: one x8 in-place rebuild at a time per job.
- A small pair (collatz p8 s1 shipped spec, sdf a7e75fa9 checked, and the same with BDC_SEL_RST=1) was in placement
  when stopped. specs/C0_*, C1_*; scripts/build_draw_k.sh, run_cpair.sh.
- So the PREDICTION's pilot lines (PASS 4 / 4, x 0, the index latch 0 from reset, ANNOTATE_DONE) are UNTESTED.

**To finish (successor, ~3.5 h on one job slot, ONE x8 rebuild at a time):** scripts/try_seeds.sh B '10403 10401 10402
10404' specs/B204... (or a farm task with mem=32G); then scripts/build_draw.sh A specs/A_... '10403' (must give sdf
fb9daeec, FAIL); then scripts/startup_vals.py on each runs_*/g/x10403/env with 'n_index_179|n14__|umux3\.sel'
(control: x from 0 to the first call, ~2.33 us; knob: 0 from the harness reset; plain links in the same VCD stay x =
the instrument check) and scripts/rst_init_check.py on the final routed json. Cheaper first: scripts/run_cpair.sh
(small routes, draw 10101 + VCD).

## 5. The A/B (NOT filed; keep: ab/idx_ab.sh, ab/tasks.txt, ab/idxreset_ab_request_DRAFT.sh, PREDICTION.txt)

See PREDICTION.txt (written before any routed result). Body ab/idx_ab.sh (research/data/idxreset/idx_ab.sh), tasks
ab/tasks.txt, request draft ab/idxreset_ab_request_DRAFT.sh (research/cluster/requests/idxreset_ab.sh when filed).

- Arms: sel = the checkout + idxreset.patch COMMITTED in a private worktree (lane2.sh builds from a lane at HEAD, so an
  uncommitted patch would build the control: ffm_ab's withdrawal), BDC_SEL_RST=1; ctl = the same checkout as it is.
  Task N + 36 is task N's ctl in the same request, so both arms build at the same commit with the same nextpnr.
- Sample (chosen before any arm result): set h, the flow's per-kernel step (suite_x4.sh) on 8 headline kernels by kind
  x seeds 1-4: p8 collatz, sqrtsub; x4 twoloops, quadrec; x2 / p8 ipow, binary_search, fill (memory); x2 / x4
  iterative_sqrt. Set u8: iterative_sqrt's x8 form s1-4 as u8b_v30 built it (the route class that FAILS).
- **The figure (owner 22:34 / 22:38 UTC, research/PROGRAM.md): the KERNEL-ONLY time per call of each arm's SHIPPED
  route** -- the GLS kernel window, core request rise to done rise (helper kwin's field, landing with the compiled-
  simulator switch), with lines as the static sizing rule set them, never on lines GLS-trimmed below the rule; no edges.
  Ratio = arm / its ctl (task N / task N + 36), per kernel the geomean over the seeds where both built. The request is
  not filable before the flow at the checkout prints that field (the bench-inclusive lat_call_sum_ns is reported beside
  it, not judged).

**Decision rule (fixed 2026-12-22T22:23Z, before any arm result):** BDC_SEL_RST=1 goes into the next flow version's env if
(1) no (kernel, seed) loses PASS, EQUIVALENT or a clean rule against its ctl. One exception, on set u8 only: nextpnr's
    "Unable to find legal placement" for a DSP48 cascade cell (ucmpi1's multiplier; u8b_v30's own ctl s1 / s3 had it,
    and build() does not re-seed it) is listed, not counted -- the arm's netlist differs, so its placement does;
(2) no set-h kernel's geomean ratio (kernel-only time per call; the figure above, restated 22:45Z before any arm
    result) is above 1.03 (a clear regression). A gain is not required (owner 02:00, as ffm);
(3) the class is gone: on set u8 every arm route that builds PASSes 4 / 4 draws, with "x 0" in every draw's runts field
    (the ctl s4's x pulses are all on umux3's nets: x 9 / 10 / - / 10, "mux 13/70"). On set h an arm draw whose runts
    field lists a mux net with an x pulse ("mux u... N+Mx") fails (3); other x pulses (a steer's condition keeps its
    power-up x on purpose) are reported, not judged. (suite_one.sh removes each draw's env/runts.txt, so the draw line's
    listed nets are what the farm keeps; the line lists the first few nets.)
If (1) or (2) fails: not adopted. If (3) fails: not adopted, and the walk (select_storage) has missed a path -- trace it.

## 6. No knobs: BDC_SEL_RST as the default

To make it the default, change `SEL_RST = os.environ.get("BDC_SEL_RST", "0") == "1"` in bdc/emit.py to unconditional
(or delete the knob and call select_storage() / _sel_rst() in emit_func always), and change test_only_the_select_links_
change's off == unset assertion to the new default. The tighten.py / corner_audit.py changes have no knob already
(no-op without a gbit cell). What that changes:
- **Emission: 177 of the 188 compiling fixtures** (every one with a mux; 11 without a mux stay byte-identical). In
  each, exactly the 1702 select links' module names change (bd_link -> bdc_link_rst, bd_pipe -> bdc_pipe_rst; same
  parameters and instance names, so every BD_SZ key and rule chain keeps its name) plus the two generated units.
- **Netlist:** a W1 select latch is one LUT6 either way (904 + 659 + 33 links); a W-bit one takes W LUTs instead of
  ceil(W / 2), so +floor(W / 2) per stage: W2 N1 37 x 1, W2 N2 63 x 2, W3 N2 3 x 2, W4 N2 2 x 4, W5 N2 1 x 4 = +181
  LUTs over the whole corpus (0 to a few per kernel); each reset bit adds one pin to rst's fan-out. Every route of the
  177 kernels changes (new netlist), so their shipped sdfs and the board specs go stale and are rebuilt.
- **Memo keys:** corner_audit.py and the rule's text change, so every AUTO_CKPT memo keyed on them is cold for flows
  that start after the landing (never land it under a running flow).
- **Behaviour:** no mux decode can read a power-up x (the 10403 class); the select's controller still starts empty
  (no token), so cycles and the steady state are unchanged; steer conditions keep their x on purpose.

## 7. Carry-over to the owner's 23:16 item 6 (loop-header selects from the test's fork, a 1-bit link holding 0 at reset)

select_storage() already answers "which storage does this select read, through forks / casts / fused regions / a merge's
olink or rlink", for every mux. In the census every select (1702) ends at its own link; the reviewer's 219 loop-header
selects are fed from control_merge's index through a fork into that link (PROGRAM 23:16 item 6; not re-counted here). For the lead, the same walk is the check that every header's select reaches the
new 1-bit link and nothing else, and _sel_rst()'s renaming (module swap, instance names and BD_SZ keys kept) is the
way to put the new link in without moving any rule chain's name. The difference that matters: BDC_SEL_RST resets only
the DATA (bd_latch_rst RESET_VALUE 0, controller still empty: no token); the lead's link must start FULL, a token of
0 at reset, so its controller is the set variant (bd_c2_set's polarity in bdc_link_rst's controller) and the event
graph / rules must start with that token marked (rule M, the ring's three-storage count, the eventgraph's initial
marking) -- new work, not in this patch. The rule side carries over as is: tighten.py / corner_audit.py now know a
bd_latch_rst bit as a latch and keep its reset pin out of the data pins (cells/verify/test_rst_latch.py), which the
new link's data bit needs too; check that the set-variant controller's cell names match RE_UPSTREAM_BD_LINK's
`ctl.(u.u|ub|ua|uld|ult)`. Selects the lead does not reach (non-header muxes, e.g. x8 iterative_sqrt's 17-input exit mux
umux3 with its 5-bit index) still need BDC_SEL_RST's data reset for this FAIL class; with both, every mux select is
defined at start-up. The steer exclusion (formal C17, hangs.md) applies unchanged: reset a steer's condition only if a
token there at reset is what the C means.

## What this does not show

Anything on silicon. Any route-level result: no route with the knob reached a draw or a VCD (section 4). Whether the change costs time on routes (the A/B). That no other start-up x reaches a mux
decode on some route (only the select's own storage is reset; a steer condition's x is kept on purpose). The
BD_LINK_DC variant: bdc_link_rst always uses the Muller controller (bd_link_ctl), as BDC_LINK_RST's does.
