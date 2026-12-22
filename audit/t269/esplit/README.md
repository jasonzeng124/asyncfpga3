# T269 esplit -- is a rule E row that is negative under skew.py's guard a real race in the GLS? (FINAL, 2026-12-22 16:5x UTC)

Status: FINAL. Everything below is MEASURED unless it is marked otherwise. "What I did not do" is at the end.
The interim version (15:5x UTC) gave two br12 corner margins from a periodic monitor dump that was not the run's last.
They are corrected here: draw 10101 br12 +130952 (not +131023) and SLOW_MAX br12 +251194 (not +251307).

## Answer
1. **The rows exist on v30's own route.** I rebuilt flow v30's prime s1 x2 route byte for byte (nextpnr SDF 8a83762f; the
   in-place sizer's rounds match the farm's). At FAST_MIN under 0.772 / 1.155, 16 rule E rows are negative.
   - The worst is ucond_br12 (guarded -6593 ps, raw +25871).
   - Research's cited rows br9..11 are at -1326 / -1568 / -1385.
   - With no guard (1 / 1) nothing is negative. The thinnest unguarded row is the bd_mux join umux1.uj1 (raw +270 ps).
2. **At skew.py's own split (request x0.772, select x1.155) nothing computes wrong or hangs.** This holds for umux1.uj1,
   br12 and br10, on 44 calls with 2 runs each, all 44 / 44 against my own oracle with 0 hangs. For umux1.uj1 and br12
   it also holds on the suite's 12 vectors (12 / 12 each).
3. **umux1.uj1 is a real race, and rule E predicts it to the ps. Losing it is harmless for a wide range.**
   - In the GLS at FAST_MIN, the request and select reach the gate after exactly the rule's 853 / 583 ps.
   - The select arrives late (after the request rose) at every select change, exactly from the rule's zero split
     (ks/kr 1.463, select 3 ps late) onward.
   - Outputs stay correct up to ks/kr 5.18 (kr 0.772, ks 4; select 1.67 ns late): 44 / 44.
   - It fails from ks/kr 6.48 (ks 5; select 2.26 ns late): 3 hangs, then X state from call 11 on (8 / 44 correct).
   - At 7.77 (ks 6; select 2.84 ns late) 4 of 44 calls hang. These are the same 4 calls that hang at 12.95.
   - So the failure lies between 3.5x and 4.4x rule E's zero ratio. It shows up as hangs and X state, never as a clean
     wrong value.
4. **br12 is a real race, but not where rule E puts it.**
   - The GLS margin at FAST_MIN is 89.5 ns, against the rule's raw 25.9 ns. The request arrives exactly at the rule's
     95232 ps. The select's last change comes at most 5.7 ns after the launch, against the rule's latest path of 69.4 ns.
   - Under the split the margin stays positive up to ks/kr 3.70 (+4.9 ns).
   - From ks/kr 4.10 the select changes after the request has risen (up to 1.6 ns late) and calls hang. From 5.01 calls
     also give wrong answers (n = 9 -> 1).
   - Rule E's zero is ks/kr 1.373. The GLS loses the race between 3.70 and 4.10.
   - The select event that sets the margin under the split is not a scaled copy of the unsplit one. At ks/kr 3.70 it comes
     35.9 ns after the launch, against 9.1 ns if the FAST_MIN event were simply scaled. The select pin also changes 628
     times instead of 200. The split brings new, later select events into the window. Neither the rule's path sum nor
     the unsplit GLS margin predicts where the race is lost.
5. **br10 (one of research's cited rows) is a real race, also not where rule E puts it.**
   - At FAST_MIN the GLS margin is +5325, against the rule's raw +1792. The request arrives exactly at the rule's 9500 ps.
     The select's last change comes at most 4.2 ns after the launch, against the rule's 7.7 ns.
   - With outputs correct, the margin is +2628 at skew.py's split (ks/kr 1.496) and +382 at ks/kr 2.238.
   - At ks/kr 2.475 the race is lost once (select 138 ps late at br10's first request), and outputs are still 44 / 44.
   - At 2.738 the select is 610 ps late at its first request; one call hangs and the circuit is in X state from call 11
     on. At 3.35, 7 of 18 calls hang.
   - Rule E's zero is ks/kr 1.233 (9500 / 7708). The race is lost between 2.24 and 2.48, and the circuit fails between
     2.48 and 2.74. The GLS's own FAST_MIN path times (9500 / 4175) put the zero at 2.28, inside the bracket.
6. **So, is the failing split the one rule E predicts (ks/kr = t_req / t_sel)?**
   - umux1.uj1: yes for the race, to the ps. The circuit only fails at 3.5x..4.4x that split (hang / X state).
   - br12: no. Predicted 1.373, lost between 3.70 and 4.10.
   - br10: no. Predicted 1.233; race lost between 2.24 and 2.48; failure between 2.48 and 2.74.
   - For br9..15, the rule's select path at FAST_MIN is far longer than any select change the GLS shows on these
     vectors.
   - For the two rows split, rule E's ratio is conservative by 1.8..2.2x (br10) and 2.7..3.0x (br12). That holds only
     for the vectors run; see "What I did not do".
7. **The flow's own simulations never produce such a split.**
   - On umux1.uj1 and br12, meas, SLOW_MAX and the farm's 4 m50 draws give a select/request ratio of 0.942..1.016
     relative to FAST_MIN (gen.py's own delays, scatter included).
   - In 400 m50-model draws the ratio stays in 0.877..1.133 (umux1.uj1) and 0.933..1.033 (br12).
   - Rule E's zero for these rows is at 1.37..1.46. The GLS fails from 3.7 (br12) and 5.2 (umux1.uj1).
   - I did not put br10's paths through the draw model. Its select path has flat DSP arcs (FAST_MIN = SLOW_MAX), so slow
     corners speed its select relative to its request. In the GLS its corner margins are +5162..+11634, against +382 at
     its last clean split.
   - In the GLS, all six flow corners and draws I ran give 44 / 44 with 0 violations on all 36 E-row gates and all 24
     steers. umux1.uj1 and br12 have a larger margin than at FAST_MIN in every one. br10 has a smaller one once:
     draw 10101, +5162 against +5325.
   - The model cannot reach the split. All its classes are carried from one band, and its scatter is per element and
     averages out. Both paths of umux1.uj1 and of br12 are LUT and wire lines with close SLOW_MAX / FAST_MIN ratios, so
     they move together.

## 1. Rebuild (scripts/build.sh, build/build.log, build/toolchain.txt)
- The tree is a `git archive 00e44cfee` (flow v30; farm record cluster results/val_build_s1/2: "kernel prime seed 1 form x2
  (flow v30 at 00e44cfee ...; nextpnr 8eb763d9512916cd)"). It is not a worktree, and no git state was touched.
- Spec files come from research 4c3a1e07df. The x2 fixture md5 is a15a9076, as in research/data/validation/vedge.sh.
- TC = $SHARED/research_tc/npnr_a18. cells/verify/toolchain.sh: 10 ok, 0 MISSING, sha256 8eb763d9512916cd.
- The builder is audit/t205/build.sh adapted with board_rebuild.sh's INPLACE env:
  NEXTPNR_SIZER=research/tools/inplace/size_step.sh, SZ_R, SZ_START, plus the spec's whole ENV.
- Result:
  - nextpnr SDF **8a83762f = spec / farm**.
  - Sizer rounds (build/summary.txt) are identical to the farm's auto/sizer_0.txt:
    - round 1: short 53, up 8, down 58, added 1411, removed 94, elements 1756;
    - round 2: short 2, elements 1093;
    - round 3: clean.
  - The 4 recorded trims were applied with 0 refused. The trimmed fasm is f9e62f00 and differs from the untrimmed one only
    in 8 INIT lines. The spec records no fasm md5, so this cannot be checked against it.
  - bit ca0a40f7; ffmux_scan clean.
  - The prjxray SDF (xray_delay.py) is edde50cb, identical whether made from the trimmed or the untrimmed json.
- The GLS netlist is decoded from my own bitstream: fasm_equiv VERDICT EQUIVALENT.

## 2. Rule E rows at FAST_MIN (ca/; scripts/ca.sh)
**How the rows were computed**
- corner_audit.py --fast-min --no-size with run2.sh's knobs: BD_SKEW_MUXN=1, BD_SKEW_E_JOIN= (empty),
  BD_SKEW_E_JOIN_DEPTH=1, CA_FAST, BD_RAM_GUARD_PS=400, STEER_SELF, JOINAWARE, AND_JOIN, SIZERULE, BENCHCAP.
- It ran on the trimmed routed json and its prjxray SDF.
- corner_audit.py, skew.py and tighten.py are identical at 00e44cfee and 4c3a1e07df, so divack is not in them.
- I ran a patched COPY of skew.py (scripts/skew_patched_copy.py, diff in scripts/skew_patch.diff). The patch only records
  the walk's request and select paths (T269_PATHDUMP) and changes no decision.

**Rows under 0.772 / 1.155** (16 negative; the LUT6 halves equal the LUT5 halves)

| row | t_req | t_sel | raw | guarded |
|---|---|---|---|---|
| br12 | 95232 | 69361 | +25871 | -6593 |
| br14 | 95193 | 69317 | | -6572 |
| br15 | 95229 | 69292 | | -6515 |
| br13 | 95200 | 69243 | | -6481 |
| br10 | 9500 | 7708 | +1792 | -1568 |
| br11 | 9542 | 7577 | +1965 | -1385 |
| br9 | 9461 | 7472 | +1989 | -1326 |

Also negative:
- br6 / br8 / br7: -378 / -352 / -225
- br4 / br5: -93 / -66
- umux2.uj0: -61
- umux0.uj0: -40
- umux1.uj0 / uj1: -28 / -14

**Rows unguarded (1 / 1).** None is negative. The thinnest is umux1.uj1: req 853 ps via ulink_n39__1.rdly (4 elements),
sel 583 ps via ulink_n39__1.lat.odd, raw +270. Next are umux1.uj0 (+286) and umux0.uj0 (+339).

**Cross-check of t_req / t_sel by my own sum of the SDF arcs** (scripts/pathsum.py sdf; rows/*_pathsum.txt list every arc):
br12 95232 / 69361, umux1.uj1 853 / 583 and br10 9500 / 7708. All three equal the rule's values to the ps.

**The two paths of br12** (launch ulink_n46.ctl O6 = net n46_req; nothing shared after it, tc 0)
- Request: ucmpi4.ujoin -> ucmpi4.udly (512 chain LUTs; trimmed 515 -> 512, and the walk enters at g[3]) -> ucond_br12_j
  -> steer A5. That is 1029 arcs and 514 instances found only on this path.
- Select: ulink_n46.uack -> udivui0.uhold -> udivui0.dtap[1..256] (the divider's own 256-LUT tap line) -> divider logic
  -> ucmpi4 compare -> steer A1. That is 543 arcs and 271 instances found only on this path.
- Both paths are LUT delay lines.

**The paths of br10**
- Select: the ulink_n31__2 latch -> DSP48E1 multiply (i*i; its arcs are flat, FAST_MIN = SLOW_MAX for some of them)
  -> CARRY4 compare -> steer.
- Request: ucmpi3's join -> udly chain -> ucond_br10_j -> steer.
- That is 42 request-only and 9 select-only instances (rows/br10_split.lst).

## 3. GLS split replay (g/*.judge, g/*.log.txt, g/points.txt)
**How the GLS ran**
- Flow v30's own GLS: cells/gls/ps/build_ps.sh in bit mode (netlist decoded from my bitstream, gsplit harness,
  GLS_MODEL=fid, per-pin TRANSPORT LUT arcs), column FAST_MIN.
- Monitors:
  - audit/t83 steer monitor and t104 latch monitor;
  - scripts/mon_pair.py (my own), at all 36 E-row gate pin pairs after interconnect (rows/pairs_all.txt). For each it
    records:
    - "margin": the minimum over request rises of t(rise) - t(last select change);
    - "viol": select changes made while req = 1;
    - "late": the largest such lateness.
    The late column exists from the umux1 t0 run on; the t = 1 and t = 3 runs of br12 and umux1 predate it.
  - The same script with MONLAUNCH (rows/launch.txt): for each launch-net rise, eff_req (time to the gate's next request
    rise) and eff_sel (time to the last select change before it).
- Split: scripts/sdf_split.py, my own SDF scaler, chosen instead of band arithmetic (bands interpolate FAST_MIN..SLOW_MAX
  per arc, so "x1.155 of FAST_MIN" is not one band).
  - Every IOPATH of an instance only on the request path, and every wire into it, is multiplied by kr.
  - The same for the select path, multiplied by ks.
  - The gate's own last wire on each side is scaled too.
  - Each arc is rounded to the ps.
  - Lists are in rows/*_split.lst.
  - Family: kr = 0.772^t, ks = 1.155^t (t = 1 is skew.py's point); a few points fix kr = 0.772 and vary ks.
  - The column "rule E at split" is the two path sums after exactly this scaling and rounding (scripts/split_sum.py),
    i.e. the rule's raw margin for the split SDF. The GLS's own request time under the split equals it to the ps
    (br12 t = 3.25: 40810).
- Vectors:
  - oracle/vec_short.hex: prime's 8 short suite vectors plus 36 of my own across the uint range (0xFFFFFFFF, 0xFFFFFFFE,
    0x80000000, 0xFFFFFFF1, 0xFFFFFFF7, 0xDEADBEEF, 0x5A5A5A5B, 0x12345677, 0xFFFF0001, squares 25..961, primes 7..65521,
    0..4). Results alternate 0 / 1, so every select flips between calls.
  - oracle/vec_suite.hex = kernels/prime/vec.hex (12 vectors, up to 997^2 = 0xF2AD9).
  - NRUNS=2.
- Oracle: gcc on the fixture's own prime(), identical to kernels/prime/prime.c, applied by scripts/judge.py. It checks
  odata, completed, DONE, sig = rotl(r)^r, and mism_st bits 0 / 2. It reproduces the farm's draw 10101 at 12 / 12.
- HANG: no result TBATCH after the call starts. TBATCH is 100 us for vec_short, 400 us for SLOW_MAX and 700 us for the
  suite.
  - The slowest vec_short call takes 49 us at FAST_MIN (0xFFF1, host overhead included) and 69 us at meas.
  - Split HANGs report 0..1 completed of 2 after 8304..8320 cycles, except the umux1 ks = 6 and ks = 10 HANGs, which report
    0 completed and 0 cycles. At FAST_MIN the same calls need at most 2990 cycles.

**Results** (vec_short = 44 calls unless marked; "stopped" = the run was killed after N calls to free cores. The calls
before the stop are judged; the rest count as missing.)

| row | point | kr | ks | ks/kr | rule E at split (ps) | GLS outputs | gate monitor |
|---|---|---|---|---|---|---|---|
| all | a: FAST_MIN | 1 | 1 | 1 | (table below) | 44/44; suite 12/12 | 0 viol on all 36 gates, all steers, all latches |
| br12 | b: t=1 | 0.772 | 1.155 | 1.496 | -6453 | 44/44 | margin +67212, 0 viol |
| br12 | c: t=0.787 | | | 1.373 | 0 | not run | t = 1 already has +67 ns |
| br12 | t=3 | 0.4601 | 1.5408 | 3.349 | -62743 | 44/44 | +12077, 0 viol |
| br12 | t=3.25 (run twice) | 0.4314 | 1.5974 | 3.703 | -70025 | 44/44, 44/44 | +4873, 0 viol |
| br12 | t=3.5 (run twice, identical) | 0.4043 | 1.6556 | 4.095 | -76609 | 41/44; 3 HANG (n=9 twice, 0xFFFF0001) | 481 viol in 580 select changes, up to 1633 ps late |
| br12 | t=4 (stopped after 18 calls) | 0.3552 | 1.7796 | 5.010 | -89615 | 14 ok; n=9 -> 1 WRONG; 3 HANG (n=7, 0xFFFFFFF1, 0xFFFFFFF7) | 87 viol, up to 14474 ps late |
| br12 | t=5 (stopped after 14 calls) | 0.2742 | 2.0555 | 7.496 | -116540 | 12 ok; n=9 -> 1 WRONG; HANG 0xFFFFFFFF | select changed once in 1144 requests (stuck) |
| umux1.uj1 | t=0.92 | 0.7881 | 1.1418 | 1.449 | +4 | 44/44 | margin +4, 0 viol |
| umux1.uj1 | c: t0=0.9447 | 0.7831 | 1.1458 | 1.463 | -3 | 44/44 | 76/76 viol, 3 ps late |
| umux1.uj1 | b: t=1 | 0.772 | 1.155 | 1.496 | -14 | 44/44; suite 12/12 | 76/76 viol; suite 20/20 viol, 14 ps late |
| umux1.uj1 | t=3 | 0.4601 | 1.5408 | 3.349 | -503 | 44/44 | 76/76 viol |
| umux1.uj1 | ks=4 | 0.772 | 4 | 5.18 | -1673 | 44/44 | 77/77 viol; first 1673 ps late; also one select pulse (2 changes 483 ps apart) 187 ns into a standing request |
| umux1.uj1 | ks=5 | 0.772 | 5 | 6.48 | -2256 | 8/44; 3 HANG (0x5491, 9, 0xFFFFFFFF); from call 11 on all 33 calls end in X state | first viol 2256 ps late; same 187 ns pulse; umux3's 3 gates 3 viol each |
| umux1.uj1 | ks=6 | 0.772 | 6 | 7.77 | -2839 | 40/44; 4 HANG (0x5491, 9, 0xFFFFFFFF, 11) | 77 viol; first 2839 ps late; same pulse as ks=4; umux0.uj0 / uj1 1 viol each (a select change 194 ns into a request) |
| umux1.uj1 | ks=10 (stopped after 20 calls) | 0.772 | 10 | 12.95 | -5171 | 16 ok; 4 HANG (0x5491, 9, 0xFFFFFFFF, 11) | 27 viol in 30 select changes, up to 5171 ps late |
| br10 | b: t=1 | 0.772 | 1.155 | 1.496 | -1553 | 44/44 | +2628, 0 viol |
| br10 | t=2 | 0.5960 | 1.3340 | 2.238 | -4614 | 44/44 | +382, 0 viol (br9 +921, br11 +897) |
| br10 | t=2.25 | 0.5589 | 1.3831 | 2.475 | -5358 | 44/44 | 1 viol: select 138 ps late at br10's first request (LUT5 half); otherwise +350 (LUT6 half +99) |
| br10 | t=2.5 | 0.5236 | 1.4337 | 2.738 | -6061 | 10/44; HANG 0x5491; from call 11 on all 33 calls end in X state (bench state "@ANE") | br10 select 610 ps late at its first request; br9 / br10 / br11 / umux3 viol |
| br10 | t=3 (stopped after 18 calls) | 0.4601 | 1.5408 | 3.349 | -7492 | 11 ok; 7 HANG (0x5491, 11, 13, 0xFFFFFFF1, 101, 0xFFFFFFF7, 1009) | br10 select 1555 ps late at its first request; br10 makes only 8 requests in 815 us; br9 / br11 8 viol each |
| br12 | b: t=1, suite (12 vectors) | 0.772 | 1.155 | 1.496 | -6453 | 12/12 | +67836, 0 viol on all 36 gates |

- umux1.uj1 brackets rule E's zero to the ps: margin +4 at t = 0.92 (rule +4) and select 3 ps late at t0 (rule -3).
  Its lateness equals the rule's split margin wherever it was recorded: 3 / 14 / 1673 / 2256 / 2839 / 5171 ps against
  -3 / -14 / -1673 / -2256 / -2839 / -5171.
- The 187 ns select pulse at ks = 4, 5 and 6 is not a lateness of the race. It appears in the passing ks = 4 run too.
  - The select (lat.odd's output) changes twice, 483 ps apart (ks = 4), long after the request rose.
  - The split scales lat.odd's whole LUT, including the latch's own feedback arc, which may be why. I did not trace it.
- In every passing split run, all gates outside the split row's family (br12..15 / br9..11 / umux1) keep their FAST_MIN
  margins or larger, with 0 violations (checked on all 36 gates).
- In the failing runs other gates also show violations once the circuit is out of step. They are listed in the table.

**Gate margins in the GLS at FAST_MIN against rule E's raw margin** (a2_fastmin_pairs)
- a3 is identical on all 36 gates.
- On the suite run, br12..15 are 517 ps higher (+90029 / +90115 / +90034 / +90095) and br6..8 are 15 ps higher. The rest
  are equal.

| gate | rule raw | GLS min margin |
|---|---|---|
| umux1.uj1 / uj0 | +270 / +286 | +270 / +286 |
| umux0.uj0 / uj1 | +339 / +509 | same |
| br4 / br5 | +361 / +360 | same |
| br6 / br7 / br8 | +1212 / +1425 / +1249 | same |
| br9 / br10 / br11 | +1989 / +1792 / +1965 | **+5522 / +5325 / +5498** |
| br12 / br13 / br14 / br15 | +25871 / +25957 / +25876 / +25937 | **+89512 / +89598 / +89517 / +89578** |

For the muxes and br4..8, the GLS realizes the rule's race exactly. For br9..15 the select settles far earlier than the
walk's latest path.

**Launch-to-pin delays in the GLS** (scripts/mon_pair.py MONLAUNCH, rows/launch.txt; min .. max over the run)

| launch -> gate | run | launches | eff_req (rule t_req) | select changed in | eff_sel (rule t_sel) |
|---|---|---|---|---|---|
| n46_req -> br12 | FAST_MIN (a3, 44/44) | 862 | 95232 .. 95232 (95232) | 29 | 4526 .. 5720 (69361) |
| n46_req -> br12 | br12 t=3.25 (44/44) | 864 | 40810 .. 40810 (40810 split) | 71 | 6521 .. 35937 (110835 split) |
| n46_req -> br12 | br12 t=3.5 (41/44) | 768 | 1802 .. 38353 (38353 split) | 4 | 5949 .. 6698 (114962 split) |
| n31__2_req -> br10 | FAST_MIN (a3) | 832 | 9500 .. 9500 (9500) | 53 | 1912 .. 4175 (7708) |
| ulink_n39__1.c -> umux1.uj1 | FAST_MIN (a3) | 862 | 853 .. 853 (853) | 76 | 583 .. 583 (583) |

- The request paths happen in the GLS exactly as the rule sums them, split or not. For umux1.uj1 so does the select path.
- For br12 and br10 the select changes much earlier than the rule's latest path:
  - br12 at most 5.7 ns after the launch, against the rule's 69.4 ns;
  - br10 at most 4.2 ns, against 7.7 ns.
  - The br12 select changes after only 29 of 862 launches (the compare result rarely flips).
- GLS margin = eff_req - max eff_sel: 95232 - 5720 = 89512 at FAST_MIN, and 40810 - 35937 = 4873 at t = 3.25.
- br12 under the split:
  - The latest select change moves from 5.7 ns to 35.9 ns after the launch. Pure scaling would put it at 5720 x 1.5974 =
    9.1 ns.
  - The select pin changes 628 times instead of 200 over the run. It already changes 592 times at t = 3, which passes.
  - At t = 3.5 the select changes before the request in only 4 of 768 launches. Its 481 violations are changes after
    the request rose, up to 1.6 ns after. The request also sometimes rises 1.8 ns after a launch, so after the first
    failure the launches and requests are out of step.
  - So the split creates or moves select events into the launch-to-request window. These events neither appear in the
    unsplit window nor follow the rule's 256-LUT tap path (which would be 110.8 ns here).
  - One reading fits the numbers but is NOT shown: the late event belongs to the previous iteration's long select path
    (through the divider's tap line, scaled by ks). It reaches the next window because the loop period shrinks with kr.
  - I did not trace which part of the select cone makes them. The split scales whole instances, so paths inside the
    select cone that pass through both scaled and unscaled instances get skewed against each other. That may be the
    cause, but it is NOT shown.
- How late the select arrives depends on the data. I did not search for operands that would drive the rule's structural
  path (the divider's tap line) all the way to the select pin. So "the GLS never realizes t_sel = 69 ns" holds only for
  these 44 calls and the suite's 12 (on the suite, br12's FAST_MIN margin is +90029). It is not shown in general.

## 4. The flow's own corners and draws (rows/draws_exact_table.txt, rows/mc_*.txt, g/flow_*.judge)
**How the farm's draws are made**
- research/tools/corner/bench_gate_m50.sh's python, copied into scripts/m50_params.py, reproduces the farm record's four
  draw lines digit for digit (prime_bench_gen, K = 10101..10104).
- Per draw it sets one band per class:
  - rest XR in [0.20, 0.31], stratified;
  - chains = XR +- 0.02;
  - CARRY4 / F7F8 carried from XR +- 0.025;
  - RAMB and FF from their own strata.
  The classes are not independent. These are the only knobs that could separate two LUT paths, by up to about 2 %.
- On top of the bands, gen.py adds:
  - a region factor of 1 + 0.02 N per 10x10-slice region;
  - wire-mode scatter of 0.126 per PIP, averaged along each wire;
  - an independent 1 + 0.126 N on every IOPATH arc.
  Averaged over 500+ arcs (br12) or 12 arcs (umux1.uj1), this scatter barely moves a path.

**Realized split on the two paths** (gen.py's own delays, read_sdf of the GLS's re-keyed SDF, the exact env, gen.py's own
RNG order; ratios relative to FAST_MIN; scripts/pathsum.py gen, scripts/draws_exact.sh)

| row | meas | SLOW_MAX | draw 10101 | draw 10102 | draw 10103 | draw 10104 | rule E zero | GLS race lost / fail |
|---|---|---|---|---|---|---|---|---|
| umux1.uj1 ks/kr | 0.991 | 0.981 | 1.003 | 1.016 | 0.942 | 1.001 | 1.463 | 1.463 / 5.18..6.48 |
| umux1.uj1 raw ps | +383 | +762 | +374 | +374 | +415 | +410 | 0 | |
| br12 ks/kr | 0.984 | 0.963 | 0.978 | 0.990 | 0.996 | 0.957 | 1.373 | 3.70..4.10 |
| br12 raw ps | +38318 | +80489 | +40743 | +38339 | +35845 | +45350 | 0 | |

**What else the m50 model can draw on these two paths** (scripts/mc_draws.py; rows/mc_umux1uj1.txt, rows/mc_br12.txt)

The Monte Carlo covers 400 draws, K = 10000 + 100 s + j for s = 1..100 and j = 1..4, as suite_one.sh numbers them.
- Bands come from m50_params.py.
- The region and wire factors are gen.py's own models with seed K, so they are exact.
- The per-IOPATH 1 + 0.126 N factor is drawn i.i.d. from my own stream. It has gen.py's distribution but not gen.py's
  numbers. For K = 10101..10104 the exact values are in the table above.

| row | ks/kr min | median | p99 | max | raw margin min / median / max (ps) | bands only, ks/kr |
|---|---|---|---|---|---|---|
| umux1.uj1 | 0.877 | 0.992 | 1.102 | 1.133 | +254 / +395 / +523 | 0.973 .. 1.011 |
| br12 | 0.933 | 0.981 | 1.027 | 1.033 | +32058 / +39736 / +48168 | 0.960 .. 1.011 |

- In 400 draws, no split comes within 0.33 of rule E's zero (1.463 / 1.373).
- No split comes near the GLS's failing splits.
- The per-arc scatter does widen the umux1.uj1 split. Its raw margin can fall to +254 ps, slightly below FAST_MIN's
  +270, because only 12 arcs are averaged. It stays positive.

**The same corners in the GLS** (vec_short, monitors; GLS margin at umux1.uj1 / br12 / br10)

| corner | outputs | umux1.uj1 | br12 | br10 |
|---|---|---|---|---|
| FAST_MIN (reference) | 44/44 | +270 | +89512 | +5325 |
| meas | 44/44 | +383 | +126646 | +6702 |
| SLOW_MAX (TBATCH 400 us) | 44/44 | +762 | +251194 | +11634 |
| draw 10101 | 44/44 | +374 | +130952 | +5162 |
| draw 10102 | 44/44 | +374 | +127601 | +5848 |
| draw 10103 | 44/44 | +415 | +120749 | +5781 |
| draw 10104 | 44/44 | +410 | +139186 | +6371 |

- The first SLOW_MAX run at TBATCH 100 us gave 42/44. Its two "HANG"s (0xFFF1 and 0xFFFF0001, the two longest loops)
  pass at 400 us, so they were timeout artefacts.
- In the GLS, umux1.uj1's margin in each corner equals gen.py's path sums to the ps (+383 / +762 / +374 / +374 / +415 /
  +410).
- In all six corner runs, all 36 E-row gates and all 24 steers have 0 violations.
- Draw 10101 puts br10 at +5162, below FAST_MIN's +5325. Among these three gates, that is the only corner margin below
  FAST_MIN. I did not compare the other 33 gates across corners.

## What I did not do
- I measured three rows: the worst guarded (br12), the thinnest unguarded (umux1.uj1) and one cited row (br10). I did not
  split br13..15 or br9 / br11 separately; they share their launches and paths with br12 / br10.
- I did not run any large-n prime vector beyond the suite's (up to 997^2). 32-bit primes above ~1e7 take 1500+ trips each,
  too slow for the GLS here.
- I did not search for operands that would make br12's or br10's select take the rule's structural path. GLS margins for
  those rows hold only for the vectors run.
- I did not trace the select cone of br12 under the split (where the 35.9 ns event comes from).
- The split scales whole instances (and the gate's last wires), not single arcs. Other paths through those instances
  (for br12, the divider's internal timing) move with them. Failures were attributed to the gate by the pin monitor only.
- br12 at the rule's exact zero (t = 0.787) was not run, since t = 1 already has +67 ns.
- The failing ks/kr is bracketed, not pinned:
  - br12 between 3.70 and 4.10;
  - br10 between 2.48 and 2.74 (race lost between 2.24 and 2.48);
  - umux1.uj1 between 5.18 and 6.48.
- The pin monitor's counts and margins are from its last periodic dump (every 5 us). The last < 5 us of each run is not
  in them. The first 3 violations per gate print immediately and are complete.
- I did not look at what the bench's X state (bench state "@ANE", from call 11 on at br10 t = 2.5 and umux1 ks = 5) is
  made of.
- The flow's corner GLS is not the farm's own run. I reran them with the same env on vec_short, plus monitors.
- The Monte Carlo's per-IOPATH scatter numbers are not gen.py's (same distribution).
- Runs marked "stopped" were cut short to stay within my 4 cores.

## Files (this directory)
- README.md: this file.
- scripts/:
  - build.sh (rebuild), build_t205_orig.sh, prep_hw.sh (GLS / rule inputs);
  - ca.sh (corner_audit), skew_patched_copy.py + skew_patch.diff (path dump only);
  - pathsum.py (own SDF arc sums; gen.py delays), split_sum.py (path sums after the split);
  - sdf_split.py (split SDF);
  - gls.sh, point.sh, queue.sh, wait_run.sh (GLS runs);
  - mon_pair.py (pin-pair and launch monitors), judge.py (oracle check);
  - m50_params.py, draws_exact.sh, mc_draws.py, family.py (draw model);
  - publish.sh.
- build/: build.log, toolchain.txt, summary.txt (sizer rounds), trim.log, hw_md5.txt (md5 of every GLS / rule input),
  r1_intermediate_route_br11_pathsum.txt (an earlier, non-shipped route; not used above).
- ca/: corner_audit reports and fastmin tables under 1 / 1 (p_g1) and 0.772 / 1.155 (p_g772); paths_g*.txt (path dumps).
- rows/:
  - *_pathsum.txt (every arc of both paths) and *_split.lst (split lists) for br12, br10 and umux1.uj1;
  - split_sums.txt;
  - pairs_all.txt, launch.txt (monitor inputs);
  - draws_exact*.txt, mc_br12.txt, mc_umux1uj1.txt.
- g/: one .judge and one .log.txt per GLS run. The logs omit the periodic monitor dumps but keep each monitor's last line
  per gate. points.txt has one line per run; queue.txt.
- oracle/: prime_kernel.c, prime.h, oracle_main.c, vec_short.hex, vec_own.hex, vec_suite.hex, *.exp_oracle.
