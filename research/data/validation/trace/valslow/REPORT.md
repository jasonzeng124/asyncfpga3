# valslow: why ours is slower on the validation kernels (helper report, 2026-12-22)

## STATE (final, 03:44 UTC)
- Done: rebuilds x2 test_memory_12 / 18 / 10, u4 fibcall, x2 countnegative, all seed 1 (sdf MATCH, rebuild.log;
  nextpnr 8eb763d9512916cd, TC=$SHARED/research_tc/npnr_a18); the farm's edge rungs (fasm MATCH, rung.log); full-stack
  GLS + per-call traces of all five (gls/<K>_s1_<rung>/; annotate DONE, 0 SDF warnings each); emitter scan of 53
  kernels (scan/). Nothing running. Scripts: keep/ (MANIFEST.txt).
- Not done: ns_search and bit_count traces (farm data only); no fix was built.

## Summary (per kernel: the mechanism and its evidence level)
| kernel | table | less 36 ns/call | GLS kernel window (s1) | what costs the difference | evidence |
|---|---|---|---|---|---|
| test_memory_12 | 3.63 | 2.54 | 2.21 | 5 stores serialized on one port at ~9 ns + ~4.5 ns return each (M1); each loop trip waits for its store: stores in 2 blocks keep the per-block join (M2) | MEASURED (GLS hops) |
| test_memory_10 | 3.23 | 2.39 | 2.05 (per trip 3.2: 57.5 vs 18.1 ns) | 3 accesses per trip on one port (M1); the store's address hold stalls the loop index fork: no trip overlap, because OPLINK/TOKLINK are not applied on a 3-accessor (tree) port (M3); no link fast fall on memory kernels (M4) | MEASURED (GLS hops) |
| test_memory_18 | 2.73 | 2.30 | 2.21 | same as test_memory_10 (M1, M3, M4) + a 9.8 ns muli+addi line per trip | MEASURED (GLS hops) |
| fibcall | 1.92 | 1.47 | 1.39 | per main iteration 1.58x = the counted-loop ring (as predicted, like countloop 1.56); the rest is the bench's per-call cost on 13 short calls (36 ns + round-up, 46 ns/call) | MEASURED (GLS) |
| bit_count | 1.36 | 1.05 | - | mostly the bench's per-call cost on 14 short calls; per p8 iteration ~36 vs 23.9 ns (a 24-26.6 ns uori6 line + ~12 ns of ring) | farm per-call data; the 12 ns split is a HYPOTHESIS |
| countnegative | 1.35 | 1.35 | 1.39 per element (38.7 vs 27.4 ns) | the inner index passes the if/else join every element: load -> test -> branch -> join -> increment -> next load, no overlap; ~21 of 38 ns are merges/muxes/steers/links (M7), 10.8 the load (M1) | MEASURED (GLS hops); the fix is a HYPOTHESIS |
| ns_search | 1.42 | 1.42 | - | ~32 vs 22.4 ns per inner trip (one load per trip, nested 5-trip loops, no fast fall) | farm data only; mechanism HYPOTHESIS |
Ratios: table = research/data/validation/table (4 seeds); less 36 = keep/out/percall.txt (farm, 4 seeds); GLS = this
helper's seed-1 route at the farm's edge rung.
## Method and provenance (every routed number below)
- Routes: the validation specs rebuilt in the helper worktree (keep/rebuild.sh = research/tools/suite/board_rebuild.sh,
  INPLACE sizer, spec ENV), TC=$SHARED/research_tc/npnr_a18, nextpnr sha256 8eb763d9512916cd (toolchain.sh passed in
  each build.log); sdf md5 = the spec's (rebuild.log). Edge rungs: the farm task's own rung trims applied by
  research/tools/ouredge/mkrung.sh (keep/mkedge.sh); trimmed fasm md5 = the farm's rows.tsv entry (rung.log).
  Seed 1 only (one route each: per CLAUDE.md a sample, not a mean; the farm's 4 seeds give the scatter below).
- GLS: keep/meas_dump.sh = research/tools/eventgraph/fullstack_dump.sh at the edge judge's corner (margin_gate `meas`:
  band 0.2305, CARRY4 0.365, SELMUX2_1 0.32, SLICE_FFX 0.40, RAMB18E1 0.30), netlist decoded from the rung's bit,
  prjxray delays, GLS_MODEL=fid, every kernel net dumped. annotate: ANNOTATE_DONE, 0 SDF warnings/errors on every run
  (gls/*/annotate.txt). The bench's latmin per call equals the farm's edge rung (test_memory_12 10 aclk, test_memory_18
  19), so the dump is the farm's circuit.
- Per-call trace: keep/calltrace.py walks the done edge (core_o_req = the wrapper's join of the kernel's ends) back
  cause by cause to the bench's req_core (research/tools/itercost/trace.py; fid hops are exact, slack 0 on every hop);
  keep/rawhops.py prints every hop. "Kernel window" = req_core rise -> core_o_req rise, measured in ps.
- Dynamatic: cycles from the farm's routed Dynamatic bench (research/data/validation/table/dyn_all.tsv), period = its
  GLS edge (mean over its landed seeds); per-iteration cycles from research/tools/suite/dynamatic_est.py
  (keep/out/<K>.est.txt; its cycle counts per call equal the farm's: 7 / 11,11,5,3,3,3,8 / 20).

## The bench's share (all kernels; measured)
The table's ours = latmin x 12 ns per call. GLS: test_memory_12 kernel window 72.1-72.9 ns per call (6 calls,
gls/test_memory_12_s1_d1/calltrace.txt) against 120 ns at the bench; test_memory_18 186.0-186.9 ns against 228 ns.
So per call the bench adds 36 ns plus the round-up to the 12 ns aclk grid (11.1 ns on test_memory_12, 5.1 ns on
test_memory_18). On the table's ratios (farm, keep/out/percall.txt): test_memory_12 3.63 -> 2.54 less 36 ns/call ->
2.21 on the GLS kernel window (3 x 72.9 ns vs Dynamatic 21 cyc x 4.72 ns = 99.1 ns); test_memory_18 2.73 -> 2.30 ->
2.21 (186.9 x 4 / (80 x 4.23 = 338.4)); fibcall 1.92 -> 1.47 (13 short calls: the 36 ns/call is 24 % of ours);
bit_count 1.36 -> 1.05. The rest of this report is about the kernel window, which the bench does not touch.

## test_memory_12 (x2 s1, rung d1; 3.63 at the table; kernel window 2.21x Dynamatic) -- MEASURED (GLS)
Shape (fixture MLIR): LLVM hoisted a[0..2]=0,1,2 into bb0 (3 stores); the loop body left is one store a[3]=3 per
iteration, 2 iterations per call (GLS: store3 twice): 5 stores per call, all on ONE arbitrated port (4 slots + host: bd_arbiter tree uarb1/uarb2
-> uarb0, then bd_mem_ff x2 (two RAMB18 halves of the 32-bit word), ack ctree). Emitter (build.log, scan/):
`BDC_STORE_LOOPTOKEN: per-block join kept (its stores sit in blocks [0, 1])` -> each loop trip waits for its store.
Dynamatic: 7 cycles per call x 4.72 ns = 33.0 ns.
Ours, call 1 (gls/test_memory_12_s1_d1/calltrace_hops.txt, rawhops_call1.txt), 72.86 ns:
| span (ns from start) | what | ns |
|---|---|---|
| 0.0-2.0 | store0 join | 2.0 |
| 2.0-11.3 | port access, store0 (rise) | 9.3 |
| 11.3-16.6 | store0 done; port return to zero (fall) before the next grant | 5.2 |
| 16.6-25.3 | port access, store1 | 8.8 |
| 25.3-30.2 | port fall | 4.9 |
| 30.2-38.0 | port access, store2 | 7.8 |
| 38.0-42.7 | stdone_join_bb0 -> loop header (control_merge0, olink, rlink) -> store3 join | 4.7 |
| 42.7-51.7 | port access, store3 trip 1 | 9.0 |
| 51.7-61.5 | stdone_join_bb1 -> cond_br2 -> loop back: a full rise+fall of the loop ring before trip 2's store | 9.8 |
| 61.5-70.2 | port access, store3 trip 2 | 8.7 |
| 70.2-72.9 | exit steer, mem uend join, wrapper ucomplete | 2.7 |
Port: 77 % of the call (58.5 + 18.7 %, calltrace.txt). One port access (store0, rawhops): arbiter tree 2 levels
1.7 ns + m_req OR 0.3 + DSETUP line 1.8 (5 el.) + ram_clk buffer 0.4 + DCO line 3.25 (8 el.) + ack ctree of the two
RAM halves 0.4 + host-phase LUT 0.4 + arbiter acks back 1.0 = 9.3 ns; its return to zero 4.5 ns (BDC_MEM_FASTFALL=2
is on: the RAM lines fall in one element each, the rest is the arbiter tree, ack tree and host phase falling).
So a serialized access costs ~13.5-14 ns here against Dynamatic's one 4.72 ns cycle per store: that, x5, is the gap.
Mechanisms, each measured on the critical chain:
 M1 (port access): ~9 ns rise + ~4.5 ns fall per access, accesses serialized; 5 of them = 63 % of the call.
 M2 (store completion on the loop cycle): per-block join kept (stores in two blocks), so each trip's loop token waits
    for its store (51.7 -> 61.5: 9.8 ns of loop ring between two port accesses that the port itself does not need).
Not shown: other seeds (the farm's 4 seeds all give latmin 10 at the edge: val_edge_b2/42-45), that the 3 bb0 stores
would overlap if unchained (they share one port, so the port bounds them anyway).
## test_memory_18 (x2 s1, rung ke; 2.73 at the table; kernel window 2.21x) -- MEASURED (GLS)
Shape: x[i] = x[i]*y[i] + x[0], i = 1..3 (3 trips, not unrolled). x's controller has THREE accessors (load0 x[i],
load2 x[0], store3 x[i]) -> one arbitrated port (`BDC_MEM_2PORT: one port (slots ['load', 'load', 'store'])`);
y on its own port (load1). muli+addi fused into one region (uaddi0, 28-element line).
Dynamatic: 20 cycles per call x 4.23 ns = 84.6 ns; its loop runs at 3.5 cycles per iteration (est.txt), trips overlap.
Ours: 186.9 ns per call = 3 trips of 62.1 ns with NO overlap, + 4.7 ns exit (gls/test_memory_18_s1_ke/calltrace_hops.txt,
rawhops_call1.txt; trip 2 = 72.4 -> 134.4 ns):
| part of the trip | ns |
|---|---|
| loop index link (slt_idx, 3 el.) + mux0 + load0 station | 3.2 |
| port: load0 x[i] rise | 9.7 |
| load0 req fall + port fall, arbiter hands over to load2 | 6.6 |
| port: load2 x[0] rise | 8.8 |
| data link + uaddi0 (muli+addi line, 28 el.) | 10.4 |
| store3 join + port: store3 rise | 9.1 |
| store done -> stdone link -> ustore3.uhold -> load2 token -> uload2.uhold -> load0 token -> uload0.uhold -> ufork1 ack | 3.6 |
| the whole chain's return to zero (slt_idx link, mux, load1 data, data link 2 stages, uaddi0, store3, stdone, holds, tokens, fork1) | 10.7 |
Mechanism (measured on the critical chain): the loop index i is forked (ufork1, 4 ways) to load0's address, load1's
address, the increment and STORE3's ADDRESS. A store station acknowledges its operands only at its own port-quiet
(bdc/mem.py `hold`), so ufork1's acknowledge -- and with it the next i -- waits for this trip's store to land: the
trip is load, load, multiply, store, acks, return to zero, one after the other. The emitter has the fix for exactly
this (BDC_STORE_OPLINK=2 in the flow's ENV: link stages on the store's address/data so the fork is released when the
latch closes; BDC_MEM_TOKLINK: a latch on the program-order token), but bdc/emit.py applies both only on the
two-accessor (non-tree) branch (emit.py ~4746: `STORE_OPLINK and chained and load_first and not first`, inside the
`else:` of `elif tree:`). A 3-accessor controller takes the tree branch and gets neither: no `BDC_STORE_OPLINK` line in
the build log, ustore3.uhold acks n6__0 (= ufork1's output) directly (rawhops 121105).
 M1 again: 3 port accesses per trip, 25.1 ns for the two loads (serialized by the arbiter, with the 6.6 ns handover)
    + 9.1 for the store = 34 ns of the 62.1 ns trip.
 M3 (store address hold on the loop index fork; no OPLINK/TOKLINK on tree ports): the 9.1 + 3.6 + most of the
    10.7 ns return are on the trip only because of it.
 M4 (no link fast fall on memory kernels: bdc/emit.py `BDC_LINK_FASTFALL = not _auto.has_memory(func)`, "fast fall is
    not audited there"): link falls on the chain = slt_idx 1.36 + mux0 1.13 + dataResult_3 2 stages 1.47 ns per trip.
Not shown: that trips would overlap with the operand latch (the port still needs 3 accesses per trip, ~34 ns);
other seeds (farm: latmin 19, 19, 20, 19 at the edge, val_edge_b2/46-49).
## test_memory_10 (x2 s1, rung ke; 3.23 at the table) -- MEASURED (GLS), same mechanism as test_memory_18
Shape: a[i] = a[i] + a[i+1] + 5 for i < n-1 (n is an argument: not unrolled). ONE controller with three accessors
(load0 a[i], load1 a[i+1], store2 a[i]) -> one arbitrated port (`BDC_MEM_2PORT: one port (slots ['load', 'load',
'store'])`, build.log); STORE_LOOPTOKEN applies; no BDC_STORE_OPLINK / BDC_MEM_TOKLINK line (tree branch).
Kernel window per call (gls/test_memory_10_s1_ke/calltrace.txt), by trips (n-1): 0 trips 16.2 ns (Dynamatic 3 cyc
x 6.79 = 20.4 ns: ours FASTER), 1 trip 60.2 (34.0), 2 trips 130.0 (54.3), 3 trips 187.5 (74.7). Steady trip (call 1,
trips 2->3, 81.99 -> 139.45 ns) = 57.5 ns against Dynamatic's 2.66 cycles x 6.79 = 18.1 ns (3.2x):
index link n18 + mux0 + load0 4.7 | port load0 9.2 | handover 5.2 | port load1 8.4 | data link + uaddi3 (2 adds) 4.2 |
store join + port store2 9.2 | store done -> stdone -> holds/tokens -> ufork3 3.6 | return to zero of the chain 12.7.
So M1 (3 serialized port accesses = 31 ns of 57.5), M3 (ufork3, the fork of i, waits for the store's address hold:
no overlap between trips) and M4 (link falls: n18 1.5, mux0 2.6, n11 1.2 per trip) as on test_memory_18.
Not shown: other seeds by GLS (farm latmin at the edge, s1-s4: 19,19,10,6,6,6,14 | same | 19,19,9,6,6,6,14 | 20,20,10,6,6,6,15;
val_edge_b1/38-39, val_edge_b2/40-41: the seeds agree within one aclk).
## fibcall (u4 s1, rung d2; 1.92 at the table, prediction 1.55) -- MEASURED (GLS) per call and per iteration
GLS kernel windows (gls/fibcall_s1_d2/calltrace.txt; latmin per call = the farm's 15 20 6 19 9 6 10 7 16 17 7 22 15):
sum over the 13 calls 1428.5 ns against Dynamatic's 132 cycles x 7.795 ns (its s1 edge) = 1028.9 ns: **1.39 on the
kernel window**; the bench's per-call cost (36 ns + the 12 ns round-up, here 46 ns per call on average: 2028 - 1428.5 =
599.5 ns over 13 calls) takes it to 1.97 on s1 (the table: 1.92 over 4 seeds). So most of the miss against 1.55 is
the bench on 13 short calls (Dynamatic's mean call is 79 ns).
Fit of the 13 GLS windows (keep/fibgls.py -> gls/fibcall_s1_d2/fit.txt; max residual 4.8 ns): 11.8 ns per call + 14.9 ns when the loop is
entered + 14.25 ns per main iteration (4 trips) + 17.1 ns per remainder trip. Dynamatic (est.txt fit, x 7.795 ns):
26.4 ns per call + 8.9 ns per main iteration (1.144 cycles) + 10.0 ns per remainder trip (1.289 cycles).
Per main iteration: 14.1 ns measured directly (n47's rises alternate 13.5 / 14.7 ns, call 2) = **1.58x** Dynamatic:
the prediction (a counted add recurrence like countloop, 1.55; countloop is 1.56 at the edge in table_v30s) holds per
iteration. Calls with n <= 1 (no trip): ours 11.8 ns vs 15.6 ns -- ours faster.
The critical cycle (call 2, 47.13 -> 75.37 ns = 28.24 ns, two iterations; rawhops_call2_cycle.txt):
| part | ns |
|---|---|
| control_merge2 olink + n54__1 (mux0's select, a 2-stage bd_pipe) + mux0 + n47 link | 6.3 |
| uaddi5: the 4 chained 32-bit adds (15-element line) | 4.8 |
| n62__0 fork-out link + cond_br14 (data steer) join/steer + falseResult_21 link ack + ufork19 ack (the loop test's 6-way fork) | 5.6 |
| ulink_n66_folink request FALL through its 5 elements + cond_br14 return + ufork19 fall | 6.8 |
| n66 folink rise + cond_br16 (control steer) + control_merge2 rlink / fork fall | 4.8 |
Mechanism: the loop test's fork (ufork19) feeds six steers; its acknowledge waits for the data steer cond_br14, whose
data is the 4-add chain, so the test's four-phase return rides behind the data path (auto rule F put the n66 / n62
fork-out links in, which is why two iterations share one 28.2 ns cycle instead of one each). Of the 28.2 ns, the
adds are 4.8 x 1 (one evaluation sits on the cycle per two iterations); the rest is handshake: links, steer/fork
acks and one full return to zero. That is the ring floor research/data/single_loop describes for countloop-like
loops -- general to every counted loop of the 37 (countloop 1.56, twoloops, horner, fold64 ...), not new.
One part that is not a matched-delay requirement: the fork-out link's request fall goes through its 5 delay elements
(1.9 ns, once per cycle) because BDC_FORK_OUT_FASTFALL (RFAST on fork-out links) is off by default, while plain links
here do get BDC_LINK_FASTFALL. Fix: BDC_FORK_OUT_FASTFALL=1 under BDC_AUTO (rule F audits RFAST already). Changes:
every kernel with auto fork-out links (scan/summary.txt: 32 of the 53 have a non-empty `fork out links`), but its
gain on memory kernels needs M4 first (fast fall is off there). ESTIMATE: ~1.4 ns of 28.2 (5 %) on fibcall.
Not shown: other seeds by GLS (farm latmin per call is within one aclk across s1-s4); the remainder loop's cycle.
## Middle group
### countnegative (x2 s1, rung ke; 1.35) -- MEASURED (GLS of call 1 alone, both runs)
GLS: latmin 1292 aclk = the farm's call 1 (val_edge_a1/11 ke: 1273 1292 1303 ...); kernel window 15463.9 / 15465.6
ns (gls/countnegative_s1_ke/calltrace.txt) = 38.7 ns per element (400). Dynamatic: 4.0 cycles per element
(est.txt: header bb2) x 6.86 ns = 27.4 ns (1646 cycles per call). Per element 1.39x (the table: 1.35).
The critical cycle, one element (rawhops_c0_win.txt, 7000.55 -> 7038.54 ns after start = 38.0 ns), every hop a rise but one arbiter-internal edge
(the returns to zero are hidden; M4 is not on this cycle):
| part | ns |
|---|---|
| bb2 header control_merge1 + olink -> n38__0 (mux selects, 4 el.) -> mux11 (index i) -> n36 | 6.7 |
| uaddi0 (address i*20+j) | 2.8 |
| load0: station + port access (M1) + data link | 10.8 |
| ucmpi0 (a >= 0 test, 16-el. line) -> cond_br10 (the if/else steer) -> n120 | 6.1 |
| bb5 join control_merge4 + olink -> n130__2 (mux selects, 4 el.) -> mux18 (index i, joined from the two arms) -> n127 | 6.8 |
| ucmpi1 (j+1 < 20, fused) -> n137 fork-out link -> cond_br18 (back-edge steer) | 5.4 |
Mechanism: the inner index j is steered into the if/else arms (bb3 / bb4) and merged back at bb5 (mux18, selected by
the join's control_merge4), so the next j -- and the next load -- waits for this element's load, its compare and the
branch decision: load -> test -> branch -> join -> increment -> next load, every element, no overlap. Dynamatic has
the same CFG and the same serialization (4 cycles per element); ours pays ~38 ns for it, of which ~21 ns are the two
control merges, two select links, two muxes, two steers and links (handshake and storage), 10.8 the load (M1) and
9.3 the three compute lines. The arms' adds and the arms' reload are off the cycle.
General (M7): a counted loop whose body is an if/else diamond on a loaded value: of the 37, if_loop_1 (1.16) and
if_loop_2 (1.04) have this shape (load -> compare -> if -> sum +=) and are also above 1; validation: countnegative,
if_loop_3 (vtrace's; its 119.6 ns mux line rides the same join). Fix (HYPOTHESIS, general first): if-convert such a
diamond in the frontend when its arms hold no store and only loads of addresses already loaded (countnegative's
reload is Array[o][i] again): select instead of steer + mux, so the index ring (mux, increment, test, steer) leaves
the load -> test -> branch path and trips can overlap, bounded then by the load port (~14 ns with its return) or the
index ring. Changes: if_loop_1, if_loop_2, countnegative, if_loop_3 (and any diamond-in-loop kernel; a scan for the
shape is not done). ESTIMATE: countnegative 38 -> ~15-20 ns per element. Check: the rewritten fixture through the
flow, GLS as here. Not shown: other seeds by GLS (farm edge totals s1-s4: 147.6-155.7 us, within 6 %), the outer loop's cost.
### bit_count (p8; 1.36) -- farm data, mechanism partly HYPOTHESIS
Per call (keep/out/percall.txt, 4 seeds, less 36 ns): calls of 2-3 Dynamatic cycles (x = 0 or one p8 iteration):
ours 30-54 ns against 47.9-71.8 ns -- ours faster; calls of 5-10 cycles: ours 126-306 ns against 120-239 ns.
Over the call set less 36 ns/call: 1.05; the table's 1.36 is the bench's per-call cost (M5) on 14 short calls.
Per p8 iteration (8 predicated trips), from the call-to-call increments: ~36 ns against Dynamatic's 23.9 ns cycle.
The farm's ke/lines.tsv (val_edge_b1/22-25) shows one dominant line, uori6 (the fused trip region), 78-90 elements,
23.5-26.6 ns, "bound by F": so ~24-27 ns of each iteration is that line and ~10-12 ns the ring around it --
HYPOTHESIS (the split is inferred, not traced); check: a GLS trace of call 2 (10 cycles) as done for fibcall.
### ns_search (x2; 1.42, 3 seeds) -- farm data only, mechanism HYPOTHESIS
Ours 10.48 ns per Dynamatic cycle (fit over 13 calls, 3 seeds); Dynamatic's inner loop (bb4) is 3.05 cycles per
trip x 7.35 ns = 22.4 ns; ours ~32 ns per inner trip (1.43). Shape: a 4-deep 5x5x5x5 nest, one load (keys) per inner
trip on a 2-load tree port (scan: 'one port (slots ['load', 'load'])'), a compare and an early exit; memory kernel,
so no link fast fall (M4); 5 merge links and 5 fork-out links (scan). Candidate mechanisms: M1 (the load, ~9 ns +
~5 ns return per trip) and M4, as on countnegative below. Check: rebuild s1 and trace one short call (call 12,
52 Dynamatic cycles) with keep/trace_one.sh.
## General mechanisms, their fixes, and the circuits a fix would change
(Shape counts from keep/emitscan.sh: bdc/emit.py on 53 fixtures -- the 37 at cloud/fixtures/frontend (x2 fixture; for
the p8 / x4 kernels the form's own handshake was not scanned, but of the 37 only while_loop_3 is a memory kernel in a
non-x2 form) and the 15 validation kernels at research/data/validation/fixtures/frontend -- with the flow's BDC knobs;
outputs scan/<K>.err, scan/summary.txt.)

M1 -- one memory port access costs ~8.4-9.7 ns rising and ~4.5-6.6 ns returning to zero (handover to the next slot),
  and accesses to one controller are serialized. MEASURED on all three test_memory kernels (store0 decomposition in
  the test_memory_12 section; loads 8.4-9.7, stores 7.3-9.3). Dynamatic does one access per cycle (4.2-6.8 ns here).
  General: every kernel with memory. It decides the ratio only where accesses per trip dominate the trip (the three
  test_memory kernels; of the 37, fill 1.26 is that shape and is also above 1). Where a trip has compute, Dynamatic's
  period grows with it and the port cost is hidden (the 37's in-place kernels: 0.17-1.07).
  Fix: none in bdc that keeps the delays: DSETUP (1.8 ns) and DCO (2.4-3.25 ns) are what rules B and C give and
  must stay. Structural parts that are not delays: arbiter tree 2 levels ~1.7 ns up + ~1.0 ns acks (design decision:
  arbiter stays); host-slot phase LUT (uhphase) 0.4-0.54 ns each way on every access -- a bench-only slot
  (BDC_HOST_MEM), so it is in the measured circuit but not in the kernel; RAM ack ctree of the two RAMB18 halves
  0.4-0.5 ns. HYPOTHESIS (cell-level, cells/rtl is frozen): a port that overlaps the next slot's request with the
  previous access's return to zero would take the 4.5-6.6 ns handover off each serialized pair; check: a routed GLS
  of such a port on test_memory_12 (5 serialized accesses -> 4 handovers on the chain).
M2 -- a loop's stores in more than one block keep the per-block join, so each trip waits for its own store.
  MEASURED on test_memory_12 (9.8 ns of loop ring per trip between port accesses). bdc/emit.py _store_looptoken
  requires "every store in one block B". Same message in the scan: test_memory_12 only (other per-block joins:
  countnegative mc2, edn_fir mc3, while_loop_3 mc1 (a one-operand control_merge), iir mc3 (a load outside the
  block) -- different reasons, not checked here).
  Fix: let _store_looptoken take a controller whose loop block B holds its loop stores and whose other stores sit in
  blocks before the loop (complete them into the entry token as now, B's into the loop-carried token). Changes the
  circuit of test_memory_12 only (in the 53). ESTIMATE (not GLS): trip 18.7 -> ~14 ns (port-bound: 9 rise + 4.5
  return), -9 ns per call of 72.9 (~-13 % kernel window).
M3 -- the store's operand hold on the loop index fork, because BDC_STORE_OPLINK and BDC_MEM_TOKLINK are applied only
  on two-accessor ports. MEASURED on test_memory_10 and test_memory_18 (no trip overlap; the store, the token acks
  and the whole chain's return to zero are on every trip). The 37's in-place kernels all get the latches (scan:
  OPLINK on fill, image_resize, mul_example, share_test_2, vector_rescale, video_filter; TOKLINK also on fir,
  sumi3_mem, edn_fir): their controllers are LS pairs or banked pairs. A controller with three or more accessors
  (bdc/emit.py `elif tree:`) gets neither; with a store in it: test_memory_10 and test_memory_18 only (scan: the two
  'one port (slots ['load', 'load', 'store'])' lines; test_memory_12 and countnegative mc2 are store-only trees).
  Fix (general first): in the tree branch, for a block chain L..L S with all accessors `_mc_marked` (MC, no deps),
  give the store BDC_STORE_OPLINK's operand links and the chain token before it BDC_MEM_TOKLINK's latch, exactly the
  premise the pair has (formal's TOKLINK / OPLINK questions, research/FOR-FORMAL.md 2026-11-30, cover k vs k+1 on a
  pair; a tree adds a second load in the chain -- ask formal before believing it). Alternatively or also: extend
  BDC_MEM_2PORT to put a tree's store(s) on RAM port B (the loads stay on the A tree). Changes: test_memory_10 and
  test_memory_18 only. ESTIMATE: trip 57.5-62.1 ns -> ~35-40 ns bound by the port's 3 accesses (latch only), ~25-30
  with the store on port B; still ~1.5-2x Dynamatic's 14.8 / 18.1 ns per trip (M1 remains).
M4 -- no link fast fall on memory kernels (bdc/emit.py _auto_apply: BDC_LINK_FASTFALL = not has_memory; "fast fall is
  not audited there"). MEASURED: link and mux falls on the trip's chain 3.5-5.3 ns per trip (tm18: slt_idx 1.36 +
  mux0 1.13 + dataResult_3 1.47; tm10: n18 1.5 + mux0 2.6 + n11 1.2). General: every memory kernel -- of the 37:
  binary_search, dot2, fill, fir, gather, if_convert, if_loop_1, if_loop_2, iir, image_resize, loop_path, memsum,
  mul_example, nested_loop, share_test_1, share_test_2, single_loop, sumi3_mem, vector_rescale, video_filter,
  while_loop_3 (21); validation: countnegative, crc32buf, edn_fir, if_loop_3, ns_search, test_memory_10/12/18 (8).
  Fix: extend tighten.py rule F's audit to the memory kernels' links, then drop the has_memory exclusion. Changes all
  29 circuits above (all need timing). ESTIMATE: 3.5-5 ns of a 57-62 ns trip on tm10/18 (~6-8 %).
M5 -- the bench's per-call cost: 36 ns + the round-up to the 12 ns aclk grid (11.1 ns on test_memory_12, 5.1 on
  test_memory_18, 46 ns mean per fibcall call in total), MEASURED as bench latency minus GLS kernel window. It is in
  "ours at edge" for every kernel and has no counterpart on Dynamatic's side (cycles x period). It decides the ratio
  where calls are short: bit_count 1.36 -> 1.05, fibcall 1.92 -> 1.47 (-> 1.39 on the exact window), test_memory_12
  3.63 -> 2.54 -> 2.21. Not a bdc fix: a measurement choice for the owner (report the kernel window, or charge
  Dynamatic its bench's I/O too). Changes no circuit.
M6 -- fork-out links keep a slow request fall (BDC_FORK_OUT_FASTFALL off by default). MEASURED once on the fibcall
  cycle (n66 folink, 1.9 ns per two iterations). See the fibcall section.
M7 -- a counted loop's index passes an if/else join every trip (load -> test -> branch -> join -> increment).
  MEASURED on countnegative (see its section); same shape in if_loop_1 / if_loop_2 (37) and if_loop_3 (validation).
## What is NOT shown
- One route per kernel (seed 1) was traced; the farm's other seeds agree within one aclk per call (test_memory_*,
  fibcall) or within 6 % (countnegative), but no other seed was simulated here.
- Every ESTIMATE above is arithmetic on the measured hops, not a rebuilt circuit: no fix was built, sized, routed or
  simulated. None of them shortens a matched delay; all keep DSETUP / DCO and every rule-sized line.
- The tree-port latch (M3) and the if-conversion (M7) change memory ordering / speculation premises: formal should
  be asked before either is believed (TOKLINK / OPLINK were asked for pairs, research/FOR-FORMAL.md 2026-11-30).
- ns_search and bit_count were not rebuilt or simulated: their mechanisms are HYPOTHESES from farm per-call data
  and lines.tsv.
- Dynamatic's per-iteration cycles come from dynamatic_est.py (its cycle counts per call match the farm's), not from
  a trace of Dynamatic's routed circuit; its period is the farm's GLS edge.
- The scan used the x2 fixture for the 37; kernels whose shipped form is x4 / p8 may have other memory shapes (of the
  37 only while_loop_3 is a memory kernel in such a form).
- The GLS is the fid model at the edge judge's corner (the farm's), not silicon.
