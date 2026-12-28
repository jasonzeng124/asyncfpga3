# valslow2: why ns_search, usqrt, crc32buf, crcu8 are slower than Dynamatic (helper report, 2026-12-22)

## STATE (10:31 UTC) -- complete; nothing of mine is running
- Done: rebuilds (seed 1, sdf MATCH) and farm edge rungs (fasm MATCH) of all four; full-stack GLS + per-call traces of
  all four (gls/<K>_s1_<rung>/, ANNOTATE_DONE, 0 SDF warnings); hop-kind splits per trip; ffm emit diff (ffm/); farm
  per-call table (percall2.txt); Dynamatic cycle model (dyn/).
- ffm routes (ffm.patch committed locally in $WD/wtf, never pushed): ns_search s1 (same seed as v30: +0.8 % window, same
  falls on the chain) and crc32buf s1 (re-placed on another seed by the flow after a bench-clock miss: +1.1 %, the walk on
  a co-critical cycle, no ffm line on it). Both traced (gls/*_ffmship).
- usqrt s1: body-line bisect (fails at 41, passes at 45, META 0 / 1 / 2; the farm's ladder left it at 62) and a GLS trace
  at 45 (gls/usqrt_s1_sel45: 23.371 ns per iteration, window 191.1 ns per call = 0.94 of Dynamatic's).
- Incident: the ffm crc32buf rebuild failed twice (09:43, 09:59) at checkout with "Disk quota exceeded" on scratch
  (file-count quota; this dir held 241k files). Removed the five finished rebuild worktrees (their hw/ routes kept).
- Deliverables: keep/ (scripts, REPORT.md, out/, MANIFEST.txt; suggested repo path research/data/validation/trace/valslow2/).
- Left for the owner: $WD/wt and $WD/wtf are worktrees of /tmp/bot/repo (remove with rm -rf + git worktree prune on one
  line when done); bq/, bqf/, rung/, usq/, gls/ hold the routes and dumps (large).

## Summary (per kernel: mechanism, evidence, the change that would remove it)
| kernel | table (4 seeds) | less 36 ns/call | GLS s1, per trip / call vs Dynamatic | what costs the difference | evidence | change, ESTIMATE |
|---|---|---|---|---|---|---|
| ns_search | 1.413 (1.330-1.508) | 1.409 | 35.28 vs 22.05 ns per inner trip (1.60); call 6 window 1.44 | every inner trip is one serial chain, no overlap: header merge -> 8 muxes -> address line -> ONE port access (9.1 ns) -> compare -> l steered by the found test -> l+1 / loop test -> back edge -> the 8-way select fork's return (waits for a loop-invariant value's steer acks); compute 35 %, port 26 %, links 23 %, steers 9 %; falls 2.2 ns | MEASURED (GLS hops) | F1 speculate the index past the early-exit test (HYPOTHESIS, ask formal): ~35 -> ~15-20 ns per trip; F2 keep loop invariants out of the inner ring: <= 3 ns per trip; **ffm: 0 ns (no link / mux request fall on the cycle); MEASURED on s1 rebuilt with ffm.patch: window 4963 vs 4923 ns (+0.8 %, re-placement), same falls on the chain** |
| usqrt | 1.274 (1.028-1.490) | 1.098 | 28.09 vs 20.41 ns per iteration of the 4-trip body (1.38); call window 1.12. **At its body line's GLS need (45 el., bisected, META 0/1/2): 23.37 ns (1.145), call window 191.1 vs 204.1 ns = 0.94** | the farm's uniform ladder left s1's body line 17 elements above its GLS need (+38 ns per call, M10); the fused body line (14.4-19.1 ns) ~ Dynamatic's whole period; + 8.4 ns of the fused stage's own four-phase handshake (operand join, input link, fork-out link and its ack, both edges) every iteration; + the bench's 47 ns per call | MEASURED (GLS hops) | F4 x8 body (pending u8m): handshake once per 8 trips, ~-12 % window, ~-10 % at the table. **Range: not our form choice (u4 on all seeds); the body line needs 33 / 42-45 / 49 elements on s4 / s1 / s3 (routing, ~5 ns per iteration), the uniform ladder left s1 at 62 (23 vs 20 aclk/call), Dynamatic switches form on s4 (x1.15)** |
| crc32buf | 1.217 (0.983-1.470) | 1.197 | 17.63 vs 18.35 (s1's Dynamatic) / 15.70 (its mean) ns per trip: 0.96 / 1.12 | the table load on the crc recurrence (as in Dynamatic): port 7.5 ns (42 %) + the crc mux's four-phase return behind the station's operand hold (2.0 ns) + select pipe + mux lines; the range is mostly Dynamatic's seed scatter (edges 6.9-9.2 ns) | MEASURED (GLS hops) | F3 a load-address latch: ~-1 ns per trip (5 %); **ffm: 0 ns on the cycle; MEASURED on an ffm route (re-placed on another seed by the flow): +1.1 % window, its cycle's falls again not ffm's lines** |
| crcu8 | 1.230 (1.176-1.287), at a floor | 0.492 | kernel window 18.47 ns vs 46.6-48.8 ns per call: ours 2.5x FASTER | the bench: 36 ns fixed + 5.5 ns round-up = 41.5 of the 60 ns per call (69 %); the floor = every trimmable line at 1 element, latmin quantized to 5 aclk | MEASURED (GLS) | none in the circuit; M5 (report the kernel window) -> 0.38-0.40 |

## Method and provenance (every routed number below)
- Routes: the validation specs rebuilt in the helper worktree $WD/wt (HEAD 44484e2272; build/frontend/K filled as
  research/data/validation/vedge.sh does, fixture md5 = the farm task.txt's) by keep/rebuild.sh (= valslow's:
  research/tools/suite/board_rebuild.sh, INPLACE sizer, the spec's ENV), TC=$SHARED/research_tc/npnr_a18, nextpnr sha256
  8eb763d9512916cd (cells/verify/toolchain.sh passed, in board_rebuild.sh, for every build); sdf md5 = the spec's on all
  four (rebuild.log: ns_search e1f9d8ae, usqrt 6d20a03b, crc32buf f105b66c, crcu8 1a3a305f). Edge rungs: the farm task's
  own trims (results/val_edge_*/<task>/rungs, origin/claude/cluster@57d74d006d) by research/tools/ouredge/mkrung.sh
  (keep/mkedge.sh); trimmed fasm md5 = the farm's rows.tsv entry on all four (rung.log). Seed 1 only: one route per
  kernel is a sample; the farm's 4-seed spread is quoted beside each number.
- GLS: keep/meas_dump.sh (valslow's) = research/tools/eventgraph/fullstack_dump.sh at the edge judge's corner
  (margin_gate `meas`: band 0.2305, CARRY4 0.365, SELMUX2_1 0.32, SLICE_FFX 0.40, RAMB18E1 0.30), netlist decoded from
  the rung's bit, prjxray delays, GLS_MODEL=fid, every kernel net dumped. ANNOTATE_DONE with 0 SDF warnings / errors on
  all four (gls/*/annotate.txt). Every traced call's latmin equals the farm's for that call and seed; answers = the C's.
- Trace: keep/calltrace.py / rawhops.py (valslow's; itercost/trace.py: fid hops exact, slack 0 on every hop) walk the
  done edge (core_o_req) back to the bench's req_core; keep/kinds.py sums a window of hops by kind x edge (link,
  merge/mux, steer, fork, compute, memory port); keep/rises.py lists a net's rises (trip periods).
- Dynamatic: cycles from research/tools/suite/dynamatic_est.py (dyn/K_form.est.txt; its per-call cycle sums equal the
  farm's routed Dynamatic cycles: usqrt u4 140, crc32buf 2662; ns_search valslow's out/ns_search.est.txt, 15425) x the
  farm's GLS edge (research/data/validation/table/dyn_valbest.tsv, per seed). crcu8: the model has no oracle for 8/16-bit
  arguments; the farm's 72 cycles / 12 calls = 6 per call (x2) are used.
- Farm per call: keep/percall2.py -> percall2.txt (latmin per call of the edge rung, 4 seeds each).

## ns_search (x2 s1, rung ke; 1.413 at the table, 1.409 less 36 ns/call) -- MEASURED (GLS hops)
Route: rebuilt seed 1 (sdf e1f9d8ae = spec, rebuild.log), farm edge rung ke (fasm 721aadaa = val_edge_a1/8 rows.tsv,
rung.log); GLS at the judge's corner: ANNOTATE_DONE, 0 SDF warnings (gls/ns_search_s1_ke/annotate.txt). Vector: call 6 of
kernels/ns_search/vec.hex alone (x = 1: found at keys[1][0][0][0]; 126 inner trips, 25 l-loop exits), vec/ns_search_c6.hex.
GLS latmin 398 aclk = the farm's s1 call 6 (val_edge_a1/8 ke: 398); odata 0xeb = answer + key = 234 + 1 (the C).
Kernel window (req_core -> core_o_req) 4734.1 ns (both runs, 4734.5); Dynamatic call 6: 446 cycles x 7.35 ns (mean edge,
4 seeds) = 3278 ns -> 1.44 on the kernel window (the table's 1.41 is over all 13 calls; the bench adds 42 ns here).
Whole call by hop kind (keep/kinds.py on rawhops_c0.txt): compute lines 34.4 %, memory port 24.5 %, links 24.4 %,
steers 8.4 %, merge/mux 6.1 %, fork 2.1 %; rises 95.3 %, falls 221 ns (4.7 %).
**The steady inner trip** (l loop; the header's out-link rises, keep/rises.py: of the 125 intervals, 75 back-edge trips at
35.281 ns, 25 (one per l loop) at 35.018, 20 k advances at 43.3-43.6, 4 j advances at 54.0-54.3, the i advance 63.6;
traced trip 50.016 -> 85.296 ns after the start, rawhops_c0.txt) against Dynamatic's 3 cycles (dynamatic_est: back-edge interval 3, n = 3514) x 7.35 = 22.05 ns
= **1.60x per inner trip**:
| hop kind | ns | what (in cycle order) |
|---|---|---|
| merge/mux + link (header) | 1.04 + 2.31 + 1.37 + 0.69 = 5.41 | control_merge3 out link (2 el.) -> n76__0 (mux15's select link, 4 el.) -> mux15 (2 el.) -> n63 |
| compute: address | 4.93 | uaddi2 (i*125 + j*25 + k*5 + l, one fused line, 13 el. + operand join) |
| memory port | 9.12 | uload0 station 0.95 + arbiter 0.83 + port logic 0.64 + DSETUP 0.64 + ram clock buffer 0.50 + DCO 3.40 (9 el.) + RAM-half ack join 0.53 + host-slot phase 0.81 + arbiter ack 0.52 + station done 0.30 |
| link + compute: compare | 0.38 + 5.12 | n_dataResult -> ucmpi0 (keys[..] == x, 15 el.) |
| steer | 0.97 + 0.30 | cond_br8: l steered by the found test |
| link + compute: next l | 0.53 + 2.30 | n224 -> ucmpi1 (l+1 < 5, fused, 7 el.) |
| link + steer + link | 1.42 + 0.98 + 0.77 | n233 fork-out link (5 el.) -> cond_br16 (back edge) -> trueResult_36 (3-stage pipe) |
| steer acks + select return | 0.40 + 0.49 + 0.85 + 1.02 + 0.31 = 3.07 | cond_br16 ack -> cond_br5 ack (a loop-invariant value's steer) -> n76__1 select link FALL -> fork17 FALL (the 8-way select fork of control_merge3) -> control_merge3 ack FALL |
By kind per trip: compute 12.35 (35 %), memory port 9.12 (26 %), links 7.98 (23 %), steers 3.14 (9 %), merge/mux 1.68
(5 %), fork 1.02 (3 %); matched-delay elements 15.0 ns of it (compute lines 10.67, link lines 3.41 + 0.33, mux 0.89;
the RAM's DSETUP / DCO lines 4.04 more, inside the port). Falls on the trip: 2.18 ns, all C-element / ack-line falls.
An l-loop exit + k advance adds 8.3 ns to a trip (cond_br20, ucmpi2 k+1<5, n249 fork-out link, cond_br29,
control_merge2 + its out/res links, control_merge3): one k iteration = 5 x 35.28 + 8.3 = 184.7 ns against Dynamatic's 17
cycles (back-edge interval of bb3) x 7.35 = 125.0 ns (1.48x). Call 6 = entry 15.4 ns + the header's 125 intervals
(4668.3 ns) + the found trip and exit (load of answer, add, end: 50.4 ns) = 4734.1 ns.
**Mechanism (MEASURED):** each inner trip is one serial chain with no overlap between trips: the header merge releases
the loop's 8 muxes, the address line, ONE port access, the compare, then l itself is steered by the found test
(cond_br8), so l+1, the loop test and the back edge wait for this trip's load and compare; then the header waits for the
8-way select fork to return, which waits for the acknowledgement of a loop-invariant value's steer chain (cond_br16 ->
cond_br5). Dynamatic has the same serial dependence (its 3 cycles per trip are that chain) but pays 7.35 ns per stage;
ours pays the sum of the stage latencies, 35.3 ns.
**valslow's hypothesis**, "~32 vs 22.4 ns per inner trip (one load per trip, nested 5-trip loops, no fast fall)": the
numbers hold (35.3 measured vs 22.05; farm data gave ~32 per Dynamatic-weighted trip because the outer advances are
cheap for us: 8.3 ns vs Dynamatic's ~2 cycles = 14.7 ns), the load is on the trip (9.1 ns, 26 %), but **"no fast fall"
is refuted**: no link request line or mux output line FALLS on the cycle (the three falls are a link's control LUT +
its ack line, a fork's C-element and a merge's ack join).
**ffm (research/data/ffmem/ffm.patch), from the netlist** (keep/ffm_diff.sh: the build's kernel_bench.v = the HEAD emit,
link/mux lines identical; ffm gives RFAST to 70 bare links and FASTFALL to 21 muxes of ns_search): of the cycle's 8
links and 1 mux, 5 links (n76__0, n63, n_dataResult, n224, n76__1) and the mux (mux15) get RFAST / FASTFALL; all five
links and the mux are crossed on their RISE only, and n76__1's fall on the cycle runs through its control LUT and ack line
(uack), which RFAST does not touch. **So ffm shortens 0 ns of the traced trip** (ESTIMATE: no gain on ns_search beyond
routing scatter; a fall off the critical cycle can only matter if a near-critical cycle runs through it, which this
trace does not show).
**What would remove it (HYPOTHESIS, general first):**
- F1 speculate the index past an early-exit test: in a loop whose exit test reads a load (`for (l..) if (a[..l..] == x)
  return`), let l+1 / the loop test / the next address proceed without waiting for the found test (the found test only
  squashes: the frontend's steer of l by cond_br8 becomes a select on exit). Then trip k+1's address and port access
  overlap trip k's compare; the trip is bounded by the index ring without the load (header 5.4 + ucmpi1 2.3 + n233 /
  cond_br16 / trueResult_36 3.2 + ack tail 3.1 ~ 14 ns) or one port access with its return (~9 + ~5 = 14 ns, valslow M1).
  ESTIMATE: 35.3 -> ~15-20 ns per trip, ns_search ~1.41 -> ~0.7-0.9. Same family as valslow's M7 (countnegative's
  if/else on a loaded value); kernels of this shape: ns_search, binary_search-like early exits (scan not done). A load
  past the found element is in bounds (keys has 625 words, bd_mem 1024) but it is a speculative load: ask formal.
- F2 loop-invariant values circulating: i, j, k and x pass the inner loop's muxes and both steers every trip, and the
  header's 8-way select fork waits for their acknowledgements (3.07 ns of the trip is that return). Keeping
  loop-invariant values out of the inner loop's mux/steer ring (re-issue them per trip from a held token) would take the
  tail off: ESTIMATE <= 3 ns per trip (<= 9 %).
- Not a fix: the compute lines (12.35) and the RAM lines (DSETUP 0.64 + DCO 3.40) are matched delays sized by the rule
  and must stay; no change above shortens a matched delay.
**ffm, MEASURED on one seed (ship vs ship):** seed 1 rebuilt with ffm.patch (local commit in $WD/wtf, never pushed;
keep/rebuild_ffm.sh: the spec's sizes and ENV, the INPLACE sizer, nextpnr 8eb763d9512916cd; sdf 7618c0f5, 70 RFAST + 21
FASTFALL in its kernel_bench.v) against v30's ship rung of the same seed (fasm 32098e06 = the farm's ship row), both
traced on call 6 (gls/ns_search_s1_ffmship, gls/ns_search_s1_ship; ANNOTATE_DONE, 0 SDF warnings; answers right):
kernel window **4963.4 ns ffm vs 4923.6 ns v30 (+0.8 %)**, latmin 417 vs 414 aclk; inner trip 37.32 vs 36.76 ns, k advance
+6.6 vs +8.0 ns. The fall hops on both critical chains are the same five cells (n76__1's control LUT and ack line, fork17's
two C-element levels, control_merge3's ack join): no RFAST / FASTFALL line on either. The difference is the re-placement
(another netlist, same seed: both routed JSONs carry the same nextpnr "seed" attribute; a bitstream cmp cannot apply
across two netlists), as predicted from the netlist.
Not shown: other seeds by GLS (farm: s1-s4 edges 165.1 / 154.6 / 154.7 / 166.2 us, latmin per call within 7.5 %, the
same call shape on every seed -- percall2.txt); the j / i advances and the found exit (82 ns of call 6); ffm at its edge or on other seeds.

## usqrt (u4 s1, rung d2; 1.274 at the table, 1.098 less 36 ns/call) -- MEASURED (GLS hops)
Route: rebuilt seed 1 (sdf 6d20a03b = spec), rung d2 (fasm b03e58a6 = val_edge_b2/50 rows.tsv); GLS at the judge's
corner, ANNOTATE_DONE, 0 SDF warnings; all 14 calls, latmin 23 aclk on each = the farm's s1; odata = the C's on all 14.
Kernel window 228.9 ns per call (27 of 28 runs; one 228.6), the bench adds 47.1 ns (36 + 11.1 round-up): 276 ns.
Dynamatic (its row: u4 on s1-s3, x2 on s4): u4 = 10 cycles per call, 1 per iteration of the 4-trip body
(dyn/usqrt_u4.est.txt; the farm's 140 cycles / 14 calls agree) x 20.41 ns (s1 edge) = 204.1 ns.
Shape (frontend_u4 fixture): one loop, 8 iterations per call; the 4 unrolled trips (shifts, or, compare, subtract,
select) are ONE fused region, uselect7; no memory (links fast-fall already).
**One iteration = 28.086 ns** (every iteration identical; rawhops_c1.txt 34.29 -> 62.37 ns), against Dynamatic's one
cycle of 20.41 ns (**1.38x per iteration**):
| hop | ns | |
|---|---|---|
| uselect7's line, rising (62 elements, the rule's length at rung d2) | 19.10 | compute, matched delay |
| uselect7's operand join (C-element tree, 2 levels), rise + fall | 1.37 + 1.37 | compute (handshake) |
| uselect7's line falling (fast fall: one element) | 0.59 | compute |
| input link n14 (control LUT), rise + fall | 0.75 + 0.75 | link |
| fork-out link n124 (control LUT 0.86 + ack line 0.68), rise + fall | 1.54 + 1.54 | link |
| uselect7_fo (the fork-out acknowledge join), rise + fall | 0.54 + 0.54 | compute (handshake) |
By kind: compute line 19.69 (70 %), handshake 8.40 ns (30 %: 4.20 rising, 4.20 returning to zero). The critical cycle
is the fused stage's own four-phase cycle (its input link n14 and its fork-out link n124 complete a full handshake, both
edges, around one pass of the line). The loop's data ring is within 0.54 ns of it (evs on gls/usqrt_s1_d2: line done ->
n124 -> cond_br2 -> trueResult_0, a 2-stage pipe -> mux1 -> n14's input at 61.37 ns, n14 rises at 62.66 waiting for the
stage's return): ring = 27.54 ns per iteration = the line 20.47 + 7.07 ns of ring handshake (fork-out link 2.2, steer
0.7, the 2-stage back-edge pipe 1.8, mux1 join + line 1.7, n14 0.75). So shortening either cycle alone gains <= 0.5 ns.
**Mechanism (MEASURED):** the u4 body's line (19.1 ns) is about Dynamatic's whole period for the same 4 trips (20.41 ns
at its edge); ours adds a four-phase stage handshake of 8.4 ns per iteration that a clocked datapath does not pay. Per
call: 8 x 28.1 - 7.6 (the last iteration exits after its rise) + 11.5 entry / exit = 228.9 ns (1.12x Dynamatic's 204.1);
the bench's 47 ns per call takes it to 1.35 on s1.
**At the line's own GLS need (MEASURED, gls/usqrt_s1_sel45):** the same s1 route with only USELECT7 at 45 elements (the
bisect's shortest pass, judged as the farm judges a rung: META 0 / 1 / 2 PASS, every answer = the C's; fasm 90b7e248,
annotate DONE, 0 SDF warnings): **one iteration 23.371 ns** (every iteration; n14_req rises) = the line 14.38 ns (45 el.,
0.277 ns per element) + the same 8.4 ns stage handshake (kinds_iter.txt: every handshake hop identical to d2's).
**Kernel window 191.1 ns per call (27 of 28 runs; one 190.8) against Dynamatic's 204.1 = 0.94: on s1 the kernel itself
is not slower than Dynamatic.** Per iteration it is 1.145x (23.37 vs 20.41 ns); Dynamatic's 2 cycles of entry / exit per
call (10 cycles for 8 iterations) offset that. The bench reads 20 aclk = 240 ns per call (1.176), against 23 at the
farm's d2. So s1's 1.352 at the table = 1.35 -> 1.18 the ladder's resolution (17 elements of USELECT7 the uniform ladder
could not take: +37.7 ns per call, M10 below) -> 0.94 the bench's 49 ns per call (M5). This reads the edge the way the
farm does (the shortest rung the GLS judge passes); it is not a shipped route and no delay below the judge's need.
**Changes (ESTIMATE, none built):**
- F4 a larger body: x8 (the 8-trip body as one region; fixtures/frontend_u8/usqrt exists; the pending u8m proposal,
  research/data/unroll8, would try exactly this on usqrt if adopted, validation README) pays the 8.4 ns handshake once
  per 8 trips instead of once per 4: per call 4 x (2 x 19.1 + 0.6 + 8.4) + 11.5 ~ 200 ns (-12 %), if the 8-trip line is
  2 x the 4-trip one (the rule sizes it from the route; not shown). A form choice (x8 trial after x4), not a
  matched-delay change; ~-10 % at the table (the bench's 47 ns per call unchanged).
- Not the stage handshake alone (<= 0.5 ns: the data ring is next). The handshake parts are C-elements, control LUTs, the
  back-edge pipe the ring needs (three storage stages per cycle) and a hold-side ack line (n124's uack, rule H): nothing here is a
  request delay that could be cut; the fork-out link's request fall (BDC_FORK_OUT_FASTFALL, valslow M6) is not on the
  cycle either (n124's falls on the cycle run through its control LUT and ack line).

### usqrt: the seed range 1.028-1.490 -- routing scatter or a form choice? (MEASURED on s1 + farm data)
- What the range is: the table's "extreme routes" pair our fastest edge with Dynamatic's slowest and the reverse:
  3192 / 3104.5 = 1.028 and 4032 / 2706.5 = 1.490. So it multiplies our spread (3192-4032 ns, x1.26) by Dynamatic's
  (2706.5-3104.5 ns, x1.15). Same seed against same seed (keep/percall2.py, percall2.txt): s1 23 aclk/call (1.352),
  s2 24 (1.436), s3 21 (1.136), s4 19 (1.179); 14 calls, every call the same latmin.
- Dynamatic's x1.15 is a form choice plus edge scatter: its row takes u4 on s1-s3 (140 cycles x 20.05-22.175 ns = 2807-3104)
  and x2 on s4 (252 x 10.74 = 2706; its u4 s4 is 140 x 21.86 = 3060). Ours ships u4 on all four seeds: no form choice.
- Ours: the edges are rungs d2 / d5 / d16 / d25 (USELECT7, the body's matched line, at 62 / 65 / 49 / 33 elements).
  On s3 and s4 the first failing rung moves ONLY USELECT7 (d17: 48, d26: 32): there the edge IS the line's GLS
  requirement (s3 49, s4 33). On s1 the first failing rung d3 moves six lines (USELECT7 62->61, UMUX0 4->3, UMUX2 2->1,
  UCMPI4 5->4, ULINK_N20__2 2->1, ULINK_N_TRUERESULT_UACK 2->1); on s2 d6 moves three (USELECT7 65->64, UMUX0 2->1,
  ULINK_N20__1 4->3). There the ladder stopped on a short line, and the body line's own need is unknown.
- Test on s1 (keep/usq_exp.sh, keep/usq_bisect.sh -> usq/results.txt): the farm's d2 rung with ONLY USELECT7 changed,
  judged the farm's way (margin_gate.sh meas, every answer checked against the C expected values, META 0 / 1 / 2;
  sdf 6d20a03b = the spec's): 61 PASS x3 (784 cycles = 23 aclk/call, = d2); 49 PASS x3 (700 = 20 aclk/call = 3360 ns,
  1.176 vs its s1); 45 PASS x3 (700 cycles = 20 aclk/call); 41 FAIL (12/14 answers right); 33 FAIL (X on the answer bus).
  **So s1's body line needs 42-45 elements (the farm's ladder left it at 62).**
- Answer, per line need: 33 (s4) / 42-45 (s1) / 49 (s3) / <=65 (s2, not bisected). At 0.277 ns per element (measured:
  62 -> 45 elements took the iteration from 28.086 to 23.371 ns) the 33-49 spread is ~4.4 ns of a 23-28 ns iteration:
  **routing scatter of the critical line's data path is real (16-19 % of an iteration between s4 and s3)**. On top of it, the uniform ladder's resolution cost s1 3 aclk/call
  (23 -> 20) and possibly s2 some. Then Dynamatic's form choice / scatter (x1.15). Evidence: MEASURED on s1 (one route per
  seed, GLS at meas only); s2's own need and the other seeds' per-line edges are NOT measured.
- Estimate if every seed were read at its body line's need (s2 assumed 20-21 aclk/call like s1 / s3): ours 19-21
  aclk/call = 3192-3528 ns, i.e. 1.14-1.26 seed against seed instead of 1.14-1.44, and an extreme-route range of about
  1.03-1.30 instead of 1.03-1.49 (ESTIMATE). That is the method's reading, not a circuit change: no shipped route changes and no delay is shortened
  below what GLS requires on that route.
- Method note for the owner: a per-line edge (trim the dominant line while holding the others at their last passing rung)
  reads usqrt's edge tighter and with less spread than the uniform ladder.

## crc32buf (x2 s1, rung ship = the farm's edge; 1.217 at the table, 1.197 less 36 ns/call) -- MEASURED (GLS hops)
Route: rebuilt seed 1 (sdf f105b66c = spec), rung ship (fasm a8dade88 = val_edge_a2/15 rows.tsv: s1's ke failed with an X,
so s1's edge is its shipped route); GLS at the judge's corner, ANNOTATE_DONE, 0 SDF warnings. Vector: call 8 alone
(len 128, buf = 0, 1, 2, ...), vec/crc32buf_c8.hex; GLS latmin 194 aclk = the farm's s1 call 8.
Kernel window 2282.5 ns (both runs) = 128 trips x 17.63 + 25 ns entry / exit; the bench adds 45.5 ns (36 + 9.5 round-up).
Dynamatic: 2 cycles per trip (dynamatic_est.py, dyn/crc32buf_x2.est.txt: cycles = 3 + 2 x trips, residual 0; the farm's
2662 cycles over the 12 calls agree) x its edge: s1 9.175 ns (18.35 per trip), mean of 4 seeds 7.85 ns (15.70 per trip).
**Steady trip 17.634 ns** (every trip of the call identical; 43.03 -> 60.67 ns, rawhops_c0.txt): ours / Dynamatic per trip
**0.96 against s1's Dynamatic route, 1.12 against its 4-seed mean**.
| hop kind | ns | what (cycle order) |
|---|---|---|
| compute | 2.11 | uxori0: crc ^ buf[i] -> the table index (join + 5-element line) |
| memory port (crc_32_tab) | 7.46 | uload1 station 0.39 + port logic 0.54 + DSETUP 1.54 (5 el.) + RAM clock buffer 0.30 + DCO 3.20 (11 el.) + RAM-half ack join 0.53 + station done 0.50 + station hold 0.47; one accessor: no arbiter, no host-slot phase on the chain |
| link | 1.40 | n_dataResult_9 (the table word; control LUT + its ack line) |
| link + fork (falls) | 1.68 + 0.34 | the station's hold releases the index operand: n16__1 falls (control LUT 0.76 + ack line 0.92), fork4 (crc's 2-way fork) falls |
| link | 1.94 | mux2's select pipe n17__2, stage 1 rises (5-element request line): it may pass the next select only once mux2's output fork has returned |
| merge/mux | 2.31 | mux2 (the crc mux: join + 6-element line) |
| link | 0.40 | n16__1 rises (next index operand) |
Per trip: memory 7.46 (42 %), links 5.42 (31 %), mux 2.31 (13 %), compute 2.11 (12 %), fork 0.34 (2 %); falls 2.02 ns.
**Mechanism (MEASURED):** the kernel's SHAPE: the loop-carried crc indexes the table, so ONE port access per trip is on the
recurrence (as in Dynamatic, whose 2 cycles per trip are that load). Around it the four-phase handshake of the crc mux
closes the cycle: the load station releases its index operand only when its data link has taken the word (bdc/mem.py
`hold`), and mux2's next token waits for mux2's output fork to return (n16__1 fall + fork4 fall 2.02 ns, then the select
pipe's stage line 1.94 ns). The data recurrence proper (table word -> xori1 -> cond_br6 -> the 2-stage back-edge pipe
falseResult_11 -> mux2's data input) arrives 1.1 ns before the select (evs: n_falseResult_11_req 54.72, n17__2_req
55.85 ns), so two cycles are within ~1 ns of each other.
**ffm, from the netlist:** of the cycle's links / mux, n16__1, n_dataResult_9 (bare links) and mux2 get RFAST / FASTFALL
(ffm/crc32buf.diff.txt: 8 links + 4 muxes in the emit; in the routed ffm kernel 7 + 4, n16__0 being a 2-stage pipe there); n17__2 is a 2-stage pipe (no RFAST). On the cycle n_dataResult_9 and
mux2 are crossed rising, and n16__1's fall runs through its control LUT and ack line, not its request line: **ffm
shortens 0 ns of the traced trip** (ESTIMATE: no gain beyond routing scatter).
**ffm, MEASURED on one route (not seed-pinned):** s1 rebuilt with ffm.patch (keep/rebuild_ffm.sh; nextpnr
8eb763d9512916cd; sdf 57b8da72, fasm b4d4afd4; 7 RFAST + 4 FASTFALL in its kernel). Its sizer's round 1 missed the
bench clock (82.2, then 81.2 MHz < 83) and, as the spec's AUTO_PNR_RETRY=1 allows, re-placed on a third seed
(sizer/summary.txt; the routed JSON's seed differs from v30's): **so this is another placement, not an A/B at a pinned
seed.** Call 8 (gls/crc32buf_s1_ffmship; ANNOTATE_DONE, 0 SDF warnings; same odata): **window 2308.7 ns vs 2282.5 (+1.1 %),
latmin 196 vs 194; trips alternate 17.576 / 18.080 ns (mean 17.83) vs a steady 17.634.** The walk there takes another
cycle, two trips long (two tokens, 35.66 ns): loop control (cond_br7 -> control_merge0 -> select pipe n17__0) -> the
index mux mux0 -> the buf[i] load (port 5.9 ns) -> xori0 -> the table load (6.3 ns) -> xori1 -> cond_br6 -> back to the
control fork7 through cond_br6's take of the table word. Its falls (2.22 ns) are a fork-out link (n36__3_folink), fork7,
control_merge0's res link and join: none is an RFAST link or a FASTFALL mux line; umux0, n_falseResult_13 and
n_dataResult_9 (ffm's) are crossed rising. On v30 the same cycle has 1.19 ns of slack per trip (evs: the buf[i] word
n_dataResult reaches xori0 1.185 ns before the crc n16__1; on the ffm route 0.2-0.3 ns, either one last).
So crc32buf's trip has three cycles within ~1.2 ns of each other: the crc mux's return (critical on v30), the data
recurrence (1.1 ns behind) and the loop control + buf[i] load cycle (1.19 ns behind). ffm reaches none of them.
**What would remove it (HYPOTHESIS / ESTIMATE):**
- F3 a latch on a load's address operand (the load-side counterpart of BDC_STORE_OPLINK): the index operand released when
  the latch closes, so mux2 / fork4 return during the port access. The trip then falls to the data recurrence: ESTIMATE
  -0.8 to -1.1 ns per trip (5-6 %), since the data path through the 2-stage back-edge pipe is only ~1.1 ns shorter and
  the loop control + buf[i] load cycle only 1.19 ns (either then decides).
- The port's matched lines (DSETUP 1.54 + DCO 3.20) and the compute line must stay; the port's non-delay part is 2.7 ns.
Nothing found here that is large: ours is within Dynamatic's own seed scatter on this kernel.
**The range 0.983-1.470 is mostly Dynamatic's scatter:** Dynamatic's 4 edges are 9.175 / 7.740 / 6.935 / 7.560 ns (32 %
spread: s1 is slow); ours per trip (farm, the 256-trip calls) 17.6 / 19.6 / 17.7 / 20.1 ns (14 %). 0.983 = ours s1 against
Dynamatic s1; 1.470 = ours s4 against Dynamatic s3 (percall2.txt).
Not shown: other seeds by GLS; ffm at a pinned seed (the flow re-placed it) or at its edge; trips with len < 2 (calls 1, 4, 7, 10).

## crcu8 (u4 s1, rung d4; 1.230 at the table, "ours at a floor"; 0.492 less 36 ns/call) -- MEASURED (GLS)
Route: rebuilt seed 1 (sdf 1a3a305f = spec), rung d4 (fasm 39f76169 = val_edge_b1/26 rows.tsv); GLS at the judge's
corner, ANNOTATE_DONE, 0 SDF warnings; all 12 calls (kernels/crcu8/vec.hex), latmin 5 aclk on every call = the farm's;
odata = vec.exp on all 12.
**The floor.** The farm's ladder for s1 ends at d4 = all1 (ladder.txt: every trimmable line at 1 element: the fused body
uselect7 5 -> 1, the muxes, links, ucmpi4), every rung down to it passes (EDGE-AT-FLOOR, no failing rung: the lines are
not what limits this route), and latmin stays 5 aclk = 60 ns per call from d1 on (ship / ke: 6 aclk). GLS kernel window
at d4: **18.47 ns per call** (11 of 12 calls; call 0 18.18), against Dynamatic's 6 cycles x 7.77 ns (s1 edge) = 46.6 ns
(4-seed mean 6 x 8.13 = 48.8 ns): **the kernel is 2.5-2.6x FASTER than Dynamatic (0.38-0.40)**. The bench reads 60 ns:
3 host cycles of fixed cost (36 ns: S_ISSUE's cycle + the 2-flop o_req synchronizer, research/tools/headline38/table38.py)
plus the window rounded up to the 12 ns aclk grid (36 + 18.5 -> 60). So the floor is the bench's quantization: any
window from ~12 to ~24 ns reads 5 aclk; reaching 4 aclk needs a window under ~12 ns.
The window (call 1, 40 hops): links 6.00 ns (33 %), compute 5.55 (30 %: the fused 4-trip body uselect7 at ONE element,
1.2 / 1.6 ns per pass + its fork-out join), merge/mux 3.29 (18 %: control_merge0 entry 1.56, mux1 1.73), fork 2.23
(12 %: fork7 of the body's constant operand, both edges), steer 0.97, the constant's source 0.44. Two iterations of the
u4 body (8 trips), ~9.6 ns each, all handshake: the body line is one element.
**Mechanism: the bench's per-call cost (valslow's M5), MEASURED:** 41.5 of the 60 ns per call (69 %) is the bench (36 ns
fixed + 5.5 ns round-up); Dynamatic's figure (cycles x period) carries no counterpart. Ratio 1.23 at the table -> 0.49
less 36 ns -> 0.38-0.40 on the exact kernel window.
**Change:** none in the circuit (nothing to gain: its lines are at 1 element). M5 is the owner's measurement question
(report the kernel window, or charge Dynamatic's bench its I/O too). ESTIMATE if the window were reported: 0.38-0.40.
No delay is shortened by anything proposed here.
Not shown: other seeds by GLS (farm: latmin 5 on every call of s1-s4, all EDGE-AT-FLOOR at d4-d8).

## General (across the four, and against valslow's M1-M7)
- **ffm does not touch the traced cycles of ns_search or crc32buf.** On both, every link and mux on the critical cycle is
  crossed RISING, and the few falls on the cycle are control LUTs, C-element joins and ack (DACK) lines, which RFAST /
  FASTFALL (request-line / mux-line falls) do not change. M4 (valslow: link falls 3.5-5.3 ns per trip on test_memory_10 /
  18) is therefore kernel-specific: it shows where a trip's return to zero is on the cycle (the store's operand hold, M3),
  not on load-only loops whose returns overlap the next rise. ESTIMATE for ffm on these two: 0 beyond routing scatter.
  MEASURED on ns_search s1 (ffm.patch built and routed, ship vs v30 ship, one seed): +0.8 % window, inner trip
  37.32 vs 36.76 ns, the same five fall cells on the chain. On crc32buf's ffm route (re-placed on another seed after a
  bench-clock miss, so not pinned): +1.1 % window; the walk moved to a co-critical cycle whose falls are again fork,
  fork-out-link and merge-link returns, not ffm's lines.
- **M1 (port cost) is on both memory cycles, smaller than on the test_memory kernels:** 9.1 ns per access on ns_search
  (2-load tree port with the host slot: arbiter 0.8 + host phase 0.8 + acks 0.5 on the chain), 7.5 ns on crc32buf (one
  accessor: no arbiter / host phase on the chain); of each, the RAM's matched lines are 4.0 / 4.7 ns (DSETUP + DCO). The
  port's return to zero is off both cycles.
- **New mechanism (ns_search, MEASURED): an early-exit test on a loaded value steers the loop index (M8).** Like M7
  (if/else on a loaded value, countnegative), the next index waits for this trip's load and compare: a trip is the sum of
  all its stage latencies. Fix family: speculate the index past the test (F1, formal first).
- **New mechanism (usqrt, MEASURED): the fused-body stage handshake (M9).** When a loop's whole body is one fused region
  (trip fusion), the line (~ Dynamatic's period for the same work) is paid once per iteration plus ~7-8.4 ns of
  four-phase handshake (its own stage cycle and the data ring are within 0.5 ns). Amortize by a larger body (x8, u8m).
- **New, about the measurement (usqrt, MEASURED on s1): the uniform edge ladder's resolution (M10).** The ladder moves
  every line by N at once and stops at the first rung that fails; when a short line fails first, the dominant line keeps
  slack. On usqrt s1 (and possibly s2, whose first failing rung also moves short lines) that is 17 elements of the body
  line, 1.35 -> 1.18 at the table. On s3 / s4 the first failing rung moves only the body line, so no slack there. Owner's
  choice: a per-line edge (trim the dominant line with the others held) would read the edge closer to the judge's need.
- **M5 (the bench's 36 ns + round-up per call) decides crcu8 entirely** (ours 2.5x faster on the kernel window) and is
  17 % of usqrt's per-call time (47 of 276 ns); it is < 2 % on ns_search and crc32buf (long calls).
- No change named here shortens a matched delay: the compute lines, the RAM's DSETUP / DCO and the hold-side ack lines
  stay as the rule sizes them; F1-F4 change structure (speculation, ring membership, an operand latch, unroll factor).

## What is NOT shown
- One route per kernel (seed 1) was simulated; the farm's 4-seed spreads are quoted beside each number (percall2.txt):
  ns_search s1-s4 edges 165.1 / 154.6 / 154.7 / 166.2 us (the same per-call shape on every seed); usqrt 23 / 24 / 21 / 19
  aclk per call; crc32buf per trip 17.6 / 19.6 / 17.7 / 20.1 ns; crcu8 5 aclk per call on every seed.
- Every ESTIMATE is arithmetic on measured hops, not a rebuilt circuit: no fix was built, sized, routed or simulated
  (the ffm routes are ffm.patch as filed, one seed, compared ship against ship: not ffm's edge, not its 4-seed A/B).
- F1 (speculative index past an early exit) changes a control premise and issues loads the C does not: formal first.
- Dynamatic's per-trip cycles come from dynamatic_est.py's cycle model (its per-call sums equal the farm's routed
  Dynamatic cycles), not from a trace of Dynamatic's routed circuit; its period is the farm's GLS edge.
- usqrt's per-line edge: s1 only, to 4 elements (fails 41, passes 45); s2's own need not bisected. The USELECT7=45 rung
  is judged exactly as a farm rung (meas, META 0 / 1 / 2) and is the edge's kind of number, not a shipped route.
- The GLS is the fid model at the edge judge's corner, not silicon.

