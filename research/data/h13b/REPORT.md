# h13b: what a stage split can buy (PROGRAM 13 b) -- where the ~12-13 ns of "return to zero + re-arm" go

Helper h13b of cluster-research-34200543-1. Report written 2026-12-24T21:35Z-21:55Z (times from date -u; keep/PROGRESS.txt).
Prediction first: keep/PREDICTION.txt (2026-12-24T20:11:30Z, before any decomposition). Every number is simulation
(prjxray delays: routed GLS for pipe4, the flow's timed event graph for the loop kernels), not silicon.
Toolchains: pipe4 routes nextpnr **npnr_a21 e5015ac1c00ecc25** (phase 2's); loop kernels the farm's own routes, nextpnr
**m13 9bddef0ae9102339** (cells/verify/toolchain.sh OK for both before the first build).

## 0. The answer

1. **The binding cycle is ONE channel's own four-phase loop on 17 of 20 routes**: source link stage C -> region (join
   C-tree, uor, matched delay) [-> steer] -> capture link stage C -> its DACK [-> fork C-tree / steer ack OR] -> back
   to the source stage, both phases, one token. pipe4 4/4 seeds, countloop 4/4, varshift 4/4, dot2 4/4 (s1, s2, s4:
   the load's address loop through the memory port; s3: the accumulator loop), memsum 1/4 (s3). memsum s1, s2, s4: a
   two-iteration cycle through the memory read, the accumulator region and the loop-condition channel, which meet at
   the steer join (the condition's return to zero waits for the steer's acknowledge, which waits for the data). No
   testbench arc; no slow-fall element on any no-memory kernel's cycle.
2. **The non-rise part is 40-60 % of the cycle and ~90 % of it is wire between control cells.** pipe4 SLOW_MAX: period
   26.50 ns [23.63-30.32] = rise 11.72 + handshake 14.78 [11.37-19.39] (forward 5.02, return to zero 8.10, re-arm 1.65);
   of the handshake, wire 13.60 ns (92 %), control LUT arcs 0.81 (5 %), delay elements 0.37 (3 %: two DACK passes and
   the one-LUT fall tap). Loop kernels (SLOW_MAX unless noted, 4 seeds): handshake countloop 49.9 % [48.2-52.5],
   varshift 43.0 % [40.3-45.4], memsum 39.7 % [36.9-43.6], dot2 (flow column) 57.6 % [44.8-62.9]; wire 86-90 % of it
   in every kernel.
3. **Bounds (whole-graph re-timings: maxplus over the edited graph, so the cycle that takes over is counted), % of P,
   mean [range] over 4 seeds:**

   | kernel (column) | A: decoupled ctl | B: fast fall | C: free handshake wire (ESTIMATE) | 2P: every fall 0 (reference) |
   |---|---|---|---|---|
   | countloop u8 (SLOW_MAX) | 0 [0..0] | 0 (already on) | -14.6 [-18.1..-13.0] | -14.7 [-18.5..-11.8] |
   | countloop u8 (flow) | 0 | 0 | -18.6 [-21.7..-17.1] | -18.1 [-21.9..-15.6] |
   | varshift u4 (SLOW_MAX) | 0 | 0 (already on) | -11.8 [-16.0..-8.7] | -12.3 [-15.1..-9.4] |
   | varshift u4 (flow) | 0 | 0 | -15.3 [-19.6..-12.5] | -15.2 [-18.1..-12.4] |
   | dot2 x2, memory (flow) | 0 | -0.9 [-1.9..0.0] | -4.1 [-5.6..-3.3] | -4.5 [-5.1..-4.1] |
   | memsum x2, memory (SLOW_MAX) | 0 | -1.2 [-2.0..0.0] | -4.4 [-6.1..-2.5] | -7.9 [-12.3..-3.1] |
   | memsum x2, memory (flow; s1, s3, s4) | 0 | -1.5 [-1.9..-1.1] | -6.2 [-7.9..-4.3] | -9.8 [-13.1..-4.5] |
   | pipe4 (SLOW_MAX; on-cycle sums, no graph: upper) | 0 | 0 | <= -19.9 [-11.0..-32.1] | <= -30.3 [-26.6..-35.7] |

   - **A = 0 everywhere**: September's bd_link_dctl (helper dctl's graph edit) on every link stage of every graph, one
     at a time, BROAD=1 and BROAD=0: never shorter; on the binding cycle's own two stages +1.5..+7.9 % (BROAD=1),
     +0..+2.8 % (BROAD=0, which is illegal where a Muller reader follows). A decoupled
     controller cannot remove a channel's own return to zero; on memsum's coupled cycles it does not help either.
   - **B is not the lever even where fast fall is off**: dot2's binding cycle carries 4.3 % [0-6.9] of slow-fall
     elements (the address link's rdly, 3 el, and the address mux line, 4 el), but with them gone the accumulator loop
     (uaddi0, mostly rising) binds 0-1.9 % lower; memsum's carries the condition link ulink_n34_folink's rdly (4 el)
     or ulink_n22__1_folink's (2 el), and fast fall on every line buys 1.2 % [0-2.0].
   - **C (free wire) equals the two-phase bound within ~2 points on countloop, varshift and dot2**: shorten every falling-edge and
     acknowledge-path wire to the median RLOC'd chain hop and the next cycle -- the loop-header mux path (countloop /
     varshift: ulink_n52/n57 -> umux1 -> region, rising) or dot2's accumulator loop -- binds at the same place two-phase
     signalling would. **Whatever is done on the return-to-zero side, the ceiling is that mostly-rising cycle: 12-15 %
     at SLOW_MAX (15-19 % at the flow column) on countloop / varshift, 4-5 % on dot2.** On memsum C (-4.4 %) stays
     below 2P (-7.9 %): its coupled cycle keeps falling LUT arcs and the condition link's slow fall, which 2P removes
     and C does not. Boxing the binding channel alone (Cw1, same edit on the wires into the critical cycle's own
     instances) gets most of C: countloop -11.9 % [-14.3..-10.5], varshift -9.2 % [-12.8..-6.5], memsum -3.9 %
     (SLOW_MAX), dot2 -2.1 % (flow). Everything beyond is the rising request path: matched delay + its own control
     wires, matched against data (section 3).
4. **So the arcs point to C, with a ceiling**: a placement that keeps one channel's control cells together (its two
   link stages, the region's join tree, the steer, DACK) -- not item 14, not fast fall. What would test it, and the
   rest of the decision, is in section 4.

## 1. pipe4 (straight, pipe_emit cap 4), routed GLS, SLOW_MAX seeds 1-4 + FAST_MIN seed 1

Routes: rebuilt from phase 2's kept sizes_final.vh + top.v (mk_top.py; same text as phase 2's s1 top.v), cells/flow.sh
plus `--freq 100` (as tight.sh), NEXTPNR_SEED = seed, my worktree at phase 2's head 8e9feae83f + pipe.patch (md5
75952e1b). nextpnr **npnr_a21 e5015ac1c00ecc25** (toolchain.sh with BD_NPNR_REQUIRE=a21: OK). Every STREAM line (SEQ /
PIPE x SLOW_MAX / FAST_MIN) equals phase 2's summary.txt to the ps on all 4 seeds (keep/pipe4/stream_s*.txt); fasm md5
s1 aedb1d2f, s2 e5c242d9, s3 26a78ac3, s4 3f41e0c4 (keep/pipe4/route_s*_md5.txt). Gate: ANNOTATE_DONE, no SDF warning.

Method (keep/scripts/hs_trace.py): gls_stream.py's own PIPE testbench, unchanged, plus one `$display` per control net
(link C-elements, join / fork C, uor, line elements, DACK, request lines, every ICBUF wire into them, the testbench's
boundary nets). Walk back from out0's request rise at call 30: each event's cause is the ICBUF input at t - D (exact),
or the LUT pin whose last event + its baked SDF delay equals t exactly, or the testbench (SETUP / CAP). The walk closes
when a (net, value) repeats. Every arc is an SDF number: wire = ICBUF delay, cell = prjxray LUT arc (124 ps at SLOW_MAX,
45 at FAST_MIN on every pin). hs_an.py classes and phases the arcs; hs_hops.py pairs them into hops (wire + the cell
it drives).

**Binding cycle, every seed: ONE region channel's own four-phase loop, one token, no testbench arc, no link stage
entered from both sides.** s1 uaddi1 (11 el) between A = ulink_n13__1 stage 1 and B = ulink_n19 stage 0; s2 usubi1 (12)
A = ulink_n0__1[4], B = ulink_n21[0]; s3 uaddi0 (11) A = ulink_n0__3 (bare link), B = ulink_n13__0[0], acknowledge
through ufork2's C-tree; s4 usubi1 A = ulink_n19[1], B = ulink_n21[0]. The cycle is

    J+ -> uor -> line g[0..N-1] -> z+ -> B.C+ -> B.DACK+ (-> fork C+) -> A.C- -> J- -> line fall tap -> z-
       -> B.C- -> B.DACK- (-> fork C-) -> A.C+ -> J+

i.e. handshake = 2 x (z -> B.C, B.C -> B.DACK, B.DACK -> A.C, A.C -> J) + the one-LUT fall tap; each hop costs the same
on both passes (the GLS model is edge-independent: one prjxray value per pin and per wire).

SLOW_MAX, seeds 1-4, ns, mean [range] (keep/pipe4/split_max.txt; CHECK = sum of arcs vs the testbench's measured
interval, PASS on all 4 with 0 ps difference, every arc exact):

| part | ns | of the period |
|---|---|---|
| period (gls_stream PIPE interval) | 26.50 [23.63-30.32] | |
| rise (J -> uor -> line -> z, matched delay) | 11.72 [10.93-12.26] | 44.8 % [36.0-51.9] |
| handshake (everything else) | 14.78 [11.37-19.39] | 55.2 % [48.1-64.0] |
|  - forward (z+ -> B.C -> DACK -> A.C-) | 5.02 [3.90-6.12] | |
|  - return to zero (A.C- -> ... -> A.C+) | 8.10 [6.28-10.84] | |
|  - re-arm (A.C+ -> J+) | 1.65 [1.01-2.43] | |
| handshake: wire (ICBUF) | 13.60 [10.25-18.02] | 92 % of the handshake |
| handshake: control LUTs (link C, join C, fork C) | 0.81 [0.74-0.99] | 5 % |
| handshake: delay elements (2 x DACK + the fall tap) | 0.37 [0.37-0.37] | 3 % |
| handshake: testbench | 0 | |

FAST_MIN s1 (keep/pipe4/split_min_s1.txt): period 10.46 ns = rise 4.27 + handshake 6.19 (59.2 %), wire 93 % of the
handshake, every LUT 45 ps; the same 21 hops as SLOW_MAX (ratio 2.52).

Every hop of the s1 handshake, SLOW_MAX (keep/pipe4/hops_max.txt; wire + cell, ps, rising pass | falling pass):

| hop (cell driven) | from | rising | falling | wire kind |
|---|---|---|---|---|
| B.C (ulink_n19[0]) | line z | 2239 + 124 | 2239 + 124 | inter |
| B.DACK | B.C | 1871 + 124 | 1871 + 124 | intra-stage |
| A.C (ulink_n13__1[1]) | B.DACK | 1523 + 124 | 1523 + 124 | inter |
| J (uaddi1 join) | A.C | 891 + 124 | 891 + 124 | inter |
| line fall tap (z-) | J | - | 497 + 124 | intra |

Sum 14661 = 26355 - rise 11694. The four seeds' tables are in hops_max.txt: same shape; the largest hop moves between
seeds (s2: A.C -> J 2035; s3: J -> fall tap 2159 and B.DACK -> fork 870 -> A.C 1454; s4: z -> B.C 1432).

Why the wires are long (keep/pipe4/place_max.txt, keep/scripts/place_cyc.py on the routed json): the cells of the one
channel sit 10-41 slices apart. s1: the join, uor, line tail and A's C in SLICE_X30Y47, the line head and B's C in
X40Y16 (41 slices away), B's DACK in X24Y36 between them; s3: the join in X25Y18, its uor and the line in X34Y48 (39);
s2 / s4: one DACK 28-30 slices from its own C-element. A hop over ~40 slices costs 1.5-2.3 ns at SLOW_MAX; the line's
own element-to-element wire (RLOC'd) has a median of 500-870 ps.

Bounds on the pipe4 cycle (keep/pipe4/hops_max.txt; on-cycle sums, no whole-design graph exists for gls_stream's
testbench, so each is an upper bound that ignores the cycle that would take over -- on the loop kernels that cycle
cut on-cycle falling arcs of 14-29 % to a whole-graph 2P of 4-19 %): A 0 (no stage entered from both sides); B 0 (no slow-fall
element on the cycle); 2P (falling arcs) 30.3 % [26.6-35.7]; C, the free handshake wire above the route's own median
chain hop (686 / 873 / 499 / 761 ps), 19.9 % [11.0-32.1] (every handshake wire, including the matched request path:
26.1 % [14.4-41.4]). FAST_MIN s1: 2P 30.6 %, C 28.6 %.

## 2. Loop kernels: the farm's v34c routes, rebuilt locally, timed event graphs

Routes (the farm's own, origin/claude/cluster results/v34c1_* / v34c2_*), rebuilt byte-exact with
research/tools/suite/board_rebuild.sh (the flow's BUILD commit 31767cc1c3, the route's start sizes / trims / XENV /
search env, INPLACE=1) and nextpnr **m13 9bddef0ae9102339** (toolchain.sh with TC=m13: rc 0). board_rebuild's OK line
checks the SDF and the trimmed fasm against the farm's md5 (listed in each spec, keep/loops/specs/); every rebuild
below printed OK. Then the BUILD commit's own stack, twice per route (keep/scripts/q_stack2.sh):
- flow column: research/tools/fifteen/lane2_run.sh (fullstack_dump.sh's calibrated band: each arc at FAST_MIN +
  b x (SLOW_MAX - FAST_MIN), b = 0.288 for LUT / routing, 0.21 for chain elements, 1 for CARRY4 / F7F8 / FF / RAMB):
  its P must equal the farm's P (it does, every route, to the ps);
- SLOW_MAX: research/tools/corner/p_corner.sh ... slowmax (every arc at SLOW_MAX, the bench clock at bench_sta.py's
  period; fullstack_dump.sh's own DUMP_FIELD=max refuses there with BENCHCLK-REFUSED).
Each graph's check.txt: the graph's maximum cycle ratio equals the period the simulation measured (except 3 dot2
SLOW_MAX graphs, below). keep/scripts/
eg_split.py takes the critical cycle (maxplus.mcr) and classes every arc by the cell it drives (wire into the pin +
the cell's arc): the matched delays rising (uor + line elements, memory port lines and link padding, on a rising edge), and the
handshake:
link C-elements, join C-trees, steers (join / select LUT / ack OR), fork C-trees, DACK, link request lines, region
line falls (fast-fall taps), memory lines. CHECK: the classes sum to tokens x the measured P to 1 ps (planted dropped
arc / +1 ns: FAIL, keep/loops/negctl.txt). keep/scripts/eg_bounds.py re-times the whole graph (maxplus over the
edited graph, so a cycle that takes over is counted) for options A, B, C (all channels: Cw; the binding channel only:
Cw1) and the two-phase reference.

Routes (farm task, sdf / trimmed fasm md5 = the rebuild's; P in ps; every flow-column P equals the farm's):

| kernel | seed | farm task | sdf / fasm | P flow column | P SLOW_MAX |
|---|---|---|---|---|---|
| countloop u8 | 1 | v34c1_x8/1 | a4ab2155 / 091c435d | 25214 | 47103 |
| | 2 | v34c2_x8/1 | d39e6be4 / 323328d8 | 24916 | 46206 |
| | 3 | v34c2_x8/2 | c75a5745 / 7cde61af | 25454 | 47476 |
| | 4 | v34c2_x8/3 | 55a8c9db / 22685f07 | 25297 | 47117 |
| varshift u4 | 1 | v34c1_l/37 | 7e538eb0 / 9508a18c | 27118 | 51370 |
| | 2 | v34c2_l/13 | 43c8d1e9 / c74dafd8 | 26716 | 49649 |
| | 3 | v34c2_l/14 | 4f039bc9 / 26e8b25d | 25786 | 47959 |
| | 4 | v34c2_l/15 | d919baff / 845aac19 | 27581 | 51183 |
| dot2 x2 (memory: fast fall off) | 1 | v34c1_l/7 | b9849349 / 7b9acac0 | 20646 | 39509 (graph check FAIL) |
| | 2 | v34c1_l/59 | cc0cebf8 / 36d3d7db | 20885 | 39716 (FAIL) |
| | 3 | v34c1_l/60 | 97b7765f / 78b8b455 | 20852 | 39854 |
| | 4 | v34c1_l/61 | 37337e72 / ad19df38 | 21388 | 40160 (FAIL) |
| memsum x2 (memory: fast fall off) | 1 | v34c1_l/24 | df3d13e5 / 0647ced2 | 23918 | 45670 |
| | 2 | v34c1_l/89 | 80762ba4 / 2b79a013 | 20882 (graph check FAIL) | 40147 |
| | 3 | v34c1_l/90 | 11eaf69f / 5feefa25 | 21014 | 40175 |
| | 4 | v34c1_l/91 | 7a6cac38 / 6772a8c5 | 22170 | 42540 |

dot2 at SLOW_MAX: the iterations alternate (stride-2 graphs) and eventgraph.py's own check fails on s1, s2, s4 (graph
period 276-1048 ps short of the measured 2-iteration period, `binding_from_aperiodic` arcs at slack 0), so those three
graphs are not decomposed; dot2 is reported at the flow column, where all four pass. memsum: SLOW_MAX 4/4 pass (s1, s2,
s4 stride 2), flow column 3/4 (s2 fails the same way); memsum is reported at SLOW_MAX.

The binding cycle, countloop s1 SLOW_MAX (keep/loops/countloop_split_max.txt; wire + cell ps, falling pass then
rising pass; the 4 seeds: same instances, ulink_n54 / n51 copies as A):

| hop (cell driven) | falling | rising |
|---|---|---|
| A = ulink_n54__6 stage 1 C (from the steer's ack OR) | 1235 + 124 | 1235 + 124 |
| uxori7 join C-tree, 3 levels | 1724 + 772 + 954 + 3 x 124 | same |
| uxori7 line: fall tap g[36], g[37] / rise uor + 38 elements | 1319 + 297 + 2 x 124 | 19541 + 4836 |
| ucond_br15_j (steer join) | 1522 + 124 | 1522 + 124 |
| ucond_br15 (steer) | 678 + 124 | 678 + 124 |
| B = ulink_n_trueResult_22 stage 0 C | 907 + 124 | 907 + 124 |
| B's DACK | 546 + 124 | 546 + 124 |
| ucond_br15 ack OR | 977 + 124 | 977 + 124 |

Sum 47103 = rise 24377 (51.8 %) + handshake 22726 (48.2 %; wire 20246 = 89 %). varshift is the same shape (ulink_n60
-> uxori15 (2-level join, 50-element line) -> ucond_br16 -> ulink_n_trueResult_24, the cycle helper dctl traced at x4).

Per class over the 4 seeds, both edges, ns mean [range] (% of P; of which wire):

| class | countloop SLOW_MAX | varshift SLOW_MAX | dot2 flow column |
|---|---|---|---|
| matched delays rising (lines + uor; dot2 also memory lines + link padding rising) | 23.52 [21.93-24.38] (50.1 %) | 28.54 [27.10-30.66] (57.0 %) | 8.87 (42.4 %) |
| join C-trees | 7.36 (15.7 %; wire 6.61) | 5.53 (11.0 %; 5.04) | 0.43 (2.1 %) |
| link C-elements | 5.54 (11.8 %; 5.04) | 5.72 (11.5 %; 5.23) | 2.72 (13.0 %; 2.45) |
| steer (join, select, ack OR) | 7.21 (15.4 %; 6.47) | 6.36 (12.7 %; 5.62) | 0.66 (3.2 %) |
| DACK | 1.76 (3.8 %; 1.48) | 1.68 (3.4 %; 1.43) | 1.05 (5.0 %; 0.91) |
| line falls (region fast-fall taps; dot2: the address mux line, slow) | 1.59 (3.4 %; 1.43) | 2.20 (4.4 %; 2.08) | 1.20 (5.8 %; 1.00) |
| memory port control, load, fork, mux select | - | - | 5.29 (25.2 %) |
| link request line falls (slow: fast fall off) | - | - | 0.71 (3.4 %) |
| handshake total | 49.9 % [48.2-52.5], wire 89.7 % | 43.0 % [40.3-45.4], wire 90.2 % | 57.6 % [44.8-62.9], wire 87.6 % |
| falling-edge arcs on the cycle | 26.8 % [25.5-28.8] | 23.7 % [22.4-25.7] | 29.3 % [25.4-31.3] |

(Flow column for countloop / varshift: keep/loops/*_split_flow.txt; same structure, handshake 53.4 % and 46.3 %.)

memsum x2, SLOW_MAX, 4 seeds (keep/loops/memsum_split_max.txt): P 42.1 ns [40.1-45.7]; matched delays rising 60.3 %
[56.4-63.1] (accumulator region uaddi1 ~25 ns, memory setup / clock-to-out lines ~13 ns, the condition region uandi0
~9 ns on the 2-iteration cycles); handshake 39.7 % [36.9-43.6], wire 86.4 %; link C-elements 11.7 %, link request
lines 7.2 % (both edges), steers 8.4 %, DACK 2.4 %, SDELAY (dataResult's inner pipe stage) 0.9 %; falling-edge arcs
14.1 % [5.8-22.4]; slow-fall elements on the cycle 0.9 % [0-2.0]. s1 / s4 cycle (2 iterations): mem port + ->
uload0 + -> ulink_n_dataResult + -> uaddi1 + -> ucond_br6 (join, select) + -> ulink_n_trueResult_6 + -> ack OR + ->
ufork7 + -> usource1 - -> uandi0 - -> ulink_n34_folink - (4-element slow fall) -> ucond_br6 - -> ... -> ufork7 - ->
usource1 + -> uandi0 + -> ulink_n34_folink + -> ucond_br8 + -> ulink_n_trueResult_10 + -> ucontrol_merge0 ->
ulink_n19__0 + -> umux0 + -> mem port.

## 3. Which handshake arcs an option can touch: matched vs free

Data leaves the source stage's latch when its C rises, and the line is sized (rule A) so the request arrives at the
capture stage after the data. So every RISING arc on the forward request path -- source C+ -> join C-tree+ -> uor+ ->
line+ -> [steer join+ -> steer+] -> capture C+ -- is matched: a shorter control wire there makes the sizer add line
elements, a net zero (until the line is at its minimum). The free arcs are every falling arc (return to zero: falls
carry no data obligation; fast fall already exploits that) and the acknowledge path both ways (capture C -> DACK ->
fork C-tree / steer ack OR -> source C). On the loop kernels the free arcs are about half the handshake (countloop
14 of 20 handshake hops, varshift 12 of 17), and on the one-channel cycles they all belong to that channel.
- C counts the free wires only; Cw_all (every handshake wire, ignoring the re-sizing) is -22.8 % / -21.1 % at SLOW_MAX
  on countloop / varshift and -19.9 % on dot2 (flow column): a reference, not a bound.
- The rising request path is what remains after any RTZ-side option: on countloop SLOW_MAX the region's own line
  rise is 23.5 ns (50 %) and the request path's control hops another ~7 ns (s1: join tree 3.8, steer join + steer 2.4,
  capture C 1.0 on the rising pass). A stage split divides the line; shorter data paths (placement of the datapath with its control) shorten both
  the data and the line that matches it.

## 4. The options, the arcs that set each bound, and what would test them

(A) item 14's decoupled controller: **0 on every route** (whole-graph, every link stage, both BROAD modes; pipe4:
    structural, no stage is entered from both sides). The arcs that set it: the binding channel's own four phases
    (source C -> ... -> capture C -> DACK -> source C) -- any four-phase controller at either end keeps them, and
    September's cell adds b -> a and lt / ld arcs (+1.5..+7.9 % at the two binding stages; BROAD=0 +0..+2.8 %). Nothing here supports
    building it for speed; helper dctl's varshift trial (research/data/dctl) is the direct test if the owner wants it.
(B) fast fall in memory kernels: **dot2 -0.9 % [-1.9..0.0] (flow), memsum -1.2 % [-2.0..0.0] (SLOW_MAX)**. Set by ulink_n17__0's rdly (3 elements) and umux0's line
    (4 elements) falling on the address loop (4.3 % [0-6.9] of the cycle), and by the accumulator loop (mem port ->
    uload -> dataResult -> uaddi0 -> ucond_br6 -> ... -> umux0) that binds 0-1.9 % lower once they are gone. On memsum
    it is the loop-condition link's request line (ulink_n34_folink, 4 elements; s3 ulink_n22__1_folink, 2) on the
    coupled cycle; with it fast the same cycle stays binding, 1.2 % shorter. Test, if wanted: emit dot2 with BDC_LINK_FASTFALL=1 (rule F must then be audited on a memory kernel, bd_mem stays
    edge-sampled), and memsum likewise, 4 seeds with NEXTPNR_SEED pinned against the v34c routes; prediction: P -0 to
    -2 %, within routing scatter.
(C) the free handshake wire (placement of one channel's control cells): **countloop -14.6 %, varshift -11.8 %,
    memsum -4.4 % at SLOW_MAX; dot2 -4.1 % (flow); pipe4 <= 19.9 % on-cycle** (ESTIMATE: every free wire capped at the median RLOC'd
    chain hop, 440-500 ps at SLOW_MAX). Arcs: on countloop the join C-tree (3 levels, 15.7 % of P on both passes),
    the link C-elements' input wires (11.8 %), the steer's three LUTs (15.4 %), DACK (3.8 %); the cells of one channel
    sit 10-41 slices apart (pipe4 placement table). It is capped by the same mostly-rising cycle that caps two-phase
    signalling (2P column): beyond that point no RTZ-side change helps.
    Test: a placement rule that boxes one channel's control cells -- source link stage C, the region's join tree and
    uor, the steer, the capture stage C and its DACK -- e.g. a per-channel pblock or an RLOC'd control macro beside the
    line's head and tail, on countloop and varshift, 4 seeds, NEXTPNR_SEED pinned (cmp the bitstreams), every rule-A
    gate run; prediction: P -5..-15 % at SLOW_MAX, never more than the 2P column. The graph says boxing the binding
    channel alone buys ~80 % of boxing all (Cw1 vs Cw: countloop -11.9 vs -14.6 %, varshift -9.2 vs -11.8 %), because
    the next cycle shares the region and the steer; but a real box displaces the cells around it (the 2026-11-2x
    region lever boxed one route's critical cycle and made another cycle critical on 3 of 4 seeds), so the test
    should run both a one-channel box and an every-channel box. eg_bounds.py's Cw1 edit, restricted to the cells a
    given box holds, sizes a box before any routing.
(C') fewer handshake hops: a LUT level removed from the acknowledge path saves its wire + LUT on both passes, one
    removed from the request path (join tree, steer) only on the falling pass (on the rising pass the line grows to
    re-match): at the median hop ~0.6 ns per pass at SLOW_MAX, 1.3-2.6 % of countloop's P per hop. Candidates on the
    arcs: uxori7's 3-level join tree and the steer's three LUTs. Inside the same 2P ceiling; not bounded separately.

## 5. The check that can fail

- pipe4 (keep/scripts/hs_an.py): the traced arcs sum to tokens x the testbench's measured interval within max(1 %,
  100 ps), every arc exact, every event time reproduced: PASS on 5/5 traces with 0 ps difference. Planted dropped
  arc (the largest wire) and planted +1 ns offset: FAIL on 5/5 each (keep/pipe4/negctl_drop.txt, negctl_offset.txt).
- loop kernels (keep/scripts/eg_split.py): the classes sum to tokens x the measured period (check.txt) to 1 ps: PASS on
  28/28 graphs whose eventgraph check passes (countloop 8, varshift 8, dot2 flow 4 + s3 SLOW_MAX, memsum SLOW_MAX 4 +
  flow 3); FAIL on the 4 graphs whose own check fails (dot2 SLOW_MAX s1, s2, s4; memsum flow s2: left out). Planted drop / +1 ns: FAIL on every graph
  (keep/loops/negctl.txt).

## 6. Prediction (keep/PREDICTION.txt) against the result

| predicted | measured | |
|---|---|---|
| pipe4: one region channel's four-phase loop, one token, no testbench arc on >= 3/4 | one channel on 4/4 (uaddi1, usubi1, uaddi0, usubi1; I named usubi2/usubi1), no testbench arc 4/4 | shape right |
| rise 11-14 ns; RTZ + re-arm 11-14 ns | 10.93-12.26; 11.37-19.39 (mean 14.78) | s3 outside both |
| wire 60-75 % of RTZ + re-arm | 92 % | **wrong** (higher) |
| ctl LUT 12-22 %, delay elements 5-15 % | 5 %, 3 % | **wrong** (lower) |
| cross-link waits 0-15 % | 0 | right |
| FAST_MIN ~2.3-2.6x smaller | period 2.52x, handshake 2.37x | right |
| countloop: fall / re-arm 35-50 %, wire 55-70 % of it, A < 5 %, B = 0, 2P 12-20 % | 49.9 % (flow 53.4), 90 %, 0, 0, -14.7 % (flow -18.1) | wire **wrong**, rest right |
| memory kernel: 35-55 %; slow-fall lines on the cycle 0-15 % | dot2 57.6 %, memsum 39.7 %; 4.3 % / 0.9 % on the cycle, -0.9 % / -1.2 % whole-graph | right on the cycle; did not predict the whole-graph drop |
| call: pipe4 C, countloop C, memory kernel B only if its fall line is on the cycle (>= 10 %) | C everywhere; dot2's and memsum's fall lines ARE on the cycle but at 4.3 % / 0.9 % | right |
| binding cycle = one channel on the loop kernels | 13 of 16 loop routes; memsum s1, s2, s4 couple the condition channel through the steer | mostly right |
| (not predicted) | every RTZ-side option is capped by the same mostly-rising next cycle (C = 2P within ~2 points on countloop, varshift, dot2) | new |

## 7. What this does not show

- No silicon. The GLS / event-graph delays are prjxray's, one value per pin and per wire (edge-independent), so a
  hop costs the same on both passes by construction; silicon LUTs rise and fall differently, and the ring scatter
  (8.5 % median) is not in any number here.
- Every bound re-times a FIXED route: no re-placement, re-route or re-sizing. A real change moves placement and
  routing (scatter of hundreds of ps) and the sizer's line lengths. C is an ESTIMATE with a chosen target (the
  median RLOC'd chain hop), not a bound; the matched / free split assumes the sizer re-matches a shortened request
  path exactly.
- A is September's cell modelled in the graph (AND-causality, helper dctl's edit), not a built and simulated cell;
  the structural argument (no cycle crosses a stage) covers any four-phase controller, not two-phase ones.
- pipe4 has no whole-design graph (gls_stream's testbench is not a bench design): its bounds are on-cycle sums, upper
  bounds. On the loop kernels the next cycle cut on-cycle falling arcs of 14-29 % to a whole-graph 2P of 4-19 %.
- Two memory kernels: dot2 at the flow column only (3 of its 4 SLOW_MAX graphs fail eventgraph's own check), memsum
  at SLOW_MAX (4/4; flow column 3/4).
- Four loop kernels in the forms the farm built (countloop x8 u8, varshift u4, dot2 x2, memsum x2), 4 seeds each.
- The flow column is the calibrated band (FAST_MIN + 0.288 x (SLOW_MAX - FAST_MIN) for LUT / routing, 0.21 for chains),
  not a corner; SLOW_MAX is nextpnr's corner. Fractions agree between the two within a few points.

## 8. Files (keep/; MANIFEST.txt has md5s)

- PREDICTION.txt, PROGRESS.txt.
- scripts/ (run from a checkout; eg_*.py and whatif_dctl.py take `--tools DIR` for research/tools/eventgraph,
  hs_trace.py `--prims` for cells/gls/prims.v, both defaulting to the repo-relative path): hs_trace.py (GLS causality
  walk on gls_stream's testbench), hs_an.py (phases / classes / CHECK, --plant),
  hs_hops.py (hops, rising vs falling pass, on-cycle bounds), place_cyc.py (where the channel's cells sit), repro.sh
  (pipe4 route + gls_stream from phase 2's sizes); eg_cls.py + eg_split.py (critical cycle of a timed event graph by
  class, CHECK, --plant, --hops), eg_bounds.py (whole-graph A / B / C / 2P re-timings), whatif_dctl.py (helper dctl's
  edit, import path only changed), negctl_loops.sh; q_rebuild.sh / q_stack2.sh (local rebuild + stacks; q_stack.sh is
  the first version, whose DUMP_FIELD=max column was refused and discarded).
- pipe4/: split_max.txt, split_min_s1.txt, hops_max.txt, hops_min_s1.txt, place_max.txt, negctl_*.txt, the traced
  arcs (pipe4_s*_{max,min}.arcs.tsv + summaries), route md5s, STREAM lines.
- loops/: {countloop,varshift,dot2,memsum}_split_{max,flow}.txt, *_bounds_*.txt, negctl.txt, specs/ (board_rebuild specs,
  start sizes, trims), graphs/ (every graph used: nodes, arcs, check, kernel.v, provenance), toolchain_m13.txt.

Note on process: at the start I ran one `git fetch -q origin claude/research` in /tmp/bot/repo (remote-tracking refs
only; no checkout, commit or apply there). All other git work was in my own worktrees (removed at the end).

## 9. For the main session

- 13(b) decided on the arcs: not item 14 (A = 0 on every route), not fast fall in memory kernels (B: dot2 -0.9 %
  [-1.9..0], memsum -1.2 % [-2.0..0]); the return-to-zero / re-arm time is wire between one channel's scattered
  control cells, and the most ANY return-to-zero-side change can buy is the 2P column (countloop / varshift 12-15 % at
  SLOW_MAX, dot2 4-5 %, memsum 8 %; C itself reaches 4-15 %), because a mostly-rising cycle (loop-header mux path;
  dot2's accumulator) sits right below.
- If the owner wants that last 12-15 %: the C test in section 4 (box every channel's control cells, 4 seeds pinned,
  rule-A gates), after the cheap graph pre-estimate restricted to the boxed cells. The bigger lever is the rising
  request path (matched delay + its wires: ~65 % of countloop's cycle), i.e. 13(c)/(d): the stage split and datapath
  placement, not the handshake.
- whatif.py's `fastfall:INST` also zeroes the instance's DACK (uack) falls, so it overstates option B on any link;
  eg_bounds.py's B edit leaves DACK and SDELAY alone. No memo-key file was edited.
