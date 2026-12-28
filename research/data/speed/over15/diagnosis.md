# over15: where quadrec's and varshift's kernel time goes, and which general change could take them under 1.5x

Helper over15, 2026-12-23 08:54-10:00Z. Brief: the 08:41Z table (research/data/static/table_kt_0845Z) has quadrec 1.553
and varshift 1.524 over the 1.5x working target (SLOW_MAX / SLOW_MAX, kernel-only, static). Worktree at
origin/claude/research 3be9f8fd2e. Everything below is simulation or static timing, not silicon.

**Toolchains.**
- Ours: the SHIPPED routes, routed by nextpnr **8eb763d9512916cd** (npnr_a18). x4: kwin_ship tasks 104-107 (quadrec)
  and 132-135 (varshift). x8: kwin_ship_x8 tasks 18 / 19. Source: each task's task.txt in origin/claude/cluster results/.
- cells/verify/toolchain.sh with TC=npnr_a18 passed before the dumps in section 1c (keep/toolchain_a18.txt).
- Dynamatic: x4/front_u4 routes from dynsta_a21b (tasks 162-169 quadrec, 215 / 221 varshift) and dynsta_cmp, routed by
  nextpnr **e5015ac1c00ecc25** (npnr_a21). Periods: research/data/static/dyn_cols_a21.tsv and dyn_cols_cmp.tsv (sta_smax).
- The table compares our a18 routes with Dynamatic's a21 routes, which is how kernel_table.tsv is built today. PROGRAM 4.2
  asks for one binary on both sides. No conclusion below depends on this, but every ratio carries it.

## 0. What has to move

| kernel | ours (x4 shipped, SLOW_MAX kernel-window sum per seed) | Dynamatic (x4/front_u4, cycles x STA) | ratio | ours must lose |
|---|---|---|---|---|
| quadrec | 4397.3 / 4379.4 / 4420.3 / 4519.6, mean **4429.1 ns** | 139 cyc x 20.512 = **2851.2 ns** | 1.553 | **-152.3 ns (-3.44 %)** |
| varshift | 5335.3 / 5175.4 / 6069.3 / 6084.4, mean **5666.1 ns** | 152 cyc x 24.463 = **3718.4 ns** | 1.524 | **-88.5 ns (-1.56 %)** |

Sources:
- ours: kwin_smax_ps in each task's task.txt;
- Dynamatic periods: sta_smax per seed (quadrec 20518 / 21067 / 20146 / 20318 ps; varshift 24469 / 24365 / 24316 / 24703);
- Dynamatic cycles: research/data/trace38/out/dyn/*_u4.est.txt (Dynamatic's own buffers, cycle-level sim, answers checked against the C).

## 1. Where the time goes

### 1a. Per call and per iteration, SLOW_MAX, the shipped routes (keep/fit_smax.py -> fit_smax.txt)
The fit is least squares over the 10 per-call windows (kwin_smax.tsv, run 1): c0 + a x main iterations + b x remainder
trips. Trip counts come from the C on vec.hex:
- quadrec: 90 main iterations and 8 remainder trips;
- varshift: 97 and 9.
The largest residual is 14-21 ns per call.

| | per call c0 | per x4 main iteration | per remainder trip | main loop's share |
|---|---|---|---|---|
| quadrec ours s1 / s2 / s3 / s4 | 46.3 / 46.0 / 47.3 / 44.0 | **39.15 / 38.79 / 39.02 / 40.35** (mean 39.33) | 51.4 / 53.6 / 54.4 / 55.9 | 79-80 % |
| quadrec Dynamatic | 73.8 (3.60 cyc) | **21.09** (1.028 cyc) | 26.8 (1.308 cyc) | 67 % |
| varshift ours s1 / s2 / s3 / s4 | 32.2 / 33.6 / 32.7 / 36.1 | **47.25 / 45.31 / 54.73 / 54.36** (mean 50.41) | 47.8 / 49.4 / 48.2 / 50.0 | 85-87 % |
| varshift Dynamatic | 95.2 (3.89 cyc) | **25.52** (1.043 cyc) | 32.2 (1.318 cyc) | 67 % |

- **quadrec.** The main loop costs 90 x 39.33 = 3540 ns, against Dynamatic's 1898 ns: +1642 ns, **1.86x**.
  Everything else costs 889 ns, against Dynamatic's 953: ours is faster there.
- **varshift.** The main loop costs 4890 ns against 2475: +2415 ns, **1.98x**. The rest is 776 ns against 1243.
  The seed scatter (45.3-54.7 ns per iteration) is all in the main iteration.
- **On both kernels the whole gap is the x4 main loop's steady iteration.** Dynamatic runs that loop at II = 1, one
  clock per x4 iteration (its back-edge intervals are 1-1).

### 1b. Dynamatic: what its period is made of
- **quadrec.** Period 20.518 ns (s1; 20.15-21.07 over the 4 seeds), register to register (dynsta_a21b/162/sta_smax.txt):
  - clk->Q 0.30;
  - the 4 chained adders, 10 CARRY4 = 2.69 ns;
  - 14 LUT levels, 1.74 ns;
  - routing, **15.84 ns (77 %)**.
  This is the same 4 rounds our fused region uaddi8 computes.
- **varshift.** Period 24.469 ns (24.32-24.70) (dynsta_a21b/215/sta_smax.txt):
  - clk->Q 0.30;
  - 12 LUT levels, 1.49 ns;
  - 5 F7 / F8 muxes, 1.07 ns (the barrel shifters);
  - routing, **21.67 ns (89 %)**.

### 1c. Our critical cycle on the SHIPPED routes at SLOW_MAX (new: keep/eg_smax_*_s1_ship/)
**How it was measured.**
- Routes: trace38's rebuilds of the shipped s1 specs, md5-checked here: quadrec sdf a56eb8f1 / fasm 6c2d6d00, varshift
  sdf fef36f96 / fasm b292f583 (= research/data/tripfuse/board_{cutall,comp}/*_s1.spec). nextpnr 8eb763d9512916cd.
- Dump: research/tools/eventgraph/fullstack_dump.sh, DUMP_FIELD=max (the prjxray SLOW_MAX column), fid, compiled
  simulator, kernels/*/vec.hex (keep/dump2.sh).
- Then eventgraph.py, and whatif.py report.
- Checks:
  - the answers equal kernels/*/vec.exp on 10 / 10 calls, both kernels;
  - fasm_equiv: EQUIVALENT;
  - the dumps' bench latency sums (4080 / 5820 ns) equal kwin_ship's lat_smax_ns exactly, so this is the kw judge's
    SLOW_MAX corner;
  - each graph's period equals the trace's, with the same cycle hop for hop (CHECK PASS);
  - the periods, **38.777 ns (quadrec)** and **47.084 ns (varshift)**, match the fits of 1a (39.15 / 47.25).
- The PREDICTION (keep/PREDICTION_smax_graphs.txt, 09:11:32Z, before any dump) held on the periods and on varshift's
  cycle. It **missed quadrec's cycle**, and three bounds by more than 1.5 points (quadrec two-phase, quadrec join, varshift
  two-phase). Its decision rule therefore puts the ranking below on these SLOW_MAX graphs, not on the meas graphs
  (section 4).

**quadrec s1 ship, 38.777 ns per x4 iteration** (keep/cycle_split_smax.txt). One cycle couples the body region to the
c-ring mux umux3, through the copy link between them:

| on the cycle | ns | |
|---|---|---|
| uaddi8 line, 33 elements | 17.45 | the region's matched delay |
| uaddi8 join (14-input C-tree, 2 levels) + uor | 4.15 | |
| ulink_n93__0_folink (fork-out link) C + DACK | 2.92 | the region's output latch |
| uaddi8_fo (the fork's ack C-element) | 1.42 | |
| ulink_n67__0 (copy link umux3 -> uaddi8): releases (C fall + DACK), later re-latches | 2.38 + 0.73 | |
| ufork11 (umux3's output fork) ack falls | 0.67 | |
| ulink_n73__4 (umux3's SELECT link, stage 1) C + 5-element request line | 1.15 + 2.46 | |
| umux3: select LUT + uor + 4-element line | 1.29 + 1.04 + 3.11 | |
| **total** | **38.78** | matched-delay elements: 42 of them, 23.0 ns (59 %) |

- The region (line + join, 21.6 ns) is about Dynamatic's whole iteration (21.09).
- The mux and its select link cost 9.05 ns.
- The handshake around them costs 8.1 ns.
- The next cycles are close behind:
  - 38.758 (the same through ulink_n97_folink);
  - 38.386 (through umux1 instead of umux3);
  - **37.596: the R-only ring.** This is the rising pass of the loop-carried value: folink 4.46, steer 1.67, 2-stage
    loop-back pipe 3.24, umux1 5.46, copy link 1.28, uaddi8 21.48.
- **Even with every fall free (two-phase), quadrec's iteration drops only 3.05 %, less than the 3.44 % it needs.**

**varshift s1 ship, 47.084 ns** (same cycle as at meas). It is ONE channel's four-phase cycle, both phases, with A =
ulink_n60__2 (a copy of the INVARIANT v, 2-stage pipe):

| on the cycle | rise / fall ns |
|---|---|
| A = ulink_n60__2 | 1.67 / 1.67 |
| uxori15 join (15 inputs, 2 levels) | 2.66 / 2.66 |
| uxori15 uor + line (46 elements) | 1.54 + 24.53 / 1.63 (fast fall) |
| ucond_br16_j (the steer's join with the loop test) | 1.54 / 1.54 |
| ucond_br16 | 1.57 / 1.57 |
| ulink_n_trueResult_24 (B, loop-back pipe stage 0) C + DACK | 2.26 / 2.26 |

- The line (24.5 ns, 52 %) equals Dynamatic's whole period.
- The handshake (both phases) is 30 %.
- R-only floor 38.18 ns; two-phase 42.27 (-10.2 %). The next cycle is 46.44, through v's other copy ulink_n60__3.

**What the body region joins** (shipped kernel.v = HEAD's emission with BDC_AUTO=1 and the spec's ENV):
- quadrec uaddi8 joins 14 channels for 4 values: a x1, b x2, c x3, d x4 (one link per fork copy), plus 4 one-bit links of
  the constant 3 (a free-running source; the data is folded by BDC_CONST_DATA).
- varshift uxori15 joins 15 channels for 3 values: acc x1, v x4, i x4, plus 6 constant channels.
- Both kernels: no memory, no load / store, no muli, no DSP (checked in the u4 MLIR).

At meas, on the v30 edge rungs (trace38 / dctl graphs, 8eb763d9512916cd), quadrec's binding cycle is instead the
region's own local cycle (19.503 ns): A = ulink_n64__3, then uaddi8, uaddi8_fo, ulink_n97_folink. It has a 6.4 % R-only
margin there, and **only 3.0 % at SLOW_MAX on the shipped route**: the lines are longer at ship and the mux / select
matched delays scale up. This is trace38's M9 (the fused x4 body pays its four-phase handshake every iteration). At
SLOW_MAX on quadrec it is coupled to the loop-header mux's handshake.

## 2. Which general change could take them under 1.5x

### 2a. Method: optimistic bounds on the event graph (keep/bound.py)
- **The edit.** For each candidate, the arcs INTO the instances the change would remove get weight 0, and the period is
  recomputed with maxplus.mcr, as whatif.py does. research/tools/eventgraph is only read; bound.py is a new file.
- **Why a bound.** Nothing is added back for what a real change puts in place: a wider latch, more wire, a longer line,
  the selfork init link's two stages. A candidate whose bound misses the target cannot reach it.
- **ns figures** are the percentage of the main iteration times our 4-seed main-loop time at SLOW_MAX (quadrec 3540 ns,
  varshift 4890 ns).
- **Sources.** SLOW_MAX ship graphs: keep/bound_smax_*_s1_ship.txt (primary). Meas edge-rung graphs:
  keep/bound_meas_*.txt (secondary). Each file gives the cycle after the edit.

| candidate (general form) | quadrec SLOW_MAX ship (meas d1) | varshift SLOW_MAX ship (meas d3) | why |
|---|---|---|---|
| read-only arrays on port B | 0 | 0 | no memory in either kernel |
| multiplies out of the accumulator's loop region | 0 | 0 | no multiply |
| item 11: more than one iteration in flight | 0 | 0 | every loop-carried value crosses the whole body each iteration: one token per ring, a true recurrence. Dynamatic also runs II = 1 with one iteration in flight. More tokens cannot shorten one stage's handshake or the rising pass |
| loop-header selects from the test's fork (selfork) | **0.00 %** (0.00) | **0.00 %** (0.00) | edit: the control merge, its olink / rlink, the index fork, the control steer and its link -> 0. On quadrec the select link n73__4 IS on the cycle, but it waits for the mux's ack, not for the select token, and selfork keeps the select links and the muxes. bd_mux's j0 C-element (INIT AE08) also holds z_req until the entry input falls, so selfork cannot remove M11 at the muxes |
| invariants held, not circulated | **0.00 %** (0.00) | **-2.20 %, -108 ns** (-0.94) | quadrec's n is not a body operand. varshift's binding A is a v copy; then a constant channel binds |
| constants out of the region's join | 0.00 % (0.00) | 0.00 % (0.00) | never the last input alone |
| v held + constants out | - | -2.43 %, -119 ns (-3.50) | then an i copy binds |
| v held + constants out + i deduplicated | - | -4.65 %, -227 ns (-5.04) | then acc's own link binds |
| join one C-tree level (falls; needs <= 4 inputs) | **0.00 %** (-2.48) | -2.63 %, -129 ns (-2.62) | quadrec's SLOW_MAX cycle crosses the join only rising, where the line absorbs a faster request. Fork dedup, quadrec's way to 4 inputs, measured +7.5 % SLOWER on quadrec (forkdd_a, journal 12-15 00:55) |
| link before the fork of a multi-result region (one W=128 link, then the fork) | **-2.54 %, -90 ns** (-3.88) | n/a | removes the fork's ack C-element; a 128-bit link's enable fans out to 64 latch sites instead of 16 |
| the mux's select link removed | -1.01 %, -36 ns | 0 | |
| loop-back pipes 1 stage instead of 2 | 0.00 % | - | they are only on the R-only ring |
| pipe 1 stage + link before fork + select links removed | -5.34 %, -189 ns | - | three changes, each at its bound; the R-only ring binds next (36.71) |
| all muxes free (reference) | -4.54 % | 0 | |
| the steer's own join off the cycle | - | -6.52 %, -319 ns (-6.35) | needs a new timing constraint (the test before the region's request) in the sizer |
| two-phase protocol (reference; four-phase is the owner's decision) | **-3.05 %, -108 ns** (-6.41) | -10.22 %, -500 ns (-14.97) | quadrec's R-only ring is 3.05 % below its period at SLOW_MAX |

Needed: quadrec -152 ns (-3.44 %), varshift -89 ns (-1.56 %).

### 2b. The x8 form at SLOW_MAX (new: keep/smax_quadrec8_s4_x8/)
- **What was run.** The farm's own rebuild of quadrec s4 x8: the rcache entry o_quadrec_s4_034eaf88, filled by
  kwin_ship_x8 task 11 at 08:54Z; sdf 034eaf88 and fasm 9e9cee15 equal the spec's / ship's; nextpnr 8eb763d9512916cd.
  It was dumped the same way: SLOW_MAX, answers 10 / 10 = vec.exp, EQUIVALENT.
- **Missing: no event graph.** Its dump did not split, so eventgraph.py read the whole 7.5 GB VCD, reached 36 GB RSS and
  was killed by PID. No kernel window either: the dump has no kwin monitor; kwin_ship_x8 task 11 will give it.
- **Bench-inclusive SLOW_MAX sum: 4740 ns, against x4 s4's 4980 (-4.8 %).** Its kernel
  window is 4245-4300 ns against 4519.6 (-5 to -6 %; see "Bench share" below). Per call:
  - long calls (n = 256 / 64 / 33): 2232 / 648 / 396 against 2664 / 744 / 456 (-588 ns). One x8 iteration is ~67 ns,
    i.e. 33.6 ns per 4 trips against x4's 40.35 (-17 %);
  - n = 4 and n = 5: **312 / 372 against 156 / 180 (+348 ns)**. n % 8 sends those 4-5 trips into the one-trip remainder
    loop at ~40-57 ns per trip, where x4 ran one main iteration.
- **Bench share.** On 11 of the 12 routes with both numbers, the bench latency sum minus the kernel window (lat_smax_ns - kwin_smax) is
  440-495 ns: x4 quadrec s2-s4, x4 varshift s1-s4, x8 varshift s2-s4, x8 quadrec s1. So x8 s4's kernel window is about
  4740 - (440..495) = **4245-4300 ns**.
  - The exception is x4 quadrec s1 (4080 - 4397 = -317). Its batch 3 (n = 256) has latmin 152 cycles against latmax 216
    (keep/eg_smax_quadrec_s1_ship/benchres.txt). 152 cycles = 1824 ns is below that call's floor (64 x 37.6 ns R-only =
    2406 ns), so lat_smax_ns undercounts on that route.
  - kwin is not affected: it matches the graph's period. Treat lat_smax_ns as unreliable when latmin != latmax.
- **x8, measured on kwin_ship_x8** (results at origin/claude/cluster a5a0a0fbdd, 09:41Z; nextpnr 8eb763d9512916cd):
  - varshift s2 **4786.6 ns** (task 17; -7.5 % on the same seed's x4), s3 **5291.3** (task 18; -12.8 %), s4 **4914.6**
    (task 19; -19.2 %);
  - quadrec s1 **4096.0 ns** (task 8; -6.85 % on x4 s1's 4397.3).
  - Still running at 09:41Z: task 11 (quadrec s4) and task 16 (varshift s1). quadrec s2 / s3 (tasks 9 / 10): NO-CHECK.
- **Projections** (keep/x8proj.py -> x8proj.txt, written before tasks 8 / 17 landed; redone in x8proj2.py -> x8proj2.txt):
  - **varshift s2: predicted x0.81-0.87, measured x0.925. Too optimistic.** Redone with three seeds measured and s1 at
    x0.808-0.925: 4-seed mean 4826-4982 ns, **1.30-1.34**. If s1's x8 is no faster than its x4: 1.37. varshift is under
    1.5x as long as task 16 passes (the table needs all 4 x8 seeds).
  - **quadrec s1: predicted ~4218 ns (mean change), measured 4096.0, 2.9 % better.** Redone with s1 measured, s4 at
    4245-4300 and s2 / s3 at their meas-latency projections (4242 / 4328): 4-seed mean ~4230-4240 ns, **1.48-1.49**.
    That is at the bar, inside this method's error (it was 3 % off on s1).

### 2c. Ranking (predicted ns gain on the two kernels, then risk to other kernels)
1. **x8, the form** (in the flow, in flight; not a compiler change).
   - varshift: measured -7.5 / -12.8 / -19.2 % on s2 / s3 / s4, projected 1.30-1.34. Done once kwin_ship_x8 task 16
     (s1) lands.
   - quadrec: measured -6.85 % on s1 (estimated -5 to -6 % on s4), projected 1.48-1.49: at the bar, not clearly under
     it. Only 2 of its 4 seeds can be timed: tasks 9 / 10 (s2 / s3) are NO-CHECK, REBUILD-FAILED, as the request
     predicted.
2. **The x8 remainder: an x4 step before the one-trip remainder loop** (n % 8 >= 4 runs one 4-trip iteration). This is
   new, suggested by 2b. It is general: a frontend unroll structure, keyed on nothing.
   - quadrec s4 x8: it would take back most of the +348 ns of n = 4 / 5 (one x4 iteration ~40 ns instead of 4-5 trips
     at ~50 ns). Estimate -250 to -350 ns, giving **~1.35-1.40 on quadrec**.
   - Risk: other x8 kernels change only where n % 8 >= 4 (their vectors decide), and never at the main loop.
   - Dynamatic gets the same menu (PROGRAM 4.2). Its x8 is slower than its x4 (u8 3687 against x4 2851 ns on quadrec),
     and an x4 step cannot fix its longer x8 period, so its pick should stay x4. To be checked, not assumed.
   - **Not cheap.** It needs fe_unroll.py, new fixtures for both sides, and rebuilt routes.
3. **varshift-only arity changes:**
   - invariant v held: -108 ns at the bound, alone just over varshift's -89. Not needed once x8 lands. Holding an
     invariant needs a new bundling rule for a value with no handshake, in memo-key files, and touches 81 of 219
     header muxes;
   - join one level: -129 ns;
   - steer join: -319 ns.
4. **Link before the fork of a multi-result region:** quadrec -90 ns at the bound, against -152 needed.
   - Risk medium-high: every RING_FUSE=2 multi-result cell has per-result fork-out links today. On countloop, M6 is
     exactly that decoupling.
   - Not cheap: the emission, the sizer's BDC_FORK_OUT_LINK names, oshare.py and the ring counts all assume fork-out
     links.
5. **Selfork:** 0 at the bound on both kernels (SLOW_MAX and meas). It is cheap and general, and predicted to help
   twoloops, fill and collatz64 (its PREDICTION: -8 to -19 %). quadrec and varshift make good NULL controls for its A/B
   (predicted 0.99-1.00).
6. **Port B, multiplies out of the loop region, item 11:** 0 on both kernels, by structure.

**Answer to 2. No general compiler change from the list takes quadrec under 1.5x, even at its optimistic bound.** On
quadrec's shipped route at SLOW_MAX the x4 iteration is within 3.05 % of its rising-pass floor, so no handshake-side
change can reach the -3.44 % needed. The best single structural change, link-before-fork, tops out at -90 ns against
-152. **varshift needs no compiler change:** its x8 form, measured on 3 seeds, projects to 1.30-1.34. For quadrec, x8
alone projects to the bar (1.48-1.49, s1 measured). The lead that clears it is the x8 form's remainder structure (2c
item 2), estimated 1.35-1.40, which is a frontend change, not cheap.

## 3. Plan (nothing was patched: no candidate is cheap and clears the bar)
1. **Read kwin_ship_x8 when it lands** (main session):
   - varshift s1 (task 16; s2 landed at 4786.6): prediction 4311-4935 ns, which gives a 4-seed x8 mean of 4826-4982,
     ratio 1.30-1.34;
   - quadrec s4 (task 11; s1 landed at 4096.0): prediction 4245-4300 ns at SLOW_MAX (this helper's bench sum 4740 ns,
     minus the 440-495 ns bench share seen on 11 routes).
2. **quadrec x8 to 4 seeds:** s2 / s3 x8 do not rebuild (REBUILD-FAILED). Either time ship_v32s234x8's rebuilt x8 routes
   for s2 / s3 (sdfs b80e8ac7 / a6477880, per kwin_ship_x8.sh's header), or build fresh x8 routes for them. Prediction:
   4-seed mean 4170-4300 ns, ratio 1.46-1.51. Decision: the table takes x8 for quadrec iff its 4-seed mean beats x4's
   4429 ns.
3. **If quadrec x8 lands at 1.5x or above: the x8 remainder structure** (2c item 2). In order:
   - a PREDICTION per kernel and form, with Dynamatic's same-menu row;
   - the frontend change;
   - emission diffs over the x8 fixtures (only the remainder region should differ);
   - an A/B on the x8 kernels: quadrec, varshift, horner, iterative_sqrt, countloop, twoloops, xorshift; 4 seeds each.
4. **Selfork's A/B** (research/data/selfork/ab, to be re-cut for v32): add quadrec x4 and varshift x4 as null controls,
   predicted 0.99-1.00 (this file's bounds: 0 on both main iterations).
5. **Not worth building for these two kernels:** port B, multiplies out, item 11, fork dedup, the join level,
   link-before-fork alone, and the decoupled / two-phase controllers (dctl, and the owner's four-phase decision).

## 4. What this does NOT show
- **Not measured as changes.** No candidate was built: every structural gain above is an optimistic graph bound, not a
  measured A/B. The x8-remainder estimate is arithmetic on one seed's bench latencies.
- **One seed per graph.** The SLOW_MAX graphs are s1 only. varshift s3 / s4 run 54.5 ns per iteration against s1's
  47.2, and their cycle was not graphed.
- **No x8 kernel window from this helper.** This helper's quadrec x8 s4 figure is a bench-inclusive sum, not a kernel
  window. The measured x8 windows (quadrec s1, varshift s2-s4) are the farm's, from kwin_ship_x8.
- **Model, not silicon.** Everything is the fid model at prjxray's SLOW_MAX column (and the meas band for the secondary
  graphs). No board, and no FAST corner.
- **Binary mismatch.** Our routes are a18 and Dynamatic's are a21, as in the table.
- **No ANNOTATE check.** The dumps ran on the compiled simulator (fullstack_dump.sh's), which has no iverilog
  ANNOTATE_DONE line. The checks were the answers (10 / 10), fasm_equiv, and the exact reproduction of kwin_ship's
  SLOW_MAX bench latencies.
