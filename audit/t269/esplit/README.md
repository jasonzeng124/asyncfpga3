# T269 esplit -- is a rule E row negative under skew.py's guard a real race in the GLS? (INTERIM, 2026-12-22 15:3x UTC)

Status: INTERIM. Nothing below is a finding yet unless marked MEASURED.

## Interim answer (15:3x; vec_short only, see below)
- v30's own prime s1 route rebuilt byte for byte (SDF 8a83762f). At FAST_MIN under 0.772/1.155, 16 E rows are negative;
  worst ucond_br12 (-6593 guarded, raw +25871); unguarded the thinnest is bd_mux umux1.uj1 (raw +270 ps).
- In the GLS, the split skew.py's guard assumes (request x0.772, select x1.155) does NOT make the circuit compute wrong or
  hang on either row (44 / 44 right, 0 HANG). For umux1.uj1 the race IS lost at that split -- the select changes after
  the request rose on 76 / 76 select changes (own pin monitor) -- exactly where rule E's raw margin says (the GLS margin at
  FAST_MIN equals the rule's raw +270 ps to the ps); it is benign here, and still benign at ks/kr = 3.35. For br12 the
  GLS margin is 89.5 ns at FAST_MIN (rule: 25.9 ns), 67.2 ns at skew.py's split, 12.1 ns at ks/kr = 3.35: no race lost.
- The flow's own corners/draws move these two paths in the SAFE direction relative to FAST_MIN (ks/kr 0.96..1.01 from
  the bands alone; scatter part pending).
- Pending: the failing split (negative control) for both rows, the t0 bracket, the suite's 12 vectors, the flow's
  meas / SLOW_MAX / 4 draws in GLS with the monitors, the m50 scatter distribution.

## What is being done
1. Own rebuild of flow v30's prime s1 x2 route (research/data/validation/specs/x2/prime_s1.spec, INPLACE=1, want SDF
   8a83762f; farm record cluster results/val_build_s1/2 "kernel prime seed 1 form x2 (flow v30 at 00e44cfee)").
   Tree = `git archive 00e44cfee` (no worktree), spec files from research 4c3a1e07df, x2 fixture md5 a15a9076,
   TC = npnr_a18 (toolchain.sh: 10 ok, 0 MISSING, sha256 8eb763d9512916cd). Builder: scripts/build.sh (from t205/build.sh
   + board_rebuild.sh's INPLACE sizer env). DONE 15:09 UTC (MEASURED): nextpnr SDF 8a83762f = the spec's / farm's;
   in-place sizer rounds identical to the farm's auto/sizer_0.txt (round 1 short 53 up 8 down 58 added 1411 removed 94
   elements 1756; round 2 short 2 ... elements 1093; round 3 clean, final); 4 recorded trims applied, 0 refused, trimmed
   fasm f9e62f00 differs from untrimmed only in 8 INIT lines (the spec records no fasm md5: not checkable); bit ca0a40f7;
   ffmux_scan clean. prjxray SDF (xray_delay.py) edde50cb, identical from the trimmed and the untrimmed json.
2. Rule E at FAST_MIN on that route (corner_audit.py report-only, run2.sh's knobs, --fast-min), guards 1/1 and
   0.772/1.155; path dump by a patched COPY of skew.py (records the walk's request and select paths; no decision changed).
3. Split replay: own SDF scaler (scripts/sdf_split.py) on the route's prjxray SDF, GLS column FAST_MIN (min), request-only
   instances x kr, select-only x ks (+ the steer pin's last wire on its side); flow v30's GLS (cells/gls/ps, bit mode,
   gsplit harness), audit t83/t104 steer + latch monitors, own C oracle (gcc on the fixture's prime.c).
4. Draw model m50 (research/tools/corner/bench_gate_m50.sh): parameters of the farm's 4 draws reproduced exactly
   (scripts/m50_params.py prime_bench_gen 10101..10104 = the farm's draw lines).

## Facts established before the route was ready (MEASURED, flow-side)
- m50 draw parameters: research/tools/corner/bench_gate_m50.sh's own python (copied verbatim into scripts/m50_params.py),
  design string prime_bench_gen, K = 10101..10104, reproduces the farm record's four draw lines digit for digit
  (chains / rest / carry / f7f8 / ram / ff / strata). So the farm's draws ARE m50 with these per-class bands.
- What m50 varies (bench_gate_m50.sh + cells/gls/gen.py, read): ONE band per class per draw -- rest XR in [0.20, 0.31]
  (stratified), chains XC = XR +- 0.02, CARRY4 / F7F8 carried from XR +- 0.025, RAMB / FF from their own strata; the
  classes are NOT independent (all carried from XR). On top: region factor 1 + 0.02 N per 10x10-slice region (all arcs),
  wire-mode scatter 0.126 per PIP averaged over each wire's PIPs (interconnect), and -- in gen.py's perturb() -- an
  independent 1 + 0.126 N(0,1) on EVERY IOPATH arc (cell delays), from one RNG stream in SDF order.
- Band arithmetic is per arc: d = FAST_MIN + b (SLOW_MAX - FAST_MIN). The route's prjxray SDF has very different
  SLOW_MAX / FAST_MIN per class: LUT IOPATH 45:124 ps (x2.76), wires x2.0-3.0 (e.g. 2086:4144, 577:1304, 54:162 ps), CARRY4 106:380 / 65:228, and DSP48E1
  arcs from x2.5 down to x1.0 (e.g. 3850:3850). So one band moves a LUT-chain path (a matched delay) MORE than a
  DSP / carry / wire path: a uniform corner is not a uniform scale.

## Rule E on v30's own route at FAST_MIN (MEASURED 15:12; ca/p_g1, ca/p_g772; corner_audit.py --fast-min --no-size,
## run2.sh's knobs, trimmed routed json + its prjxray SDF; patched skew.py COPY only adds the path dump)
- Under 0.772 / 1.155: 16 negative E rows (LUT5 halves listed; LUT6 halves identical). Worst four are the divides()
  steers ucond_br12..15 (launch ulink_n46.ctl): br12 req 95232 ps, sel 69361 ps, raw +25871, guarded -6593 ps. Then
  ucond_br9..11 (launch ulink_n31__2.ctl; the rows research cites) -1326 / -1568 / -1385 (raw +1989 / +1792 / +1965);
  br6/7/8 -378 / -225 / -352; br4/5 -93 / -66; muxes umux2/0/1 -61..-14.
- Unguarded (1 / 1): no negative E row. Thinnest: bd_mux umux1.uj1, req 853 ps (ulink_n39__1.rdly, 4 elements) vs
  sel 583 ps (ulink_n39__1.lat.odd), raw +270 ps; under 0.772/1.155 it is -14 (listed above).
- Cross-check (scripts/pathsum.py, own SDF parse and sum of every arc on the walk's two paths): br12 95232 / 69361, umux1.uj1
  853 / 583 -- equal to the rule's t_req / t_sel to the ps (rows/br12_pathsum.txt, rows/umux1uj1_pathsum.txt list every arc).
- br12's two paths: request = ulink_n46.ctl -> ucmpi4.ujoin -> ucmpi4.udly (512 chain LUTs after the trim 515->512, the walk
  enters at g[3]) -> ucond_br12_j -> steer A5 (1029 arcs, 514 instances only on it); select = ulink_n46.ctl -> ulink_n46.uack
  -> udivui0.uhold -> udivui0.dtap[1..256] (the divider's own 256-LUT tap line) -> divider logic -> ucmpi4 compare -> steer
  A1 (543 arcs, 271 instances only on it). Nothing shared after the launch (tc 0). Both sides are LUT delay lines.
- Rule E's zero-raw-margin split: ks/kr = t_req/t_sel = 1.3730 (br12), 1.4631 (umux1.uj1). skew.py's split is 1.4961.

## GLS at FAST_MIN, no split (point a; MEASURED 15:17 / 15:19; g/a_fastmin_short.*, g/a2_fastmin_pairs.*)
- Vectors oracle/vec_short.hex: prime's 8 short suite vectors (all but the four ~11k-cycle ones) + 36 own over the whole
  uint range (0xFFFFFFFF, 0xFFFFFFFE, 0x80000000, 0xFFFFFFF1, 0xDEADBEEF, 0xFFFF0001, squares 25..961, primes 7..65521,
  ...; results alternate 0 / 1 so every select flips between calls). Oracle: gcc on the fixture's own prime() (identical to
  kernels/prime/prime.c), scripts/judge.py (odata, completed, DONE, sig = rotl(r)^r over the 2 runs, mism_st bits 0 / 2).
- 44 / 44 right, 0 HANG, 0 steer-monitor violations, 0 latch-monitor violations (both runs).
- Pin-pair monitor (scripts/mon_pair.py, own: at the gate's own LUT pins after interconnect, min over request rises of
  t(req rise) - t(last select change)), every E row's gate:
  | gate | rule E raw (FAST_MIN) | GLS min margin | req rises / sel changes |
  |---|---|---|---|
  | umux1.uj1 | +270 | +270 | 862 / 76 |
  | umux1.uj0 | +286 | +286 | 862 / 76 |
  | umux0.uj0 / uj1 | +339 / +509 | +339 / +509 | 862 / 76 |
  | ucond_br4 / br5 | +361 / +360 | +361 / +360 | 86 / 16 |
  | ucond_br6 / br7 / br8 | +1212 / +1425 / +1249 | +1212 / +1425 / +1249 | 70 / 50 |
  | ucond_br9 / 10 / 11 | +1989 / +1792 / +1965 | +5522 / +5325 / +5498 | 832 / 79 |
  | ucond_br12 / 13 / 14 / 15 | +25871 / +25957 / +25876 / +25937 | +89512 / +89598 / +89517 / +89578 | 862 / 200 |
  So for the muxes and br4..8 the GLS realizes the rule's race to the ps; for br9..15 (the rows research cites) the
  select changes far earlier than the rule's latest-path bound (br12: 89.5 ns before the request vs the rule's 25.9 ns).

## Split replay (MEASURED 15:2x; own SDF scaler, FAST_MIN column; family kr = 0.772^t, ks = 1.155^t, t = 1 is skew.py's)
Every IOPATH of an instance only on the request path and every wire into it x kr; same for the select path x ks; plus the
gate's own last wire on each side (rows/*_split.lst). vec_short (44 calls x 2 runs), own oracle, monitors as above.
| row | point | kr | ks | ks/kr | rule-E raw at this split | GLS | gate monitor |
|---|---|---|---|---|---|---|---|
| br12 | a (t=0) | 1 | 1 | 1 | +25871 | 44/44, 0 HANG | min margin +89512, 0 viol |
| br12 | b (t=1) | 0.772 | 1.155 | 1.496 | -6593 | 44/44, 0 HANG | min margin +67212, 0 viol |
| br12 | t=3 | 0.4601 | 1.5408 | 3.349 | -63055 | 44/44, 0 HANG | min margin +12077, 0 viol |
| umux1.uj1 | a (t=0) | 1 | 1 | 1 | +270 | 44/44, 0 HANG | min margin +270, 0 viol |
| umux1.uj1 | b (t=1) | 0.772 | 1.155 | 1.496 | -15 | 44/44, 0 HANG | select changes while req=1 on 76/76 |
| umux1.uj1 | t=3 | 0.4601 | 1.5408 | 3.349 | -506 | 44/44, 0 HANG | select changes while req=1 on 76/76 |
| br12 | t=4 | 0.3552 | 1.7796 | 5.010 | -89610 | HANG on n=7 and n=0xFFFFFFF1 (first 16 calls) | br12..15: select changes while req=1 on 76 of 97, up to 14.5 ns after the request rose |
| br12 | t=5 (stopped at call 14) | 0.2742 | 2.0555 | 7.496 | -116455 | n=9 -> 1 (WRONG), n=0xFFFFFFFF HANG | br12..15 select changed once in 1017 requests (stuck) |
So br12 CAN fail in the GLS (negative control met): it fails between ks/kr = 3.35 (pass, +12.1 ns) and 5.01 (hang), far beyond
rule E's zero point 1.373 and skew.py's 1.496. Bisection (t = 3.5) running.
| br12 | t=4 (stopped at call 18) | 0.3552 | 1.7796 | 5.010 | -89610 | n=9 -> 1 (WRONG); HANG n=7, 0xFFFFFFF1, 0xFFFFFFF7 | (as above) |
| umux1.uj1 | c (t0=0.9447) | 0.7831 | 1.1458 | 1.463 | 0 (+-3 rounding) | 44/44, 0 HANG | select changes 3 ps after the request rose on 76/76 |
| umux1.uj1 | kr 0.772, ks 10 (stopped at call 20) | 0.772 | 10 | 12.95 | -5171 | HANG n=0x5491, 9, 0xFFFFFFFF, 11 | select up to 5171 ps after the request |
So the GLS race boundary of umux1.uj1 sits exactly at rule E's raw-margin zero (the monitor sees the select 3 ps late at t0,
i.e. the per-arc rounding), but LOSING that race is benign up to at least ks/kr 3.35 (select ~0.5 ns late) and fatal by
12.95 (5.2 ns late). Bracketing (ks 4, 6) queued.
