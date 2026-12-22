# T267 -- the compiled-simulator bar, audited at route level (helper of the independent auditor)

Inputs: research 29c8542ff9 (/tmp/bot/w/research), cluster 71cd680747, $SHARED/helpers/{gen_suite,cvc} (in-flight,
snapshotted). Working notes with times: NOTES.md. Scratch: /tmp/bot/t267/bar/ (routes, images, logs, traces).

## (a) Can the bar, as written and as checked, see a difference that would move an edge?

**As written (PROGRAM 21:20 / 22:37): yes in principle** -- "the same verdicts, per-call lines and edges as vvp on every
suite kernel, both sides". Edges are a function of every run the search makes, including the failing ones just below
the edge and the META 1 / 2 runs, so "same edges on every kernel" covers them. What is missing is in the checks.

**As checked: not yet, on either side.** What exists (snapshots 02:2x UTC in snap_*/, re-snapshot 03:3x UTC in snap2_*/ of
/tmp/bot/t267/bar/; gs_task.sh changed at 02:58 UTC, see gaps 3 and 4, and at 04:29 UTC (snap3_gen_suite/: the mode is
read from rt.c, research means to make -faithful the default; gcc -O1; an optional gensim.sh build path)):

| check | where | runs compared | what is compared |
|---|---|---|---|
| gen_suite `gs_task.sh` (ours) | NOT committed; $SHARED/helpers/gen_suite/wt/research/data/speed/gen/suite/ (snapshot snap_gen_suite/) | every (rung, META) run the farm's edge task judged, incl. FIRST_FAIL META 0 and EDGE META 1/2; ship also by a fresh vvp | verdict.txt md5 + BENCHRES/MEMPORT/RUNT md5 per run; the edge replayed from gen's verdicts (edge_from.py); net traces on <= 2 rungs, META 0 only, 3 us |
| CVC `cvc_route_task.sh` | NOT committed; $SHARED/helpers/cvc/keep/scripts/ | **ship only**, META 0 and 1, 175 v30 routes | verdict line + BENCH/RUNT/MEMPORT/RAMB18 lines |
| Dynamatic side, either engine | **no farm body exists** | (stage-3 / threeway: fibcall s1 at 6830-8750, by hand) | judge38 output, DYNRES lines |

Gaps, each with the evidence for it:

1. **A ship-only comparison cannot see an edge-moving difference, and one existed.** With research's committed CVC prep
   (research/data/speed/cvc/scripts/cvc_prep.py at 29c8542ff9) CVC agrees with vvp at fibcall s1's ship-like periods
   (12145, 13130 PASS 13/13, every DYNRES line equal) and its search passes its own negative control (4380 FAIL), yet its
   edge is **7050 / 7025 instead of 6880 / 6855** (+170 ps, ratio 0.786 -> 0.805). Cause (found by net trace, then a
   two-instance testbench on the real prims.v CARRY4: scripts/cvc_carry4_test.v): CVC 7.00b gives a CARRY4 without a
   TS1O1 override the TS1O1 of the first CARRY4 elaborated (113 ps instead of the default 205), i.e. derived localparams
   take the first instance's value. The CVC helper found the same bug independently (its uncommitted cvc_prep.py
   inlines every localparam); with that prep CVC equals vvp on all 66 runs here. On our side the same committed CVC is
   equal at lfsrfind s1's ship and down to the edge rung, then PASSES two rungs where vvp goes X: EDGE d5 instead of
   d3, ratio 0.792 instead of 0.854 (optimistic; (b2)). cvc_route_task.sh (ship only, META 0/1) would have seen neither.
2. **The Dynamatic side has no check at all**, and its references cannot be re-read: the farm keeps only
   sweep_sorted.tsv (verdict + 9 counts per run), not the run logs, so "same per-call lines" on Dynamatic's side needs
   vvp to be run again (~40 s a run here, up to 872 s on fold64 per the vvp README).
3. **The edge-defining failing run is often an X run, and neither engine nor check reproduces it as such.** Of the
   farm's 1118 our-side edge tasks, 1106 keep a FIRST_FAIL META-0 row and **146 (13 %)** of those have the verdict
   `ValueError: invalid literal for int() with base 16: 'X'` (bench output full of X; results/farm_xff.txt). gs_task.sh
   (02:2x snapshot) `continue`d on every non-PASS*/FAIL* reference ("not compared"), so the run that demonstrates the
   edge was never simulated by gen. The 02:58 UTC version compares them (verdict = last line of stdout+stderr, as
   judge() keeps it) and files a run-time refusal (rc 4) as verdict.refused.txt, the edge replay then saying
   edge_same=incomplete -- the right direction. But in 49 of the 146 the bench's status string is x-merged and **gen
   refuses the run** (rc 4, verified on lfsrfind s1's d4, d5, d6, (b2)); CVC with the fixed prep prints the X digits
   differently (`x` for vvp's `X`), so its verdict line differs too. If gen is to replace vvp in edge searches, a
   refusal must fall back to vvp (edge_task.sh's pass() would read it as a FAIL, which happens to be right only because
   vvp fails these runs too), and the 97 runs with clean status strings must be compared field by field. (The gen_suite
   helper's own local lfsrfind s1 runs agree with mine: runs 8/9, unchecked 1, edge_same=incomplete, NO-CHECK.)
4. **The trace step: fixed at 02:58 UTC for the mode question, blind to our cycle-level part.** gen's default (merged
   wire+pin) mode, which makes every judged verdict, keeps no ICBUF-output nets: on fibcall 3604 of 17175 top-level nets are absent from
   its trace and 278 carry stale values. gs_task.sh traces in that mode and compares with cmp_trace.py without ONLY_N,
   so (02:2x snapshot) its trace step had to come out DIFFERENT on this route (cmp_trace.py on my traces: 3882 nets
   differ). The 02:58 UTC version runs both: default mode with ONLY_N=1 (3239 / 17175 nets on fibcall, cell outputs
   only) and -faithful on every net, both required IDENTICAL -- which is what I find sound below; a refused FIRST_FAIL
   run now gets no trace window at all. On our side 8103 of the 19470 nets vvp dumps (lfsrfind s1) are `reg`s of
   gsplit's cycle-level bench process, which gen traces in no mode and cmp_trace.py drops (it reads `wire` vars only):
   a trace check sees that part only through the gate-level nets it drives and the BENCHRES lines.
5. **Trace windows are META 0 only, <= 2 rungs, 3 us from a batch start, end-of-step values.** No META 1/2 trace, so the
   metastability draws are checked only through bench lines; for x8 routes the ship window [0, 3 us] ends before the
   storm (quadrec: 9.406 us). The generator README already lists an injected defect (the 1 ps sampler's wake-up moved
   into the same picosecond's inactive queue) that neither bench lines nor end-of-step traces caught: a same-picosecond
   ordering difference is invisible to every check in the bar until it changes a later value on a traced net or a
   bench line, on some route, at some period.
6. **The negative control in gs_task.sh (GS_NEG: +1 ps on one ICBUF in ship's table) only shows the trace comparator
   works.** It does not show that the verdict / bench / edge comparison can fail; a control that moves a verdict at the
   edge (as the stage-3 ICBUF +3000 ps did on Dynamatic) belongs in the farm body.
7. **Local (rows-only) edges -- the x8 storm routes -- are compared on the verdict line only below ship**
   (GS_LADDER=1: level=verdicts+ship). Those are the routes where pulse handling matters most. How much a verdict line
   hides (lfsrfind s1, EDGE rung d3, gen with an edited delay table): one ICBUF set from 377 or 433 ps to 1 ps leaves
   the verdict line identical ("PASS 10/10 cycles 898") while all 10 BENCHRES lines change (NOTES 03:45).
8. **No pin of the cell library.** gen_sim.py pins the Dynamatic host file and the runt-monitor template, not prims.v /
   fid_core.vh / tb_ps.v / ps7_bench.v. The validation Dynamatic edges were simulated with cells/gls at 8acc13adfc
   (509229e0), HEAD has 1603 changed lines there; on fibcall s1 the HEAD vvp equals the 8acc13adfc vvp byte for byte on
   7 key runs, but nothing in the bar would notice the day they part.
9. **Coverage, not comparison: some suite routes cannot be simulated by gen at all.** gather s1 and memsum s2 (suite
   routes 104, 113) are refused at generate time (DSP48E1 BCASC=1); lfsrfind s1's edge-defining X run is refused at run
   time. "Same verdicts and edges on every suite kernel" needs these closed, or an explicit vvp fallback that the
   headline records per route.

What I checked and found SOUND (fibcall s1, and lfsrfind s1 in (b2)): glitches / pulses -- gen -faithful passes exactly
vvp's pulses (17175 nets equal over [4.4, 5.1] us at the edge and [6.86, 8.20] us at FIRST_FAIL, META 0 and 1, and over
the whole run [0, 8.3 us] at 6855 and 6880 META 2; lfsrfind: whole ship run, d3 META 1, d4 up to its X refusal);
delay rounding -- every source is `timescale 1ps/1ps`, the baked netlist has integer delays only, the model's run-time
reals are $rtoi-truncated and FID_LEVEL_PS is integer arithmetic, so there is no rounding step for an engine to get wrong; gen's "one compile per
route, delays at run time" -- a scatter draw of the same route (16637 of 31401 delays changed, same structure hash, same
binary) -- see (b); on our side, though, every rung is a new structure (one gcc per rung, (b2)). CVC's "recompile per
draw" is exact w.r.t. rounding, but per-instance parameter values were not (gap 1).

## (b) Reproduction: Dynamatic fibcall s1 (x2), the farm's val_dyn_s1m/1 (EDGE 6880, FIRST_FAIL 6855)

Route rebuilt with the farm's tree (8acc13adfc, vdyn.sh's steps), nextpnr 6e5d224472232d5d (toolchain.sh OK). My 39 vvp
rows equal the farm's sweep rows (verdict and all 9 counts). gen = research/data/speed/gen at 29c8542ff9. CVC =
$SHARED/research_tc/cvc_940440a4 (cvc_check OK) with research's committed prep ("committed") and with the CVC helper's
uncommitted prep ("fixed"). Comparison scripts are mine (scripts/), not research's.

| run | period ps | META | vvp | gen | gen log = vvp | CVC committed prep | CVC fixed prep | CVC (fixed) calls = vvp | CPU user s vvp / gen / CVC fixed |
|---|---|---|---|---|---|---|---|---|---|
| ship-like: nextpnr period | 12145 | 0 | PASS 13/13 | PASS 13/13 | byte-equal | PASS 13/13 | PASS 13/13 | equal | 32.1 / 0.12 / 1.15 |
| ladder top (1.5 x STA) | 13130 | 0 | PASS 13/13 | PASS 13/13 | byte-equal | PASS 13/13 | PASS 13/13 | equal | 29.6 / 0.11 / 1.12 |
| EDGE | 6880 | 0 | PASS 13/13 | PASS 13/13 | byte-equal | FAIL 10/13 | PASS 13/13 | equal | 40.4 / 0.16 / 1.25 |
| EDGE META 1 | 6880 | 1 | PASS 13/13 | PASS 13/13 | byte-equal | FAIL 12/13 | PASS 13/13 | equal | 42.0 / 0.16 / 1.25 |
| EDGE META 2 | 6880 | 2 | PASS 13/13 | PASS 13/13 | byte-equal | FAIL 10/13 | PASS 13/13 | equal | 40.6 / 0.16 / 1.22 |
| FIRST_FAIL (must FAIL) | 6855 | 0 | FAIL 11/13 | FAIL 11/13 | byte-equal | FAIL 7/13 | FAIL 11/13 | equal | 40.9 / 0.16 / 1.28 |
| FIRST_FAIL META 1 (not run by the search) | 6855 | 1 | PASS 13/13 | PASS 13/13 | byte-equal | FAIL 11/13 | PASS 13/13 | equal | 39.0 / 0.15 / 1.32 |
| FIRST_FAIL META 2 (not run by the search) | 6855 | 2 | PASS 13/13 | PASS 13/13 | byte-equal | FAIL 10/13 | PASS 13/13 | equal | 40.4 / 0.16 / 1.35 |
| ladder first fail | 6830 | 0 | FAIL 11/13 | FAIL 11/13 | byte-equal | FAIL 7/13 | FAIL 11/13 | equal | 40.4 / 0.15 / 1.29 |
| negative control 0.5 x STA | 4380 | 0 | FAIL 0/13 | FAIL 0/13 | byte-equal | FAIL 0/13 | FAIL 0/13 | equal | 15.2 / 0.03 / 0.53 |
| boundary at META 0 (1 ps grid) | 6861 | 0 | FAIL 11/13 | FAIL 11/13 | byte-equal | FAIL 7/13 | FAIL 11/13 | equal | 39.2 / 0.15 / 1.25 |
| boundary at META 0 (1 ps grid) | 6862 | 0 | PASS 13/13 | PASS 13/13 | byte-equal | FAIL 7/13 | PASS 13/13 | equal | 33.6 / 0.16 / 1.22 |

- All 66 jobs (the farm's 39 + 1 ps grid 6856-6879 + extras): gen and gen -faithful byte-equal to vvp on every log
  (after dropping gensim's stderr stats line); CVC fixed: verdict, judge line and every DYNRES line equal on 66 / 66;
  CVC committed: verdict equal on 32 / 66.
- Edge replays (scripts/edge38_replay.py, edge38.sh's search re-implemented): vvp, gen, gen -faithful, CVC fixed:
  EDGE 6880 / FIRST_FAIL 6855, 39 runs, negctl FAIL; **CVC committed: EDGE 7050 / FIRST_FAIL 7025**, negctl FAIL.
- 6855 is a META-0-only failure (META 1 and 2 pass on vvp and gen): the edge rests on one draw sequence.
- Net traces (scripts/tcmp.py, my comparator): see (a).
- CPU per run (user, node load 45-55): vvp 29-42 s (mean 38.9 s over 66), gen 0.15 s (~260x), CVC fixed 1.2 s (~33x).
  Compile: iverilog image ~8 s (+ gls38 75 s wall shared by all engines); gen 0.3 s generate + 1.3 s gcc; CVC 2-3 s.

Scatter draw of the same route (DYNSIL_SCATTER_SEED=3, within-die 0.126, region 0.02, wire mode: gls38.sh's opt-in sensitivity setting, = bench_gate.sh's setting M):
same structure hash, 16637 of 31401 delays changed, gen re-used the SAME binary with a new delay table. This draw is
non-monotone near its edge (META 0: 6850 FAIL, 6855-6870 PASS, 6875-6925 FAIL, 6930 PASS; 6855 META 2 FAIL).

| engine | EDGE / FIRST_FAIL | runs equal to vvp (41: the search's 37 + 6850/6870/6875/6925 + 6855 m1/m2) |
|---|---|---|
| vvp (own image) | 6930 / 6905 | - |
| gen, same binary, new table | 6930 / 6905 | 41 / 41 whole log byte-equal |
| CVC fixed prep (recompiled, 3.2 s) | 6930 / 6905 | 41 / 41 verdict, judge, per-call lines |
| CVC committed prep | **7125 / 7100** | 27 / 41 verdicts |

Whole-run net traces (META 2, [0, 8.3 us], 17175 nets, ~2.5 M changes, results/traces_full_m2.txt) at 6855 and 6880:
vvp = gen -faithful = CVC fixed prep, every net; gen merged = vvp on the 3239 cell-output nets; CVC committed prep
differs on 8659 nets from t = 662 ps.

## (b2) Reproduction, our side: lfsrfind s1 (the farm's tfedge_cut1/47: EDGE d3, FIRST_FAIL d4 = an X run)

edge_task.sh (29c8542ff9, in a scratch copy, nextpnr 8eb763d9512916cd as the farm) rerun end to end: RESULT and all 9
rows.tsv lines identical to the farm's (EDGE d3, FIRST_FAIL d4, ratio 0.8544; 27 min wall here). Then every judged run
again with margin_gate.sh exactly as judge() calls it but keeping the netlist (scripts/ours_judge.sh; BENCHRES lines =
the farm's benchres.txt on ship, d3 m0/1/2, d4), and on that very netlist_split.v: gen (scripts/ours_gen.sh: gen_sim.py
code + gcc, bench_gate.sh's plusargs), CVC (scripts/ours_cvc.sh: cvc_gate.sh's compile line, both preps). d5 / d6 are
rungs the search never builds (made with mkrung.sh) to see where CVC's committed prep would stop.

| run | rung | META | vvp | gen (merged) | gen -faithful | CVC committed prep | CVC fixed prep | CPU user s: vvp / gen / CVC fixed |
|---|---|---|---|---|---|---|---|---|
| ship | ship | 0 | PASS 10/10 cyc 1034 | log byte-equal | log byte-equal | PASS 10/10 cyc 1034; verdict and BENCHRES = vvp | PASS 10/10 cyc 1034; verdict and BENCHRES = vvp | 54.48 / 0.48 / 3.74 |
| knife-edge rung | ke | 0 | PASS 10/10 cyc 998 | log byte-equal | log byte-equal | PASS 10/10 cyc 998; verdict and BENCHRES = vvp | PASS 10/10 cyc 998; verdict and BENCHRES = vvp | - / 0.46 / 3.44 |
| rung | ke1 | 0 | PASS 10/10 cyc 978 | log byte-equal | log byte-equal | PASS 10/10 cyc 978; verdict and BENCHRES = vvp | PASS 10/10 cyc 978; verdict and BENCHRES = vvp | - / 0.47 / 2.92 |
| rung | d1 | 0 | PASS 10/10 cyc 940 | log byte-equal | log byte-equal | PASS 10/10 cyc 940; verdict and BENCHRES = vvp | PASS 10/10 cyc 940; verdict and BENCHRES = vvp | - / 0.45 / 2.80 |
| rung | d2 | 0 | PASS 10/10 cyc 918 | log byte-equal | log byte-equal | PASS 10/10 cyc 918; verdict and BENCHRES = vvp | PASS 10/10 cyc 918; verdict and BENCHRES = vvp | - / 0.45 / 2.90 |
| EDGE | d3 | 0 | PASS 10/10 cyc 898 | log byte-equal | log byte-equal | PASS 10/10 cyc 898; verdict and BENCHRES = vvp | PASS 10/10 cyc 898; verdict and BENCHRES = vvp | 51.47 / 0.46 / 3.32 |
| EDGE META 1 | d3 | 1 | PASS 10/10 cyc 898 | log byte-equal | log byte-equal | PASS 10/10 cyc 898; verdict and BENCHRES = vvp | PASS 10/10 cyc 898; verdict and BENCHRES = vvp | - / 0.45 / 2.92 |
| EDGE META 2 | d3 | 2 | PASS 10/10 cyc 898 | log byte-equal | log byte-equal | PASS 10/10 cyc 898; verdict and BENCHRES = vvp | PASS 10/10 cyc 898; verdict and BENCHRES = vvp | - / 0.45 / 3.44 |
| FIRST_FAIL (must FAIL) | d4 | 0 | X (ValueError on X) | REFUSED (rc 4: bs[1] is x: the DONE/HANG string merge i) | REFUSED (rc 4: bs[1] is x: the DONE/HANG string merge i) | PASS 10/10 cyc 854; **differs** | X (Traceback); differs (X printed differently) | 38.37 / 0.02 / 1.18 |
| below FIRST_FAIL (not run by the search) | d5 | 0 | X (ValueError on X) | REFUSED (rc 4: bs[1] is x: the DONE/HANG string merge i) | - | PASS 10/10 cyc 840; **differs** | X (Traceback); differs (X printed differently) | - / 0.02 / 1.18 |
| below FIRST_FAIL (not run by the search) | d6 | 0 | X (ValueError on X) | REFUSED (rc 4: bs[1] is x: the DONE/HANG string merge i) | - | X (Traceback); differs (X printed differently) | X (Traceback); differs (X printed differently) | - / 0.02 / 1.18 |

- gen: every run vvp judges as PASS is byte-equal to vvp (8 / 8 of the search's PASS runs, both modes). **Every X run
  (d4, d5, d6) is REFUSED** at the first BENCHRES line (rc 4, 0.02 s): documented ("an x in the bench's DONE / HANG
  string merge: the run is refused"), but it is the edge-defining run here. Farm-wide: of 1106 our-side edge tasks
  with a FIRST_FAIL row, 146 have an X FIRST_FAIL; in 49 of them the reference's status strings are x-merged like
  this one (the refusal case), in 97 they are clean DONE / HANG with X fields (gen has to print X digits exactly as
  vvp: the countloop check below). gs_task.sh's 02:2x version skipped all of them; the 02:58 version compares them.
- CVC committed prep: equal on ship .. d3 (all METAs), then **PASS on d4 and d5 at META 0, 1 and 2 where vvp goes X**:
  its search would stop at EDGE d5 / FIRST_FAIL d6, ratio 0.792 instead of 0.854 -- an OPTIMISTIC edge (on fibcall the
  same bug was pessimistic, +170 ps). Ship-only (cvc_route_task.sh) sees nothing: ship is equal.
- CVC fixed prep: = vvp on every PASS run; on X runs it prints X differently (`mism_st=x` where vvp prints `X`; the
  x-merged status string `LONG` where vvp prints `@ANE`), so bench_gate.sh's python dies with a different message: the
  verdict line differs, the outcome (not PASS) does not.
- Net traces (whole run, tb_ps.dut depth 1): ship m0 [0, 36.1 us] and d3 m1 [0, 19.6 us] (of 34.1 us; 2 of its 6 flip-flop draws inside):
  vvp = gen -faithful on all 11367 gate-level nets; d4 m0 [0, 2.358 us] (to the refusal; X onset ~199 ns, 5578
  0/1 -> x transitions): equal on the 9534 nets gen emits. 8103 of vvp's 19470 scalar nets are `reg`s of gsplit's
  cycle-level process (the bench harness interior) that gen never traces: on our side a trace check sees none of that
  part's state. gen merged: n* nets equal; w* 4574 absent, 533 stale (as on fibcall).
- Cost: gen compiles once per RUNG on our side, not once per route: the rungs' net_gen.c differ in 13 lines (LUT INIT
  constants of the trimmed bits), each a fresh gcc -O2 of 80 s (1.7 MB of C). For this 9-run edge task gen is ~570 s CPU
  against vvp's ~510 s (7 x 8 s iverilog + 9 x 38-55 s): no speed-up unless the LUT tables become data like the delays.

Attempts at a second our-side X run that gen would simulate (clean DONE / HANG strings, X only in fields -- the case
where gen must print X digits exactly as vvp, and where CVC's fixed prep already prints them differently): countloop s1
v28 (tfedge_v28/17) cannot be rebuilt from 29c8542ff9 (REBUILD-FAILED: sdf 356aad8f, not c0d25ae6); gather s1
(tfedge_cut1/24) and memsum s2 (tfedge_cut1/55) rebuild exactly (fasm = the farm's ship) and their ship judges match
the farm's BENCHRES, but **gen_sim.py refuses both routes at generate time** ("DSP48E1 c_000004: BCASC=1 is a
configuration no checked route uses: refused"). Both are suite routes (104 and 113 of gs_task.sh's routes.tsv), so
the bar's "every suite kernel" is not reachable with the generator at 29c8542ff9; gs_task.sh will report them
NO-CHECK. 91 of the 97 clean-status X FIRST_FAIL runs on the farm are memory kernels; I could not reach one gen runs.
So **gen's printing of X fields is unchecked by me and by the bar** (and CVC's differs).

## (c) What contradicts research's claims

- research/data/speed/cvc/README.md (committed): "CVC's verdict line and all 11 BENCH lines are identical" and the
  list of what "works unchanged" -- true for quadrec's ship, but that CVC build moves fibcall s1's Dynamatic edge by
  +170 ps (gap 1). JOURNAL 23:59 ("OSS CVC runs our quadrec s4 x8 ship judge with vvp's verdict ... identical") and the
  journal's choice "CVC continues as an independent cross-check" rest on it; the cross-check in the committed form is
  wrong at edges, in both directions: +170 ps on fibcall s1 (Dynamatic), and on our lfsrfind s1 it passes d4 and d5
  where vvp goes X (EDGE d5 instead of d3, ratio 0.792 vs 0.854). (The CVC helper's uncommitted prep fixes both; its
  REPORT.md and threeway.txt are consistent with my fixed-prep runs.)
- research/data/speed/gen/README.md, "Checks against vvp: Every top-level net ... identical": holds on fibcall only for
  -faithful or for cell-output nets; the default mode's trace lacks 3604 of 17175 top-level nets (gap 4).
- Nothing I ran contradicts the generator's verdict / per-call / edge claims where it simulates: fibcall s1 (66 runs,
  every failing run near the edge, META 1 / 2, a scatter draw) and lfsrfind s1 (every PASS run of the search). But on
  our side the edge-defining run is, in 13 % of the farm's edge tasks, an X run, and on lfsrfind s1 the generator
  refuses it (documented as not covered): "same edges as vvp" there holds only with vvp filling in.
- Speed: "one compile per route" is true, but each rung of our edge search is a different route for the generator (LUT
  INIT constants are code): lfsrfind s1 needs an 80 s gcc per rung, which makes its edge task no cheaper than vvp's.

## Files
- scripts/ (our side): ours_judge.sh (margin_gate.sh as judge() runs it, keeping the netlist), ours_gen.sh, ours_vvp.sh
  (timed reruns and traces), ours_cvc.sh (both preps), ours_table.py, farm_xff.py (the farm's X FIRST_FAIL runs).
- scripts/ (Dynamatic side): dynrun.sh (one run, any engine), runall.sh, cvcprep_dyn.py / cvcbuild.sh (my CVC prep of the 8acc13adfc
  sources), cvcbuild_head.sh (research's committed prep), zz_tdump.v / tdump.sh / tcmp.py (net traces and my comparator),
  cmplogs.py (log comparison), farmrows.py (vs the farm's sweep rows), edge38_replay.py, repro_table.py,
  cvc_carry4_test.v / cvc_param_test.v (the CVC parameter bug, minimal).
- results/: comparison outputs (cmplogs_*.tsv, edge replays, traces' summaries).
- NOTES.md: the running notes.
