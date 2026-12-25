# npnr place13: what pulls a channel's control cells apart (research's 12-25 12:30 / 13:37 request)

Helper place13 of afpga-npnr, 2026-12-25 14:36-18:45 UTC, on the desk (cores 6-7). Research asked whether our placer
already weights the channels' own four-phase loop arcs, and for the one placement change that would pull every
channel's control cells together (research/FOR-NPNR.md "12-25 12:30" and the "13:37" addendum; h13b's REPORT.md).
PREDICT.txt was written at 14:42, before any route was rebuilt or any pull computed; its trial addendum at 15:04,
before any trial ran.

## Answer

- **Routes:** all four were rebuilt on the desk to the farm's sdf and trimmed fasm md5, and the committed SLOW_MAX
  graphs are these routes' graphs (section 1).
- **Hypothesis 1, the weights:** true in the cost. Every link C-element's SA weight is 64-83 % enable fanout (30
  latch connections against 2-3 loop connections, all at 0.95).
- **Hypothesis 1, the positions:** not as stated. In the m13 routes the C's sit 5-17 slices from their latches'
  centroid, next to their own request line and DACK. The loop's long hops end at cells with no latches:
  - the join tree's first level, which HeAP hangs on four 34-pin C nets whose bounds are latches (50-70 % of its
    HeAP weight);
  - the steer's ack OR, 92-95 % pulled by the 24-36 control sinks of all the x8 copies;
  - the line's fast-fall taps;
  - the steer, which rloc_stamp binds to another channel's C and latch.
- **Data-closure leak in template-free m13:** 50 of the 163-179 link C output LUTs are in the data closure. On every
  binding loop the steer -> capture C arc gets criticality 0, and C -> DACK only a graded value.
- **Placement trials (real builds, the flow's sizer):** weighting the enables at 0.5 and closing the leak moved the
  binding C's off their latches on three routes (10-30 slices from them; on varshift s2 they stayed at 6 / 14, and
  that is the route where P did not improve). It shortened the binding hub's loop by 16-31 % like for like on all
  four routes, and the 10 worst cycles' handshake wire by 6-25 %. P at SLOW_MAX:
  - countloop s1: -5.2 %
  - countloop s2: -3.8 %
  - varshift s1: -9.5 %
  - varshift s2: +0.9 %
- **The reverse, and the noise:** raising the enables instead (the leak fix alone puts the 50 leaked C's at 0.95)
  pulled the C's onto their latches (2-3 slices) and cost +4.9 %. P per route is the worst of 9-17 near-critical copies of the
  hub loop, so it is noisy: on countloop s1, EN_C at 0.25 and 0 gave +0.2 % and -3.4 %.
- **Graph mode:** NEXTPNR_ASYNC_GRAPH weights exactly the binding loop's arcs (all at 1.0, enables at 0). It crashes
  with the in-place sizer in m13. Used for placement only with the route's own graph, it gave -10.2 % on countloop s1
  and -2.9 % on varshift s1. With the other seed's graph as template it gave -10.6 % and -5.6 %, so the template
  can come from an earlier build of the kernel.
- **Recommendation:** one lever in the template-free rule: enable fanout (handshake connections into a latch) at 0.5,
  below the loop's 0.95, with C-elements kept out of the data closure. It needs no template and no second build.
  Prediction for the suite at four seeds: about -4 % median P on the hub-bound kernels (+1 .. -10 % per route), and
  within noise elsewhere (section 10).
- **The bigger alternative:** if a two-pass flow is acceptable (time one build, then place with its graph), graph-mode
  placement measured more on these routes: -7.3 % mean over 4 trials, against -4.4 % for the lever. It still needs the
  m13 crash fixed, and it cannot serve kernels without a steady-state graph.
- **The one-cell model (step 5's estimate) was wrong.** It predicted -1 .. +5 % from SA weights with every other
  cell held still. HeAP's global solve is what moves the hub.


## 1. Routes: the farm's v34c routes rebuilt on the desk, byte for byte

research/tools/suite/board_rebuild.sh at origin/claude/research d43bcaf9b20, each route built by its own BUILD commit's
code (31767cc1c3: lane2.sh, build_bench.sh, nextpnr's in-place sizer), NEXTPNR_SEED = the seed, h13b's specs
(research/data/h13b/loops/specs/; the spec's SIZES path fixed to loops/specs/, specs/ here), `TC` = the desk's m13
(tc/m13, nextpnr sha256 9bddef0ae9102339 = the farm's m13; cells/verify/toolchain.sh: every fingerprint ok).
board_rebuild's own check (sdf and trimmed fasm md5 = the farm's) passed on all four:

| route | farm task (h13b) | sdf | trimmed fasm | P at SLOW_MAX (h13b's graph) | desk build |
|---|---|---|---|---|---|
| countloop u8 s1 | v34c1_x8/1 | a4ab2155 = | 091c435d = | 47103 | 570 s |
| varshift u4 s1 | v34c1_l/37 | 7e538eb0 = | 9508a18c = | 51370 | 706 s |
| countloop u8 s2 | v34c2_x8/1 | d39e6be4 = | 323328d8 = | 46206 | 515 s |
| varshift u4 s2 | v34c2_l/13 | 43c8d1e9 = | c74dafd8 = | 49649 | 353 s |

Re-timing check: research/tools/corner/p_corner.sh ... slowmax (BUILD's code) on the desk's countloop s1 route gives
P = 47103, eventgraph CHECK PASS, and nodes.tsv / arcs.tsv byte-identical to h13b's committed
research/data/h13b/loops/graphs/countloop_s1_max/ (md5 fd12218d / 18425796). So the committed SLOW_MAX graphs are the
graphs of these routes, and the analysis below uses them with the desk's routed JSONs.

## Method (pull.py, steps 2-4)

- **The binding loop** (step 2): the critical cycle of the route's SLOW_MAX event graph (maxplus.mcr, as h13b's
  eg_split.py), each arc = the connection from the cell that drives u's net into the cell that drives v's net, with its
  routed wire and cell delay at SLOW_MAX (the graph's own numbers), the two cells' slices from the routed JSON, and
  the criticality npnr m13 gives that connection.
- **Criticality**, as common/async_timing.cc tf_criticalities (m13 = m14 here; NEXTPNR_ASYNC_GRAPH unset), replicated
  from the routed netlist: the data closure (forward from latches / RAMB / DSP through non-chain, non-latch, non-state
  kernel cells) gives **1919 cells on countloop, exactly the count nextpnr's own log prints** for this route
  ("data closure 1919 cells"); handshake connections 0.95; DPATH (line cones, up to 1.0) re-implemented with an
  approximate delay model (it only sets latch and data pulls).
- **What pulls each cell** (step 3), per RLOC cluster (CONSTR_PARENT tree: a link C-element is RLOC'd with ONE latch
  pair of its register, rloc_stamp v2; a steer with its condition link's C and latch): every connection of the
  cluster to a cell outside it, grouped as **enable** (latches this C enables; in HeAP: latches on a C-element's output
  net that the cell is a port of), **latch** (other latch connections), **loop** (the binding cycle's other control
  cells), **loopline** (the cycle's own delay-line elements), **line** (other delay-line elements: the link's request
  line and DACK), **data**, **ctl** (other channels' control cells), **ext** (harness, reset).
  - SA refinement (placer1, lambda 0.5): timing cost crit^8 x delay per CONNECTION -> weight crit^8 (0.95 -> 0.663).
  - HeAP (placer_heap.cc build_equations): per net and axis, bound-to-bound arcs from every port to the net's two
    extreme ports, weight (1 / n_users) x (1 + 10 crit^7), the crit being the PROCESSED port's own (a driver's arcs
    have none); extremes at the final placement.
  - The placer's optimum for the cluster (rest fixed) = the weighted median of its partners per axis; the group's
    centroid = its weighted mean. "dom" = the group with the largest weight.
- **Every channel** (step 4): for each link stage C node (rising) of the graph, the worst cycle through it (smallest
  slack: potentials at the period, Dijkstra on the slacks), deduplicated; its handshake wire (h13b's split: every arc
  but a matched delay rising), the share of that wire on arcs with an end whose pull is mainly (> 50 %) enable
  fanout, SA and HeAP, and the share on arcs whose connection is below crit 0.5.

## 2. The binding loop (step 2), countloop u8 s1

The cycle is h13b's: source link ulink_n54__6 stage 1 C -> uxori7's 3-level join -> uor + 38-element line (fast-fall
taps g[36], g[37] on the falling pass) -> steer join ucond_br15_j -> steer ucond_br15 -> capture link
ulink_n_trueResult_22 stage 0 C -> its DACK -> the steer's ack OR -> back to the source C; one token, both passes.
Handshake wire 20246 ps = 43.0 % of P (of it 13689 ps free: falling or acknowledge side, which the sizer does not
re-match). The full tables for all four routes are in the appendix; countloop s1:

| from | to | sites | dist | kind | rise | fall | crit |
|---|---|---|---|---|---|---|---|
| ucond_br15.uack | ulink_n54__6.stage[1].u.ctl.u.u$LUT6 | X30Y86 -> X20Y97 | 21 | linkC | 1235+124 | 1235+124 | 0.95 |
| ulink_n54__6.stage[1].u.ctl.u.u$LUT6 | uxori7.ujoin.chunk[1].g4.u.u | X20Y97 -> X33Y92 | 18 | joinC | 1724+124 | 1724+124 | 0.95 |
| uxori7.ujoin.chunk[1].g4.u.u | uxori7.ujoin.utop.gt.chunk[0].g4.u.u | X33Y92 -> X31Y84 | 10 | joinC | 772+124 | 772+124 | 0.95 |
| uxori7.ujoin.utop.gt.chunk[0].g4.u.u | uxori7.ujoin.utop.gt.utop.g2.u.u | X31Y84 -> X35Y93 | 13 | joinC | 954+124 | 954+124 | 0.95 |
| uxori7.ujoin.utop.gt.utop.g2.u.u | uxori7.udly.chain.g[36].u | X35Y93 -> X39Y93 | 4 | line | - | 1319+124 | 0.95 |
| chain uxori7 | (38 arcs inside the line) |  |  | line | 17503+4588 | 297+124 |  |
| uxori7.udly.chain.g[37].u | ucond_br15_j.u.g2.u.u | X41Y93 -> X37Y72 | 25 | steerjoin | 1522+124 | 1522+124 | 0.95 |
| ucond_br15_j.u.g2.u.u | ucond_br15.u$LUT6 | X37Y72 -> X37Y72 | 0 | steer | 678+124 | 678+124 | 0.95 |
| ucond_br15.u$LUT6 | ulink_n_trueResult_22.stage[0].u.ctl.u.u$LU~ | X37Y72 -> X32Y72 | 5 | linkC | 907+124 | 907+124 | 0.00 |
| ulink_n_trueResult_22.stage[0].u.ctl.u.u$LU~ | ulink_n_trueResult_22.stage[0].u.uack.chain~ | X32Y72 -> X30Y72 | 2 | dack | 546+124 | 546+124 | 0.50 |
| ulink_n_trueResult_22.stage[0].u.uack.chain~ | ucond_br15.uack | X30Y72 -> X30Y86 | 14 | steer_ackOR | 977+124 | 977+124 | 0.95 |
| uxori7.ujoin.utop.gt.utop.g2.u.u | uxori7.uor | X35Y93 -> X42Y98 | 12 | uor | 1374+124 | - | 0.95 |
| uxori7.uor | uxori7.udly.chain.g[0].u | X42Y98 -> X42Y98 | 0 | line | 664+124 | - | 0.95 |

Across the four routes the long hops are of the same kinds (slices, wire ps per pass):

| route | P ps | loop hs wire (% of P) | ack OR -> source C | source C -> join 1 | join -> line (tap / uor) | line tail -> steer join | DACK -> ack OR | steer -> capture C (crit) |
|---|---|---|---|---|---|---|---|---|
| countloop s1 | 47103 | 20246 (43.0 %) | 21 / 1235 | 18 / 1724 | 4 / 1319, 12 / 1374 | 25 / 1522 | 14 / 977 | 5 / 907 (0.00) |
| varshift s1 | 51370 | 18603 (36.2 %) | 9 / 1682 | 14 / 1361 | 14 / 2207, 20 / 1716 | 22 / 1683 | 0 / 669 | 4 / 759 (0.00) |
| countloop s2 | 46206 | 21916 (47.4 %) | 26 / 1639 | 15 / 1492 | 4 / 2194, 9 / 1017 | 24 / 2017 | 5 / 551 | 14 / 1075 (0.00) |
| varshift s2 | 49649 | 20445 (41.2 %) | 29 / 2403 | 20 / 1159 | 27 / 2839, 24 / 2470 | 1 / 852 | 27 / 1688 | 2 / 576 (0.00) |

**Two loop arcs are not at 0.95 template-free, on every route:** steer -> capture C has criticality **0** (the steer
reads the condition, so it is in the data closure; its unit owns no line, so DPATH gives nothing), and capture C ->
DACK has 0.12-0.74 (the capture C is itself in the data closure -- its output LUT `ctl.u.u$LUT6` is not a "state" cell,
because the C's hold is a separate LUT5 `ctl.u.h` -- so its connections get only DPATH's graded value). 50 of the 179
(countloop) / 163 (varshift) link C output LUTs are in the data closure, so the template-free rule's comment ("C nodes
take only requests") does not hold for them.

## 3. What pulls each loop cell (step 3), countloop s1

| cell | kind | site | cluster | SA optimum (d) | SA dom | HeAP optimum (d) | HeAP dom | groups |
|---|---|---|---|---|---|---|---|---|
| ucond_br15.uack | steer_ackOR | X30Y86 | single | X31Y89 (4) | ctl | X30Y72 (14) | loopline | loop 1: 3% / 0% @X20Y97 d21; loopline 1: 3% / 60% @X30Y72 d14; ctl 36: 95% / 40% @X30Y87 d1 |
| ulink_n54__6.stage[1].u.ctl.u.u$LUT6 | linkC | X20Y97 | cl4 C2 lat2 | X27Y96 (8) | enable | X22Y97 (2) | line | enable 30: 83% / 16% @X26Y96 d7; latch 4: 0% / 8% @X20Y98 d1; loop 3: 8% / 1% @X31Y88 d20; line 3: 8% / 47% @X21Y97 d1; data 6: 0% / 11% @X31Y91 d17; ctl 0: 0% / 17% @- d- |
| uxori7.ujoin.chunk[1].g4.u.u | joinC | X33Y92 | single | X31Y94 (4) | ctl | X31Y84 (10) | enable | enable 0: 0% / 68% @- d-; loop 2: 40% / 26% @X26Y90 d9; line 0: 0% / 4% @- d-; ctl 3: 60% / 2% @X34Y94 d3 |
| uxori7.ujoin.utop.gt.chunk[0].g4.u.u | joinC | X31Y84 | single | X33Y89 (7) | ctl | X33Y89 (7) | ctl | loop 2: 40% / 34% @X34Y92 d11; ctl 3: 60% / 66% @X32Y86 d3 |
| uxori7.ujoin.utop.gt.utop.g2.u.u | joinC | X35Y93 | single | X42Y94 (8) | loopline | X31Y84 (13) | loop | enable 0: 0% / 32% @- d-; loop 2: 5% / 35% @X36Y91 d3; loopline 37: 93% / 32% @X42Y94 d8; line 0: 0% / 1% @- d-; ctl 1: 3% / 1% @X18Y81 d29 |
| uxori7.udly.chain.g[36].u | line | X39Y93 | single | X39Y93 (0) | loopline | X39Y93 (0) | loopline | loop 1: 33% / 1% @X35Y93 d4; loopline 2: 67% / 99% @X40Y93 d1 |
| uxori7.udly.chain.g[37].u | line | X41Y93 | single | X37Y93 (4) | loop | X39Y93 (2) | loopline | loop 2: 67% / 9% @X36Y82 d16; loopline 1: 33% / 91% @X39Y93 d2 |
| ucond_br15_j.u.g2.u.u | steerjoin | X37Y72 | single | X37Y72 (0) | data | X39Y73 (3) | line | loop 1: 25% / 20% @X37Y72 d0; loopline 1: 25% / 30% @X41Y93 d25; line 1: 25% / 30% @X39Y73 d3; data 1: 25% / 20% @X37Y72 d0 |
| ucond_br15.u$LUT6 | steer | X37Y72 | cl5 C2 data2 lat1 with ulink_n102__5_folink | X37Y72 (0) | loop | X37Y72 (0) | loop | loop 5: 50% / 39% @X34Y79 d10; line 4: 50% / 24% @X39Y68 d6; data 2: 0% / 3% @X28Y70 d11; ctl 3: 0% / 34% @X29Y71 d9 |
| ulink_n_trueResult_22.stage[0].u.ctl.u.~ | linkC | X32Y72 | cl4 C2 lat2 | X26Y76 (10) | enable | X32Y72 (0) | line | enable 30: 75% / 7% @X26Y77 d11; latch 4: 0% / 15% @X34Y75 d5; loop 2: 0% / 6% @X37Y72 d5; line 2: 14% / 68% @X32Y72 d0; data 4: 0% / 3% @X25Y79 d14; ext 2: 11% / 0% @X13Y18 d73 |
| ulink_n_trueResult_22.stage[0].u.uack.c~ | dack | X30Y72 | single | X30Y86 (14) | loop | X30Y86 (14) | loop | enable 0: 0% / 1% @- d-; loop 2: 100% / 99% @X30Y86 d14 |
| uxori7.uor | uor | X42Y98 | single | X35Y93 (12) | loop | X42Y98 (0) | loopline | loop 1: 50% / 2% @X35Y93 d12; loopline 1: 50% / 98% @X42Y98 d0 |
| uxori7.udly.chain.g[0].u | line | X42Y98 | single | X42Y98 (0) | loopline | X42Y98 (0) | loop | loop 1: 50% / 67% @X42Y98 d0; loopline 1: 50% / 33% @X42Y98 d0 |

Summary over the four routes (SA = refinement weight share, H = HeAP B2B weight share; d = slices):

| route | source C: enable SA / H; d to its latch centroid / to its loop partners | capture C: enable SA / H; d latch / loop | join level 1: H enable (other C nets' latch extremes) | ack OR: other channels' control (sinks), SA | steer cluster |
|---|---|---|---|---|---|
| countloop s1 | 83 % / 16 %; 7 / 20 | 75 % / 7 %; 11 / 5 | 68 % | 95 % (36) | with ulink_n102__5_folink's C + latch |
| varshift s1 | 83 % / 3 %; 5 / 9 | 64 % / 5 %; 7 / 4 | 53 % | 92 % (24) | with the condition link's C + latch |
| countloop s2 | 83 % / 2 %; 5 / 22 | 71 % / 1 %; 11 / 14 | 70 % | 95 % (36) | with ulink_n102__5_folink's C + latch |
| varshift s2 | 83 % / 3 %; 5 / 26 | 71 % / 1 %; 17 / 2 | 50 % | 92 % (24) | with ulink_n143__5_folink's C + latch |

What that says, per cell:
- **Link C-elements** (source and capture): in the SA refinement's cost, enable fanout IS the dominant weight
  (64-83 %: 30 latch connections at 0.95 against 2-3 loop connections), as the hypothesis says. But the C's do **not**
  sit at their latches' centre (5-17 slices from it); they sit 0-6 slices from **their own link's request-line and
  DACK elements** (the "line" group, 47-74 % of their HeAP weight) and the one latch pair rloc_stamp binds them to.
  In HeAP the enable net hardly pulls its driver (the driver's B2B arcs carry no timing factor and 1 / 34 of the
  weight), so the global placement puts the C with its own link, and the short greedy refinement (temperature 1e-7)
  does not carry a 4-cell cluster 5-17 slices toward its latches.
- **The region's first join level** reads 4 link C nets (each 34 pins: 32 latches, the DACK, this join). In HeAP a
  sink hangs on its net's two extreme ports, which are latches, so **50-70 % of its HeAP weight pulls it toward
  the latch extremes of 4 registers**: this is where enable fanout spreads the loop, through the shared net, not
  through the C's own position. (In SA its weight is 60 % other channels, 40 % loop.)
- **The steer's ack OR** acknowledges every link copy that feeds the region: 36 control sinks on countloop (the 17
  x8 copies' stage C's and DACKs), 24 on varshift -- 92-95 % of its weight is other channels; it sits at their
  centroid (1-10 slices), 9-29 slices from the binding loop's source C.
- **The last join level** drives the uor and every fast-fall tap of the 36-49-element line: in SA 90-93 % of its
  weight is the line; in HeAP it stays with the other join levels (ctl / loop), 7-28 slices from the line's centroid.
- **Steer and steer join**: the steer is RLOC'd (rloc_stamp's "select consumer" groups) with the **condition link's
  C-element and latch**: another channel's cells. The steer join follows it (0-1 slices); the line tail is 1-25 slices
  away.
- **DACK**: a single element; its SA weight is all toward the ack OR (its connection from the capture C is DPATH-graded,
  0.12-0.74), yet it sits 2-7 slices from its C and 0-27 slices from its own optimum.

## 4. Every channel at once (step 4)

The worst cycle through each link stage (60 distinct cycles on countloop, 45 on varshift):
- **countloop: 17 cycles within 5 % of P, all through uxori7's join and ucond_br15** (one per x8 operand copy
  n51__1..8, n54__1..8, n52 + the capture); varshift: 9 within 5 %, all through uxori15 / ucond_br16. Pulling the
  binding channel alone hands the period to the next copy (slack 199 ps on countloop s1).
- Share of handshake wire on arcs with an end mainly (> 50 %) pulled by enable fanout, all distinct cycles summed:

| route | cycles | handshake wire ps (summed) | enable-pulled end, SA | enable-pulled end, HeAP | on arcs below crit 0.5 | binding loop: SA / HeAP |
|---|---|---|---|---|---|---|
| countloop s1 | 60 | 904624 | 38 % | 15 % | 10 % | 44 % / 25 % |
| varshift s1 | 45 | 628759 | 34 % | 10 % | 12 % | 45 % / 29 % |
| countloop s2 | 60 | 907559 | 41 % | 14 % | 10 % | 45 % / 22 % |
| varshift s2 | 45 | 652707 | 38 % | 11 % | 13 % | 46 % / 22 % |

(enable-pulled under HeAP counts a cell whose own HeAP weight is mostly enable, e.g. the first join levels; it is
lower than SA because the C's themselves are not enable-dominated in HeAP.)

## 5. What NEXTPNR_ASYNC_GRAPH would see (the arcs as research wants them?)

With a template (the route's own SLOW_MAX graph, written by repo/npnr/tools/mk_template.py from h13b's graph), graph
mode sets crit = max(0, 1 - s(e) / (0.15 P)) per graph arc from the worst-cycle slack s(e) through it; latch enables
are not graph arcs, so they keep 0 (KEEP_STA unset). Computed here from the routes' graphs:

| route | handshake arcs | graph crit >= 0.5 | template-free crit >= 0.5 | 0.95 -> below 0.5 under graph | binding loop's arcs, graph / template-free min |
|---|---|---|---|---|---|
| countloop s1 | 1136 | 90 (8 %) | 1072 | 967 | 1.00 / 0.00 |
| varshift s1 | 960 | 77 (8 %) | 890 | 800 | 1.00 / 0.00 |
| countloop s2 | 1123 | 89 (8 %) | 1065 | 956 | 1.00 / 0.00 |
| varshift s2 | 961 | 82 (9 %) | 884 | 793 | 1.00 / 0.00 |

So yes: graph mode weights exactly the binding hub's loop arcs (every one at 1.0, the two the template-free rule leaks
included) and drops the enables and ~90 % of the other handshake arcs. In the first graph trial's log (countloop s1), nextpnr
mapped 1308 of the template's 1334 arcs and re-timed it 10 times while placing (period 34320 -> 26010 ps on its own
estimate, 129-153 arcs above 0.5). Its limit is the one flow v16 dropped it for: it needs a steady-state graph of the kernel as
input, which a kernel without a steady state, or a first build, does not have. (It need not be the route's own: the
seed-2 route's graph placed the seed-1 route as well as its own did; section 7.)

## 6. The levers: the one-cell model, then trials

**One-cell model** (pull.py): each loop cluster in turn moved to its SA optimum under the weights of a variant (rest
held), two-four sweeps, loop wire re-estimated with the fitted wire model (countloop s1: wire = 603 + 47.2 ps per
Manhattan slice, from the route's own 1136 handshake arcs), P re-estimated on the free arcs only (the sizer re-matches
the rest):

| weights | countloop s1 loop wire / P | varshift s1 | countloop s2 | varshift s2 |
|---|---|---|---|---|
| m13 now | +5.6 % / +2.3 % | +12.3 % / +2.3 % | +5.6 % / +2.0 % | +27.8 % / +5.8 % |
| EN_C=0.5 (enables below the loop) | +5.6 % / +2.3 % | +7.2 % / +0.7 % | +4.9 % / +1.7 % | +25.6 % / +5.1 % |
| CNODE (no closure leak) | +6.5 % / +2.3 % | +13.2 % / +2.1 % | +2.5 % / +0.3 % | +23.4 % / +4.4 % |
| CNODE + EN_C=0.5 | -0.6 % / +0.1 % | +1.5 % / -1.6 % | -1.3 % / -1.2 % | +5.0 % / -1.3 % |

The model's "now" row is the check on the model itself: moving the loop's cells to their SA optimum under the weights
the placer used makes the loop LONGER (+6 .. +28 %). The placed cells are not at their SA optimum; they are where HeAP
put them (next to their own lines and the RLOC'd latch pair), and the greedy refinement (temperature 1e-7, 16
iterations, rigid clusters) leaves them there. So reweighting the SA cost is predicted to do little, and the only
variant that does not lengthen the loop (CNODE + EN_C=0.5) only gets back to where the loop already is (-1.3 .. +5 %).

## 7. Placement trials

**Placement changed for real, everything else the flow's.** The place13 build (nextpnr-xilinx npnr m13 +
four env knobs, knobs.diff; below) rebuilt the routes through board_rebuild.sh (BUILD's code, NEXTPNR_SEED = the
route's seed, the flow's in-place sizer), each timed with p_corner.sh slowmax (functional check VERDICT EQUIVALENT and
eventgraph CHECK PASS on every trial). The knobs:
- `NEXTPNR_ASYNC_EN_C=x`: template-free handshake connections INTO A LATCH (`.lat.`) get x instead of 0.95 (the
  enable fanout); all other handshake connections keep 0.95 (`NEXTPNR_ASYNC_LOOP_C` would change those).
- `NEXTPNR_ASYNC_CNODE=1`: the data closure does not walk through a C-element (`*.ctl.u.u*`), and a connection from a
  data-reached cell into a C-element is handshake (0.95): closes the leak of section 2 (steer -> capture C at 0, the
  capture C's outputs DPATH-graded). Logged: 52 fewer closure cells (1867), 96 requests into a C raised to 0.95.
- `NEXTPNR_HEAP_CSTAR=1`: in HeAP, on a net driven by a C-element, the non-latch sinks (the join / DACK / next C) are
  tied to the driver by one arc each (weight 1 x (1 + 10 crit^7)) instead of hanging on the net's bounds, which are
  latches.
- `NEXTPNR_ASYNC_GRAPH_PLACE_ONLY=1`: graph mode for placement only (router2 switches to the template-free rule). Added
  after both plain graph-mode trials crashed: **npnr m13's graph mode dumps core in router2's second route, after the
  in-place sizer** (the template's arcs keep NetInfo pointers and user indices from load time; the sizer deletes line
  elements). That is an m13 bug in a mode the flow does not use, not a knob effect.

The trial build with no knob reproduced the farm's route to the byte (cl1_ctrl: sdf a4ab2155, fasm 091c435d). (It was
built first on npnr-m14 as asked, but m14's in-process sizer refuses this route's research commit ea5c9fd7c4c by design
and falls back to the step command, which is not the flow's route; the knobs moved unchanged onto npnr-m13, the build
that made these routes; m13 and m14 differ only in xilinx/line_size.cc and rulec/.) After the control the binary was
rebuilt once more to add GRAPH_PLACE_ONLY (an early return when unset).

| trial | route | knobs | P ps (vs base) | binding loop hs wire (% of P) | rest of P: matched line + cells (vs base) | base loop's arcs here, like for like | 10 worst cycles: mean hs wire (vs base) | binding stages now | sdf |
|---|---|---|---|---|---|---|---|---|---|
| cl1_ctrl | countloop_s1 | none (control) | 47103 (+0.0 %) | 20246 (43.0 %) | 26857 (+0.0 %) | 20246 (+0.0 %) | 19852 (+0.0 %) | ulink_n54__6, ulink_n_trueResult_22 | a4ab2155 |
| cl1_cnode | countloop_s1 | CNODE=1 | 49418 (+4.9 %) | 22400 (45.3 %) | 27018 (+0.6 %) | 21948 (+10.0 %) | 21958 (+10.6 %) | ulink_n54__6, ulink_n_trueResult_22 | 545c9008 |
| cl1_enc | countloop_s1 | EN_C=0.5 | 46045 (-2.2 %) | 19388 (42.1 %) | 26657 (-0.7 %) | 19584 (-1.8 %) | 19040 (-4.1 %) | ulink_n54__6, ulink_n_trueResult_22 | 46449ddb |
| cl1_cnen | countloop_s1 | CNODE=1 EN_C=0.5 | 44661 (-5.2 %) | 18108 (40.5 %) | 26553 (-1.1 %) | 16174 (-18.9 %) | 17769 (-10.5 %) | ulink_n51__3, ulink_n_trueResult_22 | 0af7447b |
| cl1_cn25 | countloop_s1 | CNODE=1 EN_C=0.25 | 47218 (+0.2 %) | 20866 (44.2 %) | 26352 (-1.9 %) | 17072 (-15.7 %) | 20046 (+1.0 %) | ulink_n51__1, ulink_n_trueResult_22 | e5e8f6d2 |
| cl1_cn0 | countloop_s1 | CNODE=1 EN_C=0 | 45484 (-3.4 %) | 19658 (43.2 %) | 25826 (-3.8 %) | 18512 (-7.2 %) | 19300 (-2.8 %) | ulink_n54__4, ulink_n_trueResult_22 | 2d85977e |
| cl1_cstar | countloop_s1 | CNODE=1 EN_C=0.5 HEAP_CSTAR=1 | 46388 (-1.5 %) | 19487 (42.0 %) | 26901 (+0.2 %) | 17305 (-13.3 %) | 18099 (-8.8 %) | ulink_n51__4, ulink_n_trueResult_22 | 988691fc |
| cl1_graph | countloop_s1 | GRAPH=<route's flow graph> | build failed after 128 s, as vs1_graph's (its pnr log was overwritten before trial.sh kept it) | | | | | | |
| cl1_gpo | countloop_s1 | GRAPH=<route's flow graph> GRAPH_PLACE_ONLY=1 | 42289 (-10.2 %) | 18337 (43.4 %) | 23952 (-10.8 %) | 17934 (-10.1 %) | 17967 (-9.5 %) | ulink_n51__3, ulink_n_trueResult_22 | 793b2c62 |
| cl1_gx2 | countloop_s1 | GRAPH=<the seed-2 route's flow graph> GRAPH_PLACE_ONLY=1 | 42114 (-10.6 %) | 17967 (42.7 %) | 24147 (-10.1 %) | 17670 (-11.4 %) | 17706 (-10.8 %) | ulink_n51__8, ulink_n_trueResult_22 | d6974b07 |
| cl2_cnen | countloop_s2 | CNODE=1 EN_C=0.5 | 44462 (-3.8 %) | 20291 (45.6 %) | 24171 (-0.5 %) | 18431 (-15.9 %) | 19966 (-6.5 %) | ulink_n51__5, ulink_n_trueResult_22 | 1cf6f44c |
| cl2_cstar | countloop_s2 | CNODE=1 EN_C=0.5 HEAP_CSTAR=1 | 43333 (-6.2 %) | 19822 (45.7 %) | 23511 (-3.2 %) | 17344 (-20.9 %) | 19107 (-10.5 %) | ulink_n54__6, ulink_n_trueResult_22 | f01b3bfe |
| vs1_cnen | varshift_s1 | CNODE=1 EN_C=0.5 | 46470 (-9.5 %) | 8752 (18.8 %) | 37718 (+15.1 %) | 11402 (-30.5 %) | 12632 (-25.5 %) | ulink_n57, ulink_n65__2, ulink_n_trueResult_24 | 2396aa10 |
| vs1_cstar | varshift_s1 | CNODE=1 EN_C=0.5 HEAP_CSTAR=1 | 51146 (-0.4 %) | 16554 (32.4 %) | 34592 (+5.6 %) | 15039 (-19.2 %) | 14478 (-14.6 %) | ulink_n56__2, ulink_n_trueResult_24 | f8fa45c9 |
| vs1_graph | varshift_s1 | GRAPH=<route's flow graph> | nextpnr dumped core in router2's second route (after the in-place sizer) | | | | | | |
| vs1_gpo | varshift_s1 | GRAPH=<route's flow graph> GRAPH_PLACE_ONLY=1 | 49877 (-2.9 %) | 15785 (31.6 %) | 34092 (+4.0 %) | 15655 (-15.8 %) | 13908 (-18.0 %) | ulink_n60__1, ulink_n_trueResult_24 | 9ef42780 |
| vs1_gx2 | varshift_s1 | GRAPH=<the seed-2 route's flow graph> GRAPH_PLACE_ONLY=1 | 48509 (-5.6 %) | 15866 (32.7 %) | 32643 (-0.4 %) | 15720 (-15.5 %) | 14570 (-14.0 %) | ulink_n60__2, ulink_n_trueResult_24 | 9be83e60 |
| vs2_cnen | varshift_s2 | CNODE=1 EN_C=0.5 | 50087 (+0.9 %) | 18091 (36.1 %) | 31996 (+9.6 %) | 16143 (-21.0 %) | 16340 (-14.8 %) | ulink_n60__1, ulink_n_trueResult_24 | a6aa5774 |
| vs2_cstar | varshift_s2 | CNODE=1 EN_C=0.5 HEAP_CSTAR=1 | 51766 (+4.3 %) | 18008 (34.8 %) | 33758 (+15.6 %) | 15736 (-23.0 %) | 16635 (-13.3 %) | ulink_n_trueResult_24 | f302a794 |

Where the binding channel's C-elements sat, against the enable weight they were given (countloop s1, pull.py on each
trial; distance of each link C from its own latches' centroid, source / capture):

| trial | what the enables weigh in SA (crit^8) vs the loop | link C to its latch centroid | base loop's arcs | P |
|---|---|---|---|---|
| cl1_cnode | 0.95 for every C (the 50 leaked C's raised too) | 2 / 3 slices | +10.0 % | +4.9 % |
| m13 (control) | 0.95, the 50 leaked C's DPATH-graded | 7 / 11 | 0 | 0 |
| cl1_cnen | 0.5 (0.004 vs the loop's 0.66 in SA; 1.08 vs 7.98 in HeAP) | 14 / 11 | -18.9 % | -5.2 % |
| cl1_cstar | 0.5, and C-net sinks tied to the C in HeAP | 16 / 19 | -13.3 % | -1.5 % |

The five countloop s1 trials that differ only in the weights make the dose curve (P, base loop's arcs): enables at 0.95
for every C (cnode) +4.9 % / +10.0 %; EN_C 0.5 without the leak fix (enc) -2.2 % / -1.8 %; with it, EN_C 0.5 -5.2 % /
-18.9 %, 0.25 +0.2 % / -15.7 %, 0 -3.4 % / -7.2 %. Below 0.5 the enables weigh almost nothing in either placer
(0.5^8 = 0.004, 0.25^8 = 0.00002 in SA), so the spread between 0.5, 0.25 and 0 is the trial-to-trial scatter of one
placement: about +-3 % in P.

## 8. PREDICT.txt scored

P1-P6 were written at 14:42, before any route or pull number; T0-T4 at 15:04, after step 3's countloop s1 / varshift s1
numbers and before any trial.

| | prediction | outcome | score |
|---|---|---|---|
| P1 | both link C's: enable >= 60 % of SA weight, and within 4 slices of their latches' median | enable 64-83 % of SA weight on all 8 C's; but they sit 5-17 slices from their latch centroid (SA optimum 3-17 away), 0-6 from their own request line / DACK | **half: weight yes, position no** |
| P2 | other loop control cells: >= 50 % own-channel + line ends, each within 3 slices of its optimum | ack OR 92-95 % other channels; join level 1 60 % other channels (SA), 50-70 % enable (HeAP); last join level 90-93 % its line's taps but 7-28 slices away; DACK 0-27 from its optimum | **false** |
| P3 | >= 40 % of the binding loop's handshake wire has an end mainly pulled by enable, because the C's are held at their registers | 44-46 % (SA), 22-29 % (HeAP); the cause clause is false (the C's are not at their registers) | **number true under SA, mechanism false** |
| P4 | whole kernel >= 40 % on both kernels | SA 38 / 34 / 41 / 38 %, HeAP 10-15 % | **false (1 of 4)** |
| P5 | enables at 0.5: loop wire -25 .. -40 % in the one-cell model | model -1.3 .. +5 % (with CNODE), +5 .. +26 % (EN_C alone) | **false** |
| P6 | graph mode sees the loop arcs as research wants (binding arcs ~1, enables 0) but needs a per-route template | binding arcs all 1.00, 8-9 % of handshake arcs >= 0.5; a template is needed, but another seed's route of the kernel serves | **true** |
| T0 | cl1_ctrl: the m13 route to the byte | sdf a4ab2155, fasm 091c435d | **true** |
| T1 | cl1_cnen: P within +-3 %, binding loop wire within +-15 % | P -5.2 %; own binding loop -10.6 %, the base loop's arcs -18.9 % | **false: the lever did more than predicted** |
| T2 | cl1_cstar: P -5 .. +2 %, loop -20 .. +5 % | P -1.5 %; own loop -3.7 %, base loop's arcs -13.3 % | **true** |
| T3 | cl1_graph: P -6 .. +2 %, loop -25 .. +5 % | crashed (m13 bug, section 7); placement-only: P -10.2 %, own loop -9.4 %, base loop's arcs -10.1 % (with the seed-2 route's graph: P -10.6 %, base loop's arcs -11.4 %) | **P false (better), loop true** |
| T4 | cl1_cnode: P within +-3 % | P +4.9 %, loop +10 % | **false** |

The one-cell model behind P5, T1 and T4 is what failed: it holds every other cell still and sees only the SA cost.

## 9. Verdict on hypothesis 1

**The direction is right; the mechanism, as h13b's question framed it (equal weights pull each controller onto its
latches in the SA cost), is only half of it.**
- For: enable fanout is 64-83 % of every link C's SA weight (30 latch connections against 2-3 loop connections, all at
  0.95). Lowering the enable connections' criticality to 0.5 (with the data-closure leak closed) moved the binding
  channel's C-elements off their registers on three routes (10-30 slices from their latches' centroid, against 5-17
  in the m13 routes; on varshift s2 they stayed at 6 / 14 and P did not improve) and shortened the binding hub's loop by 16-31 % like for like on all four routes; P fell 3.8-9.5 % on three
  and rose 0.9 % on varshift s2 (there the hub loop shrank 21 % but its matched line grew: rest of P +9.6 %); raising
  the enables instead (CNODE alone puts the 50 leaked C's at 0.95 too) pulled the C's onto their latches (2-3
  slices) and lengthened the loop by 10 % (P +4.9 %).
- Against / beyond: in the m13 routes the C's are NOT at their latches' centre (5-17 slices off); they sit with their
  own request line and DACK and the one latch pair rloc_stamp binds them to. The long hops end at cells that have
  no latches at all: the join tree's first level (in HeAP it hangs on four C nets whose bounds are latches: 50-70 %
  of its weight), the steer's ack OR (92-95 % pulled by the 24-36 control sinks of every copy that feeds the region),
  the line's fast-fall taps, and the steer, which rloc_stamp binds to ANOTHER channel (the condition link's C and
  latch). So the enables spread the loop through the shared 34-pin C nets in the global placer (HeAP), not only
  through the C's own SA cost, and the hub structure (17 x8 copies acknowledged by one steer) and the steer's RLOC
  group add to it.
- The alternatives research listed: data cones are a minor pull on the loop cells (0-16 % of a cell's weight; 25 %
  on the steer join, one of its four connections);
  CARRY4 / DSP / RAM anchors: none in the loop clusters; legalisation: the trials' placements move as the weights
  say, so it is not what holds the cells; delay-line elements: the line's fast-fall taps are 90-93 % of the last join
  level's SA weight, yet HeAP keeps that join with the other join levels (the join -> tap hop is 4-27 slices); the
  line tail -> steer join hop is 22-25 slices on 3 of 4 routes, because the steer side is anchored by its RLOC group
  with the condition link: it stays 14-22 slices under the recommended lever, and only the HeAP C-star knob brings it
  to 6-9.
- A finding of its own: **template-free m13 leaks**: 50 of the 163-179 link C-element output LUTs are in the data
  closure (the C's state is in a separate hold LUT5, so the output LUT6 is not a state cell and the closure walks
  through it from the steer or mux that feeds its request). Their connections get DPATH's graded value instead of
  0.95, and the steer -> capture C arc of every binding loop gets 0.

## 10. Recommendation (one lever) and its prediction

**Lever: weight the enable fanout below the loop, in the template-free rule, with the leak closed.** In
common/async_timing.cc tf_criticalities:
1. a handshake connection whose sink is a latch (`.lat.`) gets 0.5 instead of 0.95 (SA weight 0.004 instead of 0.66;
   HeAP timing factor 1.08 instead of 7.98); every other handshake connection keeps 0.95;
2. the data closure does not walk through a C-element output (`*.ctl.u.u*`), and a connection from a data-reached
   cell into a C-element is handshake (0.95).
(knobs.diff has it as `NEXTPNR_ASYNC_CNODE=1 NEXTPNR_ASYNC_EN_C=0.5`; for a landing the two become the rule, no env.)

Measured (one placement per route, NEXTPNR_SEED = the route's seed, the flow's sizer, P at SLOW_MAX; full rows in
section 7):

| route | P m13 | P lever (vs m13) | base binding loop's arcs, like for like | 10 worst cycles' hs wire | binding C's to their latch centroid (m13 -> lever) |
|---|---|---|---|---|---|
| countloop s1 | 47103 | 44661 (-5.2 %) | -18.9 % | -10.5 % | 7 / 11 -> 14 / 11 |
| countloop s2 | 46206 | 44462 (-3.8 %) | -15.9 % | -6.5 % | 5 / 11 -> 21 / 30 |
| varshift s1 | 51370 | 46470 (-9.5 %) | -30.5 % | -25.5 % | 5 / 7 -> 16 / 18 |
| varshift s2 | 49649 | 50087 (+0.9 %) | -21.0 % | -14.8 % | 5 / 17 -> 6 / 14 |
| countloop s1 at EN_C 0.25 / 0 | 47103 | 47218 (+0.2 %) / 45484 (-3.4 %) | -15.7 / -7.2 % | +1.0 / -2.8 % | |

**How sure:** the direction is consistent on all four routes (the hub's 10 worst cycles lose 6-25 % of their
handshake wire, the base loop 16-31 %), but P per route is a maximum over 9-17 near-critical copies of the same loop
and moves by several per cent between nearly equal weightings: EN_C=0.25 (which differs from 0.5 by 0.004 -> 0.00002 in
SA and 1.08 -> 1.0006 in HeAP) gave P +0.2 % on countloop s1 where 0.5 gave -5.2 % (the base binding loop shrank 16 %
like for like and another copy, ulink_n51__1, took over). One trial per route measures the direction, not the size: the size
needs the farm's four seeds.

Prediction for the suite at four seeds (flow v34c, npnr m13 + this rule; written here before any such run):
- countloop u8 and varshift u4 (the hub-bound routes): P at SLOW_MAX +1 .. -10 % per route, median about -4 %
  (measured here: -5.2, -3.8, -9.5, +0.9); the binding hub loop's handshake wire -15 .. -30 % like for like; on some
  routes the binding cycle moves off the hub (vs1_cnen: a mux / line cycle, handshake 19 % of P), on others the
  hub's matched line grows and eats the gain (vs2_cnen).
- The other routes whose binding cycle is a channel's own loop (h13b: 17 of 20): smaller, -0 .. -5 %, because their
  C's have fewer copies sharing a hub; routes bound by a line or a data path: within +-3 % (noise).
- What the estimate misses: seeds 3-4 and the rest of the suite (two seeds of two kernels here); the matched part of
  the binding cycle, which the weights do not target and which can grow as the hub moves (varshift s2: rest of P
  +9.6 %, eating a 21 % shorter handshake); the board (SLOW_MAX
  P is the model, not the measured period); the latch enables get longer (C's 10-30 slices from their latches),
  which the sizer's guards and the capture margin must absorb (every trial passed the functional check, but no race
  audit was run here); the 0.5 is one point of a dose curve (EN_C 0.25 / 0 in the table above); and the template-free leak fix
  changes the closure for every kernel, including ones without a hub.
- The other candidates, measured or reasoned: **loop arcs above enable** is this lever (the loop is at 0.95 already;
  LOOP_C=1 would add 0.66 -> 1.0 in SA, untested); **enable down alone** (no leak fix): P -2.2 %, loop -1.8 %;
  **closing the leak alone**: P +4.9 %; **HeAP C-star** on top: P -1.5 / -6.2 / -0.4 / +4.3 % on countloop s1 / s2, varshift s1 / s2 (mixed); **per-channel soft
  region**: not built (a region needs the channel's cells listed per kernel, which the flow does not emit; the
  weight change compacts the hub without it); **NEXTPNR_ASYNC_GRAPH** (placement only): the strongest single result on countloop s1, -10.2 % with the
  route's own graph and **-10.6 % with the seed-2 route's graph** (so the template need not be the route's own: a
  graph from an earlier build of the same kernel does as well), with the matched part shrinking too (rest of P -10 %:
  graph mode also raises the critical units' data cones); varshift s1 -2.9 % (own graph) and -5.6 % (seed-2 graph): mean -7.3 % over the four graph trials, against -4.4 % for this lever over its four routes. It is the bigger
  lever where it applies, but it is a two-pass flow (a timed build first), needs a steady-state graph (what flow v16
  dropped it for), and needs m13's crash with the in-place sizer fixed (GRAPH_PLACE_ONLY here, or a re-map of the
  template after each sizer round). It is the next thing to test at four seeds, after or with this lever.

## 11. Files and how to run them

In scratch/place13/ (this folder; out/ = the numbers above):
- `specs/*.spec`: h13b's four board_rebuild specs, with SIZES pointing to research/data/h13b/loops/specs/ (the
  committed specs point to research/data/h13b/, where the files are not).
- `rebuild.sh`: step 1. From the top of a claude/research checkout (d43bcaf9b20 here):
  `TC=<m13 toolchain> BQ_RUNS=<work dir> KEEP=<out dir> scratch/place13/rebuild.sh specs/countloop_s1.spec ...`
  (`$BQ_RUNS/src/$BQ_LANE` must be a worktree at the BUILD commit made beforehand, or board_rebuild prunes worktrees).
- `pull.py`: steps 2-4 and the views of sections 5-6. From the top of a research checkout:
  `python3 pull.py --json <routed.json> --graph research/data/h13b/loops/graphs/countloop_s1_max --out out/countloop_s1`
  (writes .loop / .cells / .channels / .lever .tsv and .summary.txt); `--ref-graph <graph>` also times another route's
  binding loop on this route (the trials' "base loop's arcs"). It imports maxplus.py from research/tools/eventgraph
  and eg_cls.py from research/tools/h13b (`--tools`, `--cls` to point elsewhere).
- `tables.py out K...`: the markdown tables of the appendix.
- `trial.sh LABEL SPEC KEY=VALUE...`: one placement trial (board_rebuild with the knobs on $TC, then p_corner
  slowmax; keeps the routed JSON, SDF and the timed event graph).
- `knobs.diff`: the four test knobs against npnr-m13 (6eaaa187): common/async_timing.cc (EN_C, LOOP_C, CNODE,
  GRAPH_PLACE_ONLY), common/placer_heap.cc (HEAP_CSTAR), common/router2.cc (the GRAPH_PLACE_ONLY call). It is a test
  patch, not a landing: the template-free change it suggests is written in section 10.
- `PREDICT.txt`: the predictions, written before the numbers.
- `run_trials.sh` (the environment and loop the trials ran under), `eval_trial.sh LABEL ROUTE` (pull.py on a trial's
  route and graph against the m13 route's graph), `trial_table.py RUNDIR` (the trial table): helpers written for
  ~/dev2/proj/afpga-npnr/runs/place13's layout.
- `out/`: pull.py's outputs for the four m13 routes (K.loop / .cells / .channels / .lever .tsv, K.summary.txt),
  tables.md (the appendix), trial_table.md, and out/trials/ (each trial's pull.py outputs, its refloop.tsv = the
  m13 binding loop's arcs timed on the trial route, and LABEL.run.txt = sdf md5, P line, eventgraph check, knob log).

Deleted at the end (bulk, rebuildable): the routed JSONs and SDFs of the four m13 routes (rebuilt to the farm's md5,
above) and of the trials (sdf md5 in the trial table). Kept outside this folder, not for commit:
~/dev2/proj/afpga-npnr/runs/place13 (the trials' event graphs, the knob toolchain tc/, the nextpnr worktree npnr/ on
local branch npnr-place13m13 = npnr-m13 + knobs.diff uncommitted; branch npnr-place13 = npnr-m14, no commits) and
~/dev2/proj/afpga-npnr/build/place13 (the incremental build, about 0.7 GB).

## 12. What is open

- The lever at four seeds on the whole suite (a farm campaign, the caller's call), and the race / capture audit of
  its routes (corner_audit), since the latch enables lengthen.
- The steer's RLOC group with the condition link (rloc_stamp v2's "select consumer" groups) anchors the hub's steer
  side; whether dropping the steer from that group shortens the line tail -> steer join hop (14-22 slices under the
  lever; HEAP_CSTAR got it to 6-9 but lengthened other hops) is untested. Lever + C-star at more seeds is the obvious
  next trial (cl2: -6.2 % against -3.8 % for the lever alone, but cl1 -1.5 %, vs1 -0.4 %, vs2 +4.3 %).
- varshift s2's matched line grows under both levers (rest of P +9.6 % / +15.6 %) while its handshake shrinks 21-23 %:
  why the xori15 data path (which the line matches) slows when the hub compacts is not looked at here.
- Graph mode's crash with the in-place sizer (m13): GRAPH_PLACE_ONLY sidesteps it for these trials; before graph-mode
  placement goes to the farm it wants a real fix (re-map the template's arcs to the netlist after each sizer round)
  and a rule for where the template comes from (an earlier build of the kernel at any seed served here).
- pull.py's per-cell model (one cluster moved at a time, rest held, SA cost only) predicted no gain (-1 .. +5 %); the
  trials gave -4 .. -10 %. The placement is set by HeAP's global solve, which a one-cell model does not see.


## Appendix: the full tables, all four routes (tables.py out/ K...)

#### countloop_s1: the binding loop (SLOW_MAX; wire + cell ps per pass; dist = Manhattan slices)

| from | to | sites | dist | kind | rise | fall | crit |
|---|---|---|---|---|---|---|---|
| ucond_br15.uack | ulink_n54__6.stage[1].u.ctl.u.u$LUT6 | X30Y86 -> X20Y97 | 21 | linkC | 1235+124 | 1235+124 | 0.95 |
| ulink_n54__6.stage[1].u.ctl.u.u$LUT6 | uxori7.ujoin.chunk[1].g4.u.u | X20Y97 -> X33Y92 | 18 | joinC | 1724+124 | 1724+124 | 0.95 |
| uxori7.ujoin.chunk[1].g4.u.u | uxori7.ujoin.utop.gt.chunk[0].g4.u.u | X33Y92 -> X31Y84 | 10 | joinC | 772+124 | 772+124 | 0.95 |
| uxori7.ujoin.utop.gt.chunk[0].g4.u.u | uxori7.ujoin.utop.gt.utop.g2.u.u | X31Y84 -> X35Y93 | 13 | joinC | 954+124 | 954+124 | 0.95 |
| uxori7.ujoin.utop.gt.utop.g2.u.u | uxori7.udly.chain.g[36].u | X35Y93 -> X39Y93 | 4 | line | - | 1319+124 | 0.95 |
| chain uxori7 | (38 arcs inside the line) |  |  | line | 17503+4588 | 297+124 |  |
| uxori7.udly.chain.g[37].u | ucond_br15_j.u.g2.u.u | X41Y93 -> X37Y72 | 25 | steerjoin | 1522+124 | 1522+124 | 0.95 |
| ucond_br15_j.u.g2.u.u | ucond_br15.u$LUT6 | X37Y72 -> X37Y72 | 0 | steer | 678+124 | 678+124 | 0.95 |
| ucond_br15.u$LUT6 | ulink_n_trueResult_22.stage[0].u.ctl.u.u$LU~ | X37Y72 -> X32Y72 | 5 | linkC | 907+124 | 907+124 | 0.00 |
| ulink_n_trueResult_22.stage[0].u.ctl.u.u$LU~ | ulink_n_trueResult_22.stage[0].u.uack.chain~ | X32Y72 -> X30Y72 | 2 | dack | 546+124 | 546+124 | 0.50 |
| ulink_n_trueResult_22.stage[0].u.uack.chain~ | ucond_br15.uack | X30Y72 -> X30Y86 | 14 | steer_ackOR | 977+124 | 977+124 | 0.95 |
| uxori7.ujoin.utop.gt.utop.g2.u.u | uxori7.uor | X35Y93 -> X42Y98 | 12 | uor | 1374+124 | - | 0.95 |
| uxori7.uor | uxori7.udly.chain.g[0].u | X42Y98 -> X42Y98 | 0 | line | 664+124 | - | 0.95 |

#### countloop_s1: what pulls each loop cell (its RLOC cluster); per group: connections, SA share (crit^8), HeAP share (B2B), the group's centroid, its distance from the cell

| cell | kind | site | cluster | SA optimum (d) | SA dom | HeAP optimum (d) | HeAP dom | groups |
|---|---|---|---|---|---|---|---|---|
| ucond_br15.uack | steer_ackOR | X30Y86 | single | X31Y89 (4) | ctl | X30Y72 (14) | loopline | loop 1: 3% / 0% @X20Y97 d21; loopline 1: 3% / 60% @X30Y72 d14; ctl 36: 95% / 40% @X30Y87 d1 |
| ulink_n54__6.stage[1].u.ctl.u.u$LUT6 | linkC | X20Y97 | cl4 C2 lat2 | X27Y96 (8) | enable | X22Y97 (2) | line | enable 30: 83% / 16% @X26Y96 d7; latch 4: 0% / 8% @X20Y98 d1; loop 3: 8% / 1% @X31Y88 d20; line 3: 8% / 47% @X21Y97 d1; data 6: 0% / 11% @X31Y91 d17; ctl 0: 0% / 17% @- d- |
| uxori7.ujoin.chunk[1].g4.u.u | joinC | X33Y92 | single | X31Y94 (4) | ctl | X31Y84 (10) | enable | enable 0: 0% / 68% @- d-; loop 2: 40% / 26% @X26Y90 d9; line 0: 0% / 4% @- d-; ctl 3: 60% / 2% @X34Y94 d3 |
| uxori7.ujoin.utop.gt.chunk[0].g4.u.u | joinC | X31Y84 | single | X33Y89 (7) | ctl | X33Y89 (7) | ctl | loop 2: 40% / 34% @X34Y92 d11; ctl 3: 60% / 66% @X32Y86 d3 |
| uxori7.ujoin.utop.gt.utop.g2.u.u | joinC | X35Y93 | single | X42Y94 (8) | loopline | X31Y84 (13) | loop | enable 0: 0% / 32% @- d-; loop 2: 5% / 35% @X36Y91 d3; loopline 37: 93% / 32% @X42Y94 d8; line 0: 0% / 1% @- d-; ctl 1: 3% / 1% @X18Y81 d29 |
| uxori7.udly.chain.g[36].u | line | X39Y93 | single | X39Y93 (0) | loopline | X39Y93 (0) | loopline | loop 1: 33% / 1% @X35Y93 d4; loopline 2: 67% / 99% @X40Y93 d1 |
| uxori7.udly.chain.g[37].u | line | X41Y93 | single | X37Y93 (4) | loop | X39Y93 (2) | loopline | loop 2: 67% / 9% @X36Y82 d16; loopline 1: 33% / 91% @X39Y93 d2 |
| ucond_br15_j.u.g2.u.u | steerjoin | X37Y72 | single | X37Y72 (0) | data | X39Y73 (3) | line | loop 1: 25% / 20% @X37Y72 d0; loopline 1: 25% / 30% @X41Y93 d25; line 1: 25% / 30% @X39Y73 d3; data 1: 25% / 20% @X37Y72 d0 |
| ucond_br15.u$LUT6 | steer | X37Y72 | cl5 C2 data2 lat1 with ulink_n102__5_folink | X37Y72 (0) | loop | X37Y72 (0) | loop | loop 5: 50% / 39% @X34Y79 d10; line 4: 50% / 24% @X39Y68 d6; data 2: 0% / 3% @X28Y70 d11; ctl 3: 0% / 34% @X29Y71 d9 |
| ulink_n_trueResult_22.stage[0].u.ctl.u.~ | linkC | X32Y72 | cl4 C2 lat2 | X26Y76 (10) | enable | X32Y72 (0) | line | enable 30: 75% / 7% @X26Y77 d11; latch 4: 0% / 15% @X34Y75 d5; loop 2: 0% / 6% @X37Y72 d5; line 2: 14% / 68% @X32Y72 d0; data 4: 0% / 3% @X25Y79 d14; ext 2: 11% / 0% @X13Y18 d73 |
| ulink_n_trueResult_22.stage[0].u.uack.c~ | dack | X30Y72 | single | X30Y86 (14) | loop | X30Y86 (14) | loop | enable 0: 0% / 1% @- d-; loop 2: 100% / 99% @X30Y86 d14 |
| uxori7.uor | uor | X42Y98 | single | X35Y93 (12) | loop | X42Y98 (0) | loopline | loop 1: 50% / 2% @X35Y93 d12; loopline 1: 50% / 98% @X42Y98 d0 |
| uxori7.udly.chain.g[0].u | line | X42Y98 | single | X42Y98 (0) | loopline | X42Y98 (0) | loop | loop 1: 50% / 67% @X42Y98 d0; loopline 1: 50% / 33% @X42Y98 d0 |

#### countloop_s1: every link stage's worst cycle (60 distinct; the 12 nearest the period, then totals)

| slack ps | ratio ps | hops | hs wire ps | enable-pulled SA | enable-pulled HeAP | crit < 0.5 | link stages |
|---|---|---|---|---|---|---|---|
| 0 | 47103 | 20 | 20246 | 44 % | 25 % | 9 % | ulink_n54__6,ulink_n_trueResult_22 |
| 199 | 46904 | 20 | 20047 | 43 % | 24 % | 9 % | ulink_n54__2 |
| 313 | 46790 | 20 | 19933 | 41 % | 25 % | 9 % | ulink_n51__3 |
| 331 | 46772 | 20 | 19915 | 42 % | 24 % | 9 % | ulink_n51__1 |
| 368 | 46735 | 20 | 19878 | 42 % | 25 % | 9 % | ulink_n51__2 |
| 461 | 46642 | 20 | 19785 | 45 % | 22 % | 9 % | ulink_n51__7 |
| 495 | 46608 | 20 | 19751 | 42 % | 22 % | 9 % | ulink_n51__6 |
| 508 | 46595 | 20 | 19738 | 44 % | 23 % | 9 % | ulink_n54__8 |
| 531 | 46572 | 20 | 19715 | 40 % | 24 % | 9 % | ulink_n54__5 |
| 728 | 46375 | 20 | 19518 | 39 % | 24 % | 9 % | ulink_n54__4 |
| 737 | 46366 | 20 | 19509 | 41 % | 22 % | 9 % | ulink_n54__3 |
| 797 | 46306 | 20 | 19449 | 39 % | 23 % | 9 % | ulink_n51__4 |
| all 60 | | | 904624 | 38 % | 15 % | 10 % | |

#### countloop_s1: one-cell re-optimisation of the loop's clusters under each weighting (rest held)

| weights | loop hs wire ps | model | free wire ps | model | P ps | model P |
|---|---|---|---|---|---|---|
| now (m13 weights) | 20246 | 21381 | 13689.0 | 14789 | 47103 | 48203 |
| EN_C=0.5 | 20246 | 21381 | 13689.0 | 14789 | 47103 | 48203 |
| CNODE | 20246 | 21562 | 13689.0 | 14785 | 47103 | 48199 |
| CNODE+EN_C=0.5 | 20246 | 20128 | 13689.0 | 13728 | 47103 | 47142 |
| CNODE+EN_C=0.5+LOOP_C=1 | 20246 | 20128 | 13689.0 | 13728 | 47103 | 47142 |

#### varshift_s1: the binding loop (SLOW_MAX; wire + cell ps per pass; dist = Manhattan slices)

| from | to | sites | dist | kind | rise | fall | crit |
|---|---|---|---|---|---|---|---|
| ucond_br16.uack | ulink_n60__1.stage[1].u.ctl.u.u$LUT6 | X32Y78 -> X28Y73 | 9 | linkC | 1682+124 | 1682+124 | 0.95 |
| ulink_n60__1.stage[1].u.ctl.u.u$LUT6 | uxori15.ujoin.chunk[3].g3.u.u | X28Y73 -> X26Y85 | 14 | joinC | 1361+124 | 1361+124 | 0.95 |
| uxori15.ujoin.chunk[3].g3.u.u | uxori15.ujoin.utop.g4.u.u | X26Y85 -> X25Y95 | 11 | joinC | 1337+124 | 1337+124 | 0.95 |
| uxori15.ujoin.utop.g4.u.u | uxori15.udly.chain.g[49].u | X25Y95 -> X35Y99 | 14 | line | - | 2207+124 | 0.95 |
| uxori15.udly.chain.g[49].u | ucond_br16_j.u.g2.u.u | X35Y99 -> X34Y78 | 22 | steerjoin | 1683+124 | 1683+124 | 0.95 |
| ucond_br16_j.u.g2.u.u | ucond_br16.u$LUT6 | X34Y78 -> X34Y78 | 0 | steer | 293+124 | 293+124 | 0.95 |
| ucond_br16.u$LUT6 | ulink_n_trueResult_24.stage[0].u.ctl.u.u$LU~ | X34Y78 -> X30Y78 | 4 | linkC | 759+124 | 759+124 | 0.00 |
| ulink_n_trueResult_24.stage[0].u.ctl.u.u$LU~ | ulink_n_trueResult_24.stage[0].u.uack.chain~ | X30Y78 -> X32Y78 | 2 | dack | 414+124 | 414+124 | 0.52 |
| ulink_n_trueResult_24.stage[0].u.uack.chain~ | ucond_br16.uack | X32Y78 -> X32Y78 | 0 | steer_ackOR | 669+124 | 669+124 | 0.95 |
| uxori15.ujoin.utop.g4.u.u | uxori15.uor | X25Y95 -> X41Y99 | 20 | uor | 1716+124 | - | 0.95 |
| uxori15.uor | uxori15.udly.chain.g[0].u | X41Y99 -> X40Y99 | 1 | line | 491+124 | - | 0.95 |
| chain uxori15 | (49 arcs inside the line) |  |  | line | 22128+6076 | - |  |

#### varshift_s1: what pulls each loop cell (its RLOC cluster); per group: connections, SA share (crit^8), HeAP share (B2B), the group's centroid, its distance from the cell

| cell | kind | site | cluster | SA optimum (d) | SA dom | HeAP optimum (d) | HeAP dom | groups |
|---|---|---|---|---|---|---|---|---|
| ucond_br16.uack | steer_ackOR | X32Y78 | single | X26Y80 (8) | ctl | X32Y78 (0) | loopline | loop 1: 4% / 0% @X28Y73 d9; loopline 1: 4% / 66% @X32Y78 d0; ctl 24: 92% / 34% @X26Y82 d10 |
| ulink_n60__1.stage[1].u.ctl.u.u$LUT6 | linkC | X28Y73 | cl4 C2 lat2 | X28Y69 (4) | enable | X29Y73 (1) | line | enable 30: 83% / 3% @X27Y69 d5; latch 4: 0% / 11% @X28Y68 d5; loop 3: 8% / 1% @X30Y80 d9; line 3: 8% / 66% @X27Y72 d2; data 3: 0% / 12% @X29Y68 d6; ctl 0: 0% / 7% @- d- |
| uxori15.ujoin.chunk[3].g3.u.u | joinC | X26Y85 | single | X25Y85 (1) | loop | X25Y90 (6) | enable | enable 0: 0% / 53% @- d-; loop 2: 50% / 21% @X26Y84 d1; line 0: 0% / 2% @- d-; ctl 2: 50% / 24% @X30Y88 d7 |
| uxori15.ujoin.utop.g4.u.u | joinC | X25Y95 | single | X40Y96 (16) | loopline | X25Y85 (10) | ctl | loop 2: 4% / 20% @X34Y92 d12; loopline 49: 91% / 19% @X39Y97 d16; data 0: 0% / 1% @- d-; ctl 3: 6% / 60% @X25Y85 d10 |
| uxori15.udly.chain.g[49].u | line | X35Y99 | single | X34Y95 (5) | loop | X35Y99 (0) | loopline | loop 2: 67% / 6% @X30Y86 d18; loopline 1: 33% / 94% @X35Y99 d0 |
| ucond_br16_j.u.g2.u.u | steerjoin | X34Y78 | single | X34Y78 (0) | data | X34Y79 (1) | line | loop 1: 25% / 17% @X34Y78 d0; loopline 1: 25% / 26% @X35Y99 d22; line 1: 25% / 39% @X34Y79 d1; data 1: 25% / 17% @X34Y78 d0 |
| ucond_br16.u$LUT6 | steer | X34Y78 | cl5 C2 data2 lat1 with ulink_n143__5_folink | X34Y78 (0) | loop | X34Y78 (0) | loop | loop 5: 50% / 42% @X33Y78 d1; line 4: 50% / 21% @X36Y78 d2; data 2: 0% / 2% @X30Y68 d14; ctl 3: 0% / 35% @X30Y72 d10 |
| ulink_n_trueResult_24.stage[0].u.ctl.u.~ | linkC | X30Y78 | cl4 C2 lat2 | X28Y82 (6) | enable | X30Y78 (0) | line | enable 30: 64% / 5% @X29Y84 d7; latch 4: 0% / 17% @X32Y80 d4; loop 2: 0% / 6% @X34Y78 d4; loopline 2: 1% / 0% @X33Y80 d5; line 2: 17% / 65% @X30Y78 d0; data 4: 6% / 7% @X29Y72 d7; ext 2: 13% / 0% @X11Y46 d51 |
| ulink_n_trueResult_24.stage[0].u.uack.c~ | dack | X32Y78 | single | X32Y78 (0) | loop | X32Y78 (0) | loop | loop 2: 100% / 99% @X32Y78 d0 |
| uxori15.uor | uor | X41Y99 | single | X25Y95 (20) | loop | X40Y99 (1) | loopline | loop 1: 50% / 2% @X25Y95 d20; loopline 1: 50% / 98% @X40Y99 d1 |
| uxori15.udly.chain.g[0].u | line | X40Y99 | single | X40Y99 (0) | loopline | X40Y99 (0) | loop | loop 1: 50% / 60% @X41Y99 d1; loopline 1: 50% / 40% @X40Y99 d0 |

#### varshift_s1: every link stage's worst cycle (45 distinct; the 12 nearest the period, then totals)

| slack ps | ratio ps | hops | hs wire ps | enable-pulled SA | enable-pulled HeAP | crit < 0.5 | link stages |
|---|---|---|---|---|---|---|---|
| 0 | 51370 | 17 | 18603 | 45 % | 29 % | 8 % | ulink_n60__1,ulink_n_trueResult_24 |
| 263 | 51107 | 17 | 18340 | 45 % | 28 % | 8 % | ulink_n56__1 |
| 631 | 50739 | 17 | 17972 | 43 % | 28 % | 8 % | ulink_n56__2 |
| 702 | 50668 | 17 | 17901 | 43 % | 27 % | 8 % | ulink_n60__3 |
| 780 | 50590 | 17 | 17823 | 43 % | 29 % | 9 % | ulink_n60__2 |
| 808 | 50562 | 17 | 17795 | 45 % | 15 % | 9 % | ulink_n56__3 |
| 996 | 50374 | 17 | 17607 | 45 % | 15 % | 9 % | ulink_n60__4 |
| 1360 | 50010 | 17 | 17243 | 43 % | 16 % | 9 % | ulink_n56__4 |
| 1852 | 49518 | 17 | 16751 | 43 % | 16 % | 9 % | ulink_n57 |
| 4275 | 47095 | 12 | 9485 | 52 % | 0 % | 8 % | ulink_n65__2 |
| 4611 | 46759 | 13 | 10620 | 58 % | 0 % | 7 % | ulink_n_trueResult_24 |
| 7286 | 44084 | 12 | 11937 | 67 % | 23 % | 6 % | ulink_n60__1 |
| all 45 | | | 628759 | 34 % | 10 % | 12 % | |

#### varshift_s1: one-cell re-optimisation of the loop's clusters under each weighting (rest held)

| weights | loop hs wire ps | model | free wire ps | model | P ps | model P |
|---|---|---|---|---|---|---|
| now (m13 weights) | 18603 | 20889 | 13170.0 | 14346 | 51370 | 52546 |
| EN_C=0.5 | 18603 | 19945 | 13170.0 | 13520 | 51370 | 51720 |
| CNODE | 18603 | 21059 | 13170.0 | 14254 | 51370 | 52454 |
| CNODE+EN_C=0.5 | 18603 | 18882 | 13170.0 | 12372 | 51370 | 50572 |
| CNODE+EN_C=0.5+LOOP_C=1 | 18603 | 18882 | 13170.0 | 12372 | 51370 | 50572 |

#### countloop_s2: the binding loop (SLOW_MAX; wire + cell ps per pass; dist = Manhattan slices)

| from | to | sites | dist | kind | rise | fall | crit |
|---|---|---|---|---|---|---|---|
| ucond_br15.uack | ulink_n54__4.stage[1].u.ctl.u.u$LUT6 | X37Y88 -> X24Y75 | 26 | linkC | 1639+124 | 1639+124 | 0.95 |
| ulink_n54__4.stage[1].u.ctl.u.u$LUT6 | uxori7.ujoin.chunk[2].g4.u.u | X24Y75 -> X29Y85 | 15 | joinC | 1492+124 | 1492+124 | 0.95 |
| uxori7.ujoin.chunk[2].g4.u.u | uxori7.ujoin.utop.gt.chunk[0].g4.u.u | X29Y85 -> X31Y95 | 12 | joinC | 905+124 | 905+124 | 0.95 |
| uxori7.ujoin.utop.gt.chunk[0].g4.u.u | uxori7.ujoin.utop.gt.utop.g2.u.u | X31Y95 -> X35Y96 | 5 | joinC | 730+124 | 730+124 | 0.95 |
| uxori7.ujoin.utop.gt.utop.g2.u.u | uxori7.udly.chain.g[36].u | X35Y96 -> X38Y95 | 4 | line | - | 2194+124 | 0.95 |
| uxori7.udly.chain.g[36].u | ucond_br15_j.u.g2.u.u | X38Y95 -> X36Y73 | 24 | steerjoin | 2017+124 | 2017+124 | 0.95 |
| ucond_br15_j.u.g2.u.u | ucond_br15.u$LUT6 | X36Y73 -> X36Y73 | 0 | steer | 678+124 | 678+124 | 0.95 |
| ucond_br15.u$LUT6 | ulink_n_trueResult_22.stage[0].u.ctl.u.u$LU~ | X36Y73 -> X38Y85 | 14 | linkC | 1075+124 | 1075+124 | 0.00 |
| ulink_n_trueResult_22.stage[0].u.ctl.u.u$LU~ | ulink_n_trueResult_22.stage[0].u.uack.chain~ | X38Y85 -> X42Y88 | 7 | dack | 774+124 | 774+124 | 0.74 |
| ulink_n_trueResult_22.stage[0].u.uack.chain~ | ucond_br15.uack | X42Y88 -> X37Y88 | 5 | steer_ackOR | 551+124 | 551+124 | 0.95 |
| uxori7.ujoin.utop.gt.utop.g2.u.u | uxori7.uor | X35Y96 -> X43Y97 | 9 | uor | 1017+124 | - | 0.95 |
| uxori7.uor | uxori7.udly.chain.g[0].u | X43Y97 -> X43Y97 | 0 | line | 483+124 | - | 0.95 |
| chain uxori7 | (36 arcs inside the line) |  |  | line | 15722+4464 | - |  |

#### countloop_s2: what pulls each loop cell (its RLOC cluster); per group: connections, SA share (crit^8), HeAP share (B2B), the group's centroid, its distance from the cell

| cell | kind | site | cluster | SA optimum (d) | SA dom | HeAP optimum (d) | HeAP dom | groups |
|---|---|---|---|---|---|---|---|---|
| ucond_br15.uack | steer_ackOR | X37Y88 | single | X28Y88 (9) | ctl | X42Y88 (5) | loopline | loop 1: 3% / 0% @X24Y75 d26; loopline 1: 3% / 60% @X42Y88 d5; ctl 36: 95% / 40% @X29Y87 d9 |
| ulink_n54__4.stage[1].u.ctl.u.u$LUT6 | linkC | X24Y75 | cl4 C2 lat2 | X24Y78 (3) | enable | X24Y75 (0) | line | enable 30: 83% / 2% @X22Y78 d5; latch 4: 0% / 9% @X24Y73 d2; loop 3: 8% / 2% @X34Y87 d22; line 3: 8% / 71% @X24Y75 d0; data 6: 0% / 12% @X23Y80 d6; ctl 0: 0% / 4% @- d- |
| uxori7.ujoin.chunk[2].g4.u.u | joinC | X29Y85 | single | X28Y87 (3) | ctl | X21Y81 (12) | enable | enable 0: 0% / 70% @- d-; loop 2: 40% / 26% @X28Y85 d1; line 0: 0% / 4% @- d-; ctl 3: 60% / 0% @X25Y86 d5 |
| uxori7.ujoin.utop.gt.chunk[0].g4.u.u | joinC | X31Y95 | single | X33Y95 (2) | ctl | X33Y95 (2) | ctl | loop 2: 40% / 34% @X32Y90 d6; ctl 3: 60% / 66% @X32Y92 d4 |
| uxori7.ujoin.utop.gt.utop.g2.u.u | joinC | X35Y96 | single | X42Y96 (7) | loopline | X31Y95 (5) | loop | enable 0: 0% / 32% @- d-; loop 2: 5% / 34% @X37Y96 d2; loopline 36: 92% / 33% @X42Y96 d7; line 0: 0% / 1% @- d-; ctl 1: 3% / 0% @X30Y75 d26 |
| uxori7.udly.chain.g[36].u | line | X38Y95 | single | X36Y94 (3) | loop | X39Y94 (2) | loopline | loop 2: 67% / 13% @X36Y84 d13; loopline 1: 33% / 87% @X39Y94 d2 |
| ucond_br15_j.u.g2.u.u | steerjoin | X36Y73 | single | X36Y73 (0) | loop | X37Y73 (1) | line | loop 1: 25% / 17% @X36Y73 d0; loopline 1: 25% / 26% @X38Y95 d24; line 1: 25% / 39% @X37Y73 d1; data 1: 25% / 17% @X36Y73 d0 |
| ucond_br15.u$LUT6 | steer | X36Y73 | cl5 C2 data2 lat1 with ulink_n102__5_folink | X37Y73 (1) | loop | X36Y73 (0) | loop | loop 5: 42% / 42% @X36Y80 d7; line 4: 42% / 22% @X37Y71 d3; data 2: 16% / 2% @X28Y60 d21; ctl 3: 0% / 34% @X34Y69 d6 |
| ulink_n_trueResult_22.stage[0].u.ctl.u.~ | linkC | X38Y85 | cl4 C2 lat2 | X32Y79 (12) | enable | X38Y85 (0) | line | enable 30: 71% / 1% @X32Y80 d11; latch 4: 0% / 19% @X40Y87 d4; loop 2: 0% / 5% @X36Y73 d14; loopline 2: 1% / 0% @X42Y88 d7; line 2: 16% / 74% @X38Y85 d0; data 4: 0% / 2% @X31Y75 d17; ext 2: 12% / 0% @X21Y47 d55 |
| ulink_n_trueResult_22.stage[0].u.uack.c~ | dack | X42Y88 | single | X37Y88 (5) | loop | X37Y88 (5) | loop | enable 0: 0% / 23% @- d-; loop 2: 100% / 77% @X37Y88 d5 |
| uxori7.uor | uor | X43Y97 | single | X35Y96 (9) | loop | X43Y97 (0) | loopline | loop 1: 50% / 2% @X35Y96 d9; loopline 1: 50% / 98% @X43Y97 d0 |
| uxori7.udly.chain.g[0].u | line | X43Y97 | single | X43Y97 (0) | loop | X43Y97 (0) | loop | loop 1: 50% / 78% @X43Y97 d0; loopline 1: 50% / 22% @X43Y98 d1 |

#### countloop_s2: every link stage's worst cycle (60 distinct; the 12 nearest the period, then totals)

| slack ps | ratio ps | hops | hs wire ps | enable-pulled SA | enable-pulled HeAP | crit < 0.5 | link stages |
|---|---|---|---|---|---|---|---|
| 0 | 46206 | 19 | 21916 | 45 % | 22 % | 10 % | ulink_n54__4,ulink_n_trueResult_22 |
| 91 | 46115 | 19 | 21825 | 44 % | 22 % | 10 % | ulink_n54__2 |
| 124 | 46082 | 19 | 21792 | 44 % | 22 % | 10 % | ulink_n54__3 |
| 491 | 45715 | 19 | 21425 | 46 % | 19 % | 10 % | ulink_n54__8 |
| 722 | 45484 | 19 | 21194 | 42 % | 23 % | 10 % | ulink_n51__1 |
| 743 | 45463 | 19 | 21173 | 44 % | 20 % | 10 % | ulink_n54__5 |
| 768 | 45438 | 19 | 21148 | 45 % | 19 % | 10 % | ulink_n54__6 |
| 840 | 45366 | 19 | 21076 | 43 % | 22 % | 10 % | ulink_n51__4 |
| 870 | 45336 | 19 | 21046 | 45 % | 19 % | 10 % | ulink_n51__6 |
| 984 | 45222 | 19 | 20932 | 41 % | 22 % | 10 % | ulink_n51__2 |
| 1132 | 45074 | 19 | 20784 | 42 % | 19 % | 10 % | ulink_n51__3 |
| 1293 | 44913 | 19 | 20623 | 44 % | 19 % | 10 % | ulink_n51__8 |
| all 60 | | | 907559 | 41 % | 14 % | 10 % | |

#### countloop_s2: one-cell re-optimisation of the loop's clusters under each weighting (rest held)

| weights | loop hs wire ps | model | free wire ps | model | P ps | model P |
|---|---|---|---|---|---|---|
| now (m13 weights) | 21916 | 23153 | 15019 | 15934 | 46206 | 47121 |
| EN_C=0.5 | 21916 | 22981 | 15019 | 15805 | 46206 | 46992 |
| CNODE | 21916 | 22463 | 15019 | 15158 | 46206 | 46345 |
| CNODE+EN_C=0.5 | 21916 | 21637 | 15019 | 14453 | 46206 | 45640 |
| CNODE+EN_C=0.5+LOOP_C=1 | 21916 | 21637 | 15019 | 14453 | 46206 | 45640 |

#### varshift_s2: the binding loop (SLOW_MAX; wire + cell ps per pass; dist = Manhattan slices)

| from | to | sites | dist | kind | rise | fall | crit |
|---|---|---|---|---|---|---|---|
| ucond_br16.uack | ulink_n60__3.stage[1].u.ctl.u.u$LUT6 | X37Y86 -> X18Y96 | 29 | linkC | 2403+124 | 2403+124 | 0.95 |
| ulink_n60__3.stage[1].u.ctl.u.u$LUT6 | uxori15.ujoin.chunk[2].g4.u.u | X18Y96 -> X31Y89 | 20 | joinC | 1159+124 | 1159+124 | 0.95 |
| uxori15.ujoin.chunk[2].g4.u.u | uxori15.ujoin.utop.g4.u.u | X31Y89 -> X31Y80 | 9 | joinC | 1120+124 | 1120+124 | 0.95 |
| uxori15.ujoin.utop.g4.u.u | uxori15.udly.chain.g[44].u | X31Y80 -> X40Y62 | 27 | line | - | 2839+124 | 0.95 |
| uxori15.udly.chain.g[44].u | ucond_br16_j.u.g2.u.u | X40Y62 -> X40Y63 | 1 | steerjoin | 852+124 | 852+124 | 0.95 |
| ucond_br16_j.u.g2.u.u | ucond_br16.u$LUT6 | X40Y63 -> X36Y63 | 4 | steer | 442+124 | 442+124 | 0.95 |
| ucond_br16.u$LUT6 | ulink_n_trueResult_24.stage[0].u.ctl.u.u$LU~ | X36Y63 -> X36Y65 | 2 | linkC | 576+124 | 576+124 | 0.00 |
| ulink_n_trueResult_24.stage[0].u.ctl.u.u$LU~ | ulink_n_trueResult_24.stage[0].u.uack.chain~ | X36Y65 -> X38Y60 | 7 | dack | 563+124 | 563+124 | 0.12 |
| ulink_n_trueResult_24.stage[0].u.uack.chain~ | ucond_br16.uack | X38Y60 -> X37Y86 | 27 | steer_ackOR | 1688+124 | 1688+124 | 0.95 |
| uxori15.ujoin.utop.g4.u.u | uxori15.uor | X31Y80 -> X39Y64 | 24 | uor | 2470+124 | - | 0.95 |
| uxori15.uor | uxori15.udly.chain.g[0].u | X39Y64 -> X38Y63 | 2 | line | 658+124 | - | 0.95 |
| chain uxori15 | (44 arcs inside the line) |  |  | line | 18264+5456 | - |  |

#### varshift_s2: what pulls each loop cell (its RLOC cluster); per group: connections, SA share (crit^8), HeAP share (B2B), the group's centroid, its distance from the cell

| cell | kind | site | cluster | SA optimum (d) | SA dom | HeAP optimum (d) | HeAP dom | groups |
|---|---|---|---|---|---|---|---|---|
| ucond_br16.uack | steer_ackOR | X37Y86 | single | X32Y88 (7) | ctl | X38Y60 (27) | ctl | loop 1: 4% / 1% @X18Y96 d29; loopline 1: 4% / 40% @X38Y60 d27; ctl 24: 92% / 59% @X30Y85 d8 |
| ulink_n60__3.stage[1].u.ctl.u.u$LUT6 | linkC | X18Y96 | cl4 C2 lat2 | X19Y91 (6) | enable | X18Y96 (0) | line | enable 30: 83% / 3% @X19Y92 d5; latch 4: 0% / 7% @X18Y87 d9; loop 3: 8% / 2% @X35Y87 d26; line 3: 8% / 60% @X18Y93 d3; data 9: 0% / 12% @X12Y84 d18; ctl 0: 0% / 16% @- d- |
| uxori15.ujoin.chunk[2].g4.u.u | joinC | X31Y89 | single | X31Y91 (2) | ctl | X31Y86 (3) | enable | enable 0: 0% / 50% @- d-; loop 2: 40% / 26% @X24Y88 d8; line 0: 0% / 2% @- d-; ctl 3: 60% / 22% @X29Y91 d4 |
| uxori15.ujoin.utop.g4.u.u | joinC | X31Y80 | single | X40Y61 (28) | loopline | X31Y86 (6) | ctl | loop 2: 4% / 18% @X35Y76 d8; loopline 44: 90% / 32% @X40Y61 d28; ctl 3: 6% / 51% @X31Y87 d7 |
| uxori15.udly.chain.g[44].u | line | X40Y62 | single | X38Y63 (3) | loop | X38Y61 (3) | loopline | loop 2: 67% / 36% @X36Y72 d14; loopline 1: 33% / 64% @X38Y61 d3 |
| ucond_br16_j.u.g2.u.u | steerjoin | X40Y63 | single | X36Y63 (4) | data | X40Y63 (0) | loopline | loop 1: 25% / 16% @X36Y63 d4; loopline 1: 25% / 36% @X40Y62 d1; line 1: 25% / 36% @X42Y63 d2; data 1: 25% / 12% @X36Y63 d4 |
| ucond_br16.u$LUT6 | steer | X36Y63 | cl5 C2 data2 lat1 with ulink_n143__5_folink | X37Y63 (1) | loop | X40Y63 (4) | loop | loop 5: 50% / 40% @X38Y75 d14; line 4: 50% / 22% @X36Y65 d2; data 2: 0% / 3% @X36Y58 d5; ctl 3: 0% / 35% @X36Y60 d3 |
| ulink_n_trueResult_24.stage[0].u.ctl.u.~ | linkC | X36Y65 | cl4 C2 lat2 | X35Y81 (17) | enable | X36Y59 (6) | line | enable 30: 71% / 1% @X35Y81 d17; latch 4: 0% / 23% @X36Y66 d1; loop 2: 0% / 7% @X36Y63 d2; line 2: 11% / 57% @X36Y59 d6; data 4: 8% / 12% @X37Y78 d14; ext 2: 9% / 0% @X20Y47 d34 |
| ulink_n_trueResult_24.stage[0].u.uack.c~ | dack | X38Y60 | single | X37Y86 (27) | loop | X37Y81 (22) | enable | enable 0: 0% / 62% @- d-; loop 2: 100% / 38% @X37Y86 d27; loopline 0: 0% / 1% @- d- |
| uxori15.uor | uor | X39Y64 | single | X31Y63 (9) | loop | X38Y63 (2) | loopline | loop 1: 50% / 13% @X31Y80 d24; loopline 1: 50% / 87% @X38Y63 d2 |
| uxori15.udly.chain.g[0].u | line | X38Y63 | single | X39Y63 (1) | loopline | X39Y63 (1) | loop | loop 1: 50% / 64% @X39Y64 d2; loopline 1: 50% / 36% @X41Y63 d3 |

#### varshift_s2: every link stage's worst cycle (45 distinct; the 12 nearest the period, then totals)

| slack ps | ratio ps | hops | hs wire ps | enable-pulled SA | enable-pulled HeAP | crit < 0.5 | link stages |
|---|---|---|---|---|---|---|---|
| 0 | 49649 | 17 | 20445 | 46 % | 22 % | 11 % | ulink_n60__3,ulink_n_trueResult_24 |
| 147 | 49502 | 17 | 20298 | 45 % | 22 % | 11 % | ulink_n60__1 |
| 619 | 49030 | 17 | 19826 | 44 % | 23 % | 11 % | ulink_n60__2 |
| 1162 | 48487 | 17 | 19283 | 46 % | 23 % | 12 % | ulink_n60__4 |
| 1221 | 48428 | 17 | 19224 | 45 % | 23 % | 12 % | ulink_n56__3 |
| 1229 | 48420 | 17 | 19216 | 43 % | 23 % | 12 % | ulink_n56__2 |
| 1379 | 48270 | 17 | 19066 | 41 % | 24 % | 12 % | ulink_n56__1 |
| 1485 | 48164 | 17 | 18960 | 45 % | 24 % | 12 % | ulink_n57 |
| 1801 | 47848 | 17 | 18644 | 43 % | 24 % | 12 % | ulink_n56__4 |
| 3648 | 46001 | 16 | 16921 | 59 % | 38 % | 10 % | ulink_n_trueResult_24 |
| 4966 | 44683 | 12 | 10728 | 53 % | 34 % | 11 % | ulink_n65__2 |
| 9359 | 40290 | 12 | 11706 | 65 % | 19 % | 10 % | ulink_n60__3 |
| all 45 | | | 652707 | 38 % | 11 % | 13 % | |

#### varshift_s2: one-cell re-optimisation of the loop's clusters under each weighting (rest held)

| weights | loop hs wire ps | model | free wire ps | model | P ps | model P |
|---|---|---|---|---|---|---|
| now (m13 weights) | 20445 | 26126 | 16296 | 19159 | 49649 | 52512 |
| EN_C=0.5 | 20445 | 25683 | 16296 | 18827 | 49649 | 52180 |
| CNODE | 20445 | 25239 | 16296 | 18494 | 49649 | 51847 |
| CNODE+EN_C=0.5 | 20445 | 21470 | 16296 | 15667 | 49649 | 49020 |
| CNODE+EN_C=0.5+LOOP_C=1 | 20445 | 21470 | 16296 | 15667 | 49649 | 49020 |
