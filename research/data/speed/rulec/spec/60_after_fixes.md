# 60 -- the rule as it should be after PROGRAM 23:16 items 4 and 5 (target spec; TODAY vs SPEC)

Source: research/PROGRAM.md, "afpga session, 2026-12-22 23:16 UTC", item 4 (timing safety: "CLEAN" can mean "a check did
not run") and item 5 (speed-ups: kernel nets only); the 22:47 section (corner sign-off). Every delta below is marked
"TODAY: <what HEAD e1a3615e58 does> | SPEC: <the target>". The other parts (05-50) describe TODAY; each place they
touch carries a pointer "(60.x)". The corpus and rulec_cmp.py compare against TODAY's Python; when the Python changes
land (a separate helper), the corpus is re-cut with the new tree (gen_round.sh, same rounds.txt). OPEN = the Python
change has not fixed the detail yet; the port should leave it configurable until it does.

## 60.1 Input scope: kernel nets only (item 5)

TODAY: xray_delay.py computes prjxray delays for every net of the whole design each round (05 section 3); corner_sdf
rewrites every arc (05 section 5); tighten / skew / arb_fork parse the whole SDF and audit the whole design (20.0, 30
section 0). Only kernel results reach a proposal or a verdict: sized_lines need the prefix macro "BD_SZ_BRIDGE_I_UDUT_"
(50 S.3), and sized / gating rows need kernel_con(k) = k.split()[1] startswith "bridge_i.udut." (50 S.4).
report.txt also lists non-kernel constraints (no output in the OUTCOME tier depends on them).
SPEC: the port computes delays only for the KERNEL SCOPE.
- Names cannot define the scope. On usqrt s1 x2 r1, the SDF has 8745 instances: 2453 named bridge_i.udut.*, 3525
  abc-mapped `$abc$...` LUTs with no hierarchy (yosys flattens them; their `src` attribute names lut_map.v, not a
  module), 187 other bridge_i.*, 2580 other. Kernel datapath logic sits in the `$abc$` cells.
- Definition: KSCOPE = every arc that some kernel constraint's computation reads. For each kernel constraint:
  - its walk sources: 20.12 (A, H, I, F, L, K, B, C, D), 30 section 6 (E: launches, levels), 40 / 41 (A', A'm, A'j);
  - their forward cones, not expanding S except at the start (10.10);
  - for the level walks, up to the deepest level read (30 section 6).
  This is computable from topology alone (one labelled multi-source BFS). The backward searches that FIND sources
  (cell_boundary, starts_reaching, back_reach, upstream) read topology only, never delays.
- HAZARD, design-wide statistics: four prices are taken over the whole design today.
  - median_hop(edges): the upper median of ALL positive arc weights (10.13).
  - measure_delay_element: medians over every chain link in the SDF file (10.13).
  - c_lo / lut_lo / means: min and mean over every chain of the route (50 S.2).
  Restricted to KSCOPE, these can change.
  - SPEC: compute them over the same set as TODAY (whole design), or show on the corpus that the KSCOPE values give
    OUTCOME SAME; otherwise the restriction is a flow change and needs an A/B.
  - OPEN: which of the two.
- Check: a KSCOPE port is compared with the whole-design reference corpus as it stands; no re-cut is needed for 60.1.

## 60.2 The verdict: CLEAN / NOT CLEAN (item 4)

TODAY:
- A round is "clean 0" iff the merged rule/negative_sized.tsv has no data row after race_pad (05 section 12;
  size_step.sh:35-57). auto_size's test is the same (nneg, auto_size.sh:830-832).
- Rows = kernel constraints of SIZED_RULES = set("AEFHIKLBC") (CA:190) with margin < slack 0, at either band
  (50 S.5), plus race_pad's rows.
- nextpnr's line_size.cc uses status.txt only for its log text; the loop ends on a no-op proposal or at round 7 and
  keeps the last route whatever the status (05 section 0).

SPEC: NOT CLEAN iff any of (a)-(g) below holds, at either corner. The verdict and its rows go with the route.

(a) A negative sized row, as today.

(b) An audit that DID NOT RUN.
- TODAY: the worker records tighten_rc / skew_rc / arb_rc (CA:341-368; arb_fork raising -> rc 2, CA:365-367) and
  report.txt only prints them: "audits exit: tighten %s, skew %s, arb_fork %s" (CA:1679). skew's "Rule E did not
  run. This is a gap, not a pass" exits 2 with zero E rows and reads CLEAN.
- SPEC: rc not in {0, 1} for any audit in the base run, at either band, -> NOT CLEAN, with a row per audit
  (row format OPEN).
- MEASURED, why rc 1 must NOT gate as it stands: tighten exits 1 on EVERY corpus round measured, the rule-clean ones
  included. These five rounds have no merged negative row at either band: branchloop p8, fill, test_memory_10,
  usqrt r4, horner r4. At band 0.20 tighten still reports 18 / 17 / 10 / 7 / 35 problems on them, made of:
  - rule D rows below 0 (14 / 15 / 6 / 4 / 29), a screen that rule E supersedes;
  - tighten's own A rows below 0 (7 / 3 / 4 / 5 / 8), re-labelled "a" and superseded by A' / A'm / A'j.
  Their logs also carry 46 / 57 / 24 / 26 / 100 "not audited" lines; tighten counts the F / L / K kind as problems.
  skew exits 1 on rule-clean routes too: on horner r4 at 0.31, an E row with |guarded margin| < 1 truncates to 0,
  prints "VIOLATED" and "+0" (30_skew_arb.md hazard 2), while corner_audit's test (margin < 0) passes it.
- So "any nonzero exit is NOT CLEAN", read literally, would fail every route. SPEC: rc >= 2 (did not run / raised)
  gates; rc 1 is decided by the rows.
- OPEN: whether superseded rows (D, raw A) and the margin-0 E rows get an explicit "covered by" mark.

(c) Rule J gates.
- TODAY: J rows are parsed (key "J {arbiter} c{k}", 30 section J) but SIZED_RULES leaves J out ("J has no delay
  line", CA:190), so a J row below 0 is reported and never counted.
- SPEC: a kernel J row with margin < 0 -> a row in negative_sized.tsv with fix "unfixable" (no line sizes it) ->
  NOT CLEAN. J stays out of the sizing (no sensitivity, no pad target).
- Measured: no J row below 0 on the 12 rounds checked (both bands).
- Rule D: not named by item 4; stays a screen (OPEN).

(d) Race check rows.
- TODAY (05 sections 8-10; race_pad.py:36-84), all of these read as a pass:
  - race_pad reads only lines matching its two regexes;
  - a short race whose link has no macro in the current sizes is skipped (race_pad.py:57-58, 71-72);
  - a race_kappa that exits nonzero just drops --kappa (size_step.sh:40-43);
  - race_find / race_mc failures are never read;
  - nothing parsed prints "no latch-fed steer race found".
- SPEC: each of these becomes a row (gating): an unparsed race line, a race without a line, race_kappa or race_find
  rc != 0. Row format OPEN.
- Per 22:47, the race decision itself moves to the min / max sign-off (60.3). race_mc and random draws become
  diagnostics.

(e) Gaps as rows.
- TODAY: these are prose or a list in report.txt ("gaps the audits report", CA:1726-1727): "not audited" (tighten),
  "not checked" / "no knob" (skew), rule C's "cannot pair" / "no path", RAM hold (a stated bound), capture-latch
  setup, arb_fork's A0 rise (audit fork 3) and a station's stale acknowledge (fork 4).
- SPEC: each kind is triaged into "covered by rule X, because ..." or a gating row. OPEN until the Python triage
  lands; the port keeps the gap list as today meanwhile.

(f) The C-element return gate.
- TODAY: auto_size.sh:224-330, research/tools/ceret_gate.py (not specced here). A fresh route whose worst internal
  C-element return is below 0 (GUARD_LO x return - GUARD_HI x the cell's own feedback loop, at FAST_MIN) is re-seeded
  up to 2 times, then the last route is KEPT ("kept with a C-element return below 0 guarded").
- SPEC: such a route is NOT CLEAN, and the return is checked at the slow corner too. OPEN: whether the return becomes
  a rule row inside the round (then the port computes it; a later part specs ceret_gate.py).

(g) Shipping.
- TODAY: auto_size ships the last route when no route was clean (auto_size.sh:15: "else the last route, NOT CLEAN";
  AUTO_SHIP_LEAST picks the least short), and in place nextpnr keeps the last round's route.
- SPEC: that route's verdict is NOT CLEAN and the flow counts it as such (never a pass). In the port, the final
  round's verdict and rows are an output of the sizing loop, not only log text.

## 60.3 Corner sign-off (22:47 item 1; 23:16 item 4)

TODAY (05 section 5):
- One weight per arc per band B: w = round-half-even(lo + b (hi - lo)), with lo = FAST_MIN and hi = SLOW_MAX
  (xray.sdf triple FAST_MIN:SLOW_MIN:SLOW_MAX, 05 section 3).
- b by cell class: chain cells and wires into them 0.20 at both bands; CARRY4 / SELMUX2_1 by CA_CELL_BAND=m36;
  SLICE_FFX 1.0; everything else B.
- Both sides of every constraint read the same weight. Guards: GUARD_LO / GUARD_HI 0.90 / 1.10 (E, J);
  req_guard max(int(0.03 t), 50) (A, F, H, I, K, L); T_SU + RAM_GUARD 400 (B).

SPEC:
- Two corners, slow and fast. At each corner, every constraint takes:
  - the path that must be EARLIER (data, select, the line being flushed) at the corner's MAX;
  - the path that must be LATER (request, capture) at the corner's MIN.
  The corners are SLOW_MIN / SLOW_MAX and FAST_MIN / FAST_MAX: four weights per arc.
- Delay lines get no special band. On rule F, and on E rows with a fork-out line on the select side, the line is on
  the must-be-earlier side, so it is taken at MAX (item 4).
- In walk terms:
  - the must-be-later arrival is today's `early` / shortest walk (min over paths), on MIN weights;
  - the must-be-earlier arrival is today's `late` / longest walk (max over paths), on MAX weights.
  So each corner has two weight sets, and Timing's tables are keyed by (start, confine, weight set).
- Per rule, the side of each walk (20.12; 30 section 6; 40 / 41): A, A', A'm, A'j, B, C, D, K, L, I take request
  walks on MIN and data walks on MAX.
- OPEN where a walk's sense and its side may differ; the Python change must state these:
  - F's early_fall from the tap net;
  - H's earliest_disturbance;
  - E's level walks (the request's earliest at MIN, the select's latest at MAX);
  - J's A0-late / grant-early / shared term (30 section J).
- INPUT CHANGE: xray.sdf does not carry FAST_MAX (xray_delay.py holds all four columns, xray_delay.py:41-45, and
  writes three, 05 section 3). The port reads the four prjxray values per arc from nextpnr's delay model (npnr). A
  sign-off corpus needs the inputs regenerated (xray_delay with four values) from each pack's soak_routed.json.
- Guards: OPEN. 22:47 says "the extra 1.155 / 8.5 % guard is then not needed on either side; say in the table what
  replaced it". Whether GUARD_LO / HI, req_guard's 3 % / 50 ps and RAM_GUARD stay under sign-off is the Python
  change's call.
- Retire CA_CELL_BAND=m36 and CA_PAD_STALL_PS with the sign-off. They are set outside corner_audit (size_step.sh /
  auto_size.sh env). Do not drop them by accident before then: the current corpus is m36.
- DIRECTION DECIDED (coordinator, journaled after 23:44 UTC): the WORST case as written above. The must-be-later
  path is taken at the corner's MIN and the must-be-earlier path at its MAX. The 22:47 sentence for ours ("must be
  later ... at MAX") is read as a slip: the same section's Dynamatic sentence and the standard setup check say
  otherwise.
- The OPEN items in 60.2 and 60.3 go to helper "signoff", which makes the Python gate fixes and our side of the
  sign-off and settles them in its REPORT.

## 60.4 What changes for the port and the corpus
- 60.1: the port may start KSCOPE-only now. The comparison stays against the whole-design corpus; the prices hazard
  is the thing to check.
- 60.2 and 60.3 change outputs (new rows, new weights). The port implements TODAY first, checked on the current
  corpus by OUTCOME. Then it implements SPEC behind the same switch the Python change uses, checked on the re-cut
  corpus.
- Until the Python changes land, rulec_cmp.py's OUTCOME compares TODAY's rows only. A SPEC-mode port is compared on
  the re-cut corpus.
