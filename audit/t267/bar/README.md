# T267 -- the compiled-simulator bar, audited at route level (helper of the independent auditor)

Inputs: research 29c8542ff9 (/tmp/bot/w/research), cluster 71cd680747, $SHARED/helpers/{gen_suite,cvc} (in-flight,
snapshotted). Working notes with times: NOTES.md. Scratch: /tmp/bot/t267/bar/ (routes, images, logs, traces).

## (a) Can the bar, as written and as checked, see a difference that would move an edge?

**As written (PROGRAM 21:20 / 22:37): yes in principle** -- "the same verdicts, per-call lines and edges as vvp on every
suite kernel, both sides". Edges are a function of every run the search makes, including the failing ones just below
the edge and the META 1 / 2 runs, so "same edges on every kernel" covers them. What is missing is in the checks.

**As checked: not yet, on either side.** What exists at 02:40 UTC:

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
   inlines every localparam); with that prep CVC equals vvp on all 66 runs here. cvc_route_task.sh (ship only, META 0/1)
   would not have seen it on a route like this one.
2. **The Dynamatic side has no check at all**, and its references cannot be re-read: the farm keeps only
   sweep_sorted.tsv (verdict + 9 counts per run), not the run logs, so "same per-call lines" on Dynamatic's side needs
   vvp to be run again (~40 s a run here, up to 872 s on fold64 per the vvp README).
3. **gs_task.sh skips the edge-defining failing run whenever vvp's verdict is not PASS*/FAIL*.** On the farm's 1107 edge
   tasks with a FIRST_FAIL META-0 row, **147 (13 %)** have the verdict `ValueError: invalid literal for int() with base 16:
   'X'` (bench output full of X; e.g. tfedge_cut1/47 lfsrfind s1 d4). gs_task.sh `continue`s on those ("not compared"),
   so the one run that demonstrates the edge is never simulated by gen; edge_from.py then says INCOMPLETE and the task is
   classed DIFFERS (a false alarm, not a false SAME -- but whatever "fix" follows must still compare those runs'
   benchres, which the reference has).
4. **The trace step compares a mode the verdicts do not use, or cannot pass.** gen's default (merged wire+pin) mode,
   which makes every judged verdict, keeps no ICBUF-output nets: on fibcall 3604 of 17175 top-level nets are absent from
   its trace and 278 carry stale values. gs_task.sh traces in that mode and compares with cmp_trace.py without ONLY_N,
   so its trace step must come out DIFFERENT on this route (cmp_trace.py on my traces: 3882 nets differ). Fixing it with
   ONLY_N compares 3239 / 17175 nets (cell outputs only); fixing it with -faithful compares a mode no verdict uses. Both
   are fine as engines here (below), but the check must say which mode it vouches for.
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
   (GS_LADDER=1: level=verdicts+ship). Those are the routes where pulse handling matters most.
8. **No pin of the cell library.** gen_sim.py pins the Dynamatic host file and the runt-monitor template, not prims.v /
   fid_core.vh / tb_ps.v / ps7_bench.v. The validation Dynamatic edges were simulated with cells/gls at 8acc13adfc
   (509229e0), HEAD has 1603 changed lines there; on fibcall s1 the HEAD vvp equals the 8acc13adfc vvp byte for byte on
   7 key runs, but nothing in the bar would notice the day they part.

What I checked and found SOUND (fibcall s1): glitches / pulses -- gen -faithful passes exactly vvp's pulses (17175 nets
equal over [4.4, 5.1] us at the edge and [6.86, 8.20] us at FIRST_FAIL, META 0 and 1); delay rounding -- every source is
`timescale 1ps/1ps`, the baked netlist has integer delays only, the model's run-time reals are $rtoi-truncated and
FID_LEVEL_PS is integer arithmetic, so there is no rounding step for an engine to get wrong; gen's "one compile per
route, delays at run time" -- a scatter draw of the same route (16637 of 31401 delays changed, same structure hash, same
binary) -- see (b). CVC's "recompile per draw" is exact w.r.t. rounding, but per-instance parameter values were not
(gap 1).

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

OURS

## (c) What contradicts research's claims

- research/data/speed/cvc/README.md (committed): "CVC's verdict line and all 11 BENCH lines are identical" and the
  list of what "works unchanged" -- true for quadrec's ship, but that CVC build moves fibcall s1's Dynamatic edge by
  +170 ps (gap 1). JOURNAL 23:59 ("OSS CVC runs our quadrec s4 x8 ship judge with vvp's verdict ... identical") and the
  journal's choice "CVC continues as an independent cross-check" rest on it; the cross-check in the committed form is
  wrong at edges. (The CVC helper's uncommitted prep fixes it; its REPORT.md and threeway.txt are consistent with my
  fixed-prep runs.)
- research/data/speed/gen/README.md, "Checks against vvp: Every top-level net ... identical": holds on fibcall only for
  -faithful or for cell-output nets; the default mode's trace lacks 3604 of 17175 top-level nets (gap 4).
- Nothing I ran contradicts the generator's verdict / per-call / edge claims on this route; they reproduce, including
  every failing run near the edge, META 1 / 2 and a scatter draw.

## Files
- scripts/: dynrun.sh (one run, any engine), runall.sh, cvcprep_dyn.py / cvcbuild.sh (my CVC prep of the 8acc13adfc
  sources), cvcbuild_head.sh (research's committed prep), zz_tdump.v / tdump.sh / tcmp.py (net traces and my comparator),
  cmplogs.py (log comparison), farmrows.py (vs the farm's sweep rows), edge38_replay.py, repro_table.py,
  cvc_carry4_test.v / cvc_param_test.v (the CVC parameter bug, minimal).
- results/: comparison outputs (cmplogs_*.tsv, edge replays, traces' summaries).
- NOTES.md: the running notes.
