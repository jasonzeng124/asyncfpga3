# trace38: why ours is slower on varshift, fold64, quadrec, countloop, collatz64 (helper report, 2026-12-22)

Mechanism names: M1-M7 valslow, M8-M10 valslow2, M11 trace37; nothing new needed a name: the main finding is M9 (the
fused body stage's handshake) at a size and spread not measured before. Order: by the table's gap (table_v30s, 12:38 UTC:
fold64 is now 1.670 on 4 / 4 routes).

## STATE (16:05 UTC)
- Done: worktree $WD/wt at 87c23e78fd (+ build/frontend copied from /tmp/bot/repo/build/frontend: identical to
  cloud/fixtures/frontend for the five kernels); toolchain.sh OK (nextpnr 8eb763d9512916cd, TC=$SHARED/research_tc/
  npnr_a18; toolchain.txt). Farm edge tasks fetched (git archive origin/claude/cluster): all 4 seeds of varshift, quadrec,
  countloop; fold64 s2-s4 (comp3/1-3); every kernel's s1 ladder + rungs (farm/s1all, for the census).
- varshift s1 DONE (rebuild sdf fef36f96 = spec, rung d3 fasm d048442b = farm, GLS annotate DONE / 0 SDF warnings;
  trace, hops, kinds, fits, ring edges, per-line judge of UXORI15 with a failing control at 12 and 8).
- quadrec s1 DONE (sdf a56eb8f1 = spec, rung d1 fasm 25a54f9d = farm, GLS DONE / 0 warnings; per-line UADDI8 16, 8 PASS).
- countloop s1 DONE (sdf 254909f6 = spec, rung d5 fasm e75cba84 = farm, GLS DONE / 0 warnings). Per-line UXORI3 = 5 and 3
  both PASS (bench 2052 vs 2184 at d5; perline.log).
- collatz64: SHIP rung traced on a PARTIAL dump (ship fasm 890273f5 = the local edge's ship row; annotate DONE / 0
  warnings; vectors 0-7 complete). The GLS (keep/c64trace.sh, pid 3408418) is still running; when it ends, c64trace runs
  keep/analyze38.sh collatz64 ship 16 uori6 by itself (-> keep/out/collatz64.*, trace.log).
- fold64: NOT traced. Its INPLACE rebuild (board_rebuild.sh pid 2571740, nice 16, sizer) is still running;
  keep/chain_f.sh (3456778) runs trace_one on it when it lands with sdf MATCH, and keep/post38.sh (3003146) then runs
  analyze38 fold64 d4 4 uxori7 18.260 (its call 4 / region choice is from the farm d4 rung; check it on the dump).
- Census (task 4) DONE: keep/ringscan.py + keep/dynest_all.sh on all 38 kernels (keep/out/ringscan.txt).
- Next (successor): when fold64's and collatz64's analyses land (trace.log), write their measured hop splits into
  sec_fold64.md / sec_collatz64.md as for quadrec, then keep/finalize.sh (assembles REPORT.md from sec_*.md, copies
  logs/outputs, rewrites keep/MANIFEST.txt). Kill nothing of others'; the four PIDs above are mine.

## Summary
| kernel (form, s1 rung) | table (4 seeds; same-seed s1-s4) | less 36 ns/call | GLS s1: bench / kernel window | steady iteration (4 trips; p8: 8 steps), ours vs Dynamatic | what costs the difference | evidence | M |
|---|---|---|---|---|---|---|---|
| varshift (x4, d3) | 1.725 (1.702 1.554 1.785 1.882) | 1.536 | 1.702 / 1.461 | 24.26 vs 1.043 x 12.155 = 12.68 ns (1.91) | the one fused body stage's own four-phase cycle: its line (12.84 ns, ~ Dynamatic's whole period) + 11.42 ns of handshake (47 %); the bench 444 ns (14 %); at the edge rung the body line still passes the meas judge 29 elements shorter (8.7 ns / iteration; fails at 12) | MEASURED (hops, 63 equal intervals; per-line judge with a failing control) | M9, M10, M5, M11 |
| fold64 (x4, d4) | 1.670 (1.626 1.512 1.782 1.789) | 1.529 | not traced (rebuild in its sizer) | farm fit (s2-s4) 38.68 vs 1.016 x 18.26 = 18.55 ns (2.09) | the main loop is the whole gap (+1731 ns, calls and remainder trips are faster than Dynamatic's); ESTIMATE M9 with an 81-element (24 ns) body line, longer than Dynamatic's whole period, whose edge is 0.545 of its STA (the lowest of 38: likely M10-type slack) | farm fits, emitter scan; ESTIMATE / HYPOTHESIS | M9?, M10? |
| quadrec (x4, d1) | 1.641 (1.716 1.612 1.639 1.604) | 1.416 | 1.716 / 1.415 | 19.50 vs 1.028 x 11.070 = 11.38 ns (1.71) | the same one-stage cycle, the output latch a fork-out link: line 9.32 ns (0.84 of Dynamatic's period) + 10.19 ns of handshake (52 %); the bench 463 ns (18 %); looping calls start at the bench's request fall (+20.4 ns) + 13.8 ns of entry return to zero | MEASURED (hops, 62 equal intervals) | M9, M5, M11 |
| countloop (x4, d5) | 1.560 (1.547 1.518 1.532 1.643) | 1.303 | 1.547 / 1.226 | 14.10 vs 1.042 x 9.475 = 9.87 ns (1.43) | a 3.45 ns line + 10.65 ns of handshake (76 %): the s steer's return waits for the loop test's 7-way fork to collect its acks and for that fork-out link's request to fall through its line (M6, 1.65 ns); the bench 453 ns (21 %); looping calls start at the bench's request fall + ~20 ns of entry return | MEASURED (hops, 62 equal intervals) | M9 family, M6 (fofall applies), M5, M11 |
| collatz64 (p8, SHIP rung; edge d3) | 1.453 (1.485 1.446 1.510 1.375) | 1.408 | partial dump (43 us) | 42.41 vs 1.000 x 25.175 = 25.18 ns at ship (1.68; ~1.51 at d3, ESTIMATE) | one 115-op region per 8 steps: line 29.36 ns (1.17x Dynamatic's whole period) + 13.0 ns of the loop's control ring (test -> exit steer -> control merge -> mux select -> mux), almost all rises | MEASURED at ship (hops, 474 equal intervals); edge ESTIMATE | M9 family (control ring), M10-type? |
Same-seed ratios: ours / Dynamatic at the edge per seed (keep/percall38.txt; fold64 and collatz64 from ours_v30.tsv /
dyn_v30s.tsv rows). Dynamatic's per-iteration cycles: dynamatic_est.py on the form-matched fixture (dyn/, dynall/).

## Prior analyses (paths under research/data/)
- tripfuse/README.md L8-11: at v26 all five were "above 1.5x" (varshift 2.54, collatz64 2.50, quadrec 1.91, fold64 1.81,
  countloop 1.52) and were filed as "the per-token handshake floor"; a K = 1 single-stage test on collatz gained 2 %
  "because the one stage's own four-phase handshake (~7.4 ns) replaced about as much overhead as fusion removed". Trip
  fusion then took varshift to 0.69 of v28 and quadrec to 0.80, while countloop LOST (1.225 of v28, L323-324).
- validation/trace/valslow2/REPORT.md L298-305: M9 named on usqrt (one fused body region: the line, ~ Dynamatic's period,
  + 7-8.4 ns of four-phase handshake per iteration; "amortize by a larger body, x8, u8m") and M10 (usqrt s1: the uniform
  ladder left 17 elements on the body line, 1.35 -> 1.18 with a per-line edge).
- trace37 (twoloops x4): 4-trip iteration rings at 15.22 / 12.05 ns vs Dynamatic's 9.64 (MEASURED).
- pred8v29/README.md L52-58: collatz64's K = 8 body at caps 128 is one region (43 -> 10 links); at caps 64 it was cut
  into 6 regions and gained nothing.
- No GLS hop trace of varshift, quadrec, fold64, countloop or collatz64 existed before this report.

## Method (trace37's, scripts reused unchanged but for paths; every routed number below)
Rebuild: keep/rebuild.sh = research/tools/suite/board_rebuild.sh on the spec column of ours_v30.tsv (INPLACE sizer, the
spec's ENV), lane worktree on /tmp (BQ_RUNS), sdf md5 must equal the spec's SDF= (rebuild.log). Edge rung: keep/mkedge.sh =
research/tools/ouredge/mkrung.sh with the farm task's rungs/<edge>.txt; trimmed fasm md5 must equal the farm's rows.tsv
(rung.log). fold64 s1's edge was a local rerun with no rung files: keep/rungfile.py rebuilds a rung file from the
ladder.txt line + the spec's trims (byte-identical to the farm's own rung files on 16 farm tasks; the fasm md5 is the
proof). GLS: keep/meas_dump.sh = fullstack dump at margin_gate's `meas` corner (the farm's OE_CORNER default), netlist from
the rung's bit, prjxray delays, GLS_MODEL=fid, NRUNS=2; must print annotate DONE with 0 SDF warnings. Trace:
calltrace.py / rawhops.py (fid: every hop exact, slack 0); kinds.py = split by hop kind; marks.py = every rise of one
net (steady intervals); edges.py = edge times of named nets; settle.py = when a channel's data last moved before its
request. Kernel window = req_core rise -> core_o_req rise; bench latency = latmin x 12 ns. Per-line judge
(keep/perline.sh): the edge rung with ONE line changed, mkrung + margin_gate at meas (same judge as the farm's).
Dynamatic: per-call cycles from research/tools/suite/dynamatic_est.py on the form-matched fixture (x4 =
cloud/fixtures/frontend_u4, p8 = frontend_p8, x2 = build/frontend; keep/dynest_first.py searches it first); per-call
sums = dyn_v30s.tsv's cycles (152 / 139 / 139 / 149 / 559); period = dyn_v30s.tsv's edge_ps for the same seed.
Fits (keep/fit38.py): time per call = c0 + a x main iterations (n // 4) + b x remainder trips (n % 4), trip counts from
the C semantics on the bench vectors; ours = farm edge latmin x 12 less 36 (4-seed mean), Dynamatic = its cycles x edge.
Toolchain: TC=$SHARED/research_tc/npnr_a18, toolchain.sh OK, nextpnr 8eb763d9512916cd (toolchain.txt) for every route.

## varshift (x4 s1, rung d3; table 1.725, same-seed range 1.554-1.882; less 36 ns/call 1.536) -- MEASURED (GLS hops)
Shape: acc = (acc << (k & 7)) ^ (v >> k) ^ (acc >>s (31 - k)) ^ i, k = acc >> 27; x4 form: a main loop of 4 trips per
iteration whose whole body (47 ops, 4 rounds) is ONE fused region uxori15 (43-element line at d3; 46 at ship), + a
remainder loop (uaddi7, one round). No memory. 10 calls (n = 0, 1, 6, 256, 12, 40, 3, 77, 0, 2).
Route: sdf fef36f96 = spec, edge rung d3 fasm d048442b = farm (rebuild.log, rung.log); GLS annotate DONE, 0 SDF
warnings; bench latmin per call = the farm's d3 run (3144 ns).
GLS s1: kernel windows sum 2699.9 ns vs Dynamatic 152 cyc x 12.155 = 1847.6: **1.461 on the kernel window**, 1.702 at
the bench (the bench adds 38.6-50.0 ns per call, 444 ns in all = M5, 14 % of ours). Fit of the 10 windows (keep/fit38.py,
max residual 9 ns): 13.4 ns/call + 24.31 / main iteration + 23.04 / remainder trip; Dynamatic (x 12.155, its fit):
47.3 + 12.68 + 16.02. Excess at s1: main iterations 97 x 11.63 = +1128 ns, remainder trips 9 x 7.0 = +63, per call
10 x -33.9 = -339 (ours faster there) = +852 = the window's excess.
**Steady main iteration: 24.262 ns, all 63 intervals of the n = 256 call equal** (marks of n60__2_req) vs Dynamatic's
1.0 cycle x 12.155 (1.043 by its fit): **1.996x**. One iteration, hop by hop (out/varshift.main_iter_hops.txt):
| part of the iteration (A = ulink_n60__2 stage 1, the region's last-arriving operand; B = the loop-back steer's link) | rise ns | fall ns |
|---|---|---|
| uxori15 join (C-element tree of its 7 operands) | 1.41 | 1.41 |
| uxori15 line (43 el. rising; FASTFALL: 1 el. falling) | 12.84 | 0.91 |
| ucond_br16 (the acc steer): join + steer | 1.17 | 1.17 |
| B = ulink_n_trueResult_24 stage 0: latch control + its DACK element | 1.29 | 1.29 |
| ucond_br16 ack back -> A's latch control | 1.38 | 1.38 |
| total | 18.09 | 6.17 |
By kind: compute 16.57 (line 12.84 + its join 1.41 rising, 2.32 falling), links 4.61, steers 3.09; no mux, fork,
counter or control merge on the cycle; **falls 6.17 ns (25 %)**.
Mechanism (MEASURED): the iteration is the LOCAL four-phase cycle of the one fused body stage between its input latch
(A) and the loop-back steer's link (B): A rises -> join -> line -> steer -> B latches -> B acks -> A releases ->
the join, line, steer and B's request return to zero -> B's ack falls -> A may take the next token. The loop-carried
value's own trip round its ring (B -> umux1 -> ulink_n57 -> the join) completes inside it, 0.58 ns before A
(out/varshift.ring_edges.txt). Dynamatic's x4 iteration is ONE clock: the same four rounds as one combinational path
between registers, its valid/ready logic in parallel with the data, no completion handshake and no return to zero.
Its whole period (12.155 ns) is 0.95x our body line alone (12.84); **the other 11.42 ns per iteration (47 %) is the
stage's handshake, which Dynamatic does not pay**: join 2.82, steer 2.34 (+ its ack 0.75), latch controls 4.61 and
the line's fast fall 0.91, both phases. This is valslow2's M9 (fused-body stage handshake), here 11.4 ns per
iteration (usqrt's was 8.4).
Also MEASURED, about the measurement (M10 kind): on the edge rung the body line keeps slack. The region's output data
(n139_data, 32 bits) last moves 2.45 ns (min over 192 iterations, both runs) / 7.91 ns (median) before the region's
request reaches the steer (keep/settle.py, out/varshift.settle_uxori15.txt). The ladder moves every line together,
so its first failure (d4: UXORI15 42 with 30 other lines one element shorter) need not be this line's. Per-line
judge (UXORI15 alone below d3, keep/perline.sh, perline.log): at META 0, UXORI15 = 43 (= d3's fasm
d048442b) / 36 / 24 / 16 PASS 10/10 (bench sums 3144 / 2916 / 2628 / 2400 ns), **12 and 8 FAIL 9/10** (batch 7, x = 0xdeadbeef n = 77,
returns a wrong value, e.g. 420ed889 for 4206c889 at 12: the negative control, the judge does fail on this line);
14 PASSES 10/10 (2376 ns; 13 untested): the lowest passing value at META 0 is 14, 29 elements (~8.7 ns
per iteration) below the edge rung's 43 (14 PASSES 10/10 at META 1 and 2 as well, as edge_task.sh confirms an edge). Each element off the line comes off every main
iteration (3144 -> 2400 ns: 744 ns = 97 main iterations x 7.7 ns for 27 elements, 0.28 ns per element against 0.30 in
the hop list; the bench rounds each call up to 12 ns): the whole line is on the iteration's cycle, MEASURED.
So at the farm's edge rung the body line still has 29 elements (~8.7 ns per iteration) above where the meas judge
fails on it: the ladder's first failure (d4) is some other line's. With only UXORI15 at 14 the bench sum is 2376 ns,
1.286x Dynamatic's 1847.6 (kernel window ~1932 vs 1847.6 if the 768 ns all come off the window, ESTIMATE). This is
a measurement of the edge METRIC (M10: the uniform ladder leaves per-line slack), not a delay to ship: a meas-corner
judge says nothing about PVT, and the sizer's guardbanded length is what ships.
Remainder loop: steady trip 17.42 ns (vs 1.3 cyc x 12.155 = 16.0: 1.09x; out/varshift.rem_trip_kinds.txt): links 8.19,
compute 3.59 (one round), steer 2.33, fork 1.83, mux 1.48 -- the counted-loop ring floor, small here (9 trips). Its first
loop-back waits for the remainder loop's entry token to return to zero along the whole entry chain (~20 ns of falls
through two control merges, umux10/13, ucmpi3/4; out/varshift.m11.txt); in the calls with remainder trips only
(n = 3, 2) that return starts with the bench's request fall at +28.5-28.7 ns (M11).
Changes (task 3; none shortens a matched delay):
- x8 (u8m campaign, pending): the x8 emission of varshift (keep/emitx8.sh, scan_x8/) has ONE body region of 95 ops (x4:
  47), so the stage handshake is paid once per 8 trips. ESTIMATE from the measured hops: 2 x 12.84 + 11.42 = 37.1 ns
  per 8 trips vs 2 x 24.26 = 48.5 now (-23.5 % on the main loop); window ~ 134 + 47 x 37.1 + 21 x 23.04 = 2362 ns vs
  2700 (-12.5 %). The farm's u8m edges (ours_u8m.tsv, same seeds): 3072 / 2892 / 2988 / 2928 vs 3144 / 3084 / 3336 / 3252
  (-2.3 / -6.2 / -10.4 / -10.0 %). Dynamatic's x8 is slower than its x4 (table_u8ms: 2672 vs 1857), so form-matched
  u8m reads 1.112 for varshift.
- A two-phase or decoupled latch controller on A and B (no return to zero on the iteration): the local cycle would
  lose its 6.17 ns of falls, but the forward ring is right behind it. Its rises in one steady iteration
  (out/varshift.ring_edges.txt, MEASURED): joined -> region out +12.84 -> steer out (B in) +1.17 -> B out (2 pipe
  stages) +3.33 -> umux1 out +2.20 (it waits for its ctl n65__2, +1.21 after it) -> n57 out +2.73 -> join +1.41 =
  23.69 ns, against the 24.26 ns period (n57 arrives at +22.28, A = n60__2 at +22.85, and A's +1.41 to the join makes the 24.26). Part of those hops wait on
  their own return to zero, so without it the ring would be ~20-22 ns: ESTIMATE -10 to -18 % per iteration. Even
  then the loop-carried value crosses three latches, a mux, a join and a steer (~9-11 ns) that Dynamatic's one
  register does not have. cells/rtl change: the owner's call. HYPOTHESIS, not built.
- Splitting the body into two regions with a link between: each stage's local cycle shortens, but the loop-carried
  value still crosses both lines and one more latch per iteration: the forward ring (23.7 ns above) gets longer, so
  ~0 at best. Not a knob.
- ffm, M3 / storeonly, divack, fofall, ifconv, prefetch / exitmerge: none touches this cycle (no memory, no division,
  no select; no fork-out link on the ring, and the ring's one mux is off the binding local cycle; the ring is umux1 -> ulink_n57 -> uxori15 -> ucond_br16 -> the pipe
  ulink_n_trueResult_24, keep/ringscan.py RINGSCAN_V=varshift). ffm is a no-op here by construction (no memory port: links and muxes already fall fast).

## fold64 (x4 s1, rung d4; table 1.670, same-seed range 1.512-1.789; less 36 ns/call 1.529) -- MEASURED (GLS at d4; written up by research 2026-12-22 18:43 UTC from the helper's outputs)
Shape: two loop-carried 64-bit values: acc = acc + (x ^ (acc << 7)); if (acc < x) acc += x >> 3; x ^= x >> 11; n = v & 255
trips. x4 form: the acc body is ONE fused region uxori7 (34 ops: 4 rounds incl. the select; 81 elements at d4, 90
shipped), the x body a second region uxori1, both on acc's ring (umux1; 25 instances, fork-out links n115 / n117, pipes);
+ a remainder loop. No memory. 10 calls (n = 0, 1, 255, 0, 3, 16, 64, 5, 10, 2).
Farm (s2-s4: comp3/1-3; s1's edge is a local rerun without per-call files; keep/fit_fold64.txt): 34.2 ns/call + 38.68 /
main iteration + 20.65 / remainder trip vs Dynamatic (x 18.26) 67.0 + 18.55 + 22.80: the main loop is 2.09x (the whole
gap: call 2, n = 255, is 2532 vs 1296 ns), remainder trips and calls are faster than Dynamatic's. Dynamatic: 1.016
cycles per main iteration (dyn/fold64_u4.est.txt). Census ESTIMATE (varshift's constants): 0.2986 x 81 + 11.4 = 35.6 ns
vs the fit's 38.68.
Where the excess is (fits x 86 main iterations, 12 remainder trips, 10 calls): main 86 x 20.13 = +1731 ns, remainder
12 x -2.15 = -26, per call 10 x -32.8 = -328: +1377 ns against the s1 excess 1230 (4128 less 360 vs 2538.1).
PREDICTION (14:18 UTC, before the trace): the main iteration is uxori7's local four-phase cycle (81-element line, ~24 ns)
with its fork-out links (n115 / n117) as the output latch, ~14 ns of handshake on the 38.7 ns iteration; if instead the
ring through uxori1 and the pipes binds, the trace shows hops of uxori1 / n53 / n83 inside the iteration.
Route: INPLACE rebuild sdf 5c7e9768 = spec (MATCH, rebuild.log 16:17Z), rung d4 fasm 0adfa88f = farm (MATCH,
rung.log); GLS annotate DONE, 0 SDF warnings (out/fold64_s1_d4.annotate.txt); run-2 windows equal run-1.
GLS s1 (out/fold64_s1_d4.windows.txt): kernel windows 3666.3 ns vs Dynamatic 139 cyc x 18.260 = 2538.1: **1.444 on the
window**, 1.626 at the bench (bench adds 39.9-55.6 ns per call, 462 ns = 11 % of ours: M5). GLS fit (keep/
fit_fold64_gls.txt): 20.6 ns/call + 37.10 / main iteration + 22.52 / remainder trip vs Dynamatic 67.0 + 18.55 + 22.80:
the main loop is the whole gap (call 2, n = 255: window 2423.5 vs 1296.5 ns); remainder trips are level and calls are
faster than Dynamatic's.
**Steady main iteration: 37.189 ns, 62 equal intervals of call 4 (vector 2, n = 255)** (out/fold64.marks_c4.txt,
uxori7.joined) vs Dynamatic's 1.016 x 18.26 = 18.55: **2.00x**. One iteration, by kind (out/fold64.main_iter_hops.txt,
97 hops; _kinds.txt):
| part of the iteration | rise ns | fall ns |
|---|---|---|
| uxori7 (join + 81-element line at d4; the line alone 26.12) | 26.68 | - |
| uxori1 (the x body region) | 1.99 | - |
| uxori7_fo (the region's fork-out) | 0.55 | - |
| ulink_n83__3 / ulink_n83__1 (acc's ring links) | 2.38 | 1.90 |
| ulink_n117_folink (the output latch: fork-out link) | 1.75 | - |
| ulink_n53__1 (x's link) | 1.21 | - |
| ufork19 | - | 0.73 |
| total | 34.56 | 2.63 |
By kind: compute 29.21 (78.5 %), links 7.25, fork 0.73; falls 2.63 ns only (7 %).
Mechanism (MEASURED; the PREDICTION's first branch held -- uxori7's own cycle with the fork-out link n117 as output
latch, and uxori1 / n53 inside the same iteration): the same one-region M9 cycle as varshift / quadrec, but here it is
LINE-BOUND: **26.12 ns of line (1.43x Dynamatic's whole period) + ~11 ns of handshake (30 %)**, almost all of it
rising. The handshake share is the smallest of the four traced x4 kernels (varshift 47 %, quadrec 52 %, countloop
76 %); what makes fold64 2.00x is the line: 4 rounds of a 64-bit add / xor / shift / compare / select per iteration
sized as one region, against Dynamatic's clock that runs the same 4 rounds in 18.26 ns.
M11 (out/fold64.m11.txt): 6 of the 10 calls show a falling-edge start on the chain, 4 of them (vectors 2, 5, 6, 8) at
acc's ring link ulink_n83__1 and 2 (vectors 4, 9) at the bench's request link ulink_n1__0 (M11 as in quadrec); the
other 4 report none. Not separated further here.
Two things specific to fold64 (both from tables, not hops): (1) Dynamatic's GLS edge is only 0.545 of its STA period
(dyn_v30s.tsv, 4-seed mean, the lowest of the 38): its vectors leave its worst 64-bit carry paths unexercised and its
clock takes that slack, while our 81-element body line (24 ns at varshift's ns per element) is LONGER than Dynamatic's
whole period (18.26 ns) -- an M10-type asymmetry is likely large here (HYPOTHESIS, and now the larger part of fold64's gap
by the hop split above: the per-line run on UXORI7 would measure it); (2) the x8 campaign does not touch fold64 (ours_u8m.tsv keeps its x4 rows: no x8 spec).
Changes: x8 (no fold64 x8 spec in u8m); fofall: n117_folink is on the binding cycle but on its RISE (1.75 ns; fofall
changes falls): no change expected; a decoupled / two-phase controller: at most the 2.63 ns of falls (7 %); ffm / storeonly / divack / prefetch: no memory, division or store;
ifconv / exitmerge: their scans leave fold64 unchanged.

## quadrec (x4 s1, rung d1; table 1.641, same-seed range 1.604-1.716; less 36 ns/call 1.416) -- MEASURED (GLS hops)
Shape: t = a + (b ^ c) + (d >> 3); a, b, c, d = b, c, d, t: four loop-carried values. x4 form: a main loop of 4 trips
per iteration whose body (16 ops: 4 rounds) is ONE fused region uaddi8 (32 elements at d1, 33 shipped) feeding four
loop-carried rings (umux1-4, ucond_br20-23) through its fork and four fork-out links (n83__0, n88__0, n93__0, n97 --
BDC_FORK_OUT_LINK); + a remainder loop (uaddi11). No memory. 10 calls (n = 0, 1, 4, 256, 5, 3, 64, 2, 0, 33).
Farm, 4 seeds (keep/fit_quadrec.txt, keep/percall38.txt): 31.4 ns/call + 19.43 / main iteration + 23.80 / remainder trip
vs Dynamatic (x its mean edge 11.453) 41.3 + 11.77 + 14.97: the main loop is 1.65x, the remainder 1.59x, per call ours is
faster. Dynamatic: 1.028 cycles per main iteration (dyn/quadrec_u4.est.txt).
Where the excess is (farm fits x the vectors' 90 main iterations, 8 remainder trips, 10 calls): main 90 x 7.66 = +689
ns, remainder 8 x 8.83 = +71, per call 10 x -9.9 = -99: +661 ns of the s1 excess 741 (2280 less 36/call vs 1538.7).
PREDICTION (14:18 UTC, before the trace): the main iteration is uaddi8's local four-phase cycle as varshift's,
its output latch being the four fork-out links (n83__0, n88__0, n93__0, n97) instead of a steer's link: join (C-tree of
its operands) -> 32-element line (~9.6 ns) -> uaddi8_fo fork -> the slowest folink latches -> acks through the fork ->
the operand links release -> return to zero; ~9.9 ns of handshake on the 19.4 ns iteration (the farm fit).
Route: sdf a56eb8f1 = spec (rebuild.log), edge rung d1 fasm 25a54f9d = farm (rung.log); GLS annotate DONE, 0 SDF
warnings; bench latmin per call = the farm's d1 run (6 7 8 110 9 12 32 10 6 20 aclk, 2640 ns).
GLS s1 (out/quadrec_s1_d1.windows.txt): kernel windows 2176.8 ns vs Dynamatic 139 cyc x 11.070 = 1538.7: **1.415 on the
window**, 1.716 at the bench (the bench adds 40.9-55.9 ns per call, 463 ns = 18 % of ours: M5). GLS fit (keep/
fit_quadrec_gls.txt): 19.7 ns/call + 19.70 / main iteration + 25.90 / remainder trip vs Dynamatic (s1) 39.9 + 11.38 +
14.47. Excess: main 90 x 8.32 = +749 ns, remainder 8 x 11.43 = +91, per call 10 x -20.2 = -202: +638 = the window's.
**Steady main iteration: 19.503 ns, 62 equal intervals of the n = 256 call** (out/quadrec.marks_c6.txt, uaddi8.joined)
vs Dynamatic's 1.028 x 11.070 = 11.38: **1.71x**. One iteration, hop by hop (out/quadrec.main_iter_hops.txt; A =
ulink_n64__3, the region's last-arriving operand; the output latch is the fork-out link ulink_n97_folink):
| part of the iteration | rise ns | fall ns |
|---|---|---|
| uaddi8 join (C-element tree) | 1.42 | 1.42 |
| uaddi8 line (32 el. rising; FASTFALL: 1 el. falling) | 9.32 | 0.77 |
| ulink_n97_folink: latch control + its DACK element | 2.00 | 2.00 |
| uaddi8_fo fork (C-element of the 4 folinks' acks) | 0.50 | 0.50 |
| A's latch control (ack -> release, then next request) | 0.79 | 0.79 |
| total | 14.03 | 5.47 |
By kind (out/quadrec.main_iter_kinds.txt): compute 13.92 (incl. the fork's 1.00), links 5.59; no steer, mux or control
merge on the cycle; falls 5.47 ns (28 %).
Mechanism (MEASURED; the PREDICTION above held): M9 again. The iteration is uaddi8's own four-phase cycle between its
operand latch A and its output latch, here a fork-out link (BDC_FORK_OUT_LINK) instead of varshift's steer + pipe, so
the handshake is a little shorter: **9.32 ns of line (0.84 of Dynamatic's period) + 10.19 ns of handshake (52 %)**:
join 2.84, folink control + DACK 4.00, fork 1.00, A 1.58, the line's fast fall 0.77. The four loop-carried values'
rings (folink -> steer -> pipe -> mux -> link -> region) complete inside it.
Also MEASURED, M11: in every looping call the critical chain starts at the bench's request fall (+20.4 ns; first hop
ulink_n1__1's control falling, out/quadrec.m11.txt), then 13.8 ns of the entry token's return to zero (ucmpi0, ucond_br6,
n15__2, ucmpi1, ucond_br17, ucontrol_merge2 and its olink, n73__5, ufork14) before the loop's first iteration;
remainder-only calls (n = 3, 2) wait 19.8 ns after it. ~19 ns per looping call (5 calls, ~95 ns, 4 %) ESTIMATE.
Changes (none shortens a matched delay): x8 (u8m, pending): the x8 body is one 32-op region (emitx8), handshake once per
8 trips: ESTIMATE 2 x 9.32 + 10.19 = 28.8 ns per 8 trips vs 2 x 19.50 = 39.0 (-26 % on the main loop; window ~ 19.7 x 10
+ 44 x 28.8 + 16 x 25.9 = 1878 ns vs 2177, -14 %, if the x8 line is twice the x4's and its remainder trips cost the
x4's); the farm's u8m edges: 2400 / 2532 /
2532 vs 2640 / 2580 / 2568 (-9.1 / -1.9 / -1.4 %; s4 missing). fofall (BDC_FORK_OUT_FASTFALL): the folink on this cycle
falls through its control and DACK element, not through its request line (its line is not on the cycle): no change on
this cycle, MEASURED by absence. ffm / storeonly / divack / prefetch: no memory, division or store; ifconv / exitmerge:
their scans leave quadrec unchanged. A decoupled controller (cells/rtl, owner): removes the 5.47 ns of falls at most.
Per-line judge (keep/perline_q.sh: UADDI8 alone below d1's 32, others at d1, META 0): 16 PASSES 10/10 (bench 2388 vs
2640 ns: -252 ns, ~2.8 ns per main iteration, where 16 elements are ~4.7 ns of line: so another cycle, at ~16.7 ns per
iteration, binds below ~22 elements -- ESTIMATE from the bench sum, not traced); 8 PASSES too (2328 ns; 16 -> 8 takes only 60 ns more, i.e.
~0.7 ns per iteration for 2.3 ns of line: the other cycle binds). No value below 8 was tried, so quadrec's per-line run
has NO failing control: it shows the body line keeps >= 24 of its 32 elements above the meas judge's need at d1, not
where the judge fails.

## countloop (x4 s1, rung d5; table 1.560, same-seed range 1.518-1.643; less 36 ns/call 1.303) -- MEASURED (GLS hops)
Shape: s = (s + i) ^ a, n trips. x4 form: one fused body region uxori3 (11 ops: 4 rounds; 10 elements at d5, 15 shipped)
on a 5-instance ring (umux1 -> ulink_n52 -> uxori3 -> ucond_br15 -> pipe n_trueResult_22), as varshift's; + a remainder
loop. No memory. 10 calls (n = 0, 1, 5, 256, 3, 0, 17, 40, 2, 64).
Farm, 4 seeds (keep/fit_countloop.txt): 30.0 ns/call + 14.38 / main iteration + 20.45 / remainder trip vs Dynamatic (x
9.422) 37.9 + 9.82 + 11.55: main loop 1.46x, remainder 1.77x; Dynamatic 1.042 cycles per main iteration. The census's
1-loop ESTIMATE from varshift's constants, 0.2986 x 10 + 11.4 = 14.39 ns per iteration, equals the farm fit (14.38):
consistent with M9 with a SHORT line (3 ns). The trace below gives 14.10 ns and a handshake of 76 %, but through a
different cycle (the loop test's fork ring, not the region's own stage): the same size of four-phase overhead, not the
same hops.
Where the excess is (farm fits x 95 main iterations, 8 remainder trips, 10 calls): main 95 x 4.56 = +433 ns,
remainder 8 x 8.90 = +71, per call 10 x -7.9 = -79: +425 ns against the s1 excess 412 (1824 vs 1411.8).
PREDICTION (14:18 UTC, before the trace): varshift's cycle with a 10-element line: uxori3 join -> line (~3 ns) ->
ucond_br15 -> the pipe n_trueResult_22's first stage latches -> acks -> the operand link releases -> return to zero;
~11.4 ns of handshake on the ~14.4 ns iteration.
Route: sdf 254909f6 = spec, edge rung d5 fasm e75cba84 = farm; GLS annotate DONE, 0 SDF warnings; bench latmin per call
= the farm's d5 run (2184 ns). (Run 2 of each vector is 0.3-1.0 ns shorter than run 1: another start state; run 1 used.)
GLS s1 (out/countloop_s1_d5.windows.txt): windows 1731.2 ns vs Dynamatic 149 cyc x 9.475 = 1411.8: **1.226 on the window**,
1.547 at the bench (the bench adds 39.4-49.2 ns per call, 453 ns = 21 % of ours: M5). GLS fit: 18.4 ns/call + 14.39 /
main iteration + 22.57 / remainder trip vs Dynamatic (s1) 38.1 + 9.87 + 11.61. Excess: main 95 x 4.52 = +429 ns,
remainder 8 x 10.96 = +88, per call 10 x -19.7 = -197: +320 = the window's.
**Steady main iteration: 14.102 ns, 62 equal intervals of the n = 256 call** (uxori3.joined) vs Dynamatic's 1.042 x 9.475
= 9.87: **1.43x**. One iteration, hop by hop (out/countloop.main_iter_hops.txt):
| part of the iteration (A = ulink_n51__1 stage 1; B = the pipe n_trueResult_22 stage 0; C = the loop test's token: ucmpi2 -> fork-out link n81 -> ufork18, 7-way, to the 7 steers) | rise ns | fall ns |
|---|---|---|
| uxori3 join + line (10 el.) | 4.65 | - |
| ucond_br15 (the s steer): join + steer | 0.96 | 1.34 |
| B: latch control + its DACK element | 0.96 | 0.96 |
| ucond_br15's ack (uack) | 0.60 | 0.60 |
| ufork18: the C-element of the 7 steers' acks of C | 1.60 | - |
| ulink_n81_folink: latch control, then its REQUEST LINE falling (5 elements, no fast fall) | - | 1.65 |
| A's latch control | 0.76 | - |
| total (14.10 with rounding) | 9.53 | 4.55 |
By kind (out/countloop.main_iter_kinds.txt): compute 4.65 (line 3.45), links 4.34 (of which the folink's falling line
1.57), steer 3.51, fork 1.60; no mux on the cycle.
Mechanism (MEASURED; the PREDICTION above did NOT hold in its detail): the line is short (3.45 ns), so the binding cycle
is not the region's own stage but the s steer's handshake with the loop test's token: the steer can return to zero
only after the 7-way fork of the test result has collected all 7 steers' acks and the fork-out link n81 has dropped its
request -- through its 5-element request line, because fork-out links do not fall fast (M6, BDC_FORK_OUT_FASTFALL off).
Then the steer's join falls, B returns, and A takes the next token. **3.45 ns of line + 10.65 ns of handshake (76 %)**
per iteration; Dynamatic's clock pays the same steer / fork as combinational valid / ready logic inside its 9.47 ns.
Same family as varshift / quadrec (the per-iteration four-phase handshake of a fused x4 body, M9), here bound by the
loop-test fork's ring, with M6 on it.
Also MEASURED, M11: every looping call's chain starts at the bench's request fall (+19.7-20.0 ns, ulink_n1__1's control),
then ~20 ns of the entry token's return before the loop runs (first rise at +40.1-40.4 ns); remainder-only calls (n = 3,
2) start at +30.1 and run at +57.3-58.5 (out/countloop.m11.txt). ESTIMATE <= ~18 ns per such call if the bench dropped its
request at once (6 calls, ~108 ns, 6 % of the window).
Changes (none shortens a matched delay):
- **fofall (BDC_FORK_OUT_FASTFALL) is ON this cycle**: n81_folink's request line falls through 5 elements (1.15 ns) +
  its control 0.50; with the fast fall it would fall one element after its node: ESTIMATE -0.9 to -1.0 ns per main
  iteration (-7 %), ~-90 ns on the window (-5 %). The fofall helper's A/B is the measurement.
- x8 (u8m, pending): one 23-op body region per 8 trips (emitx8) and one test-token handshake per 8 trips: ESTIMATE
  2 x 3.45 + 10.65 = 17.6 ns per 8 trips vs 28.2 (-38 % on the main loop); the farm's u8m edges: 2016 / 1980 / 1896 / 1968
  vs 2184 / 2076 / 2208 / 2292 (-7.7 / -4.6 / -14.1 / -14.1 %); table_u8ms reads countloop 1.018 (Dynamatic's x8 is
  slower than its x4).
- ffm / storeonly / divack / prefetch: no memory, division or store; ifconv / exitmerge: their scans leave countloop
  unchanged.
Per-line judge of the body line UXORI3 alone (others at d5, META 0; keep/perline_q.sh): 10 elements at d5; 5 PASSES
10/10 (bench 2052 ns vs 2184 at d5, -6 %; fasm 79f619bd); 3 PASSES too, with the SAME bench total (2052 ns; fasm
a4e421d6), so below 5 elements the line no longer sets the bench (not resolved: bench quantum or line off the cycle).
NO failing control: it shows >= 7 of the line's 10 elements above the meas judge's need at d5, not where it fails. Since the line is 3.45 ns of the 14.1 ns trip, even 3 elements passing would
move the trip by at most ~2 ns: countloop's gap is not in its line (M10 is small here); it is the handshake ring.

## collatz64 (p8 s1, SHIP rung -- the edge is d3; table 1.453, same-seed range 1.375-1.510; less 36 ns/call 1.408) -- MEASURED at the ship rung on a partial GLS dump
Shape: while (n != 1) n = even ? n >> 1 : 3n + 1 (64-bit). p8 form (K = 8 predicated, caps 128; research/data/pred8v29):
8 steps per iteration as ONE fused region uori6 (115 ops) on a 24-instance ring (umux0); 18 calls, 523 iterations.
Dynamatic (dyn/collatz64_p8.est.txt): cycles = 2.00 + 1.000 x iterations (residual 0) at 25.175 ns (s1). Ours s1 at the
edge: 20892 ns for the 18 calls (no per-call file for the local p8 edge); less 36 ns/call and ~30 ns/call of entry/exit
(the x4 kernels' fits): ~37.7-38.7 ns per iteration vs 25.18 (1.50-1.54), ESTIMATE. Rebuild (keep/c64ladder.sh = edge_task.sh steps
1-4): sdf a01a201a = spec, trimmed fasm 890273f5 = the local edge task's ship row; edge_task.sh then stopped at
REBUILD-FAILED only because the spec records FASM=00000000 (no judged fasm), so its ladder (and the d3 rung) was not
re-derived. Region line: UORI6 100 elements shipped (the sizer's last round, clean at round 5), i.e. ~29.9 ns at
varshift's ns per element: the census's ESTIMATE 29.9 + 11.4 = 41.3 ns (1.60 x Dynamatic's iteration) -- the same M9 shape, its line
again about Dynamatic's whole period (25.2-27.4 ns).
GLS (deviation: the SHIP rung, fasm 890273f5 = the local edge task's ship row, rung.log; not d3, whose ladder line was
never saved): meas corner, annotate DONE / 0 SDF warnings (gls/collatz64_s1_ship/annotate.txt); the dump was read at
43 us of the bench run (the run has since completed), i.e. vectors 0-7 complete and 55 iterations of
vector 8. [research, 18:43 UTC: the full GLS has since finished (c64trace.sh): call 16 (vector 8) gives 118 equal
intervals of the SAME 42.406 ns (out/collatz64.marks_c16.txt); the partial-dump figures below stand.] **Steady iteration: 42.406 ns, 474 equal intervals** (uori6.joined, out/collatz64.marks_partial.txt; the
spec header's timed-graph P = 42230 ps) vs Dynamatic's 1.000 cycle x 25.175 = 25.18: **1.68x at ship**; at d3 the
ESTIMATE is ~38 ns (1.51x) from the edge's bench total (20892 ns: 18 calls, 523 iterations).
One iteration, hop by hop (call 14 = vector 7, n = 0xcc8a7, 66 iterations; keep/rawhops.py on the partial dump;
out/collatz64.main_iter_hops.txt, _kinds.txt):
| part of the iteration (all rises but the merge's release) | ns |
|---|---|
| uori6: join 0.84 + the or of its inputs 0.89 + line (100 el.) 28.47 | 30.20 |
| ulink_n184_folink (the loop test's result out of the region): control 0.54 + its request line rising 1.29 | 1.82 |
| ucond_br6 (the exit / continue steer): join + steer 1.04, its ack 0.31 | 1.34 |
| ulink_n_falseResult_7 (the steer's continue link): control | 0.97 |
| ucontrol_merge0: its result link releases (F 1.13), its fork (F 0.50), its output link (R 0.67 + line 0.64) | 2.93 |
| ulink_n15__0 (the mux's select): control 0.96 + line 0.90 | 1.86 |
| umux0: join 0.63 + or 0.56 + line 1.74 | 2.93 |
| ulink_n9 (the region's operand link) | 0.35 |
| total | 42.40 |
By kind: compute 30.20 (line 29.36), links 7.43, merge / mux 3.43, steer 1.34; falls 1.62 ns only.
Mechanism (MEASURED at ship): the same one-region shape, but the binding cycle is the loop's CONTROL ring: this
iteration's test result leaves the region through its fork-out link, passes the exit steer, the control merge
(arbiter) and its output link, becomes the mux's select through ulink_n15__0, and only then can the mux pass the next
iteration's value to the region. **29.36 ns of line (1.17x Dynamatic's whole period) + 13.0 ns of control ring
(31 %)**, almost all of it rising (forward latency of latch controls and their lines), not return to zero. Dynamatic
does the same test -> merge -> mux select as valid / ready logic inside its one clock. Its period is also only 0.680 of
its STA (dyn_v30s.tsv, 4-seed mean): its vectors leave its worst carry paths unexercised, while our 100-element line
is sized for them (the M10-type asymmetry, not measured per line here).
Changes: fofall: the fork-out link n184 is on this cycle but on its RISE (fofall changes falls): no change, as the
fofall helper's collatz64 s2 p8 pilot measured (P 0.997 of v30's); a decoupled / two-phase controller: at most the 1.62
ns of falls; x8: p8 is already K = 8 (caps 128). Taking the control merge out of the ring is NOT proposed (CLAUDE.md: the
arbiter is emitted unconditionally). ffm / storeonly / divack / prefetch: no memory, division or store; ifconv /
exitmerge: their scans leave collatz64 unchanged. No change found here that removes the 13 ns without touching the
arbiter or cells/rtl.

## Which other kernels share M9 (task 4): emitter scan, keep/ringscan.py -> out/ringscan.txt
Scan (no build, no route): the emitter on every kernel's SHIPPED seed-1 spec (keep/emitscan38.sh: ours_v30.tsv's spec
column, its form's MLIR and ENV, bdc/auto.py + bdc/emit.py as build_bench.sh; all 38 rc=0; varshift / quadrec / fold64
emissions byte-identical to the rebuilds' but for the path header). keep/ringscan.py builds each kernel module's
request-flow graph (port directions from cells/rtl and the file's bdc_* modules) and takes every bd_mux whose loop-back
input is produced downstream of it as a loop header; its RING = every instance on some mux -> loop-back path. On the
rings: the fused regions (ops from the emitter's "Fused region:" comment; line elements at the s1 EDGE rung from the
edge task's ladder.txt, else the spec's start .vh, flagged "start" -- the INPLACE sizer moves those a lot, e.g.
quadrec UADDI8 61 start -> 33 shipped). "M9 shape" = the longest-line loop region (BR) is the only fused region on its
innermost ring: the loop's whole loop-carried compute is one four-phase stage. Dynamatic's time per iteration = its
mean edge x cycles per iteration of its most executed loop (keep/dynest_all.sh: dynamatic_est.py on every kernel's
form-matched fixture, all 38 status ok, dynall/). ESTIMATE per kernel: ours per iteration ~ LOC = 0.2986 ns x E + 11.4 ns
(varshift's measured ns per line element and its measured handshake; HYPOTHESIS for any other kernel), EST = LOC / Dyn.
| kernel (form) | ours/Dyn at edge (table) | BR: line el. at edge (ops) | shape (regions on its ring, ring size) | Dyn ns/iter (edge x cyc/iter) | EST | per-iteration, MEASURED |
|---|---|---|---|---|---|---|
| varshift (x4) | 1.725 | uxori15 43 (47) | **M9** (1, 5 inst) | 12.22 x 1.043 = 12.74 | 1.90 | 24.26 vs 12.68 (GLS s1, 1.91) |
| fold64 (x4) | 1.670 | uxori7 81 (34) | split (2, 25 inst) | 18.26 x 1.016 = 18.55 | 1.92 | farm fit 38.68 vs 18.55 (2.09) |
| quadrec (x4) | 1.641 | uaddi8 32 (16) | **M9** (1, 34 inst) | 11.45 x 1.028 = 11.77 | 1.78 | 19.50 vs 11.38 (GLS s1, 1.71) |
| countloop (x4) | 1.560 | uxori3 10 (11) | **M9** (1, 5 inst) | 9.42 x 1.042 = 9.82 | 1.47 | 14.10 vs 9.87 (GLS s1, 1.43; bound by the test-token fork, not the region's own stage) |
| loop_path (x2) | 1.496 | uandi0 20 (7) | split (2, 15 inst) | 10.09 x 2.000 = 20.19 | 0.86 |  |
| collatz64 (p8) | 1.453 | uori6 389 start (115; 100 shipped) | **M9** (1, 24 inst) | 25.85 x 1.000 = 25.85 | 4.93 (1.60 with the shipped 100) | 42.41 vs 25.18 at ship (GLS s1 partial, 1.68) |
| twoloops (x4) | 1.369 | uaddi8 17 (15) | **M9** (1, 5 inst) | 10.08 x 0.984 = 9.92 | 1.66 | loop 1 15.22 vs 9.64 (trace37 GLS, 1.58) |
| collatz (p8) | 1.279 | uori6 216 start (115) | **M9** (1, 24 inst) | 24.17 x 1.000 = 24.17 | 3.14 |  |
| binary_search (x2) | 1.272 | ucmpi0 9 (1) | split (2, 40 inst) | 6.58 x 3.024 = 19.88 | 0.71 |  |
| fill (x2) | 1.262 | uandi2 8 (15) | **M9** (1, 43 inst) | 10.07 x 1.976 = 19.91 | 0.69 |  |
| single_loop (x2) | 1.193 | ucmpi0 32 (2) | split (2, 14 inst) | 4.72 x 6.000 = 28.30 | 0.74 |  |
| lfsrfind (x2) | 1.171 | ucmpi0 8 (2) | split (4, 68 inst) | 5.66 x 3.009 = 17.04 | 0.81 |  |
| xorshift (x4) | 1.165 | uxori14 38 start (6) | **M9** (1, 5 inst) | 11.16 x 1.005 = 11.21 | 2.03 |  |
| if_loop_1 (x2) | 1.159 | ucmpi2 16 (2) | **M9** (1, 26 inst) | 7.06 x 1.993 = 14.07 | 1.15 |  |
| sqrtsub (p8) | 1.123 | uori6 104 start (74) | **M9** (1, 31 inst) | 26.53 x 1.000 = 26.53 | 1.60 |  |
| image_resize (x2) | 1.071 | ucmpi1 12 (2) | split (5, 109 inst) | 6.38 x 2.857 = 18.23 | 0.82 |  |
| if_loop_2 (x2) | 1.037 | ucmpi2 5 (2) | **M9** (1, 26 inst) | 7.01 x 1.993 = 13.97 | 0.92 |  |
| nested_loop (x2) | 1.013 | ucmpi0 34 (2) | split (2, 14 inst) | 4.81 x 6.000 = 28.88 | 0.75 |  |
| iterative_division (p8) | 0.981 | uori6 104 start (59) | **M9** (1, 48 inst) | 25.39 x 1.006 = 25.54 | 1.66 |  |
| if_convert (x2) | 0.922 | ucmpi1 42 (6) | **M9** (1, 29 inst) | 6.40 x 6.000 = 38.38 | 0.62 |  |
| iir (x2) | 0.862 | uaddi0 27 (3) | split (2, 46 inst) | 6.15 x 5.995 = 36.89 | 0.53 |  |
| branchloop (p8) | 0.857 | uandi16 81 start (61) | split (6, 86 inst) | 8.22 x 3.416 = 28.07 | 1.27 |  |
| while_loop_3 (p8) | 0.780 | uandi6 60 start (45) | **M9** (1, 32 inst) | 10.11 x 5.000 = 50.56 | 0.58 |  |
| fir (x2) | 0.760 | uaddi2 31 (4) | **M9** (1, 5 inst) | 5.22 x 6.988 = 36.49 | 0.57 |  |
| vector_rescale (x2) | 0.645 | ucmpi0 7 (3) | **M9** (1, 10 inst) | 4.64 x 6.988 = 32.42 | 0.42 |  |
| gather (x2) | 0.619 | uaddi1 30 (5) | **M9** (1, 5 inst) | 6.53 x 6.979 = 45.59 | 0.45 |  |
| video_filter (x2) | 0.598 | uaddi12 30 start (26) | split (15, 249 inst) | 6.33 x 6.848 = 43.31 | 0.47 |  |
| share_test_1 (x2) | 0.545 | uaddi2 27 (2) | **M9** (1, 5 inst) | 6.00 x 5.995 = 35.99 | 0.54 |  |
| memsum (x2) | 0.525 | uaddi1 35 (5) | **M9** (1, 5 inst) | 6.84 x 5.983 = 40.94 | 0.53 |  |
| dot2 (x2) | 0.520 | uaddi0 26 (2) | **M9** (1, 5 inst) | 6.62 x 5.978 = 39.60 | 0.48 |  |
| sumi3_mem (x2) | 0.499 | uaddi2 42 (6) | **M9** (1, 5 inst) | 4.91 x 10.980 = 53.88 | 0.44 |  |
| digitdiv (x2) | 0.462 | uaddi0 25 start (3) | **M9** (1, 5 inst) | 5.75 x 40.000 = 229.90 | 0.08 |  |
| mul_example (x2) | 0.424 | ucmpi0 6 (3) | **M9** (1, 10 inst) | 5.15 x 10.796 = 55.61 | 0.24 |  |
| iterative_sqrt (x4) | 0.384 | ucmpi9 48 (7) | split (8, 196 inst) | 11.12 x 37.271 = 414.41 | 0.06 |  |
| ipow (x2) | 0.352 | uandi6 64 (44) | **M9** (1, 31 inst) | 8.58 x 17.449 = 149.73 | 0.20 |  |
| horner (x4) | 0.290 | uaddi8 58 (15) | **M9** (1, 5 inst) | 7.46 x 17.041 = 127.08 | 0.23 |  |
| share_test_2 (x2) | 0.172 | uaddi6 8 (4) | **M9** (1, 8 inst) | 8.09 x 9.816 = 79.36 | 0.17 |  |
| digitsum (x2) | 0.000 | uaddi0 25 start (3) | **M9** (1, 5 inst) | 5.75 x 40.000 = 229.90 | 0.08 |  |
Reading (counted from the table above, not a guess):
- Dynamatic at ~1 cycle per iteration (<= 1.05) on its most executed loop: 10 kernels -- varshift, fold64, quadrec,
  countloop, collatz64, twoloops, collatz, xorshift, sqrtsub, iterative_division; ours/Dyn geomean 1.375 (0.981-1.725).
  All five kernels of this report are in it, and 9 of the 10 have the M9 shape (fold64: its body region + a second,
  smaller one on the ring). MEASURED here: varshift and quadrec bound by the body region's own stage cycle, countloop
  (3.45 ns line) by the loop test's fork ring next to it -- the shape predicts the handshake's size, not which ring. The other 27 kernels (Dynamatic >= 1.9 cycles per iteration: memory ports, multi-cycle
  units, its own buffering) have geomean 0.688; the same one-region shape is common there (18 of 27) but its handshake
  hides under Dynamatic's longer iteration. Their three above 1.25 (loop_path, binary_search, fill) are trace37's (M3
  store-only port, M7 break form, M5 + M11).
- So M9 costs where Dynamatic runs a loop at one clock per iteration and ours runs that iteration as one four-phase
  stage: the stage's handshake (~11 ns MEASURED on varshift) is paid once per iteration on top of the compute, and
  Dynamatic's clock pays nothing like it. EST (1-loop arithmetic, varshift's constants) ranks this group as the table
  does except for the start-size rows (p8 and xorshift: their BR sizes are start values, not shipped ones; collatz64's
  389-element start line is the 115-op region before sizing), so the p8 ESTs are not numbers to use.

## General: the mechanism, the changes, and the knobs
- **M9 family, MEASURED on varshift, quadrec and countloop (GLS hops; consistent with fold64's farm fit and trace37's
  twoloops):** in an x4 loop whose loop-carried body is one fused region, every iteration pays a full four-phase
  handshake on top of the body's line. varshift: the region's own stage cycle (join -> line -> steer -> B latches ->
  acks -> A releases -> return to zero), 12.84 ns of line + 11.42 ns of handshake (47 %); quadrec: the same with a
  fork-out link as the output latch, 9.32 + 10.19 (52 %); countloop: a 3.45 ns line, so the loop test's 7-way fork
  ring next to it binds, 3.45 + 10.65 (76 %). Dynamatic runs the same iteration in one clock whose period is set by
  about the same logic (varshift 12.155 ns = 0.95x our line; quadrec 11.07 = 1.19x ours) with no completion handshake
  and no return to zero. It costs where Dynamatic's loop runs at ~1 cycle per iteration (the census: 10 kernels,
  geomean 1.375; the other 27, geomean 0.688). The main loop is the whole gap on all four x4 kernels; per call ours
  is cheaper than Dynamatic (13-20 ns vs 38-47 ns by the GLS fits).
- **What removes it (none shortens a matched delay):** (1) fewer iterations per trip count -- x8 (u8m campaign,
  pending): one region per 8 trips (emitx8: varshift 95 ops, quadrec 32, countloop 23), handshake paid once per 8;
  farm u8m edges -1 to -14 % on varshift / quadrec / countloop, while Dynamatic's x8 is slower than its x4 (table_u8ms);
  (2) a controller without return to zero on the iteration (two-phase or decoupled latch control: cells/rtl, the
  owner's call; ESTIMATE varshift -10 to -18 %: its forward ring, 23.7 ns with its waits, is right behind; quadrec at
  most its 5.47 ns of falls); (3) splitting the body does not help (the loop-carried value crosses every stage and one
  more latch); (4) on countloop only, fofall (below).
- **The held patches / knobs, by an emission check, not a guess:** none of the five has a memory port, a division or
  a store (scan/*.v), so ffm (BDC_LINK_FASTFALL is already on without memory: bdc/emit.py _auto_apply), M3 / storeonly,
  divack and prefetch are no-ops on them; exitmerge's own scan (research/data/exitmerge/scan_out.txt) leaves all five
  unchanged; ifconv's scan rewrites none of them (research/data/ifconv/fixtures_*: brhash, cmpchain, countnegative,
  nested_conditionals_1/2, test_loop_free, xbingcd only). fofall (BDC_FORK_OUT_FASTFALL) touches fork-out links,
  which are ON the loop ring of quadrec (4: n83__0, n88__0, n93__0, n97) and fold64 (n115, n117), and on countloop's
  binding cycle as the loop test's token (n81_folink: its request line falls through 5 elements, 1.15 ns of the 14.10 ns
  iteration, MEASURED; ESTIMATE -7 % per iteration with the fast fall); on quadrec's measured cycle the folink (n97) falls
  through its latch control and DACK element, not through its request line, so fofall changes nothing there (MEASURED
  by the hop list); fold64's is not traced yet. The fofall helper's
  collatz64 s2 p8 pilot: P 0.997 of v30's (level).
- **M10 (measurement, MEASURED on varshift):** the farm's ladder shortens every line together, so its edge is the
  first line to fail; the body line then keeps slack: varshift's UXORI15 passes the edge judge 29 elements (~8.7 ns per
  iteration) below the edge rung (14 of 43) and fails at 12 and 8 (wrong results). Dynamatic's edge is a uniform clock sweep,
  set by the slowest path its vectors exercise: its GLS edge / its STA period (dyn_v30s.tsv, 4-seed mean) is 0.848
  varshift, 0.892 quadrec, 0.900 countloop, 0.545 fold64 (the lowest of all 38), 0.680 collatz64 -- so on the 64-bit
  kernels the vectors leave Dynamatic's worst carry paths unexercised, and its clock takes that slack while our
  uniform ladder stops at the first short line. Whether the edge comparison should search per line (ours) is a metric
  question (the owner's): a per-line edge has no counterpart in a single clock, and a meas-corner pass is not a PVT
  margin. Not a circuit change; nothing here proposes a shorter shipped line.
- **M5 / M11 (bench, MEASURED on all three):** the bench's 36 ns + round-up per call outside the window (varshift 444
  ns = 14 %, quadrec 463 = 18 %, countloop 453 = 21 % of ours; the table's "less 36" column for every kernel) and its
  request's return inside the window: in quadrec's and countloop's looping calls the critical chain starts at the
  bench's request fall (+20 ns) and the loop starts after ~14-20 ns of entry return to zero; in varshift only the
  remainder-only calls (+28.5 ns). ESTIMATE <= ~18 ns per such call (4-6 % of the window). An owner question, as in
  trace37 (an asynchronous bench return, or charging Dynamatic its bench).

## What is NOT shown
- One route per kernel (seed 1); other seeds are farm data only (same-seed ratios above).
- fold64 was NOT traced (its INPLACE rebuild was still in the sizer at 16:30 UTC on this shared node): its section is
  farm fits, the emitter scan and ESTIMATES. collatz64 was traced at its SHIP rung, not its edge rung d3 (the d3 ladder
  line was never saved and edge_task.sh's re-derivation stopped on the spec's FASM=00000000), on a dump read while the
  bench was still running (vectors 0-7 complete); its edge numbers are ESTIMATES from the bench total.
- Per-line runs: varshift's has a failing control (12 and 8 fail with wrong results; 14 passes at META 0 / 1 / 2);
  quadrec's has none (16 and 8 pass; nothing lower tried); countloop's has none (5 and 3 pass, same bench total). These are measurements of the
  edge metric at the meas corner, not proposals to ship a shorter line (a meas-corner pass says nothing about PVT).
- Every ESTIMATE is arithmetic on measured hops, edge times, farm fits and the emitter scan, not a rebuilt circuit: no
  change was built, sized, routed or simulated, and none shortens a matched delay.
- The census's EST column uses varshift's measured constants (0.2986 ns per element, 11.4 ns of handshake) for every
  kernel (a HYPOTHESIS off varshift; countloop shows the same size of handshake through a different ring); its p8 /
  xorshift / digitdiv rows use start sizes (no edge ladder), which the INPLACE sizer moves a lot.
- Dynamatic's per-iteration cycles come from dynamatic_est.py (its per-call sums equal dyn_v30s.tsv's cycles on all
  five), not a trace of its routed circuit; its period is the farm's GLS edge per seed.
- The GLS is the fid model at the edge judge's corner (meas), not silicon. countloop's run 2 of each vector is 0.3-1.0
  ns shorter than run 1 (another start state); run 1 is used everywhere.
