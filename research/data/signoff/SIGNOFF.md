# Corner sign-off for our side (stage B) -- research/data/signoff/SIGNOFF.md

## 0. PREDICTION, written 2026-12-23T00:45Z before any sign-off number was computed

Sample, chosen by kind before any stage-B result (same 6 shipped routes as stage A): brl_s4 (branchloop s4 p8, tight
loop), lfsr_s1 (lfsrfind s1 x2, loop), mul_s1 (mul_example s1 x2: DSP + RAM), gather_s4 (gather s4 x2: memory),
lfsr_s2 (lfsrfind s2 x4: x4 form), horner_s2 (horner s2 x8: x8 form, 27 DSP).

Numbers that drive the prediction (prjxray, lfsr_s1's arcs.tsv, median over arcs): within ONE corner MAX/MIN is
1.24 for cell arcs (LUT IOPATH; SLOW 1.240, FAST 1.244) and 1.16-1.18 for interconnect (FAST 1.157, SLOW 1.179).
Today's rule puts both legs at ONE band position (0.20 / 0.31 of FAST_MIN..SLOW_MAX) and adds a residual guard:
rule A family req >= 1.03 x data + 50 ps; rule E / J 0.90 x req vs 1.10 x sel (ratio 1.22).

(a) worst-case direction, no CRPR (must-be-later leg at the corner's MIN, must-be-earlier at its MAX):
  * rule A / A' / A'j rows: the request must cover ~1.20-1.24 x the data leg instead of 1.03 x + 50 ps. Every route is
    sized to ~0 margin today, so I expect most A-family rows NEGATIVE at SLOW by ~15-20 % of the data leg's SLOW_MAX
    delay (a 2-4 ns data leg: -300 to -800 ps), and at FAST by about the same fraction (half the ps).
  * rule E rows: the guard ratio today (1.10 / 0.90 = 1.22) is about the sign-off's; E rows move by a few % only
    (worse where the select leg is LUT-heavy, better where it is wire-heavy). Rows whose select side carries a
    delay line (fork-out line) get WORSE: today the line sits at the chains' band, under sign-off at MAX.
  * CARRY4 / F7 on a data leg: today at m36 (0.355 / 0.482 of the range), under sign-off at SLOW_MAX: carry-heavy data
    legs (mul, horner adders, lfsr compares) lose an extra ~100-300 ps.
  * verdict: all 6 routes NOT CLEAN under (a), at both corners; SLOW and FAST bind about equally often in
    elements (the ratios are equal), SLOW by more ps.
(b) exact CRPR: credit ~0 on almost every row. The legs leave the launch node on different sinks of one net, and
  prjxray gives one arc per sink (the shared trunk of the net cannot be split: pessimistic split = no credit). I expect
  credit only on rows whose two legs pass one LUT before diverging (a fork stem): a handful of E rows, <= ~100 ps each.
(c) CRPR + one value per element type per corner (cells one value, wires one value): the worst vertex of
  {cells MIN/MAX} x {wires MIN/MAX}. Both legs see the same value per type, so the margin is roughly today's rule
  WITHOUT its guard at a band near 0 or 1: I expect (c) to be MORE permissive than today's rule (no 3 % / 50 ps,
  no 0.90 / 1.10): few or no negative rows, the worst at the mixed vertices (cells MAX + wires MIN or the reverse),
  where a cell-heavy leg races a wire-heavy one.
Cost (a) to our lines: pads only on A-family-bound lines, +20-25 % elements on each such line; kernel time +10-20 %
(the A-bound lines are on the critical cycles of these loops). (c): no pads, lines could shrink (not measured here).

## 1. Today's rule, mapped onto the sign-off, and what replaces each piece
| today | what it stands for | under the sign-off |
|---|---|---|
| ONE band position per run (0.20 and 0.31 of FAST_MIN..SLOW_MAX, both legs at the same position; chains at the band, CA_SIZERULE) | where on the die's delay range the board sits; both legs at one point (no on-chip variation between them) | two corners, SLOW and FAST, each with its own MIN and MAX (prjxray's four values, Vivado's sign-off bounds). No band. |
| residual guards: rule A family req >= (1 + a_frac 0.03) x data + a_min 50 ps; rule E / J 0.90 x req vs 1.10 x sel (AUTO_GUARD_E; skew.py's own 0.772 / 1.155) | within-die scatter between the two legs at one band point | the MIN / MAX assignment by side: the must-be-later leg at the corner's MIN, the must-be-earlier at its MAX (within one corner MAX / MIN = 1.24 on cell arcs, 1.16-1.18 on wires). Guards 0 (GUARD_LO = GUARD_HI = 1, req_guard 0). |
| 8.5 % (median ring scatter) | a measured scatter, never a guardband (CLAUDE.md) | unchanged: a diagnostic for the board's position, not an input of the check |
| chains at the band, data cells (CARRY4, F7/F8, FF) at SLOW_MAX (--cell) or at board item 36's point (CA_CELL_BAND=m36) | a delay class decides the corner of an arc | RETIRED with the sign-off: an arc's value is chosen by the side of the constraint it is on, never by its cell class. CARRY4 on a data leg is at MAX; a delay line on rule F's flush or on an E row's select side (fork-out line) is at MAX there. CA_CELL_BAND=m36 has no meaning under the sign-off. |
| CA_PAD_STALL_PS=10 | stop padding a line that sits on BOTH legs of a race (each element leaves the same deficit) | RETIRED with the sign-off as a rule input, but the case remains: under min/max a line on both legs LOSES (MAX - MIN) per element on that constraint, so padding it makes the row worse, not stalled. The sizer must not pad a line whose slope on the row is <= 0 (it can read the slope from the two walks directly: the line's arcs on the min leg vs the max leg). |
| race_mc's random draws (4.5 sd), race_kappa (0.13) | a probability that a latch-fed steer race is lost | DIAGNOSTIC only. The race is a constraint like any other: request leg (must be later) at MIN, condition leg at MAX, per corner; it decides. race_kappa already computes exactly this split (request at its arcs' minima, condition at their maxima, one prjxray corner at a time); under the sign-off its kappa >= 0 IS the check (target 0, not 0.13). |
| BD_RAM_GUARD_PS=400 (rule B: the vendor's setup window + 400 ps) | within-die scatter between the RAM's clock and its payload (tighten.py: race_mc draws on if_loop_1) | a residual guard: 0 under the sign-off, like the others (the MIN / MAX assignment is the derate). prjxray gives T_SU / T_HOLD as one number per window for every corner (xray_delay.ram_checks), so they stay |
| rule C's T_CO = 2454 ps (the RAM clock-to-out at SLOW_MAX), a constant at every band | the RAM's data is out before its ack rises | read per corner from the SDF's CLK -> DO arcs at the corner's MAX (FAST 1098, SLOW 2454; signoff_audit.ram_tco). At FAST the constant alone made every C row -505 to -647 |
| the full stack's draws, uniform over [0.20, 1.0] / m36 | judging a route by sampled corners | diagnostic (GLS); the sign-off decides a constraint, the GLS checks function |

## 2. FAST_MAX in xray.sdf (keep/xray_fastmax.patch, cells/gls/fid/xray_delay.py only)
xray_delay.py computes all four prjxray values per arc and wrote three (FAST_MIN:SLOW_MIN:SLOW_MAX); --arcs had four.
The patch writes the fourth after each IOPATH / INTERCONNECT as an SDF block comment, and says so in PROGRAM:
    before  (IOPATH A1 O6 (45:100:124) (45:100:124))
    after   (IOPATH A1 O6 (45:100:124) (45:100:124)) /* FAST_MAX 56 */
(lfsr_s1, a LUT6 A1 -> O6 arc: FAST_MIN 45, FAST_MAX 56, SLOW_MIN 100, SLOW_MAX 124). An arc xray_delay keeps at
nextpnr's one number (v:v:v, 232 bench-side CARRY4 arcs on lfsr_s1 whose escaped names it does not resolve) gets no
comment; signoff_audit.py reads FAST_MAX = v there.
What changes, measured on all 6 sample routes (scripts: keep/tools/xray4.sh, gen_parse_cmp.py):
- the SDF with the comments stripped (and the PROGRAM line restored) is byte-identical to HEAD's; arcs.tsv is
  byte-identical (6 / 6 routes; 48553 to 459962 comments per route);
- GLS: cells/gls/gen.py's read_sdf (the GLS's only reader of xray.sdf; iverilog reads gen.py's annot.sdf) parses
  identical tables from both, in every GLS_SDF_FIELD mode (min, typ, max, band; lfsr_s1). So annot.sdf and
  netlist_baked.v are unchanged: GLS unaffected. No GLS was run.
- corner_sdf.py's corner SDF is identical modulo the comment (lfsr_s1, CA_CELL_BAND=m36, band 0.20); tighten / skew /
  arb_fork read triples by regex from the line start, and the comment holds no "(" or triple.
- NOT changed: the route identity (sdf md5 is nextpnr's SDF, not xray.sdf). CHANGED: xray.sdf's own bytes and md5,
  and cells/gls's tree id -- a memo key of AUTO_CKPT flows (MEMORY: memo keys are git tree ids): land it between flows.

## 3. Results on the 6-route sample (NOT PUBLISHED: the constraint set goes to audit and formal first, SIGNOFF_ASK.md)
Method: research/tools/signoff_audit.py on each shipped route (rebuilt byte for byte; nextpnr npnr_a18
8eb763d9512916cd; prjxray SDF from xray_delay.py with the FAST_MAX patch), the shipped flow's BD_* / CA_* environment.
Per corner 5 audit runs: the twin run (variant a; b from its captured paths + signoff_netsplit.py) and the four vertex
runs (variant c); plus today's rule re-read at its two bands (corner_audit's own soak.sdf of the band, guards 0.90 /
1.10 / 3 % + 50 ps) for the "today" columns. Gating rows = rules A E F H I K L B C J (+ Ch); superseded rows (D, a, j)
are not counted. Per-row TSVs: keep/signoff_results/<route>/{slow,fast}.tsv (a, b, credit and how, c and its worst vertex, the four
vertices, today's two bands, the knob).
Checks on the method (lfsr_s1): the vertex runs with CA_FAST's memo give the same rows as without it (10 / 10 runs,
148 rows each); twin identity and monotonicity: 3.6.
Rule C and rule B under the sign-off (fixed in signoff_audit.py before the numbers below; mul_s1 and gather_s4 rerun
02:03Z). Two RAM terms in tighten.py are constants, not arcs:
- rule C compares the uco line with T_CO = 2454 ps, the RAMB18E1 clock-to-out at SLOW_MAX. At the fast corner the
  sign-off reads it at FAST_MAX (1098; FAST_MIN 585, SLOW_MIN 1353), taken from the corner SDF's CLK -> DO arcs
  (signoff_audit.ram_tco). With the constant, all 8 C rows at FAST were -505 to -647 under (a), (b) AND (c): an
  artefact of the constant. Read at the corner they are +709 to +851.
- rule B adds BD_RAM_GUARD_PS (400 in the shipped flow) to the vendor's setup window. It is a residual guard for
  within-die scatter (tighten.py's own comment: race_mc's draws), like the 3 % + 50 ps and the 0.90 / 1.10, so the
  sign-off sets it to 0. The run with 400 is kept: mul_s1 FAST B rows (a) -836 / (b) -534 / (c) -325 with 400 become
  -436 / -134 / +75 with 0. prjxray gives the RAM setup and hold windows as one number for every corner
  (xray_delay.ram_checks: the larger end of each window), so T_SU / T_HOLD do not change with the corner.

### 3.1 Results (gating rows; ps; "today" = today's rule at its two bands, from the same audits)
| route | corner | gating rows | today 0.20 < 0 | today 0.31 < 0 | (a) < 0, worst | (b) < 0, worst | (c) < 0, worst | (c) worst vertex | CRPR > 0 rows (max) |
|---|---|---|---|---|---|---|---|---|---|
| brl_s4 | slow | 175 | 0 | 0 | 11, -815 | 5, -815 | 0, 277 | cmin_wmax | 33 (558) |
| brl_s4 | fast | 175 | 0 | 0 | 14, -261 | 9, -261 | 0, 78 | min | 32 (218) |
| lfsr_s1 | slow | 119 | 0 | 0 | 5, -337 | 4, -241 | 0, 248 | cmin_wmax | 17 (436) |
| lfsr_s1 | fast | 119 | 0 | 0 | 4, -223 | 4, -223 | 0, 101 | min | 17 (164) |
| lfsr_s2 | slow | 175 | 0 | 0 | 12, -309 | 9, -309 | 0, 226 | min/cmin_wmax | 23 (873) |
| lfsr_s2 | fast | 175 | 0 | 0 | 12, -240 | 10, -240 | 0, 38 | min | 23 (340) |
| mul_s1 | slow | 112 | 0 | 0 | 3, -414 | 2, -204 | 0, 154 | cmin_wmax | 9 (777) |
| mul_s1 | fast | 112 | 0 | 0 | 10, -2198 | 8, -2198 | 2, -1215 | cmax_wmin | 10 (354) |
| gather_s4 | slow | 108 | 0 | 0 | 6, -587 | 4, -409 | 0, 296 | min | 21 (533) |
| gather_s4 | fast | 108 | 0 | 0 | 7, -1818 | 6, -1818 | 1, -1017 | cmax_wmin | 21 (242) |

Today's rule passes every route at both bands (worst today: 0 to 93 ps). The sign-off finds every route NOT CLEAN under
(a) and (b) at both corners; under (c) the three LUT-only routes are clean at both corners and the three routes with
DSP48E1 cells (mul_s1 12, gather_s4 2, horner_s2 27) fail 1-2 rows each at FAST. Per row: keep/signoff_results/.

### 3.2 What the negative rows are
LUT-only routes (brl_s4, lfsr_s1, lfsr_s2). (a): 4-14 rows per corner, the worst -815 (brl_s4 SLOW, A'j uandi16, a
9.3 ns data leg). They are A / A'm / A'j rows (the request line at MIN, the operator at MAX: 1.24 x on LUT arcs,
1.16-1.18 x on wires), E rows, and 1-2 I rows. CRPR (b) removes every E row (the two legs share the launch and the
first C-element/fork LUTs: 158 ps median credit) and leaves most A rows (their legs leave the launch on different pins;
only tighten.check() rows with a shared start get credit, 4 A rows lifted over all routes). (c): no row below 0, worst +38 (lfsr_s2 FAST) to +277: the same-type spread cancels.

DSP routes. The worst rows are A'j / I rows with long data legs: horner_s2 A'j uaddi16 (148-link line) -4382 SLOW /
-5179 FAST, mul_s1 A'j umuli1 / umuli3 about -2.1 ns at FAST, gather_s4 A'j uaddi1 -1818 FAST. Where the data leg runs
through DSP48E1 cells (umuli1 / umuli3, uaddi16: data FAST_MAX / FAST_MIN 1.35-1.45, against 1.24 for LUTs) the size
comes from prjxray-db having ONE arc per DSP BUS, e.g. timings/DSP_L.sdf, cell
DSP48E1_AREG_0_A_INPUT_DIRECT_MREG_0_PREG_0_USE_DPORT_FALSE_USE_MULT_MULTIPLY: (IOPATH A P (0.609::1.642)(1.391::3.841)).
xray_delay.py gives every bit pair that bus arc, so its MIN..MAX within a corner spans the bits and the paths through
the multiplier, not only dies: MAX / MIN = 2.50 at FAST, 2.68 at SLOW (median over 348138 DSP arcs on horner_s2),
against 1.24 LUT, 1.32 CARRY4, 1.16-1.18 wires. The sign-off takes the data leg at MAX, the worst bit at that corner:
the right bound for the worst bit, and the wrong one only if a per-bit model shows the critical bit faster.
The band model is not a die. On the FAST_MIN..SLOW_MAX band an arc's FAST_MAX sits at 0.304 for DSP48E1, 0.274 for the
RAM clock-to-out, 0.139 for a LUT, 0.116 CARRY4, 0.123 FF, 0.109 for a wire (medians, gather_s4 + horner_s2 arcs4.tsv). So today's band 0.20
puts LUT request lines ABOVE the fast corner's MAX and DSP / RAM arcs BELOW it. With NO on-chip variation and no guard,
every arc at FAST_MAX (vertex v_max) already fails mul_s1 umuli1 -424 / umuli3 -176 (DSP data legs), horner_s2 uaddi20
-302 and gather_s4 uaddi1 -292 (also -346 with every arc at FAST_MIN). The last two data legs are not DSP-dominated
(FAST_MAX / FAST_MIN 1.26 and 1.17): I did not isolate what makes them fail at a uniform corner while passing at band
0.20. All four pass today's rule (+12 to +1528 at its two bands). They are races a die at the fast corner would lose; whether any of our
boards is such a die is NOT shown (the boards' rings put them at 0.20-0.31 on this band, and today's rule is calibrated
to that). CA_CELL_BAND=m36 measured CARRY4's own position on the board (0.355); nothing measures DSP48E1's or the RAM
clock-to-out's.

RAM rows (mul_s1, gather_s4). Rule B (port A setup): (a) -48 to -972 at FAST, gather_s4 also -573 / -587 at SLOW; (b)
credits the request and payload's shared start (up to 431 ps); (c) +75 to +1539. Rule C after the T_CO fix: all
positive. Ch (hold bound): +2967 and up. mul_s1's two I rows at FAST (-966, -689) are load data (ulink_n16/n22, knob
ulink_n_dataResult*; data FAST_MAX / FAST_MIN 1.33, above the LUT's 1.24): (c) +117 / +393.

### 3.3 CRPR: (a) against (b)
Where the credit comes from (all 6 routes, both corners; rows with b > a):
| rule | rows with credit | median | max | how |
|---|---|---|---|---|
| E | 250 | 158 | 777 | skew.py's divergence point: the replayed predecessor chains of both walks, sum of MAX - MIN over the shared arcs |
| A (check() rows) | 15 | 88 | 873 | tighten.check(): both legs from one start, paths from a predecessor-tracking replay |
| B (check() rows) | 11 | 302 | 431 | as A |
| J | 62 | 26 | 134 | arb_fork's own shared-route estimate c (an estimate, not a replay) |
Inside a net (signoff_netsplit.py, xray_delay's RC tree: the shared pips / wires of two sinks by identity): 11-52 leg
pairs per route, credit > 0 on 3-14, at most 330 ps SLOW (horner_s2, 26 shared elements); unresolved 0 after mapping
tighten's folded bd_c2n_split names to the routed JSON. One pair is a BUFG clock net to two bench flops (gather_s4),
whose FAST credit (225) exceeds its SLOW credit (85): prjxray's clock elements; not followed up.
Of the 137 rows below 0 under (a) (all routes and corners), (b) lifts 38: all 33 E rows, 4 A, 1 B.
PESSIMISTIC SPLIT (credit 0) on every row of rules F (212 rows), H (778), I (308), C / Ch (16 each) and the A rows that
are not check() rows (152): their legs are walked separately (walk_floor, tighten's own loops) and the audit does not
expose both paths. Taking the split there is the conservative direction; it is where (b) could still move.
J's credit is arb_fork's estimate, not exact (84 rows).

### 3.4 The PREDICTION (section 0) against the measurement
- (a): all 6 routes NOT CLEAN at both corners: RIGHT. "Most A-family rows negative, by 15-20 % of the data leg":
  WRONG on the LUT routes: 4-14 of 119-175 rows per corner, -24 to -815 ps; most A rows keep a positive margin (why
  they had that much room under today's rule was not analysed).
- E rows "move by a few %": WRONG under (a): 33 E rows go negative (to -433, horner_s2 SLOW). RIGHT that they are not
  a real cost: (b) lifts all of them.
- (b) "credit ~0 except a handful of E rows, <= ~100 ps": WRONG. E rows share up to 7 nodes past the launch (C-element,
  fork LUTs): 250 rows with credit, median 158, max 777 ps.
- (c) "more permissive than today, few or no negative rows, worst at a mixed vertex": RIGHT on the LUT routes (0 rows;
  the worst vertex is min or cmin_wmax). WRONG on the DSP routes: 1-2 rows at FAST, -1017 to -1215, at cmax_wmin.
- "Carry-heavy data legs lose 100-300 ps": the DSP effect is an order of magnitude larger (-1.7 to -5.2 ns), and I
  did not predict the band model's under-read of DSP / RAM at the fast corner (3.2).

### 3.5 Cost (elements per line; kernel time NOT measured)
Pad-only estimate (keep/tools/so_cost.py: every row below 0 charged to its knob at the corner's MIN element; no line
shortened, no re-measure; rows without a knob, rule B, counted):
| route | elements shipped | (a) | (b) | (c) |
|---|---|---|---|---|
| brl_s4 | 213 | +16 (+7.5 %), 15 lines | +10 (+4.7 %) | 0 |
| lfsr_s1 | 138 | +7 (+5.1 %), 6 lines | +6 (+4.3 %) | 0 |
| lfsr_s2 | 186 | +14 (+7.5 %), 13 lines | +11 (+5.9 %) | 0 |
| mul_s1 | 251 | +33 (+13.1 %); 4 B rows unpriced | +32 (+12.7 %); 3 B | +11 (+4.4 %): umuli1 / umuli3 |
| gather_s4 | 231 | +14 (+6.1 %); 5 B rows unpriced | +12 (+5.2 %); 5 B | +5 (+2.2 %): uaddi1 |
| horner_s2 | 602 | +63 (+10.5 %), 31 lines; uaddi16 148 -> 173 | +57 (+9.5 %) | +11 (+1.8 %): uaddi16, uaddi20 |
The sizer's own proposal under (a) (research/tools/signoff_size.py: corner_audit's CA_SIZERULE sizing with the twin
walks and guards 0, one step on the shipped route, no reroute; SLOW and FAST merged per line as merge_rules.py merges
bands; keep/tools/size_cmp.py):
| route | shipped | SLOW | FAST | merged | lines up (elements) | lines down | largest |
|---|---|---|---|---|---|---|---|
| brl_s4 | 213 | 223 | 224 | 229 (+16, +7.5 %) | 15 (+21) | 4 (-5) | uandi16 8 -> 12, umux0/4/5 +2 |
| lfsr_s1 | 138 | 136 | 137 | 140 (+2, +1.4 %) | 6 (+9) | 5 (-7) | ucmpi2 9 -> 12, ucontrol_merge3 1 -> 3; ucmpi0 12 -> 10 |
| lfsr_s2 | 186 | 190 | 192 | 195 (+9, +4.8 %) | 13 (+19) | 7 (-10) | ucmpi4 5 -> 8; ulink_n24__1_folink 5 -> 2 |
| mul_s1 | 251 | 227 | 297 | 299 (+48, +19.1 %) | 9 (+64) | 6 (-16) | umuli1 43 -> 66, umuli3 41 -> 63, 4 usetup +3..+4; 4 uco 12 -> 8 |
| gather_s4 | 231 | 212 | 258 | 260 (+29, +12.6 %) | 9 (+45) | 7 (-16) | uaddi1 30 -> 49, 2 usetup +10; 4 uco -2..-3 |
| horner_s2 | 602 | not run (the x8 sign-off audit alone took 34 min) | | | | | |
The sizer both pads and SHORTENS: lines whose rows have room under the sign-off give it back (the uco lines of mul_s1,
12 -> 8, now that rule C reads the RAM at the corner). Its base verdicts agree with signoff_audit's (a) counts on all 10
runs (rows below 0, SLOW / FAST: brl_s4 11 / 14, lfsr_s1 5 / 4, lfsr_s2 12 / 12, mul_s1 3 / 10, gather_s4 6 / 7), a
check of the CA_FAST + twin path against the unmemoized twin. The FAST corner binds the DSP / RAM lines, SLOW most LUT
lines. One step: a padded line moves other rows (E rows on both legs, F), which the next step would re-measure.
Kernel time: NOT measured. The added line delay is not a kernel-time change (only lines on the critical cycle count,
and shortened lines give time back). The cheapest measurement on the same placement: eventgraph.py on a
fullstack_dump.sh run of the shipped route, then research/tools/eventgraph/sizewhatif.py GRAPHDIR with the merged
sizes.vh (signoff_results/<route>/size_merged_sizes.vh, merge_rules.py of the two corners); a rerouted build's timed graph after.

### 3.6 Checks on the method, and what is NOT shown
- twin identity (tests/twin_identity.py, lfsr_s1 SLOW): the twin walks with the MIN map = the MAX SDF reproduce the
  plain MAX run row for row (148 rows, 0 differ); with the real MIN map no non-J row is above the plain MAX run
  (monotone, 0 of 148). tests/twin_fast_eq.py: the twin with CA_FAST's memo installed over it gives the unmemoized
  twin's rows (148 / 148). That is the base run only; corner_audit's forked per-line runs under the twin are checked
  only through the verdict counts above.
- vertex runs with and without CA_FAST: identical rows (lfsr_s1, 10 / 10 runs, 148 rows).
- NOT shown: any board or GLS result. The sign-off is a static bound on the prjxray model; a negative row is a race a
  die at that corner could lose, not a failure seen. (c)'s vertex argument assumes the margin is concave in the two
  per-type values (a min of sums against a max of sums), which holds for one row's two walks but the walks' path
  choice can change between vertices (SIGNOFF_ASK.md Q-S3). prjxray's DSP bus arcs make the DSP rows' MIN..MAX a bit
  range: a per-bit DSP model could move those rows either way. One placer seed per route (the shipped one): no scatter.

## 4. What the sizer needs to target the sign-off (a variant-(a) prototype: research/tools/signoff_size.py, 3.5)
- Corners: the rule's two bands (AUTO_RULE_CORNERS 0.20 / 0.31) become the two prjxray corners, SLOW and FAST, each
  one twin run (signoff_audit.install_twin inside corner_audit.worker); merge_rules.py merges them as it merges bands.
- Dependencies: corner_audit's per-line "zero this line" runs work unchanged under the twin walks (a scaled arc's
  MIN twin is scaled by the same factor: twin weight = w x MIN / MAX), but a line now has TWO slopes on a row --
  what one more element buys on the min leg and costs on the max leg. A line on both legs of a row (an E row's
  fork-out line on both sides, rule F's chain) LOSES (MAX - MIN) per element: the pad target must be a line whose
  net slope on the row is > 0 (this replaces CA_PAD_STALL_PS, which only detected the zero-slope case).
- Pricing: an element's cost at the corner's MIN when the line pads a request, at MAX when it is on the early side;
  the per-link cost model (c_own) per corner.
- CA_FAST: research/tools/signoff_size.py installs the twin before corner_audit's base run, under ca_fast's memo (which
  keys every walk by its `longest` flag, so a MIN table never serves a MAX walk). Checked: the twin with CA_FAST's memo
  gives the unmemoized twin's rows (tests/twin_fast_eq.py, lfsr_s1, 148 / 148), and the sizer's base verdicts equal
  signoff_audit's (a) counts on 4 runs (section 3.5). corner_audit's forked per-line runs under the twin are NOT
  checked row for row.
- RAM terms: rule C's clock-to-out at the corner's MAX (signoff_audit.ram_tco), rule B's BD_RAM_GUARD_PS 0; both done
  in signoff_audit.py and signoff_size.py.
- Races: race_pad pads a race below kappa 0 (race_kappa at both corners), not below 4.5 sd; race_mc is reported only.
- C-element return: ceret_gate at both corners with the return at MIN and the loop at MAX, guards 1.
- (c), if audit picks it: four vertex runs per corner instead of one twin run; the sizer pads on the worst vertex.
