# pulsebrd REPORT (helper of the research agent; the body below = keep/README.md)

## STATE (03:05 UTC 2026-12-22, second helper) -- DONE
Done: design + 2 bitstreams (s1, s2; toolchain PASS, nextpnr 8eb763d9512916cd, fasm_audit PASS, bits EQUIVALENT,
all 64 pinned BELs honoured, s1 rebuild reproduces fasm/sdf/frames and the bit payload); GLS of both routes in both
wire models at x 0.23 (all 128 cells each) and s1 at x 0.50; predicted.tsv for both routes; selfcheck PASS on all
three (59 / 70 / 65 discriminating cells); offline harness test of pulse_measure.py 6/6 PASS.
Running: nothing.
Deliverables: keep/BOARD-ITEM.md (draft item, PREDICTION), keep/MANIFEST.txt (what goes where in the repo),
keep/README.md (= the body below; research/data/pulsewidth/README.md), keep/src, keep/board/s1 s2, keep/data.
Leftovers (not deliverables): $WD/wt (worktree, untracked sources only; remove with
`rm -rf $WD/wt; git -C /tmp/bot/repo worktree prune`), $WD/gls, $WD/build, $WD/pred, $WD/fake*, keep/data/fakeboard_s1
(stale scratch; MANIFEST says do not commit).
Not done / next if wanted: nothing on the board yet (that is the item). Possible follow-ups: a third route; low-pulse
cells (XNOR generator); a GLS run with a candidate per-wire pulse filter once the board gives the threshold table.

# pulsewidth -- which pulse widths the fabric passes: transport vs inertial GLS wires, a board experiment

A helper of the research agent (pulsebrd) made this, 2026-12-22 01:43-04:30 UTC. Nothing here has run on silicon.

## What this is
research/data/speed/vvp/README.md ("Candidates", "What follows" 3): the flow's GLS models every routed wire as a
TRANSPORT delay (prims.v ICBUF under -DGLS_TRANSPORT_IC), so any pulse passes; the INERTIAL build (no
-DGLS_TRANSPORT_IC: ICBUF is a specify path, a pulse narrower than the wire's delay is dropped) is 15-60x faster but
moves a Dynamatic edge. Which one silicon is closer to is a board measurement; this is that measurement, as a
ready-to-run board item (BOARD-ITEM.md beside this file: the draft, with the PREDICTION).

## The design (cells/hw/pulse_width/pulse_top.v; its header has the detail)
- Harness: ro_many_top's JTAG one (BSCANE2 USER1, 48-bit DR, TAG 0xA5, constants, echo, poison, 8 BUFG + 32-bit
  slot counters) plus control bits [11:10] mode and [12] enable. Power-up: hold = 0, nothing oscillates. Only the
  selected group (of 16) is ever live; the launch ring runs only while [12] is set; pulse_measure.py ends by parking.
- 128 cells (16 groups x 8 slots). One cell: fork LUT M -> arm A (kA LUT1) and arm B (kB LUT1) -> generator LUT G
  -> path under test (DUT) -> toggle flop (FDRE, D = ~Q, clocked by the DUT output). G's mode:
  RA = ~a (ring M -> arm A -> G -> 6-LUT return -> M), RB = ~b (the same ring through arm B),
  PULSE = a ^ b (M follows the launch signal: one high pulse per launch edge, width = the arm skew),
  NEG = 0 (arms still toggle, G gives nothing: the negative control, must count 0).
- THE PULSE WIDTH IS MEASURED ON THE BOARD: w = (P_RB - P_RA) / 2 is exactly the skew [arm B + G I1->O] -
  [arm A + G I0->O] that sets the XOR pulse (same pins, PIPs and arcs; mean over rise and fall). Ring periods are
  timed against the launch ring's count (ldiv) in the same window, so common-mode drift cancels; the launch ring's
  period comes from the host's window length (median over all windows). In the GLS the ring-derived w equals the pulse
  width seen at G's output in all 128 cells of both routes (within 1 ps).
- DUT kinds, kind = (g + b) % 8 (each once per group and once per slot): W (G -> flop, one wire), L1 / L2 / L8
  (1 / 2 / 8 LUT1), C4 / C16 (LUT1 -> CARRY4 S0 -> CO3, then CIN -> CO3 through 4 / 16 CARRY4 with S = 1: an adder
  chain's propagate path), RM (G pinned at SLICE_X2, flop at SLICE_X22, same row), RF (flop at SLICE_X42, 50 rows
  away). BEL attributes; all 64 pinned cells sit on their BELs in both routes.
- Width classes by group: arms (1,1) (2,2) (3,3) give routing-only skews (0-310 ps either sign: a fine grid),
  (1,2) (2,3) one LUT hop, (1,3) two, (1,5) four, (1,9) eight = the LONG positive control (2.4-3.1 ns, must pass
  everywhere). s1 widths: 21 cells < 50 ps, 12 at 50-90, 40 at 90-300, 36 at 300-1000, 19 > 1000.
- Counting: the launch ring (16 LUT1 + NAND, ~15 ns, an estimate) clocks ldiv; launch = ldiv[6] (an edge every 64 lck cycles,
  ~0.9 us); each slot samples its cell's flop through two flops and counts its toggles. f = pcnt / (ldiv >> 6) =
  pulses that toggled the flop per pulse launched (~10^6 per 1-s window).

## Build record
- `TC=$SHARED/research_tc/npnr_a18 cells/verify/toolchain.sh` passed (every patch line ok) before both builds;
  nextpnr sha256 8eb763d9512916cd (research/board/pulsewidth/s*/toolchain.txt). Recipe = carry_ring/build.sh's
  (hw/build_hw.sh's BD_NO_TIGHTEN BD_RLOC=none path), --freq 100, seeds 1 and 2. Source md5 c0336c315e729b8939c13de718f878a7.
- s1: bit md5 a7f42d46538062a4353787c918e27d0f, sdf md5 3fcc8bd97071b73482511e2365b82763, fasm md5 5098785a575a99125fdb1ef5ff6cd224.
- s2: bit md5 3849b9cebac39cb5c05eacac33dc9a47, sdf md5 bc6348d9b18062078afc9133424ba17a, fasm md5 36e1fbe66b6b82cc2eb0a64f25495649.
- Both routes: fasm_audit PASS (4238 LUT sites, 0 multi-name pins, 0 run together); full stack (fullstack.sh =
  carry_ring's steps): xray_delay (prjxray arcs: 35356 ok, 9268 const, 724 global, 4 nosink, none unresolved), fasm2net --bit (the netlist decoded from the .bit,
  7466 cells), fasm_equiv against the routed JSON: VERDICT EQUIVALENT (10659 nets with identical pip sets, 0 differ).
- Rebuild check (s1, same script, other directory, 02:50 UTC): synth JSON, routed JSON, fasm, sdf and frames
  byte-identical; the .bit differs only in its header (xc7frames2bit embeds the frames file's path): from the sync
  word on, the two bitstreams are byte-identical. So compare fasm / sdf md5 (or the payload), not the .bit md5.
- nextpnr's own timing (s1): lck 153 MHz, slot counters 175.6 MHz at its slow numbers, PASS at --freq 100. The
  fastest cell ring is 5.2 ns in the GLS at x 0.23, near that slot-counter figure (carry_ring had more room), so
  pulse_measure.py fails the rig if any ring reads > 30 % off the median board / GLS period ratio.

## GLS: both wire models on the netlist decoded from the bits
pulse_gls.py: GLS_MODEL=fid, prjxray delays at band x = 0.23, CARRY4 0.37 (the board's point, item 36, 2026-11-29
night). Two iverilog builds that differ ONLY in the wires: `-DGLS_TRANSPORT_IC -DGLS_FID` (the flow) and `-DGLS_FID`
(inertial). Per group: RA ring, RB ring, 20 launch edges in PULSE, 20 in NEG. gen.py: 66294 of 66294 IOPATH arcs
emitted (44138 wires). 16 groups x 2 models: 8.5 min on 3 cores. Tables: gls_s1_x023/gls_{transp,inertl}.tsv; per
cell: research/board/pulsewidth/s1/predicted.tsv.

What each model predicts (each rule reproduces its own GLS on every cell it decides: s1 114/114 and 117/117, s2
119/119 and 117/117):
- TRANSPORT (the flow): the pulse reaches the flop unchanged whatever the path (one wire, 8 LUTs, 16 CARRY4, a
  40-column wire); the only filter is the flop's ASSUMED clock minimum pulse width (prims.v TMPW 70 ps, decided at
  random in [50, 90]). f = 1 for |w| > 90 ps, f = 0 for |w| < 50, FLAT in path delay. s1 GLS, largest |w| that
  failed - smallest above which all passed, ps: W 49-79, L1 56-82, L2 23-118 (no cell between), L8 62-84,
  C4 62-137, C16 2-81, RM 55-78, RF 56-106.
- INERTIAL: a pulse dies on the first wire whose delay exceeds its width, so a cell passes only if |w| > its DUT
  path's LONGEST single routed wire D (LUT and CARRY4 arcs stay transport under GLS_FID). D at x 0.23 = 326-2452 ps
  (median per kind: W 653, L1 552, L2 440, L8 500, C4 791, C16 1080, RM 892, RF 2293). s1 GLS brackets: W 627-859,
  L1 483-556, L2 395-420, L8 316-650, C4 927-994, C16 595-1315, RM 632-825, RF 1553-3041: set by the longest
  wire, not by the number of stages.
- s1 has 59 DISCRIMINATING cells (|w| between 90 ps and 0.85 D: transport says arrives, inertial says dies), 4-11
  per kind. NEG: 0 toggles in every cell, both models. LONG group: f = 1 in every cell, both models.
- s2 (seed 2, the same procedure; 20.5 min wall at node load ~100): ring-derived w = the width at G's output in
  128/128 cells (s1 too); widths 16 < 50 ps, 9 at 50-90, 43 at 90-300, 43 at 300-1000, 17 > 1000. D median per kind:
  W 570, L1 563, L2 482, L8 481, C4 785, C16 938, RM 874, RF 2342 ps. GLS brackets, transport: W 67-90, L1 61-104,
  L2 16-87, L8 71-149, C4 25-68, C16 32-93, RM 38-111, RF 71-112 (the 50-90 runt band seen through the grid);
  inertial: W 660-1724, L1 438-893, L2 496-705, L8 380-775, C4 647-1567, C16 816-1541, RM 489-919, RF 1271-2892.
  70 discriminating cells. NEG 0 and LONG f = 1 in every cell, both models.

## Separation shown before any board run
- pulse_judge.py applies each model's rule to the width THE BOARD measures (D scaled by the board / GLS ring-period
  ratio). pulse_selfcheck.py feeds it a "board" made from each GLS (w from that GLS's rings, f from its flops):
  transport GLS -> TRANSPORT-LIKE (59/59 discriminating cells on s1, 70/70 on s2); inertial GLS -> INERTIAL-LIKE
  (59/59, 70/70). Negative controls, which must not give a verdict: f shuffled across cells -> NEITHER (s1, s2);
  f inverted -> NEITHER (s1, s2) (selfcheck_s1/, selfcheck_s2/).
  The shuffled control first came out at 84 % transport, within reach of the 90 % bar (the discriminating cells all
  read "arrives" under transport, so a pass-rich random board leans that way); a verdict now also needs >= 90 %
  agreement on ALL the cells a model decides (shuffled: 70 % on s1, 76 % on s2).
- The die will not sit exactly at x 0.23 (the August-ring thermometer moved 7.7 % between nights). s1 simulated at
  x 0.50 / CARRY4 0.60 (rings 1.35x slower) and judged against the x 0.23 predictions, D scaled by the ring ratio as on
  the board: transport -> TRANSPORT-LIKE (65/65 discriminating, 119/119 decided), inertial -> INERTIAL-LIKE (65/65,
  117/117); inverted f -> NEITHER; shuffled f -> NEITHER only because of the all-cells requirement (it read 92 %
  transport on the discriminating cells, 76 % on all: without that requirement this control would have FAILED to
  fail). gls_s1_x050/, selfcheck_s1_x050/. Inertial brackets there (ps): W 847-1164, L1 666-744, L2 541-571,
  L8 440-902, C4 911-1265, C16 811-1777, RM 842-1118, RF 2119-4159; transport: largest failing 15-63 ps, smallest
  all-passing 68-143 ps per kind (the 50-90 runt band seen through the grid).
- pulse_measure.py (the board script) tested offline on raw xsdb logs synthesised from each GLS (pulse_fakeboard.py,
  RO_OFFLINE=1; harness_test_s1/): clean transport -> exit 0 TRANSPORT-LIKE; clean inertial -> exit 0 INERTIAL-LIKE;
  each injected defect -> exit 2 RIG FAIL: a NEG count of 3, a wrong group echo, a slot counter dropping 40 % of its
  counts, the LONG W cell at f = 0.9.

## What is NOT shown
- Nothing has run on silicon. The xsdb TCL is ro_many's with a mode loop; its parser and checks have only seen
  synthetic logs.
- The detector is a flop: "did not arrive" cannot tell a pulse that died in the path from one that arrived narrower
  than the flop's real minimum clock pulse width. Kind W (G + one wire + flop) is the floor; path dependence is the
  difference between W and the other kinds at the same width. The flop's real MPW is unknown (TMPW 70 is an
  assumption in both models).
- High pulses only; low runts are not tested. LUT1 buffers only (one input moving); a LUT with several inputs moving
  may filter differently. The carry chain only on its propagate path (S = 1).
- w is the mean of the rising-edge and falling-edge pulses; a rise / fall asymmetry shows as f near 0.5 around the
  threshold (the judge calls 0.25 < f < 0.75 undecided).
- The widths are whatever the routes give: near each threshold the grid is ~20-40 ps (s1). Two routes, one die, one
  operating point per run (hence the August-ring thermometer in the item).
- The inertial rule is the simulator's (a pulse narrower than one wire's whole delay dies). Silicon is expected
  between; then the per-kind bracket table pulse_judge.py prints is the number a minimum-pulse-width wire model needs.
- No timing claim for the slot counters on the fastest rings beyond nextpnr's figure (guarded by the 30 % check).
