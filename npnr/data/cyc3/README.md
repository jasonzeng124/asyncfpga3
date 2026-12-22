# cyc3: weighting the data paths the critical cycle's delay lines are sized against (12-22, a what-if)

The second placement lever after cyc (repo/npnr/data/cyc/README.md, which weighted the critical cycle's own nets).
A bundled-data delay line is sized by the flow's rule (corner_audit.py CA_SIZERULE=1, run by size_step.sh inside
nextpnr's in-place sizer) to cover the data path it matches. So a line on the cycle is as long as its data path is
slow; placing that data path tighter should let the sizer shorten the line, and P with it.

## Method
- **dpnets.py ROUND_DIR GRAPHDIR WEIGHT** (this folder): the nets, as "net weight" lines for tc/cw's
  NEXTPNR_NET_WEIGHTS. The pairing of line and data path is the rule's own, read from its outputs:
  1. the critical cycle (maxplus.mcr on the timed event graph, as hops.py); each delay-line element on it names its
     line, and corner_audit's knob_of_base / macro give its sizes.vh macro;
  2. per corner (0.20, 0.31), the line's lines.tsv row names the constraint that bounds it ("bound by A'j uxori3",
     "bound by E ucond_br19.u$LUT5/A5", "bound by A'm umux1", "PAD a->b for E ..."); report.txt's row for that
     constraint gives the launch (a link C node), the data pin and the data leg's crossing count;
  3. the data leg is re-walked on that corner's SDF with the rule's own code (tighten.routed_graph,
     corner_audit.walk_floor longest, skew.path_to). Every walked time equals report.txt's (A'j: + the latch's D->Q
     arc, 65-77 ps, which the row adds);
  4. each interconnect hop on the walked path is a net (the round's arcs.tsv). Lines with no binding constraint
     ("floor 1", "on no measured constraint") contribute nothing; so does tighten's own rule A / rule I (not walkable
     from the row), none of which bound a cycle line here.
- **Builds:** scratch/cyc3/fab.sh = scratch/cyc/fab.sh with output runs/cyc3/fx and CYC3_VEC (collatz is timed on
  research/data/eventgraph/gate/col18.hex). Both arms: the kernel's v29 spec, nextpnr's sizer (INPLACE=1), untrimmed
  (TRIMS=-), timed at the flow's worst column. Base = tc/x34 (a18), arm = tc/cw (a18 + the weights reader).
- **Other tools:** dpdist.py (each data path's wire hops by placed distance), nearcrit.py (how many other capture
  pins the launch's data reaches within x % of the worst one, and how many of their nets the worst path shares),
  an.sh (one arm's numbers), seq.sh (arms one at a time under scratch/arm.lock).

## The base routes: how much of P the lines are, how much of each matched data path is wire
| kernel s1 | P ps | lines on cycle | line | elems | its constraint (binding corner) | data ps @0.31 (the rule's) | wire % | long hops |
|---|---|---|---|---|---|---|---|---|
| countloop (runs/cyc/fx/base_ip) | 16166 | 6493 ps, 40 % | uxori3.udly | 15 | A'j uxori3: n52 latch -> xor/add -> n_trueResult_22 latch (0.31) | 7779 | 66 | 2 at 3-5, 2 at 6-10 CLBs |
| | | | ulink_n81_folink.rdly | 5 (proposal 3) | E ucond_br19: select n81_data (both) | 1417 | 95 | 1 at 6-10 |
| | | | n_trueResult_22 uack | 1 | floor | - | - | - |
| collatz (runs/cyc3/fx/col_base) | 24114 | 15771 ps, 65 % | uori2.udly | 42 | A'j uori2: n9 latch -> uori2 -> n95_folink latch (0.31, 19 ps left) | 13775 | 85 | 5 at >10, 2 at 6-10, 2 at 3-5 |
| | | | ulink_n15__1 | 3 | E umux1 select (both) | 872 | 92 | - |
| | | | umux1.udly | 3 | A'm umux1 | 1680 | 91 | - |
| | | | ulink_n98_folink | 3 (proposal 2) | E ucond_br6 select (0.31) | 1078 | 94 | - |
| | | | ucontrol_merge0_olink, n15__1 sdelay | 2, 1 | none | - | - | - |

- collatz's uori2 line alone is 42 elements, 12020 ps = 50 % of P. Its data path zigzags rows 58 -> 76 -> 62 -> 76 ->
  57 -> 63 -> 44 (dpdist.py): 9 hops of 3 to >10 CLBs carry 10.2 ns of its 11.6 ns of wire (at 0.31).
- nearcrit.py: collatz's uori2 data is ONE serial path (2 capture pins within 2 % of the worst, 13 within 5 %, sharing
  19 of its 20 nets). countloop's uxori3 is a wide one (23 pins within 2 %; their paths hold 47 nets the worst path
  does not): weighting the worst path alone may hand the bound to a sibling bit.
- **Placement sees the START sizes**, not the final ones: collatz's uori2 is placed at 116 elements (start_sizes.py,
  est 446) and cut to 44 then 42 by the sizer; countloop's uxori3 at 15 (final 15).
- **Observational check on countloop** (10 routes on disk: base / cw8 at seeds 1-5): uxori3's data at 0.31 spans
  7779-8190 ps and its final length 14-18, but the two barely track (base_s4: 8100 ps -> 14; base_ip: 7779 -> 15):
  the sizer's raise-only rounds after round 2 overshoot by 40-514 ps of margin, so ~1.5 elements of noise sit on top.
  cw8_ip (the cycle's own nets weighted) lengthened uxori3's data 7779 -> 8032 and the line went 15 -> 18.

## Weights
| file | nets | what |
|---|---|---|
| dp8_countloop.txt (= w_cl_dp8.txt) | 19 | 18 on uxori3's worst data path (n52_data[0] .. n78_data[28]), n81_data (fans out to ~20 steers) |
| dp8_collatz.txt | 23 | 20 on uori2's data path, n15__1_data, n_falseResult_5_data[20], n98_data |
| cw8_countloop.txt / cw8_collatz.txt | 14 / 21 | the cycle's own nets (scratch/cyc/cwnets.py); disjoint from the dp sets |
| un8_countloop.txt / un8_collatz.txt | 33 / 44 | dp + cycle |
| co8_collatz.txt (= cone5_collatz.txt) | 49 | every latch-data path from uori2's binding launch within 5 % of the worst arrival at 0.31 (nearcrit.py NC_OUT) |
| co8_countloop.txt (= cone5_countloop.txt) | 89 | the same for uxori3 (49 capture pins) |
| cu8_collatz.txt | 70 | cone5 + cycle |

## Predictions (PREDICT.txt, each written before its run)
See PREDICT.txt for the full text and the times; each arm's prediction was written before it ran.

## Results (one route per arm; every route EQUIVALENT; latency = lat.sh's call latency)
| kernel | arm | weighted nets | sdf | P ps | dP % | latency ns | dlat % | bits | main line: elements, binding data @0.31 ps | lines on cycle ps (% of P) | cycle lines: elements |
|---|---|---|---|---|---|---|---|---|---|---|---|
| countloop | base_ip | - (tc/x34) | 254909f6 | 16166 | +0.0 | 2460 | +0.0 | EQUIVALENT | uxori3 15, data 7779 | 6493 (40.2 %) | ulink_n_trueresult_22_uack 1, uxori3 15, ulink_n81_folink 5 |
| countloop | cw8_ip | cycle 14 (cyc lever) | 48dfc394 | 15359 | -5.0 | 2400 | -2.4 | EQUIVALENT | uxori3 18, data 8032 | 6772 (44.1 %) | ucontrol_merge2_olink 2, ulink_n59__1 5, umux0 2, ucmpi2 13, ulink_n81_folink 3 |
| countloop | cl_dp8 | dp 19 | 933538b6 | 16482 | +2.0 | 2508 | +2.0 | EQUIVALENT | uxori3 16, data 7888 | 6046 (36.7 %) | uxori3 16, ulink_n_trueresult_22_uack 1 |
| collatz | col_base | - (tc/x34) | 1fbb40b9 | 24114 | +0.0 | 10860 | +0.0 | EQUIVALENT | uori2 42, data 13775 | 15771 (65.4 %) | ucontrol_merge0_olink 2, ulink_n15__1_sdelay 1, ulink_n15__1 3, umux1 3, uori2 42, ulink_n98_folink 3 |
| collatz | col_dp8 | dp 23 | 71c7a4ab | 24008 | -0.4 | 10872 | +0.1 | EQUIVALENT | uori2 36, data 12720 | 14755 (61.5 %) | ucontrol_merge0_olink 2, ulink_n15__1_sdelay 1, ulink_n15__1 3, umux1 4, uori2 36, ulink_n98_folink 4 |
| collatz | col_cw8 | cycle 21 | d6e17d36 | 24969 | +3.5 | 11208 | +3.2 | EQUIVALENT | uori2 42, data 13541 | 17179 (68.8 %) | uori2 42, ulink_n98_folink 2, ucontrol_merge0 1, ucontrol_merge0_olink 2, ulink_n15__0 5, umux0 4 |
| collatz | col_un8 | dp+cycle 44 | 6bb9b738 | 22984 | -4.7 | 10332 | -4.9 | EQUIVALENT | uori2 36, data 13123 | 15542 (67.6 %) | ucontrol_merge0_olink 2, ulink_n15__0 3, umux0 5, uori2 36, ulink_n98_folink 3, ucontrol_merge0 1 |
| collatz | col_co8 | cone5 49 | 79c3f915 | 24757 | +2.7 | 11112 | +2.3 | EQUIVALENT | uori2 38, data 12463 | 14720 (59.5 %) | ucontrol_merge0_olink 2, ulink_n15__1_sdelay 1, ulink_n15__1 4, umux1 4, uori2 38, ulink_n98_folink 3 |
| collatz | col_cu8 | cone5+cycle 70 | 0da3b07a | 23313 | -3.3 | 10524 | -3.1 | EQUIVALENT | uori2 37, data 13745 | 15202 (65.2 %) | ulink_n98_folink 2, ucontrol_merge0 1, ucontrol_merge0_olink 2, ulink_n15__0 3, umux0 5, uori2 37 |

- cw8_ip is cyc's arm (the cycle's own nets, runs/cyc/fx), shown for comparison. cl_co8 (countloop, cone5, 89 nets) was
  predicted but NOT run: the shared lock went to another session's hour-long builds and time ran out. Its weights file
  is ready (co8_countloop.txt).
- Predictions against results (PREDICT.txt): the data-path half held where the data path is one serial path (collatz:
  uori2's data -8..-10 %, line 42 -> 36-38, inside the predicted ranges) and failed where it is wide (countloop: data
  +1.4 %, line 15 -> 16, both outside). P: every arm landed inside its predicted range, but dp8, co8 and cw8 on the
  wrong side of the central; un8 and cu8 on the right side.

## What moved (collatz; split.py on each route's critical cycle)
The cycle is the same ring on every collatz arm: uori2's line plus the loop's handshakes (cw8, un8 and cu8 run through
the loop's other branch, n15__0 / umux0, instead of n15__1 / umux1). Split into uori2's matched SEGMENT (from its
join to n98_folink's C node: the request side the rule pairs with uori2's data) and the REST:

| arm | weights | P | segment | rest | rest's inter-unit wire | uori2 elements | uori2 binding data @0.31 |
|---|---|---|---|---|---|---|---|
| base | - | 24114 | 14017 | 10097 | 4789 | 42 | 13775 |
| dp8 | worst data paths | 24008 | 12826 (-1191) | 11182 (+1085) | 5262 | 36 | 12720 |
| co8 | data cone (5 %) | 24757 | 12780 (-1237) | 11977 (+1880) | 6148 | 38 | 12463 |
| cw8 | cycle only | 24969 | 14046 (+29) | 10923 (+826) | 4386 | 42 | 13541 |
| un8 | dp + cycle | 22984 | 13549 (-468) | 9435 (-662) | 3764 | 36 | 13123 |
| cu8 | cone + cycle | 23313 | 14043 (+26) | 9270 (-827) | 4015 | 37 | 13745 |

- **The mechanism is real: the segment is the data path.** On a segment where a matched line binds, the segment's
  delay is data + guard + margin, whatever the request side does: the sizer re-cuts the line to fit. The segment moved
  with the binding data (dp8 / co8 -1.2 ns with data -1.1 / -1.3 ns at 0.31; cw8 / cu8 +0.03 ns with data
  -0.2 / -0.03 ns). So a request hop weighted inside the segment buys nothing (cyc's cw8_ip: countloop's uxori3 went
  15 -> 18 elements for +253 ps of data).
- **Weighting the data nets alone tightens the data path every time** (worst path -16 %, binding data -8..-10 %,
  line -4..-6 elements), **and the rest of the ring gives it back every time** (+1.1, +1.9 ns on collatz; countloop
  dp8's cycle inter-unit wire 7235 -> 8408). A guess at why, not measured: an operator's data latches sit beside its
  link controllers, so pulling the data cells together pulls the controllers away from the neighbouring units'.
- **With the cycle's nets added the two halves trade instead of add:** the rest shrinks (-0.66, -0.83 ns) and the data
  path stops tightening (cu8's binding data 13745, base's 13775; un8 13123). With 44-70 nets at weight 8 the placer
  holds the ring together and leaves uori2's data mostly where it was (un8 -5 %, cu8 0 %).
- **It stops at the next capture.** On collatz the bound moved to a sibling capture (ulink_n98_folink.lat.odd, which
  nearcrit.py ranked second, sharing 11 of its 29 nets with the worst path); the cone (co8) took the data no further
  than dp8 (12463 vs 12720): uori2 is an 837-cell operator spread over rows 41-83 and its data path is long and serial.
  On countloop the data path is wide (23 capture pins within 2 % of the worst) and weighting the worst one moved
  nothing (7702 -> 7679 ps on that path; the binding sibling 7888).
- **The line follows its data only loosely** (line = data + guard - the request path without the line, divided by a
  per-element step, quantised, and ratcheted by the raise-only rounds): co8 has less data than dp8 but 38 elements to
  36; dp8 and un8 have 36 each at 10679 and 11390 ps on the cycle (the sizer re-places cut lines at the nearest free
  sites, so the step varies 297-316 ps).
- **Noise:** v29's own seeds spread +-3.5 % in latency, and these five collatz arms span -4.7 .. +3.5 % in P. No single
  arm is outside that band. The only arm-level regularity is the sign pattern: the two arms with BOTH weight sets
  gained (-4.7, -3.3 % P; -4.9, -3.1 % latency), the three with one set did not (-0.4, +2.7, +3.5 %).

## Side observation (not tested): placement sees the start sizes
collatz's uori2 is placed at its START size, 116 elements (start_sizes.py: est 446 x the ops median 0.26), and the
sizer then cuts it to 44 and 42. Its 837 data cells are placed around a line 2.8x longer than the one that ships. A
start nearer the final (the previous build's sizes, or a second placement after round 1) would let the placer see the
circuit that ships; it is a different lever from net weights and is not measured here.

## Recommendation
**No farm A/B for data-path weights on their own.** The lever does what it says on the data (collatz: the matched
segment -1.2 ns, -9 %), but on both kernels the ring outside the segment paid it back, and on wide data paths
(countloop) weighting the worst path does not even move the data. The P effect of every single arm here is inside the
route-to-route spread.

If anything goes to the farm, it is the combination, and only as an extra arm of the cycle-lever A/B already filed
(np_cw_a / np_cw_b: base vs cycle nets, 12 kernels x 4 seeds): base / cycle / cycle + data cone, built from the same
base route per task, so the data half is judged against the cycle half on 48 pairs, not on one route. Before that,
two cheap local checks would say whether it is worth the farm time:
1. collatz base / un8 / cu8 at seeds 2-4 (the s1 spec at SEED=2-4, as scratch/cyc/seeds.sh did for countloop; nine
   collatz builds, ~2 h on a free lock): do the both-sets arms stay negative?
2. a split weight (data cone at 8, cycle nets OUTSIDE matched segments at 8, none inside): the model says request
   nets inside a line-bound segment are wasted weight that competes with the data nets.

## Main session's note (06:32 UTC 12-22)
- **Verdict:** data-path weights alone are no lever (the ring gives the gain back), so they get no farm A/B. The
  cycle + data arms (un8 -4.9 %, cu8 -3.1 %, collatz s1) are one seed each, inside the +-3.5 % spread.
- **Under selection:** a weighted re-place is a candidate route, and the measured candidates all give 0.976-0.984
  (npnr/data/cyc/README.md). A better generator is worth well under 1 %, so it is not pursued now.
- **The side lead "placement sees the start sizes"** was tested on 12-03 (npnr/data/secondpass/, journal 12-03 19:02):
  - The test: place again for the final sizes.
  - Result: +0.7 % geomean on 4 kernels (collatz -4.4 %, binary_search +4.6 %).
  - Placement noise moves each line's need.
- runs/cyc3 (5.5 GB) was deleted 12-22: lane worktrees removed one by one, no prune.
