# trace37: why ours is slower on loop_path, twoloops, binary_search, fill (helper report, 2026-12-22)

NAMING (research agent, at commit): this report called the bench's request return-to-zero inside the kernel window
"M8"; valslow2 had already named M8 (ns_search's serial chain), M9 and M10, so it is M11 here and in the journal.

## STATE (10:42 UTC) -- DONE
- Done: all four kernels, seed 1, shipped form: rebuilt (sdf MATCH: loop_path 438af5a8, binary_search 46615871, fill
  0caa7db2, twoloops e91d136a; rebuild.log), the farm's edge rung (fasm MATCH: ke cfb6c03f, d1 07f9dd54, ke c08fd2f0, d3
  c9cedad4; rung.log), full-stack GLS at the meas corner (annotate DONE, 0 SDF warnings each; bench latmin per call =
  the farm's on all four), call traces, per-trip hop lists and kind splits (gls/<K>_s1_<rung>/). nextpnr
  8eb763d9512916cd (TC=\$SHARED/research_tc/npnr_a18; toolchain.txt). Dynamatic per-call cycles (dyn/). Nothing running.
- Not done: no fix built (as asked); other seeds by GLS (farm data only); remainder loops of twoloops not traced.
- Files: keep/ (scripts + out/, MANIFEST.txt). Worktree \$WD/wt and the lane worktrees bq/*/wt are left in place
  (remove: rm -rf \$WD/wt \$WD/bq/*/wt; git -C /tmp/bot/repo worktree prune).

## Summary
| kernel (form, s1 rung) | table (4 seeds; same-seed s1-s4) | less 36 ns/call | GLS s1: bench / kernel window | steady trip, ours vs Dynamatic | what costs the difference | evidence | M |
|---|---|---|---|---|---|---|---|
| loop_path (x2, ke) | 1.496 (1.513 1.527 1.455 1.494) | 1.486 | 1.513 / 1.501 | 29.96 vs 2 x 9.93 = 19.86 ns (1.51) | the store c[i] on the loop's cycle (store port + its operand hold through the index fork: 11.4 ns of 30), though no trip needs it | MEASURED | M3 on a STORE-ONLY port (new case) + M1 |
| twoloops (x4, d3) | 1.369 (1.404 1.464 1.409 1.223) | 1.207 | 1.404 / 1.183 | per 4-trip iteration: loop 1 15.22, loop 2 12.05 vs 9.64 ns (1.58 / 1.25) | a four-phase ring per main iteration (loop 2: the counter's control ring, 72 % handshake; loop 1: the x line + the x steer's return, 4.75 ns of falls incl. a fork-out link's slow fall) + the bench (16 %) | MEASURED | ring floor, M6, M5 |
| binary_search (x2, d1) | 1.272 (1.320 1.173 1.393 1.208) | 1.248 | 1.320 / 1.291 | loop 1 23.80, loop 2 25.92 vs 3 x 6.38 = 19.14 ns (1.24 / 1.35) | a latency-bound recurrence: load -> compare -> break steer -> latch block's increment + test -> back steer -> merge -> select link -> mux, all rises; 10 ns handshake + 8.6 port + 5.1 compute | MEASURED; fix HYPOTHESIS | M7 family (new form: break + separate latch block), M1; loop 2 also 1.3 ns of the load's return |
| fill (x2, ke) | 1.262 (1.357 1.163 1.186 1.353) | 1.069 | 1.357 / 1.067 (0.989 without the in-window bench wait) | per 2-trip iteration 19.41 vs 2 x 9.605 = 19.21 ns (1.01: parity) | the bench: 36 ns + round-up per call outside the window (M5, 258.6 ns) and its request's return inside it (M11, 23.3 ns per looping call, 70 ns) | MEASURED | M5, M11 (new) |
Same-seed ratios: ours / Dynamatic at the edge per seed (keep/out/percall37.txt); the table's own range column is
"extreme routes". Steady trips: every steady interval identical under fid (165 / 49 / 61 / 17 equal intervals).

Cost of one steady trip by hop kind (ns; kinds.py; "falls" = return-to-zero hops on the cycle):
| trip | total | links | merge/mux | steer + fork | compute | memory port + stations | of which falls |
|---|---|---|---|---|---|---|---|
| loop_path | 29.96 | 4.91 | 2.43 | 0.87 | 6.61 | 15.13 | 1.68 |
| binary_search loop 1 | 23.80 | 5.35 | 3.01 | 1.78 | 5.08 | 8.57 | 0 |
| binary_search loop 2 | 25.92 | 5.27 | 1.27 | 3.86 | 6.32 | 9.21 | 1.61 |
| fill (2 trips) | 19.41 | 8.34 | 3.43 | 2.74 | 4.90 | 0 | 0.86 |
| twoloops loop 1 (4 trips) | 15.22 | 4.69 | 0 | 4.39 | 6.13 | 0 | 4.75 |
| twoloops loop 2 (4 trips) | 12.05 | 5.17 | 1.82 | 1.68 | 3.37 | 0 | 1.29 |
The bench's share: loop_path 41 ns of 5064 (0.8 %); binary_search 308 of 13920 (2.2 %); twoloops 515 of 3276 (16 %);
fill 258.6 of 1212 (21 %) outside the window + 70 ns inside it (M11).

## Prior analyses (step 1; JOURNAL = research/JOURNAL.md, paths under research/data/)
No earlier GLS hop trace of any of the four. What exists (timed graph / cycdecomp, RTL, farm A/Bs, one board run):
- loop_path: corner/cycles.md L45-48 (v10 s1, timed graph, P 42.5 ns): two ports on the cycle (a load's 9.5 ns, the
  store's 9.7) + ucmpi0 9.7 + the per-block store join; the store token was an upper bound -9.1 % and "the next cycle
  still starts at the store, whose station releases its operands only at port-quiet, back through the loop index fork"
  (M3-like). Store token RTL 996/996 cycles (storetoken/README.md L40-47: load ports bind); v14st2 farm +0.1 % (JOURNAL
  12369); tripfuse 1.026-1.030 (a loser); v29's edge 3.7 % worse than v26's (headline38/README.md L269).
- twoloops: x2 -36 %, x4 a further -28 % (unroll4/README.md L73-138: "overhead share 1.00", the whole cycle is ring);
  cycsplit_v29s1: x4 cycle 46 % chain / 43 % wire / 11 % other ("wire-bound", JOURNAL 18561); x8 at our edge -5.9 to
  -10.1 % but Dynamatic's x8 is slower, so form-matched 0.812 / 1.259 vs its best (u8m, pending). No GLS trace.
- binary_search: two linear scans with an early break (one load per trip, one port, 7 calls); unrolling did not help
  (-4.9 %, unrollmem/README.md L148: one serial probe chain through the port); cross-block load chaining deadlocked
  (memorder/xblock); in-place sizing -10 %; measured-band cycle split chain 0.38 / wire 0.21 / cells+port 0.41
  (JOURNAL 10545). No hop list.
- fill: v10 store port + per-block join on the loop -> store token (-22.7 % routed; board 27.37 -> 21.55 ns/iter) ->
  two stores on the two RAM ports (twostore, -21.5 %) -> dead-on-exit select hold (deadsel -18 %) -> generator form
  (storegen: 9.7-10.4 ns per iteration, +8.4 % vs the hand form). ffm predicted 0.99 (0.97-1.02) since the cycle runs
  through rises and the port (ffmem README; JOURNAL 11598-11604: fill 0.0 % on the timed graph); ffm_ab2 partial 0.994.
- general: valslow M1-M7 (validation/trace/valslow/REPORT.md); single_loop (counted-loop ring floor ~9 ns per token,
  collatz GLS); corner/README.md L51-85 v10 ns/iter (binary_search 34.4, fill 30.2, loop_path 42.9, twoloops 14.7).

## Method (as valslow's; every routed number below)
Rebuild: keep/rebuild.sh = research/tools/suite/board_rebuild.sh on the spec column of ours_v30.tsv (INPLACE sizer, spec
ENV), sdf md5 = the spec's (rebuild.log). Edge rung: keep/mkedge.sh = research/tools/ouredge/mkrung.sh with the farm
task's rungs/<edge>.txt; trimmed fasm md5 = the farm's rows.tsv (rung.log). GLS: keep/meas_dump.sh =
fullstack_dump at margin_gate's `meas` corner (band 0.2305, CARRY4 0.365, SELMUX2_1 0.32, SLICE_FFX 0.40, RAMB18E1 0.30;
the farm's OE_CORNER default), netlist from the rung's bit, prjxray delays, GLS_MODEL=fid, NRUNS=2. Trace: calltrace.py
/ rawhops.py (fid: every hop exact, slack 0); kinds.py = the split by hop kind; edges.py = edge times of named nets.
"Kernel window" = req_core rise -> core_o_req rise; bench latency = latmin x 12 ns.
Dynamatic: per-call cycles from research/tools/suite/dynamatic_est.py (form-matched fixture: x2 = cloud/fixtures/
frontend; twoloops x4 = frontend_u4 via keep/dynest_first.py), period = dyn_v30s.tsv's edge_ps for the same seed.

## loop_path (x2 s1, rung ke; table 1.496, range 1.424-1.560; less 36 ns/call 1.486) -- MEASURED (GLS hops)
Shape: do { t = a[i] + b[i]; c[i] = t; i++; } while (!((1000 - t) <= 5 t) && i < 999): 167 trips, one call; three
memories, each its own controller with ONE accessor (load0 a, load1 b, store2 c) + the bench's host slot. Emitter:
STORE_LOOPTOKEN on store2 (FIFO 3); no BDC_STORE_OPLINK (the knob only applies to chained load-first pairs, PSTORE
pairs and, since today, L..L S trees -- not to a store-only controller); fork-out links n21__0, n27, n6__0 (spec ENV);
addi+subi+shli+addi+cmpi+cmpi+andi fused into ONE region uandi0 (20-element line, one request for both outputs).
GLS s1: kernel window 5022.9 ns (bench 5064 = farm latmin 422: the bench adds 41 ns, 0.8 %); Dynamatic 337 cyc x 9.930
= 3346.4 ns: **1.501 on the kernel window**. Per trip: **29.963 ns, every one of the 165 steady trips identical**
(mux0 output rises, gls/loop_path_s1_ke/trip_marks.txt) against Dynamatic's 2.000 cycles x 9.930 = 19.86 ns (1.509x).
One trip, hop by hop (rawhops_c0.txt, 890148-920110 ps; kinds.py):
| part of the trip | ns |
|---|---|
| load0 station + port a[i] (arbiter m_req 1.28 wire hop, DSETUP 3 el., ram_clk, DCO 11 el., ack join) + data link | 7.8 |
| uandi0: join + the fused 7-op line (20 el.) | 6.6 |
| n21__0 fork-out link (3 el.) -> store2 join | 1.4 |
| store2 station + port c[i] (DSETUP 2 el., ram_clk, DCO 13 el., ack join) -> stdone link | 7.6 |
| ustore2.uhold -> n6__0 (the store's ADDRESS) ack -> fork-out link n6__0 falls -> ufork1 (the index fork) acks fall | 2.4 |
| slt_idx link (mux0's select, 4 el.) -> mux0 (4 el.) -> next i | 4.25 |
By kind: memory 15.13 (50.5 %: load port 6.45 + station 0.81, store port 6.14 + station 1.73), compute 6.61 (22 %),
links 4.91 (16 %), mux 2.43 (8 %), fork 0.87 (3 %); rises except 1.7 ns (n6__0 link + fork1 falls).
Mechanism (MEASURED): the store is on the loop's cycle although no later trip needs its result: its station acknowledges
its operands only at its own port-quiet (bdc/mem.py `hold`), its address comes straight from the loop index fork
(ufork1) through a ONE-stage fork-out link, and a one-stage link cannot return to zero before its consumer acks; so
ufork1, and with it mux0's next i, waits for the store's whole port access. Edge times of one trip (edges.py, t from
mux0's rise): loads' data +7.8, decision n27 and store data n21__0 +15.7, store port +16.7 .. +23.6, store address ack
+24.0, ufork1's ack falls +25.7, cond_br1's next i +26.9, mux0 +30.0 -- while control_merge0 had the next index at
+20.0. This is valslow's M3 (store operand hold on the index fork) on a STORE-ONLY controller: M3's landed fix (memtree,
L..L S trees) and BDC_STORE_OPLINK (pairs) do not reach it. corner/cycles.md (v10 timed graph) already named it.
Change that removes it: BDC_STORE_OPLINK's 2-stage links on the store's address and data for a controller whose only
accessor is the store (its order is the station's own FIFO order; no load reads c; completion still goes through the
STORE_LOOPTOKEN FIFO) -- adds storage, shortens no delay; every matched delay kept (the new stages get rule-sized lines).
ESTIMATE: the trip is then bound by load -> uandi0 -> cond_br2 -> control_merge0 -> select link -> mux0, about +24 ns
in this route's edge times (index at +20.0, + select link 1.8 + mux 2.4): **~24 ns per trip (-20 %), ~1.2x Dynamatic**.
Besides M3: of the remaining ~4 ns over Dynamatic, the load port is M1 (7.8 ns where Dynamatic spends part of one
9.9 ns cycle) and the control-merge ring (decision -> next i 8.6 ns) is the ring floor. Secondary: the store's data waits for the whole fused line
(the compare's), not one add -- irrelevant once the store is off the cycle.
Not shown: that the latched store leaves exactly that path (the load stations' and uandi0's returns to zero are on
other branches of ufork1; not simulated); other seeds by GLS (farm: s1-s4 latmin 422 / 420 / 429 / 426 aclk).

## binary_search (x2 s1, rung d1; table 1.272, range 1.153-1.415; less 36 ns/call 1.248) -- MEASURED (GLS hops)
Shape: two linear scans in series (even i, then odd i, N = 101) with an early break on a[i] == search; per trip: one
load on ONE port shared by both loops' loads ('one port (slots [load, load])' + host slot), a compare, the break steer
(bb1), then the latch block bb2: i += 2, i < N, the back-edge steers. 7 calls; Dynamatic 3.0 cycles per trip.
GLS s1: bench latmin per call = the farm's (91 151 214 114 213 213 164); kernel windows 1044.1 1764.1 2522.0 1326.6
2516.5 2516.0 1922.1 ns (calltrace.txt; bench - window = 39.5-47.9 ns per call); sum 13611.5 ns vs Dynamatic 1653 x
6.380 = 10546.1: **1.291 on the kernel window** (1.320 at the bench). Per trip (call 2 of the vectors, 51 + 50 trips;
mux0 / mux4 output rises, marks_umux*.txt): **loop 1 23.80 ns (49 of 50 intervals), loop 2 25.92 ns** vs 3 x 6.38 =
19.14 ns: 1.24x / 1.35x. Entry 4.6 ns, between the loops 27.8, exit 28.9 ns.
Loop 1, one trip (iter_loop1.txt; ALL hops rises: no return to zero on the cycle):
| part | ns |
|---|---|
| mux0 (4 el.) -> load0 station | 2.4 |
| port: arbiter state 0.74, m_req 0.40, DSETUP 2 el., ram_clk 0.27, DCO 9 el. 3.1, ack join 0.61, host phase 0.42, arbiter ack 1.03, station 0.48 -> data link 0.45 | 8.5 |
| ucmpi0 (a[i] == search, 9 el.) | 3.5 |
| cond_br4 (the BREAK steer of i) -> n15 link | 1.5 |
| ucmpi1 (i + 2 < N, fused, 4 el.) -> n25 fork-out link (4 el.) | 3.3 |
| cond_br9 (back-edge control steer) -> control_merge0 + olink -> n10__0 (index fork -> mux0's select, 3 el.) -> mux0 | 4.7 |
By kind: memory 8.57 (36 %), links 5.35 (22.5 %), compute 5.08 (21 %), merge/mux 3.01 (13 %), steers 1.78 (7.5 %).
Loop 2 (25.92): the same chain (load1 7.6 + station 1.0, ucmpi2 3.5, cond_br11, n50, ucmpi3 2.8, n60 folink 1.2) but it
closes through the loop-invariant search value's steer cond_br16 -> its link -> acks back through cond_br14 -> ufork13
-> the load's data link and station FALL (1.3 ns: the link's C-element 0.50, its DACK element 0.26, uload1's hold
0.58 -- the load's own operand hold on the index fork, not a request line, so ffm would not remove it) -> ufork10 ->
select link.
Mechanism (MEASURED): latency-bound recurrence. The next i waits for this trip's load and compare because i passes
the break steer (cond_br4) before the increment; then bb2 adds i += 2 and its own bound test and a second steer, then
the header's control merge and the index fork's select link: 10 handshake stages + the port + two compute lines in
series, all on the rising edge. ~10 ns of the 23.8 are handshake (links, merges, steers), 8.6 the port (M1), 5.1
compute. Dynamatic has the same CFG and the same serialization (3 cycles); its period 6.38 ns. New in form (a break
steer + a separate latch block), M7's family (a test on a loaded value inside the index recurrence); M1 contributes.
Change (HYPOTHESIS, frontend): compute i + 2 and i + 2 < N in bb1 from mux0's output, in parallel with the load, and
take one exit steer per trip on (found || !(i + 2 < N)) -- the latch block's line, link and second steer leave the
cycle. Keeps every matched delay (moves work off the cycle; shortens no line). ESTIMATE: -3 to -4 ns per trip
(ucmpi1 1.5 + n15 0.6 + n25 link 1.8, partly replaced by the combined condition's AND): ~20-21 ns, ~1.05-1.1x.
For loop 2 also a held (not circulated) loop invariant would take cond_br16's ack path off (~2 ns, HYPOTHESIS).
Not shown: the rewrite's soundness (two exits merged into one; formal's), other seeds by GLS (farm s1-s4 call sums
13920 / 13332 / 14928 / 13104 ns: 1.17-1.39 against Dynamatic's same-seed edge).

## fill (x2 s1, rung ke; table 1.262, range 1.163-1.384; less 36 ns/call 1.069) -- MEASURED (GLS hops)
Shape: x = (x ^ x << 5) + i; a[j] = x; s += x >> 3; j = (j + 7) & 31 -- the x2 predicated form (storegen: two stores
per header execution, store0 on RAM port A, the predicated store1 on port B; STORE_LOOPTOKEN, STORE_OPLINK=2 on both).
15 ops (both trips' x, s, i, the tests and their AND) fused into ONE region uandi2 (one request). 5 calls, n = 32, 40,
7, 1, 0 (16, 20, 4, 1, 0 header executions); Dynamatic 2 cycles per header execution, 93 cycles in all.
GLS s1 kernel windows (calltrace.txt): 351.4, 429.3, 118.8, 36.3, 17.6 ns = 953.4 vs Dynamatic 93 x 9.605 = 893.3:
**1.067 on the kernel window** against 1.357 at the bench (1212 ns: the bench adds 44.6-59.7 ns per call outside
the window, 258.6 ns in all = M5).
Per header execution (2 trips; 17 steady intervals of call 2, all 19.407 ns) vs Dynamatic 2 x 9.605 = 19.21 ns:
**1.010 -- parity**. The cycle (iter_c2.txt): mux2 (x, 6 el.) 2.9 -> n18 link 0.5 -> uandi2 (the 15-op line) 4.9 ->
n71 fork-out link (the loop test's, 6 el.) 3.4 -> cond_br13 (control steer) 2.0 -> its link 0.5 -> ufork10 0.8 ->
control_merge0 (rlink / arb FALL 0.86) + olink 1.2 -> n23__2 (index fork -> mux2's select, 5 el.) 2.5 -> mux2.
By kind: links 8.34 (43 %), compute 4.90 (25 %), merge/mux 3.43 (18 %), steer 1.96 (10 %), fork 0.78; **memory 0**:
both stores are off the cycle (STORE_LOOPTOKEN + OPLINK + the two RAM ports did their job). Falls: 0.86 ns, none of
them a link or mux line.
Where the rest goes (MEASURED, edges.py): in every call that loops twice or more (n = 32, 40, 7) the second header
execution waits for the BENCH's request to fall: req_core rises at 0, the first x leaves mux2 at +15.3-15.6 ns and
the first test at +23.6-23.9, but req_core falls only at +40.7-40.9 (the bench's synchronized four-phase), and mux2
can take the loop-back x only after its entry token has returned to zero behind it (bench fall -> n1__1 link ->
cmpi0 -> cond_br6 -> control_merge0 -> olink -> n23__2 -> mux2 -> n18 falls at +51.7-52.0; the next x at +58.0-58.3,
where a free-running loop would be at ~+34.7): **~23.3 ns per looping call inside the kernel window**, 70 ns of s1's
953.4. Without it the kernel window is 883.5 ns = **0.989 x Dynamatic**. The same wait opens loop_path's single call
(its walk starts with the bench's request fall at +37.3 ns: first i at +6.8, second at +51.2
instead of ~+36.8 -- ~14 ns of 5023) -- general to any kernel whose loop's entry token passes a four-phase mux,
costly only where calls are short.
Mechanism: per trip parity; the whole gap is the bench -- M5 outside the window (36 ns + the 12 ns round-up per call)
and, NEW (call it M11), the bench's request return-to-zero inside the window (the entry token's return gates the
loop's first loop-back). Neither is a kernel circuit; both are an owner's measurement question like M5 (a bench that
drops req on the kernel's ack without the aclk synchronizer, or Dynamatic charged its bench's I/O). In a kernel: a
Muller link cannot return to zero before its producer, so only a decoupled (early-return) entry latch would hide it
-- HYPOTHESIS, cells/rtl is frozen. ESTIMATE if the bench's fall came at ~+5 ns: -23 ns x 3 calls = -70 ns; with the
36 ns/call M5 view as well, fill at ~0.99 (window) / ~1.06 less 36 ns.
Why ffm (link / mux fast fall on memory kernels, M4) did not help (ffm_ab2 0.994): the steady cycle is all rises (0.86 ns
of falls, no link or mux line among them) and no memory port is on it; the only line falls on the critical chain are
in the once-per-call entry return (n23__2 2.46, mux2 2.58, olink 1.38, n69__0 fork-out link 2.34 ns falling through
their lines) -- ffm would take ~5-7 ns off each of 3 looping calls, ~20 ns of 1212 (-1.7 %, ESTIMATE), below the
farm's seed scatter (0.90-1.08 within a kernel). And most of the gap (the bench) is untouched by any circuit change.
Not shown: other seeds by GLS (farm s1-s4 1212 / 1140 / 1140 / 1236 ns; less 36 ns 0.98-1.16 vs Dynamatic).

## twoloops (x4 s1, rung d3; table 1.369, range 1.205-1.471; less 36 ns/call 1.207) -- MEASURED (GLS hops)
Shape: loop 1 x = (x ^ x << 7) + i, n trips; loop 2 y = (y ^ y >> 3) + 0x9e37, m = x & 255 trips; x4 form: each loop a
main loop of 4 trips per iteration (4 rounds fused into one 20-element line: uaddi8 for x, a 12-op line for y) + a
remainder loop. No memory. 11 calls; Dynamatic (x4 fixture) 1.000 cycle per main iteration of either loop.
GLS s1: bench latmin per call = the farm's (7 8 75 13 18 65 26 19 7 12 23); kernel windows 23.6 57.3 852.5 109.2 171.9
737.2 267.5 182.8 24.1 102.4 232.6 = 2760.9 ns vs Dynamatic 242 x 9.640 = 2332.9: **1.183 on the kernel window**,
1.404 at the bench (the bench adds 38.7-60.4 ns per call outside the window, 515 ns in all: M5 is 16 % of ours).
Per main iteration (4 trips; steady marks): **loop 1 15.218 ns (29 equal intervals, call with n = 128) = 1.58x; loop 2
12.046 ns (61 equal intervals, call with m = 255) = 1.25x** Dynamatic's one 9.64 ns cycle. Fit of the 11 windows
(keep/twofit.py; max residual 20 ns): 26.8 ns per call + 16.9 / main1 + 27.0 / rem1 trip + 12.0 / main2 + 23.8 / rem2
trip; Dynamatic (x 10.076): 43.7 + 12.0 + 22.5 + 9.9 + 20.9. Excess over Dynamatic at s1 (ns, ESTIMATE from the
fits): main iterations of loop 1 +250, of loop 2 +246, remainder trips +98, per-call fixed -165 (ours is faster there).
Loop 2 main iteration, 12.05 ns (iter_loop2.txt) -- the counter's control ring, the y chain is off it:
mux17 (j) 1.35 -> n184__1 link 0.67 -> ucmpi7 (j's add + test, 10 hops) 3.37 -> n212 fork-out link (the loop test's)
1.27 -> cond_br47 (control steer) 1.68 -> its link 0.46 -> control_merge9 rlink / arb FALL 1.29 -> olink 0.90 ->
n186__0 (index fork -> mux17's select) 1.05 -> mux17. By kind: links 5.17, compute 3.37, merge/mux 1.82, steer 1.68
(handshake 8.7 ns = 72 %; falls 1.3 ns). This is the counted-loop ring floor (single_loop; valslow's fibcall section:
"general to every counted loop of the 37 ... twoloops"), paid once per main iteration; not M1-M7.
Loop 1 main iteration, 15.22 ns (iter_loop1.txt) -- the data steer's four-phase return is on it:
uaddi8 (4 rounds of x, 20 el.) 6.13 -> cond_br18 (x's steer) rise 0.79 -> its out link (latch + DACK) 1.07 -> steer ack
0.56 -> ufork21 (the loop test's 6-way fork) acks 0.91 -> the test's fork-out link n88 FALLS through its 4-element
line 1.56 -> cond_br18's join and steer FALL 2.13 -> its link falls 1.07 -> the next x (waiting in n51__2) enters
uaddi8. By kind: compute 6.13 (40 %), links 4.69, steers 3.48, fork 0.91; **falls 4.75 ns (31 %)**.
Mechanism (MEASURED): Dynamatic does a whole 4-trip iteration in one 9.64 ns cycle (its period is set by loop 2's
y chain, 24.4 ns in its timing model, so loop 1 runs at the same clock). Ours pays a four-phase ring per main
iteration: loop 2 = the counter's control ring (~12 ns, all handshake but 3.4 ns); loop 1 = the x line + the x steer's
whole four-phase, whose return waits for the loop test's fork-out link to fall through its line (valslow's M6:
BDC_FORK_OUT_FASTFALL is off, so RFAST is not on fork-out links even on this non-memory kernel). The bench (M5) is
the rest. The same in-window bench wait as fill's (M11) opens every call (call 10: the bench's request falls at +19 ns,
its return chain reaches the first loop-1 iteration at +39.3 ns), but ours' per-call part is still below Dynamatic's.
Changes: (1) M6: RFAST on fork-out links (rule F already audits RFAST; valslow's fix) -- removes ~1.0-1.2 ns of the
1.56 ns n88 fall per loop-1 main iteration: ESTIMATE -1.2 ns x 46 iterations = -55 ns of 2761 (-2 %); keeps every
matched delay (the rise keeps its line; rule F checks the drain before the next rise). (2) The ring floor of loop 2
(and of loop 1 after M6) is per main iteration: only fewer iterations remove it -- x8 (research/data/headline38/
u8m_rule.txt: -5.9 to -10.1 % at our edge, measured by the u8m campaign, verdict pending; Dynamatic's own x8 is slower).
(3) M5 (the bench, an owner question): 1.369 -> 1.207 on the farm's 4 seeds.
Not shown: other seeds by GLS (farm s1-s4 call sums 3276 / 3432 / 3324 / 3324 ns; Dynamatic's s4 edge 11.235 ns makes
s4's ratio 1.22 against 1.40-1.46 for s1-s3: the spread is mostly Dynamatic's side); the remainder loops' cycles.

## General: mechanisms, the changes, and which circuits they touch
- M3 on a store-only controller (loop_path, MEASURED): a controller whose only accessor is one store gets neither
  BDC_STORE_OPLINK (chained load-first pairs, PSTORE pairs) nor the memtree tree latch (L..L S chains); its station's
  `hold` then keeps the loop index fork (and the region that makes its data) until the port is quiet. Shape census
  (valslow's emitter scan, x2 fixtures, flow knobs): a STORE_LOOPTOKEN store without OPLINK on a store-only controller in
  loop_path, single_loop (table 1.193), nested_loop (1.021) and if_convert (0.922); on the critical cycle: MEASURED on
  loop_path only. Change: OPLINK's 2-stage operand links on such a store (FIFO order on its own station; no load of the
  same memory) -- adds storage, every matched delay kept; ESTIMATE loop_path 29.96 -> ~24 ns per trip (-20 %).
  Ask formal as for the pair (premise: no load of that memory in the loop -- true by construction here).
- The counted-loop ring floor (twoloops loop 2, fill, and loop 1 after M6; MEASURED): 8-9 ns of handshake per ring pass
  (steer, its link, the control merge's arbiter fall, olink, index fork -> select link, mux) + the test's line.
  Dynamatic pays one clock per iteration and its clock is set elsewhere (twoloops' y chain), so short-bodied loops
  lose. Only fewer passes remove it (x8: u8m campaign, -6 to -10 % at our edge, pending).
- M6 (fork-out links fall through their lines; BDC_FORK_OUT_FASTFALL off): on twoloops loop 1's cycle (n88, a fused
  region's fork-out link, 1.56 ns falling). ESTIMATE -2 % on twoloops. Covers region fork-out links too (emit.py both
  sites).
- M7 family, break form (binary_search, MEASURED): the index passes a data-dependent steer, then a separate latch
  block's increment + bound test + second steer, every trip. HYPOTHESIS fix (frontend): compute i + 2 and its bound
  test in the header in parallel with the load, one exit steer per trip; ESTIMATE -3 to -4 ns per trip (-13 to -17 %). Other
  kernels with an early-exit-on-load loop (not scanned): e.g. while_loop_3, ns_search.
- M11, NEW (fill, loop_path, twoloops: MEASURED): the bench's request return-to-zero inside the kernel window. The kernel
  acks its arguments at +1.3-1.5 ns, the bench drops req_core only after its synchronizer, at +19-41 ns (start_ack
  then req fall; edges.py), and a loop's entry token must return to zero through the header mux before the first
  loop-back token can pass it. Costs fill ~23 ns per looping call (7.3 % of its window), loop_path ~14 ns once.
  Not a kernel circuit (a Muller link cannot return before its producer); an owner question with M5 (an asynchronous
  bench return, or charging Dynamatic its bench). HYPOTHESIS alternative: an early-return entry latch (cells/rtl frozen).
- M5 (the bench's 36 ns + round-up per call, outside the window): fill 21 %, twoloops 16 % of ours; it is most of
  fill's and half of twoloops' excess over 1.0.
- Why ffm (M4's fix) gave fill 0.994: fill's steady cycle has 0.86 ns of falls and no link / mux line falls and no port;
  the only line falls on the chain are in the per-call entry return (~5-7 ns per looping call, -1.7 % ESTIMATE), below
  the farm's seed scatter; the rest of fill's gap is the bench (M5 + M11).

## What is NOT shown
- One route per kernel (seed 1), as the farm's edge rung; the other seeds are farm data only (same-seed ratios in the
  summary; the farm's call latmins agree within ~10 % across seeds).
- Every ESTIMATE is arithmetic on measured hops and edge times, not a rebuilt circuit: no fix was built, sized, routed
  or simulated. None shortens a matched delay.
- Dynamatic's per-iteration cycles come from dynamatic_est.py (its per-call cycle counts equal the farm's on all four:
  337 / 242 / 1653 / 93), not a trace of its routed circuit; its period is the farm's GLS edge per seed.
- The GLS is the fid model at the edge judge's corner (meas), not silicon.
- twoloops' remainder loops and loop-to-loop handover were not split by kind (fit only); binary_search's loop-2
  invariant-hold idea and the merged-exit rewrite are HYPOTHESES (formal would have to check the rewrite).
