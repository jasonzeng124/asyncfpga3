# selfork PREDICTION (written 2026-12-23T00:48Z, BEFORE any routed result: the first arm builds were launched 00:47:49Z
# and are in the in-place sizer; no draw, no GLS, no timed graph of the arm exists)

Change: BDC_SEL_INIT=1 (bdc/selinit.py + bdc/emit.py). Every loop header (a two-operand control_merge on a cycle)
whose loop leaves only at its back-edge steer's test (or a twin steer of another control token on the same test, e.g.
the store loop token's slt_steer) has its mux selects fed from the test's fork through bdc_pipe_init: 2 stages
(stage 0 comes up empty, latch closed on R; stage 1's controller comes up HOLDING, latch reset to R), R = the entry's
index (0 when the loop goes round on true; 1 with the muxes' data inputs swapped when it goes round on false). The
control_merge stays (its result is the block's control token); its index goes to a sink.

## The figure and the sample (chosen by kind, before results)
Figure: kernel-only time per call (GLS kernel window, core request rise -> done rise; kwin's field), arm / control,
same checkout, same seed. Sample (6): twoloops (x4, two counted loops, no memory), fill (x2, memory: store loop token),
collatz64 (p8, one 115-op region per 8 steps), binary_search (x2, loops with a break), loop_path (x2, memory: a store
on the loop's cycle), countloop (x4, the 7-way test fork).

## Event-graph reasoning (hops from research/data/trace37/REPORT.md and trace38/REPORT.md, GLS fid, s1)
Removed from the select path every iteration: the back-edge control steer (join + steer), its link, the control
merge's rlink / arbiter release, its olink (and the index fork). Added: bdc_pipe_init's two stages (controller ~0.5 ns
each + stage 0's request line, rule I's SDELAY) in front of the same index fork and select links as before. ESTIMATE
of the added part: 1.0-2.0 ns. The mux still waits for its back-edge DATA (test fork -> data steer -> its link ->
mux), ~2.1-2.5 ns after the test fork on these traces, so the new select path (~2.5-3.9 ns incl. the select link) stays
the later of the two and the saving is (removed) - (added).

| kernel (form) | cycle today (MEASURED) | on the critical cycle? | per iteration | kernel-only per call (arm / ctl) |
|---|---|---|---|---|
| twoloops (x4) | loop 2: 12.05 ns = mux17 1.35, link 0.67, ucmpi7 3.37, test folink 1.27, cond_br47 1.68, link 0.46, cmerge9 1.29, olink 0.90, select link 1.05 | loop 2 YES (the counter's control ring); loop 1 NO (15.22 ns: the x steer's return through the test fork) | loop 2 -4.3 + 1.0..2.0 = -2.3..-3.3 ns (-19..-27 %); loop 1 0..+0.3 ns (the test fork gets a 7th output); remainder trips of both loops ~-2..-3 ns | 0.81 - 0.91 (center 0.86): loop 2 main iterations are ~45-50 % of the window (fit: 12.0 ns x ~117) |
| fill (x2, memory) | 19.41 ns per header execution (2 trips): mux2 2.9, link 0.5, uandi2 4.9, test folink 3.4, cond_br13 2.0, link 0.5, ufork10 0.8, cmerge0 0.86, olink 1.2, select link 2.5 | YES | -5.36 + 1.0..2.0 = -3.4..-4.4 ns (-17..-23 %) | 0.81 - 0.90 (center 0.85): 41 header executions = 796 of 953 ns; the bench's in-window return (M11, ~70 ns) is the entry DATA's return, unchanged |
| collatz64 (p8) | 42.40 ns per 8 steps: region 30.20, test folink 1.82, ucond_br6 1.34, its link 0.97, cmerge0 2.93, select link 1.86, mux 2.93, link 0.35 | YES (31 % control ring) | -5.24 + 1.0..2.0 = -3.2..-4.2 ns (-7.6..-10 %) | 0.90 - 0.95 (center 0.92): 523 iterations dominate 18 calls |
| binary_search (x2) | 23.80 / 25.92 ns, break form | - | REFUSED by the plan (both loops have a second exit: needs the combined exit condition first): netlist byte-identical | 1.000 exactly (same seed -> same route) |
| loop_path (x2, memory) | 29.96 ns: the store's operand hold on the index fork (port 15.13); control_merge0 had the next index ~10 ns before mux0 fired | NO (store-bound) | 0 .. -1 ns | 0.97 - 1.02 (center 1.00) |
| countloop (x4) | 14.10 ns: 3.45 line + the s steer's return waiting for the test's 7-way fork's acks + that fork-out link's fall (M6) | NO (the return through the test fork); the fork becomes 8-way | 0 .. +0.3 ns, or a small gain if the control ring is second-critical | 0.97 - 1.03 (center 1.00) |

What would falsify the mechanism: twoloops / fill / collatz64 at >= 0.97 (no gain where the control ring is measured
critical), or countloop / loop_path above 1.03 (the extra test-fork output costs more than estimated). A gain on
loop_path or countloop above 3 % would mean the control ring was second-critical there (not measured).

## Ring stages (CLAUDE.md: three storage stages per simple cycle)
Every new simple cycle passes the init link: test fork -> bdc_pipe_init (2 stages) -> index fork -> mux select (its
select link, 1 stage, where link_sites puts one) -> mux -> ... -> test. The emitter computes, per init link, the fewest
storage stages on any cycle through it (selinit.ring_through, Dijkstra over link stages) and REFUSES the emission below
RING_MIN_STAGES = 3; on twoloops x4 all four init links are on cycles of >= 4 stages (2 + select link + the mux's
output link). The init link holds the cycle's one token at reset (the token the control merge's index used to carry
in), so each such cycle holds exactly one token, as every loop cycle did; the token floor (token_floor / _tf_structure)
counts that token (without it, it refused collatz: "a walk ... holds 0 tokens"). Nothing else is added: the old
cycles through the control merge keep their stages; ring_depths and the token floor run on the rewritten graph.
