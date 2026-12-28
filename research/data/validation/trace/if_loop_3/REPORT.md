# if_loop_3: what sets our per-trip time (vtrace helper, 2026-12-22 00:5x-01:5x UTC; saved by the research agent)

**Scope.** Every number here comes from simulation (routed GLS) or the event-graph model; nothing was run on the board.
**Files.** scripts/ and evidence/ are beside this file. To rerun, set VT_REPO to a repo worktree. The raw traces, event
graphs and builds (~1.6 GB in /tmp/bot/vtrace) were not kept. The `--mux3` "fork10+" column of analyze.py is buggy;
ignore it.

## 1. Route and toolchain
- **Route:** research/data/validation/specs/x2/if_loop_3_s1.spec (SDF=b00a7679, INPLACE=1), val_edge_a2/18.
- **Toolchain:** TC=$SHARED/research_tc/npnr_a18, nextpnr 8eb763d9512916cd. toolchain.sh exited 0 at 01:01:21 UTC
  (evidence/toolchain.txt).
- **Rebuild:** scripts/rebuild.sh, which runs board_rebuild.sh with BQ_FASM_REPORT=1 on the committed x2 fixture.
  - Sizer rounds, identical to the farm's task: (short paths / elements) 27 / 1699, 5 / 1114, 18 / 1124, 1 / 1125,
    then clean at 1125.
  - sdf b00a7679 (MATCH); trimmed fasm fc39e18d, equal to the farm's ship rung; bit 959bd73e.
- **Lines on ship:** UMUX3 441, UDIVSI0 406, ULINK_N38__0 4. The farm's edge rung "ke" trims the divider to 339 and keeps
  mux3 at 441; its per-call latencies equal ship's (e.g. 2078 cycles). The traces below are on ship.

## 2. GLS setup (scripts/trace_gls.sh, as margin_gate.sh / bench_gate.sh set it up)
- **Corner:** band 0.2305; CARRY4 0.365, F7 0.32, FF 0.40, RAMB 0.30.
- **Model and bench:** fid model, ps7_bench FIXED mode, FCLK 12 ns, 2 runs per call.
- **Logging:** gen_trace_mon.py (PS_MON_GEN) logs 449 control wires at their driver pins.
- **Checks:** ANNOTATE_DONE, 0 SDF warnings or errors, VERDICT: EQUIVALENT.
- **Vectors:** gen_vec.py, n=12, a[i]=7i+5, b=a-dist. Expected values come from the C (oracle_mem.sh). mism_st=2 on
  every call; no RAMB events.

| call | dist | latmin (cycles) | odata = the C's |
|---|---|---|---|
| nodiv | all -1 | 246 | 3e8 |
| alldiv | 2,1,1,3,1,1,2,1,1,3,1,1 | 256 | 1b |
| altdiv | 2 on even trips | 256 | f |
| onediv | 3 on trip 6 | 246 | 14d |

## 3. The critical cycle, edge by edge (GLS; analyze.py --walk on nodiv trip 6)
Times are at driver pins, so routing to the reader is counted in the next step. The walk closes a 20-event lap of
**249868 ps**. The rising half is below; the falling half has the same edges and the same ps.

| edge | ps |
|---|---|
| n34_req+ (mux3 z) -> ucond_br13_req+ (join with n43) | 1085 |
| -> n_trueResult_26_u_req+ | 207 |
| -> link26 C node / n_trueResult_26_req+ | 524 |
| -> n_trueResult_26_u_ack+ | 496 |
| -> n34_ack+ | 267 |
| -> ulink_n38__0.c- | 633 |
| -> n38__0_req- (4-element line) | 1145 |
| -> umux3.j0- | 298 |
| -> umux3.either- | 323 |
| -> n34_req- (**mux3's 441-element line**) | **119956** |
| half | 124934 |

- mux3's line costs 272 ps per element at meas.
- The x input arrives 1.5 ns before either+; the select arrives 0.62 ns before.
- Steady trip: 249868 ps = 20.82 bench cycles. The farm's slope over the validation vector is 20.74. The first periods are
  37107 ps (the control ring runs ahead), then 241957.

**The event graph agrees.** On the farm's cyc_0.txt and on this rebuild (40-trip nodiv call): P = 244378 ps, 906 arcs,
1 token; the period and the cycle both equal trace.py's (PASS).

| stage | chain | wire | other |
|---|---|---|---|
| umux3 | 234020 (882 el.) | 510 | 828 |
| ucond_br13_j | - | 2170 | 136 |
| ucond_br13 | - | 754 | 272 |
| ulink_n_trueResult_26 | 968 | 996 | 136 |
| ulink_n38__0 | 2234 | 1218 | 136 |
| **total** | **237222** | **5648** | **1508** |

- whatif: mux3 rise 117679, fall 117679; the rising-only or falling-only floor is 124471.
- Next cycles: without link n38__0, 243078 ps. Without mux3 / cond_br13 / link26, 37441 ps: the control ring (load0,
  mem_controller3's port, cmpi1, cond_br11, control_merge2, mux4, cmpi2, cond_br15, control_merge0, mux0).

## 4. What the line costs
2 x 119956 = 239912 of 249868 ps per trip (**96.0 %**; event graph 95.8 %). A symmetric bd_delay delays both edges, and
bdc gives memory kernels no fast fall (bdc/emit.py: BDC_LINK_FASTFALL is refused with memory, lines 5483-5486).

## 5. Why the line is 441 elements: rule A'm (corner_audit.py, CA_MUX_PEERS), not rule A
**The binding row** (round 5, at 0.31), from bridge_i.udut.ulink_n30.ctl.u.u/O6: request 116354, data 112837, guard
3385, margin +132. At 0.20: request 116245, data 100398, margin +12836.

**Rule A alone would allow 1 element.** mux3's plain A row has a data peak of 378-434 ps ("the request already trails";
round 1 said "tighten to 1"). The divider's own A row at 0.31: request 109195, data 102975, margin +3131.

**The path A'm measures:**
1. link n30's C node -> n30's ack (the divider's z_ack);
2. -> uhold (tp[0] = joined | z_ack);
3. -> the 264-element enable chain;
4. -> the divider's datapath;
5. -> n30's latch;
6. -> mux3's data output.

**Argument that it is a false path (not a proof):**
- When z_ack rises, joined is already 1, so tp[0] does not change.
- tp[0] falls only after z_ack falls, which follows the C node's fall, and that fall closes n30's latch.
- So the datapath moves only while the latch is closed.

**What the GLS shows on these vectors at meas** (evidence/dw_alldiv.txt), against n30_req+:

| event | time after n30_req+ |
|---|---|
| n30_data moves | +339 to +954 ps |
| n34_data moves | +694 to +1893 ps |
| n34_req+ | +120.8 to +121.5 ns |
| the C node falls | +124.6 to +125.3 ns |
| n29_data (the divider's output) first moves | >= +135 ns |

No late transition reached mux3's output.

## 6. Why a trip that divides costs almost nothing (divide_slack.py; evidence/divide_slack.txt)
- **alldiv steady trip:** 250590 ps, +722 per trip, because the y input path is j1 (576 + 406 ps per half) instead of j0
  (298 + 323).
- **Back-to-back divides.** From n34_req+:
  1. the divider's join fires 14484 ps later;
  2. its line takes 113259 ps;
  3. the quotient waits 880 ps for link n30's release (n30_ack-, which follows mux3's falling half);
  4. n30_req+ lands 559 ps before the select n38__0_req+.
  So **the divider runs inside mux3's 120 ns falling half**, with 0.56-0.88 ns to spare at meas on ship. The slack is
  small because A'm sized mux3's line from the divider's own path: 441 vs 406 elements, 119956 vs 113259 ps.
- **altdiv / onediv:** the join fires 6.0 ns after n34_req+ and the quotient comes 8.7 ns before the select. An isolated
  divide costs one 250590 ps period, so onediv's latmin = nodiv's (246).
- **A divide on trip 0** costs ~113 ns once per call (355120 vs 241957 ps): alldiv / altdiv's +10 cycles.
- Not traced: why the join waits 14.5 ns in back-to-back divides. Link n27 waits for n27_ack- at +12.3 ns, 9.0 ns after
  mux3's n30_ack+.

## 7. What a change would gain IF it were safe (ESTIMATES ONLY)
The event graph runs at its own corner (chains 0.21, rest 0.288), and its no-divide period is 2.2 % below the GLS. It was
built from a no-divide run; divide trips are estimated from section 6's GLS components.

**(a) A fast fall on mux3 only.**
- No-divide trip: 127960 ps (-116418). The new cycle is fork10, link n43_folink, cond_br13, link26, n38__0, mux3 rise
  117679; with `nofall` everywhere, 126232.
- Divide trip: ~6.0-14.5 + 113.3 + ~1.5 + 120.0 = ~241-249 ns. The divider is no longer hidden.
- Needs a new mux-only fast-fall knob in bdc/emit.py (bd_mux.v already has FASTFALL).

**(b) mux3's line not sized by A'm** (`short:umux3:1` or `:6`, with or without (a)).
- No-divide trip: 37441 ps, where the control ring binds.
- Divide trip: ~120-130 ns (the divider plus a short mux3).
- Needs a rule change, valid only if the A'm path is shown false.

**Over the validation vector** (10 calls, 570 trips, 17 divides, 3 of them on trip 0), trip time only:

| | total | speed-up |
|---|---|---|
| today | ~570 x 250 ns = 142.5 us | |
| (a) | ~553 x 128 + 17 x 245 = ~75 us | ~1.9x |
| (b) | ~553 x 37.4 + 17 x 125 = ~22.8 us | ~6.2x |

These ignore call overhead, re-placing and re-routing, other corners and other seeds.

## 8. Not shown
- That either change is safe: no rule F, no slow or fast corner GLS, no measured scatter, no re-route.
- That the A'm path is false: section 5 is an argument plus one meas GLS on 4 short vectors.
- The ke rung's own trip time (its divider line is 339).
- The cost of a divide trip under (a) or (b), beyond the arithmetic in section 7.
- Other seeds.
- The 14.5 ns wait before the divider's join.
- Anything on the board.

## 9. test_memory_12 s1 (started here, handed to the valslow helper)
- The rebuild matched (sdf 36c65f86). The GLS at meas gave ANNOTATE_DONE, EQUIVALENT and latmin 10 cycles (120 ns) in 3 of
  3 batches.
- ~41 of the 120 ns is the bench's: 12.7 ns before the kernel acknowledges its start, and ~28 ns from core_o_req (+92.0
  ns) to the capture at +120 ns.
- Most of the kernel's 78.8 ns is five stores in series on one port, each 10.1-14.3 ns from request to acknowledge
  (scripts/tm12_phases.py).
