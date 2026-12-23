# fitchk: does a21's placer estimate (part A) fit clocked routes' wires as well as ours?

Research's question (FOR-NPNR 19:58 UTC 12-23): "A's estimate was fitted on our async routes' judge. Does it fit a
clocked route's wire delays about as well (residuals on 2 Dynamatic routes against 2 of ours)? If it is much worse on
clocked nets, it is async-specific in effect; then the table says so, and we talk about a build. Otherwise nothing
changes."

## Verdict: about as well

- **About as well.** On the arc class A was fitted on (kernel slice -> LUT-pin arcs), the clocked routes' median
  error is the same as ours (101-106 ps against 111-115 ps). Their rms is 159 / 222 ps against 147 / 154, and their r
  is higher (0.85-0.89 against 0.67-0.71). In effect A is not async-specific, so by research's rule nothing changes.
- **The one place it is worse on clocked nets: high-fanout, widely spread nets.** These are nets with more than 32
  users spanning more than 10 CLBs or rows: fork outputs, register-enable `fullReg` nets, `oehb_ready`. On them A reads
  150-550 ps short.
  - On share_test_2, three such nets (`dut.fork8_outs_0[0..2]`) carry 69 % of the squared error. Without the
    fanout > 32 arcs its rms is 129 ps, better than ours.
  - These nets make up most of the longest 10 % of arcs, so that tail is read shorter on clocked routes: bias
    -231 / -511 ps against our -131 / -163.

Headline (err = A - judge, ps; judge = xray_delay.py INTERCONNECT at min + 0.288 (max - min); kernel = bridge_i.udut.*
cells at both ends for ours, nets named dut.* for Dynamatic; no const or clock nets):

| route | kind, binary | subset | n | bias | median abs err | p90 abs err | rms | r |
|---|---|---|---|---|---|---|---|---|
| countloop s1 (cl_fk) | async, tc/m5 | **kernel s->s, LUT sinks (the fit's domain)** | 22743 | -19 | 111 | 227 | 147 | 0.673 |
| test_memory_10 s2 (tm_ref) | async, tc/m5 | **kernel s->s, LUT sinks** | 5511 | -27 | 115 | 229 | 154 | 0.707 |
| mul_example s2 (m152) | clocked, tc/a21 | **kernel s->s, LUT sinks** | 833 | +36 | 106 | 236 | 159 | 0.891 |
| share_test_2 s1 (s174) | clocked, tc/a21 | **kernel s->s, LUT sinks** | 1240 | -20 | 101 | 274 | 222 | 0.850 |
| cl_fk | async | fit's domain, fanout <= 32 and dx+dy <= 10 | 17849 | -34 | 111 | - | 145 | - |
| tm_ref | async | same | 4312 | -34 | 115 | - | 153 | - |
| m152 | clocked | same | 697 | +64 | 96 | - | 130 | - |
| s174 | clocked | same | 812 | +46 | 87 | - | 127 | - |
| cl_fk | async | fit's domain, fanout > 32 | 4041 | +52 | 117 | - | 155 | - |
| tm_ref | async | same | 930 | +9 | 121 | - | 162 | - |
| m152 | clocked | same | 89 | -146 | 174 | - | 298 | - |
| s174 | clocked | same | 266 | -214 | 163 | - | 412 | - |
| cl_fk | async | fit's domain, top 10 % by judge (>= 744 ps) | 2275 | -131 | 130 | 292 | 189 | 0.604 |
| tm_ref | async | same (>= 799 ps) | 553 | -163 | 168 | 367 | 226 | 0.376 |
| m152 | clocked | same (>= 1009 ps) | 84 | -231 | 170 | 571 | 308 | 0.423 |
| s174 | clocked | same (>= 1129 ps) | 124 | -511 | 466 | 927 | 589 | -0.097 |
| cl_fk | async | whole route, routed arcs | 40632 | -54 | 121 | 325 | 271 | 0.868 |
| tm_ref | async | same | 22667 | -45 | 135 | 455 | 298 | 0.854 |
| m152 | clocked | same | 4384 | +15 | 153 | 629 | 348 | 0.853 |
| s174 | clocked | same | 6933 | -67 | 142 | 594 | 339 | 0.773 |
| m152 | clocked | nextpnr's critical path (clk, final report) | 9 | +74 | 105 | 399 | 212 | 0.686 |
| s174 | clocked | same | 11 | +48 | 225 | 312 | 233 | 0.879 |

**Where A is off, by class.** Full tables: `data/stats.md`, `data/tail.txt`, `data/hard.txt`.
- **High fanout, spread (clocked only).**
  - Fit's domain with fanout > 32: bias -146 / -214 on the clocked routes, +52 / +9 on ours.
  - s->s arcs more than 10 apart: -133 / -235 on the clocked routes, -41 / -19 on ours.
  - FF CE/SR sinks (register enables and resets, clocked only): bias -108 / -196, rms 241 / 363.
  - The cause: A's fanout term is 20.3 ps a doubling and per sink. The Elmore loading of a long tree with 50-100 sinks
    is larger than that. Our high-fanout kernel nets (delay-line taps, `many.stage`) are compact and fit well.
  - Worst nets (share of the fit domain's squared error):
    - s174: `dut.fork8_outs_0[0]` 0.33 (bias -545), `[1]` 0.18 (-342), `[2]` 0.18 (-281).
    - m152: `dut.load2.data_tehb.control.fullReg` 0.15 (-153), `dut.load0...fullReg` 0.13 (-162).
    - Ours: no single net above 0.03.
- **FF D sinks (clocked only, from LUTs packed beside them):** bias +42 / +27, rms 164 / 159. As good as the LUT pins.
- **Carry chains, LUT -> CARRY4 S/DI, LUT -> MUXF7, in both kinds.** The judge is 0 (site-internal or dedicated);
  A says 302 (same slice), or 399 for CO3 -> CIN.
  - Counts: ours 699 / 186 kernel arcs, clocked 43 / 77.
  - Every carry critical path carries these: m152's path has 2 of 9 arcs at judge 0, s174's 3 of 11.
  - In the placer these offsets are fixed (the cells are clustered). They lengthen A's view of any carry path, async or
    clocked alike.
- **DSP48E1 and RAMB18 ends** (from_npnr(native), never fitted), over the whole route:
  - -> DSP pin: bias -220 / -32, rms 408 / 233.
  - DSP output ->: +508 / +301, rms 530 / 335.
  - DSP -> DSP cascade: the judge is 85, A 470 / 318.
  - RAMB18 pins: +89 .. +262 on the clocked routes, +338 / +592 on ours (tm_ref has RAMB18 too).
  - A class problem on both sides, larger with DSPs, which only the clocked routes have here.
- **Clock nets (BUFG, global):** A +1.3 to +1.5 ns over the judge, on both kinds alike. They are not timed as data, so
  they are left out of every row above.
- **Distance classes in the bulk** (same slice / same CLB / 1-3 apart / 4-10 apart, every kernel s->s sink with a
  wire):
  - rms: ours 164-172 / 105-113 / 125-136 / 138-150, clocked 166-174 / 115-116 / 143-160 / 126-186.
  - Bias agrees within 50 ps except on the same slice: ours -78 / -72, clocked +42 / +40. The clocked same-slice arcs
    include LUT -> FF D through the site.
  - A puts one number on every same-slice arc, so r inside that class is about 0 on both sides.

**What it means for research.** By its own rule nothing changes: A is not async-specific in effect. If anything were
worth a build, it would be a fanout or spread term: A under-reads wide high-fanout nets, and a clocked netlist has more
of them, on its longer arcs. That is a refit of A on any design, not an async / clocked switch. One seed per route and
two routes per kind: this is a sample, not a suite result.

## A, exactly as nextpnr computes it (npnr-a21 30f037cb)

`Arch::predictDelay(net, sink)` (xilinx/arch.cc:823-839) returns `delay_t(async_wire_estimate(ctx, net, sink))` when
`NEXTPNR_ASYNC_PREDICT` is unset and `async_timing_requested()` is true (common/async_timing.cc:991-995: true whenever
no event-graph template is given, because `tf_on()` is, :125). With research's environment that is every Dynamatic
route. `delay_t` is `int` (xilinx/archdefs.h:26): the value is truncated.

`async_wire_estimate(ctx, net, sink, band = 0.288, allow_direct = true)` (common/async_timing.cc:1188-1228), with
`NEXTPNR_DIRECT` and `NEXTPNR_EST2` unset (as on every route here):

- **Both ends on a slice bel** (`slice_xy`, :269-281: bel type SLICE_LUTX, SLICE_FFX, CARRY4 or SELMUX2_1, site named
  `SLICE_X<x>Y<y>`; x, y are the site's own coordinates):

      dx = |x0 div 2 - x1 div 2|        (CLB columns: two slices per CLB)
      dy = |y0 - y1|                     (rows)
      same = 1 if the two ends are in the same slice site, else 0
      lf = log2(max(1, number of users of the net))
      A = max(150, 172.7 + 45.6 dx + 16.1 dy + 33.0 min(dy, 3) + 25.7 min(dx, 2) - 47.7 same + 20.3 lf + 616.7 x 0.288)

  i.e. 350.3 ps in one slice pair before the same-slice discount (302.6 same slice, fanout 1). No pin class, no bel
  inside the slice, no physical pin: an LUT input, an FF D / CE / SR pin, a CARRY4 CIN / DI / S pin and a MUXF7 / F8
  select get the same number (:1215-1225).

- **Otherwise** (a DSP48E1, RAMB18E1, IOB, PS7 or BUFG end): `from_npnr(predictDelayNative(net, sink), 0.288)` (:1227),
  with from_npnr (:264-267) = max(150, (0.642 + 0.1 (band - 0.21)) d + 126 + 51 (band - 0.21)) = max(150, 0.6498 d +
  129.98), and predictDelayNative (xilinx/arch.cc:841-867), on tile grid coordinates:
  same tile: 0 if the same site (z >> 4), 700 from an FF2 bel, else 150; otherwise
  d = 3/2 x (30 min(|dx|, 18) + 10 max(|dx| - 18, 0) + 60 min(|dy|, 6) + 20 max(|dy| - 6, 0) + 300) (integer).

**Where it acts.** predictDelay prices every connection in the pre-route criticalities and in the SA refinement after
HeAP (the clocked audit: "A changes the placement"). It is not used by the router or by the SDF.

**What it was fitted on (the judge).** The coefficients' own comment (:1216-1219): "fitted on the event graph's own arcs
of v14 binary_search s1 (541 control connections, r 0.848, rms 105 ps) ... a fit over every connection is ruled by
harness nets and reads short hops long". The event graph's wire_ps is the judge's wire: xray_delay.py's prjxray Elmore
SDF (cells/gls/fid/xray_delay.py), INTERCONNECT at the flow column, min + band x (max - min), band 0.288 (0.21 into a
matched-delay element; the 616.7 x band term carries the band). The fit script is npnr/tools/fit_arcs.py (66c00007c58,
11-29); fit_wire.py / fit_est.py / sdf_conn.py read the same quantity. fit_est.py (11-30) already found rms 174 ps for
this formula over ~105k kernel LUT inputs of 61 local flow routes.

**The quantity compared here.** For every placed driver -> sink connection of a route: A from the routed json's
placement (NEXTPNR_BEL) and the net's user count, against the judge = that arc's INTERCONNECT in xray_delay.py's SDF of
the same route, min + 0.288 (max - min). One judge for all four routes: research 08a76303's xray_delay.py (md5
2fd18943), the version the two async lanes ran, with lane2.sh's command.

**Reimplementation checked against nextpnr's own value.**
- `resid.py` computes A from the routed json alone (NEXTPNR_BEL, cell type, net user count; tile grid from prjxray's
  tilegrid.json for the native branch).
- The fitchk binary dumps nextpnr's own predictDelay for every placed connection at the final placement:
  npnr-a21 plus a 30-line, env-gated, read-only print in `Arch::route()` (`fitchk_dump.diff`, `NEXTPNR_FITCHK=file`;
  build/fitchk, sha256 a71e99c2a0309e0c; never committed, worktree and build removed).
- The dump's routes are tc/a21's: fasm e71f3953af2f / b5eb1f6247fe and SDF equal.
- **The reimplemented A equals nextpnr's on every non-constant connection:**
  - mul_example: 5278 of 5278 (3410 slice branch, 1868 native branch, 701 of those on the clock net);
  - share_test_2: 8324 of 8324 (6791 slice, 1533 native).
  - The only differences are the constant nets' PSEUDO_VCC / GND drivers, whose tile is not in the tilegrid. Those
    nets are left out of every table.
- On the async routes the same Python gives A. tc/m5's estimate code is a21's: `git diff npnr-a21 npnr-m5` touches
  neither common/async_timing.cc nor predictDelay.

## The four routes

All are routed by the a21 family. A is the same code in every binary used.

| route | kind | binary (nextpnr sha256) | how made | route files (md5 prefix, bytes) | judge SDF (md5) |
|---|---|---|---|---|---|
| countloop s1 (runs/m5/cl_fk, KEEP) | async, flow v29 spec, in-process sizer, 4 rounds, CLEAN | tc/m5 844657a2f1dda43a (a21 + v34 + M5) | the M5 lane (`NEXTPNR_SIZER_INPROC=1`); the final hw/ route | routed.json 7236a6f68664 (35008455), nextpnr SDF acb611924bde, fasm f0381de04126 | d8ebad94d03a, equal to the lane's own r/xray.sdf |
| test_memory_10 s2 (runs/m5c2/tm_ref, KEEP) | async, suite board spec, sizer, 3 rounds | tc/m5 844657a2f1dda43a | the M5c-2 reference lane; the final hw/ route | routed.json b61014823834 (22519666), nextpnr SDF 02b162cd93b6, fasm cdfc019ddbe2 | cd99f6f49871, equal to the lane's own r/xray.sdf |
| mul_example s2 x2 (task 152) | clocked Dynamatic, 12 DSP48E1 + 2 RAMB18 | tc/a21 10a41c442f07c798 | research's build38.sh, TC=tc/a21, the clocked audit's staging | fasm **e71f3953af2f** (= the audit's a21 row), npsdf **cae4c5558502** (= farm dynsta_a21b/152), routed.json 146f22d01663 (6236380), SDF b4b1945a2d71; Fmax 121.91 | 082ffb5f93eb |
| share_test_2 s1 x2 (task 174) | clocked Dynamatic, 9 DSP48E1 + 2 RAMB18 | tc/a21 10a41c442f07c798 | same | fasm **b5eb1f6247fe** (= the audit's a21 row), npsdf **e4fb5c8d1ef6** (= farm dynsta_a21b/174), routed.json ba18c23b33d9 (8460220), SDF 3cefb7afbfb4; Fmax 94.21 | 0086f8aa324c |

- The async routes were only read; nothing in runs/m5 or runs/m5c2 was changed.
- Their placement was made with A plus the template-free DPATH criticality (the flow's env). The clocked placements
  were made with A plus the clocked STA's criticality. Each route's own final placement is what A is evaluated on.
- **Judge for all four:** research 08a76303's xray_delay.py (md5 2fd18943, the async lanes' version), with lane2.sh's
  command: `PYTHONPATH=$TC/openxc7-src/prjxray python3 xray_delay.py --routed R --sdf S --out O`, with XRAY_DB set
  and XRAY_DB_ORDER / XRAY_DSP_REG unset.
  - Regenerated on the async routes, it gives the lanes' own xray.sdf byte for byte.
  - The xray SDF's INTERCONNECT matched every placed connection of all four routes: 0 missing.
- **Band:** 0.288 throughout, which is what predictDelay uses. The fit used 0.21 for arcs into a delay element; those
  arcs are in our kernel set at 0.288 here.
- **Research tree for build38:** `git archive ec1908c88c` plus the holddyn / clocked rtree's local diff (the 9 dynsta
  patches; diff md5 5002b453; files compared equal to runs/holddyn/rtree).
  - First try: the archive lacked bdc/, and build38 stopped in exp38 (`No module named 'hs'`) after 2 s under the
    lock: `data/queue1_failed.out`.
  - Then the full tree, checked up to synthesis outside the lock (RTL judge PASS on both), and routed under the lock
    at 21:28-21:30Z.
- Every route output's md5 is in `outputs.md5` and `async_inputs.md5`.

## Predictions (PREDICT.txt, 20:24Z, before any route or residual) scored

- **P1, ours: mostly right.**
  - Predicted r 0.70-0.85, rms 150-250, median 90-160, bias within ±60.
  - Got r 0.673 / 0.707 (cl_fk just under), rms 147 / 154 (cl_fk just under), median 111 / 115, bias -19 / -27.
- **P2, clocked about the same, rms within 1.3x, r within 0.1, bias more positive: half right.**
  - mul_example: rms 1.03-1.08x and bias +36 (more positive), as predicted.
  - share_test_2: rms 1.44-1.51x (outside 1.3x), bias -20 (not more positive).
  - r was higher than ours by 0.14-0.22 (outside "within 0.1", in the good direction; the clocked arcs span longer
    distances).
- **P3, fanout > 8 under by 100-300: right only for fanout > 32** (-114 / -253 on s->s, -146 / -214 on the fit's
  domain). For fanout 9-32 the bias is -43 / +42. FF CE/SR is under, -108 / -196, as predicted.
- **P4, DSP / RAM pins the worst class, rms > 1.5x the s->s rms: half right.**
  - mul_example's kernel DSP class: 440 against 185, right.
  - share_test_2's: 273 against 252, wrong.
  - Ours has RAMB18 pins off by +338 / +592 too, so the class is not clocked-only.
- **P5, top 10 % under on both, bias 150-400, rms 1.5-2.5x, clocked no better: direction right, sizes off.**
  - Ours: -131 / -163, rms 1.29 / 1.47x (less than predicted).
  - Clocked: -231 / -511, rms 1.94 / 2.65x (s174 beyond the range).
- **P6, "about as well" on s->s, worse only in unfitted classes; whole-route rms 1.2-1.6x ours, by class mix:
  verdict right, mechanism partly wrong.**
  - Whole-route rms: 1.14-1.28x.
  - The extra error on share_test_2 sits inside the fit's own class (LUT sinks), on a few high-fanout spread nets. It
    is not only the class mix.

## Files (this folder; scrub grep clean)

- `PREDICT.txt`: the predictions.
- `queue.sh`: the routes, the dump and the judge, under scratch/arm.lock at nice 10.
- `resid.py`: A reimplemented, the judge, one row per connection, the check against the dump.
- `stats.py`: the tables. `tail.py`: fanout / spread and the worst nets. `hard.py`: DSP / RAM ends and clock nets.
- `fitchk_dump.diff`: the test-only print, never committed.
- `outputs.md5`, `async_inputs.md5`: the route files' md5s (the bulk is deleted).
- `data/`:
  - per-connection tables `*.resid.tsv.gz` (A, judge min / max, classes) and nextpnr's dumps `np*.conn.tsv.gz`, with
    the task directory written `OUT`;
  - `stats.md`, `tail.txt`, `hard.txt`;
  - the build38 / dump lines, `queue.out` and `queue1_failed.out`.

Rerun the analysis from the tables: `python3 stats.py <(zcat data/cl_fk.resid.tsv.gz) ...`, or rebuild them with
queue.sh and resid.py.

## Storage

- runs/fitchk is 13 MB: logs, fasm files, the two stage trees' small files and the dumps.
- The route json / SDF / bit files, the xray SDFs and the research tree (350 MB) are deleted; their md5s are above.
- The fitchk nextpnr worktree is removed (`git worktree remove --force`), and build/fitchk is deleted.
- runs/ is at 18 GB.
