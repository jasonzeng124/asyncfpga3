# T268 gen-campaign audit (helper of the independent auditor)

Inputs: research 40cb99c87a (/tmp/bot/w/research), cluster 3d1c97838c (/tmp/bot/w/cluster/results/gensuite_{a,b,c,v}),
held patches research/data/speed/held/. Prior evidence: audit/t267/gen, audit/t267/bar (not redone).

## Plan (10:06 UTC)

(1) Read gs_task.sh's compare step and edge_from.py, list exactly what is compared and what yields NO-CHECK; find
research's negative controls (c985a87970) and check them; build my own negative controls by copying 2-3 landed SAME
task dirs to scratch, perturbing one per-call line / one verdict / one edge in the generator output or the reference,
and re-running only the compare step (my own extraction of it), plus a constructed @ANE DONE/HANG case to see whether
a NO-CHECK can hide a DIFF. (2) Trace >= 10 references in ref/ back to the farm records (request/task, stored vvp
logs) and check sdf/fasm md5 of what gen ran vs what vvp ran; look for partial references. (3) Coverage table: suite
kernels/forms vs routes in gensuite_a/b/c/v + held Dynamatic campaign; X-refusal and NO-CHECK routes; whether edges
are recomputed or only fixed-delay verdicts. (4) gensuite_c task 13 (fold64 s1 x4 d6_m0): rerun vvp and gen locally
on that route/rung if the route can be had, and find the cause. (5) Recount b/v (and c) from raw result files with my
own script. Verdicts land below as they are found; working log in NOTES.md.

## Verdicts (summary; details and evidence below)

| Q | verdict | one line |
|---|---|---|
| 1 can each comparison fail? | CONFIRMED at level=full (parts a, b, v); REFUTED for per-call lines in part c; a NO-CHECK CAN hide a DIFF | 10 one-line perturbations (verdict, BENCHRES field, RAMB18 count, DONE/HANG/@ANE, X digit, edge, reference source) all give DIFFERS at full level; in part c a changed BENCHRES line (even every odata of every rung) stays SAME; an rc-4 refusal turns a PASS-vs-refused run into NO-CHECK and its earlier lines are not compared (constructed; not seen in the landed data). Research's only negative control (+1 ps) is caught by the trace step only. 14 landed refusals, all where vvp's verdict is ValueError X; c/18 d6 checked with my own vvp: @ANE from batch 0 |
| 2 references = farm vvp of the same route? | CONFIRMED, except 4 part-c references that hold cut-short (killed) vvp runs without saying so (OVERSTATED as complete) | 197/197 .ref files equal their sources; part b = byte copies of u8edge farm records; SDF 76/76, fasm 755/755 rungs, GLS sources identical at every reference commit; partial: c/13 fold64 s1 d6, c/14 digitdiv s1 d6, c/6 quadrec s1 d5 (= its FIRST_FAIL), c/5 horner s2 d8 |
| 3 coverage / bar met? | the bar is met on NEITHER side | ours (12:22): of 175 suite routes 9 full-level SAME (all x8), 26 verdict-level SAME (part c), 2 DIFFERS (reference artefacts), 6 NO-CHECK, 94 pending (gensuite_a's 89 not started), 36 refused at HEAD (9 kernels with no possible check), 2 missing; Dynamatic: no farm run, no request filed at bdd026d7a3, campaign held. Edges are replayed on the reference's fixed rungs, not searched again. My own vvp vs the generator on 4 real routes (v/60, v/21, c/17, c/18; 27 runs): 26 whole logs equal line for line, 1 refused (vvp @ANE) |
| 4 c/13 cause | research's "x in the bench FSM" REFUTED; cause = the reference is a vvp run killed by research after 1 h 50 (12-14) | the generator's own log cut after 5 batches gives exactly the reference's "FAIL 4/10 cycles 5713"; re-simulation of d6 by me UNVERIFIED (route + ladder rebuild > 3 h). 12:22: c/14 (digitdiv s1) landed DIFFERS as predicted, same cause (gen log cut after 12 batches = the reference's exact "FAIL 4/18 cycles 52660"; research killed that vvp after 39 min) |
| 5 b / v counts | CONFIRMED | b 9 SAME 1 NO-CHECK; v 55 SAME 5 NO-CHECK 0 DIFFERS; c (33/38 at 12:22) 26 SAME / 5 NO-CHECK / 2 DIFFERS (c/13, c/14: both cut-short references); 103/103 statuses agree |

## Findings (in the order they landed; times UTC)

### Q4 (10:12): gensuite_c task 13 DIFFERS is a cut-short vvp reference, not a generator or bench difference -- research's "an x in the bench FSM" REFUTED as the cause
- The reference row d6_m0 "FAIL 4/10 cycles 5713" (research/data/tripfuse/local_comp2_t1/rows.tsv, log.txt line 16 at
  2026-12-14T13:41:46Z) is the vvp run research KILLED by PID (JOURNAL 12-14 13:45: "I killed the two d6 vvp processes by
  PID (13:41-13:42; fold64 s1 after 1 h 50 ...). Their rows read FAIL 4 / 10 and 4 / 18 (cut-short runs)").
- My check (results/q4_truncation.txt): bench_gate.sh's own verdict code on the generator's farm run.log of d6_m0
  (claude/cluster 3d1c97838c: results/gensuite_c/13/g/d6_m0/run.log, kept because the run DIFFERS) cut after its k-th BENCHRES line gives "FAIL 4/10 cycles 5713" for k = 5 and for
  no other k (22+5224+413+22+32 = 5713); the whole log gives the generator's "FAIL 8/10 cycles 11171". So the generator's
  first five batches account exactly for the reference's numbers, and the reference simply stops inside batch 5 (a second
  HANG, t 80.4 -> 145.0 us simulated). The x in the bench FSM (batch 1, fsm=000000X3) is in batch 1, which the cut-short
  vvp run also counted as a non-pass (4/10 needs batches 0,2,3,4 to pass and 1 to fail).
- The bench FSM x is real circuit behaviour at d6 (below the first failing rung d5) and both engines count it the same
  way as far as the reference goes. Not a generator bug, not a vvp artefact: a reference artefact (partial run passed
  off as a verdict). The result line and routes.tsv do not say the reference run is partial.
- Does an x in the bench FSM make the engines part elsewhere? In the landed full-level tasks (b, v), 39 generator runs
  print an x / X in a BENCHRES fsm field and all 39 are byte-equal to vvp's lines (results/xfield_runs.txt; 48 runs with
  x in any field). So the hypothesis "x semantics in the bench after an x enters its FSM" is contradicted wherever
  per-call lines were compared; the 14 part-c runs with x fields (c/13's d5 and d6 among them) were compared on the
  verdict line only.
- Other references with the same defect (rows-only part c; verified from the sources' own logs / STOPPED.txt / JOURNAL):
  quadrec s1 u8 d5_m0 "FAIL 3/10 cycles 86" (edge_local/quadrec_s1/log.txt line 16, killed after 6 h 53, JOURNAL 12-20
  01:00) -- this is that edge's FIRST_FAIL, so the reference EDGE itself (d4) is "an upper bound by at most one rung" in
  research's own words; horner s2 u8 d8_m0 "FAIL 1/11 cycles 7861" (edge_local/horner_s2/STOPPED.txt; the first failing
  rung; a replica showed HANGs in batches 1-2 so FAIL stands, but the counts are partial); digitdiv s1 x2 d6_m0 "FAIL
  4/18" (JOURNAL 12-14 13:45). These are gensuite_c tasks 6, 5 and 14: not landed at 10:15; each should come out DIFFERS
  (or NO-CHECK if refused) for the same reason, whatever the generator does. (Research's helper gen_x7 reports the same
  Finding 1 in $SHARED/helpers/gen_x7/REPORT.md, 09:45; my arithmetic is my own.)

### Q1 (10:18): can each comparison fail? -- full level YES; part c (rows-only) per-call lines NO; a refusal hides anything
What gs_task.sh (research 40cb99c87a, sha256 1b58d68a.., identical at the three request commits 17e4f2fe68 / 116c4da501
/ 920108c0fd) compares, per judged (rung, META) run (cmprun, lines 261-277):
- verdict: md5 of the generator's verdict.txt (bench_gate.sh's own python, last line of stdout+stderr) vs the md5 of
  the farm's verdict.txt; "benchres": md5 of the run's BENCHRES / MEMPORT* / RUNT* lines plus ONE line
  "RAMB18 lines: N" (the count only, not the RAMB18 lines' text) vs the farm's. Not compared: BENCHMEM / BENCHMEMCHK
  (per-call array contents of memory kernels: they reach the comparison only through the verdict; the farm never kept
  them), BENCHSUMMARY, warnings, the RAMB18 lines' text, the exit code (only rc 4 is looked at).
- rows-only references (part c: GS_LADDER=1, mkref.py writes verdict_md5 NONE): the verdict line cut to 160 characters
  only, and `rb=$gb` makes the benchres comparison a tautology; per-call lines are compared on ship META 0 only (a fresh
  vvp judge). No current reference verdict reaches 155 characters, so the 160 cut loses nothing today.
- cycle counts: only inside the verdict line ("cycles N" = sum of the BENCHRES cycles) and latmin per batch via
  edge_from.py's lat_ship / lat_edge.
- edge: edge_from.py replays edge_task.sh's search on the generator's verdicts over the rungs the reference judged and
  compares status / edge / first_fail / lat_ship / lat_edge / ratio / cyc_ship / cyc_edge with the reference's result
  line. It is a function of the compared verdicts, so it adds a check only when a run is missing (INCOMPLETE).
- traces: 2 windows of 3 us (ship, first failing rung), fresh vvp, research's cmp_trace.py (not re-audited here; T267).
- Status: DIFFERS if any run / trace / edge differs; else NO-CHECK if any run unchecked, a rung not built, a trace not
  run, edge != yes, or no run compared; else SAME. NO-CHECK comes from: a run-time refusal (rc 4: bs[1] x, LAYOUT /
  MEMINFO / vector-word x, > 8 memories), a refused rung (gensim.sh exit != 0: e.g. DSP48E1 BCASC, RAMB18 PORTB), a fasm
  md5 not equal to the reference's, a missing TBATCH, a missing trace. Reference runs that are empty / STOPPED* /
  MKRUNG-FAILED* are skipped without being counted (32 such runs in b/c/v).

Research's negative controls: the only one (c985a87970, research/data/speed/gen/suite/local/lfsr_s1c_neg, local, never
on the farm: no filed request sets GS_NEG) is +1 ps on one ICBUF of ship's delay table. Its runs came out SAME 8/8 and
only the every-net trace saw it (1 net, w9997, 861 vs 862 ps). It shows the trace comparator can fail, not that the
verdict / per-call / edge comparison can. The Dynamatic side's only control (held gendyn_campaign.patch,
suite/dyn/local/v50_fibcall_s1_DG_NEG.txt, local) is the same kind: +1 ps, rows 39/39 same, edge same, fresh-vvp logs
2/2 same, DIFFERS by 1 traced net only (read, not re-run).

My controls (scripts/cmpstep.sh runs gs_task.sh's own compare code -- line ranges cut verbatim at run time -- on copies of
landed tasks, only the simulation stubbed by the generator's kept outputs; scripts/negctl.sh; results/negctl/summary.tsv
and one .out per control):

| control (copy of a landed SAME task) | gs_task.sh says | ok? |
|---|---|---|
| b/1 quadrec s2 u8 unmodified; v/1 ns_search s4 unmodified; c/15 branchloop s1 unmodified; .ref remade by mkref.py from an unmodified source copy | SAME (all four) | yes (harness reproduces the farm) |
| b/1: one BENCHRES field (latmax, batch 3) of d1_m0, verdict untouched | DIFFERS | yes |
| b/1: "RAMB18 lines: 0" -> 1 in d5_m0 | DIFFERS | yes |
| b/1: verdict of d1_m0 PASS 10/10 -> FAIL 9/10, benchres untouched | DIFFERS | yes |
| b/1: d3_m2 FAIL -> PASS (edge would move d2 -> d3) | DIFFERS, edge_same=no (gen EDGE d3 / FIRST_FAIL d4) | yes |
| b/1: only the reference's result line edge=d2 -> d1 | DIFFERS (edge_same=no) | yes |
| b/1: one BENCHRES field in the reference SOURCE (edge_quadrec_s2/g/d2_m1), .ref remade by mkref.py | DIFFERS | yes |
| v/1: an X run (ke1_m0, vvp's ValueError on X): one odata "xxxx" printed "XXXX" | DIFFERS | yes |
| v/1 ke1_m0: the first DONE printed as vvp's x-merged "@ANE" (rc 0: what a non-refusing generator would do wrong); or one DONE printed HANG | DIFFERS (both) | yes: once the generator does not refuse, a DONE / HANG / @ANE difference is a benchres difference |
| c/15 (rows-only): d4_m0 verdict FAIL 3/14 -> 4/14 | DIFFERS | yes |
| **c/15 (rows-only): one BENCHRES field of d1_m0 changed** | **SAME** | **cannot fail** |
| **c/15 (rows-only): odata=deadbeef on EVERY BENCHRES line of every rung below ship, verdicts untouched** | **SAME** | **cannot fail** |
| **b/1: generator refuses d1_m0 (rc 4) where vvp says PASS 10/10** | **NO-CHECK** (edge incomplete) | **a refusal hides a verdict difference** |
| **b/1: generator refuses d6_m0 and its BENCHRES line 1 differs from vvp's** | **NO-CHECK** | **lines before the refusal are not compared** |
| b/1: generator exits 139 (crash) with verdict / benchres files equal to vvp's | SAME | rc other than 4 is ignored (minor: a crash normally changes the verdict) |

So: at level=full (parts a, b, v) a one-line difference in a verdict, a per-call line, the RAMB18 count, or the edge does
produce DIFFERS, on both the generator side and the reference side. At level=verdicts+ship (part c: all 38 of its
references are rows-only) a per-call difference below ship cannot produce DIFFERS. A NO-CHECK can hide a DIFF by
construction: an rc-4 run is NO-CHECK whatever vvp said, and its pre-refusal lines are not compared.
In the landed data the hiding did not happen: all 11 refused runs (b/5 ke, c/18 d6, c/29 d3, c/31 d6, c/34 d4, v/12
d5 d6, v/24 d5, v/27 d17, v/34 d3, v/44 d1) have vvp verdict "ValueError ... 'X'"; for the 7 with per-run reference files
the generator's BENCHRES lines before its refusal equal vvp's first lines (0 or 1 lines) and vvp's next line is the
x-merged "@ANE" status (completed=x, fsm=...X..) -- the case the refusal names (results/refused_prefix.txt). After the
refusal (11-14 more calls per run) nothing is compared. Note also v/12 and v/24: edge_same=yes although a run was
refused, because the search does not read that run; only the NO-CHECK status records it.

### Q5 (10:20): gensuite_b / v counts CONFIRMED from the raw files (and c so far)
scripts/recount.py reads each landed task's g/R_mK/{verdict.txt,benchres.txt} and compares them byte for byte with the
reference's SOURCE files (farm results dir or research dir, not the packed .ref; rows-only: the 160-char verdict line),
then classifies the task itself (results/recount/tasks.tsv, runs.tsv):
- gensuite_b (17e4f2fe68): 10 tasks: 9 SAME, 1 NO-CHECK (iterative_sqrt s2: ke_m0 refused, vvp's verdict ValueError X;
  ke1_m0 STOPPED in the reference), 0 DIFFERS = journal "9 SAME, 1 NO-CHECK". CONFIRMED.
- gensuite_v (920108c0fd): 60 tasks: 55 SAME, 5 NO-CHECK (prime s2 / s3, usqrt s1 / s3, bit_count s4; each one or two
  rc-4 refusals of an X run), 0 DIFFERS = journal "55 SAME, 5 NO-CHECK, 0 differ of 60". CONFIRMED.
- gensuite_c (116c4da501, 27 of 38 landed at 10:14): 22 SAME, 4 NO-CHECK (collatz s1, iterative_division s3, sqrtsub
  s1 / s4: X refusals), 1 DIFFERS (fold64 s1 x4, Q4). My status = research's on all 97 landed tasks.
- Runs: 634 byte-SAME (verdict + benchres), 309 verdict-line-SAME (part c), 1 verdict-line DIFF (c/13 d6_m0), 11 refused
  (all with vvp verdict ValueError X), 32 reference runs never judged (STOPPED below a failure) and skipped.
- 62 generator runs print x / X / z in a BENCHRES field (results/xfield_runs.txt): 48 of them (b 9, v 39) are byte-equal
  to vvp's lines, so the generator's printing of X fields -- unchecked in T267 -- is now checked on 48 runs; the other 14
  (part c) were compared on the verdict line only.
- Caveat on "0 differ": a part-c SAME is a verdict-line SAME (Q1), and three part-c references still to land (c/5, c/6,
  c/14) contain cut-short vvp runs (Q4), so part c's final DIFFERS count will include reference artefacts.

### Q2 (10:21): references = the farm's (or research's local) vvp outputs for the same route -- CONFIRMED, with 4 partial references in part c (OVERSTATED as complete)
scripts/refcheck.py over all 197 filed routes (results/refcheck.tsv):
- Every packed .ref (a 89, b 10, c 38, v 60) equals its source: result line 197/197, rows 197/197, per-run verdict /
  benchres md5 equal on every run of the 159 file references. Sources: part a = claude/cluster results/tfedge_{cut1,
  cut2,comp2,comp3,comp4}/N; part v = results/val_edge_{a1,a2,b1,b2,c1}/N; part b = research/data/unroll8/farm/edge_K_sS,
  which I traced to the farm records results/u8edge_u8{f,fm,g,h}/N: byte-identical on every file (99-314 files per
  route) except an added farm_status.txt (varshift s4 = u8edge_u8fm/4, not u8f/4); part c = research's LOCAL edge runs
  (unroll8/edge_local, pred8v29/ours_local, tripfuse/local_comp{2,4}_t1): rows.tsv only, no farm record exists.
- Same route: SDF md5 = spec SDF= = the gensuite rebuild's on all 76 landed routes where both records name it, 0
  mismatches; per-rung fasm md5 of the bits the generator ran (g/R/mkrung.txt) = the reference rows.tsv's fasm on 755 /
  755 rungs (955 / 955 runs). The GLS sources (cells/gls prims.v, fid_core.vh, gen.py, ps/tb_ps.v, ps/ps7_bench.v,
  ps/gsplit.py, ps/build_ps.sh, bench_gate.sh, margin_gate.sh) are byte-identical between every reference request's
  commit (d1aea369ca, f5c0160ffe, 8a8471f7ec, 3a525770d8, 5898fd4ad6, ffa5f7ffed, 6e6b5ac8f6, b2be6096db, 3106da47c0,
  0e8781bcfc, aba35c5d73, and the 14 commits the part-c local edges ran at, 12-14 .. 12-21) and the gensuite commits; gs_task.sh sets margin_gate.sh meas's band settings.
- Partial references: no file reference has fewer BENCHRES lines than its verdict's call count. But four part-c
  references carry a vvp run that was killed or stopped by hand, presented as an ordinary verdict (the .ref, routes.tsv
  and result line do not say so): fold64 s1 x4 d6_m0 (c/13, Q4), digitdiv s1 x2 d6_m0 (c/14), quadrec s1 u8 d5_m0
  (c/6 -- the reference's FIRST_FAIL; JOURNAL 12-20 01:00 says the edge is "an upper bound by at most one rung"),
  horner s2 u8 d8_m0 (c/5, STOPPED.txt; first fail, HANGs confirmed by a replica). Only horner's is detectable from the
  reference directory itself (STOPPED.txt); the others are known only from the journal.
- Not partial in the sense asked, but limits of what the references hold: meas corner only (gs_task.sh refuses other
  corners); META 1 / 2 only where the search ran them (edge candidates); per-call lines kept by the farm are BENCHRES /
  MEMPORT / RUNT + the RAMB18 count -- BENCHMEM (array contents) was never kept.

### Q3 (10:23): coverage against the bar -- the bar is NOT met on either side (CONFIRMED that it is not; any reading of the campaign as "the bar is met" would be OVERSTATED)
Our side: the suite = mkroutes.py's 175 routes, 38 kernels (ours_v30 x2 / x4 / p8 x 4 seeds + ours_u8m x8). State at
10:14 UTC (scripts/coverage.py; results/coverage/routes_class.tsv, kernels.tsv):

| class | routes | what it means |
|---|---|---|
| FULL-SAME (b) | 9 | every judged run byte-equal (verdict + BENCHRES/MEMPORT/RUNT + RAMB18 count), edge, 2 traces -- all x8 (quadrec s2 s3, varshift s3 s4, twoloops s1-s4, horner s4) |
| VERDICT-SAME (c) | 22 | verdict line equal on every judged run; per-call lines on ship META 0 only (fresh vvp) |
| DIFFERS (c/13) | 1 | reference artefact (Q4) |
| NO-CHECK | 5 | b/5 + c/18, 29, 31, 34: an X run refused at run time |
| pending, part a (not started: waits for farm cores) | 89 | all x2 / x4 / p8 routes of ours_v30 except fold64 s1 and digitdiv s1; routes_x.tsv predicts 27 of them NO-CHECK (X refusal) |
| pending, part c (running) | 11 | 2 predicted X refusals (countloop s3, digitdiv s1); c/5, c/6, c/14 have cut-short references |
| REFUSED by the census at HEAD, not filed | 36 | every route of 9 kernels: fill, iir, image_resize, mul_example, share_test_2, vector_rescale, video_filter (RAMB18 PORTB=1) and gather, memsum (DSP48E1 BCASC=1); gen_s6 (held) accepts them but no request exists |
| MISSING in the headline | 2 | quadrec s4 u8, digitsum s1 x2 |

- Kernels: 4 of 38 have a full-level SAME route (horner, quadrec, twoloops, varshift: x8 only); 12 have any SAME route;
  1 (while_loop_3) has every route SAME (verdict level); 9 kernels can have no check at HEAD at all (all routes
  refused); 17 kernels have no SAME route yet, 15 of them nothing landed (fold64: the c/13 artefact; iterative_sqrt: b/5 NO-CHECK). No x2 / x4 / p8 route of the suite has been compared at full level (the validation set's x2 / u4 / p8 routes have).
- X-refusal routes: routes_x.tsv lists 43 filed routes (27 a, 1 b, 6 c, 9 v) whose reference has an X run;
  gensuite_x.sh is to rerun them after gen_s6 lands; it is not filed. Today those runs are NO-CHECK (b/5, c/18 29 31 34,
  v/12 24 27 34 44 landed so; 4 of the 9 v routes in routes_x.tsv came out SAME because their X runs have clean
  DONE / HANG strings, e.g. v/1 ke1_m0).
- Validation set (part v, 60 routes, 15 kernels: bit_count countnegative crc32buf crcu8 edn_fir fibcall if_loop_3
  modul64 ns_search prime test_memory_10/12/18 usqrt xbingcd): 55 FULL-SAME, 5 NO-CHECK. These join the suite only
  "once their table is recorded" (mkroutes.py, owner 02:05).
- What "per-call lines and edges" means as checked on our side: per-call lines = BENCHRES / MEMPORT / RUNT lines (+ the
  RAMB18 count) of every run the reference's edge search judged (part a/b/v) or of ship META 0 only (part c). The edge
  is not searched again: edge_from.py replays edge_task.sh's decision over the SAME rungs (fixed trims, i.e. fixed
  delays) and the META seeds the reference ran, using the generator's verdicts. Because it is a function of those
  verdicts, "edge same" adds nothing once every needed run is SAME; a run the reference never judged (a rung below
  FIRST_FAIL, META 1/2 at FIRST_FAIL, other seeds) is never simulated by either engine. Not compared at all: BENCHMEM
  array dumps, RAMB18 line text, other log lines, net values outside two 3 us windows.

Dynamatic side (held/, not at HEAD): no farm request exists (gendyn_a 151 / gendyn_v 75 routes prepared in
gendyn_campaign.patch, NOT filed; it needs gen_s6 + gen_dyn_wide + gen_dyn_portb applied first). routes_dyn.tsv in the
patch: 226 routes with a reference (52 kernels incl. validation); research's helper lists 22 further rows with no
Dynamatic route (nested_loop s3, prime x4, expint x4, test_memory_18 s2, modul64 x4, matrix) and 9 references
checkable only in part (share_test_2 s1-s4 result line only; collatz64 s1-s4, iterative_division s1 resumed searches).
dg_task.sh re-runs the edge search (edge38.sh with the binary) and compares sweep_sorted columns 1-12 row by row and
edge.txt, but per-call lines (run log, judge38, memory dumps) only at 2 periods (EDGE and FIRST_FAIL, META 0) + one 3 us
trace. Its part a is dyn_v30best.tsv (151 routes: 112 x2, 23 x4, 16 p8; 38 kernels, nested_loop s3 missing); the
x8 headline's Dynamatic column dyn_u8mbest.tsv has 2 rows not in it (xorshift s1, s3: edge 18075 / 18360 ps vs
v30best's 11845 / 11155). Local runs claimed: 24 routes, 23 SAME, 1 NO-CHECK -- UNVERIFIED by me (not re-run; T267 bar checked fibcall s1
by hand). So on the Dynamatic side, nothing of the bar is met on the farm.

### Q1 / Q3 addenda (10:25)
- Edge replay self-check (scripts/edgeself.py, results/edgeself.tsv): edge_from.py fed with each REFERENCE's own
  verdicts (and benchres where kept) reproduces the reference's own result line on 197 / 197 routes (status, edge,
  first_fail, cyc_*; and lat_* / ratio for the 159 file references). So a generator equal to vvp cannot be called
  DIFFERS by the edge step, and the replay is the search that ran (on the rungs it judged). It inherits the references'
  defects: on quadrec s1 u8 the replayed FIRST_FAIL d5 is the cut-short run.
- Part c's ship check is real: in all 27 landed part-c tasks the kept fresh-vvp ship benchres (vvp_ship/benchres.txt,
  7-19 BENCHRES lines) and verdict are byte-equal to the generator's ship_m0 (results/c_vvp_ship.txt). Ship META 0 is
  the only part-c run whose per-call lines are compared.

### Independent end-to-end on real routes (10:55): what the campaign does NOT compare, compared on two validation routes
Method (scripts/run_v_keep.sh, scripts/vcmp.sh): a local clone of the repo at gensuite_v's commit 920108c0fd (a clone,
so that board_rebuild.sh's worktree operations touch the clone, not /tmp/bot/repo), farm-like set-up, the request body
run unchanged except that gs_task.sh's final cleanup is removed (results/e2e_v60/gs_task_keep.diff); then MY OWN vvp
run of every judged (rung, META) run on the very netlist_split.v the generator ran, compiled as build_ps.sh compiles
bench_gate.sh's run_baked.vvp, with bench_gate.sh's plusargs; whole run.log vs the generator's whole run.log with diff.
- v/60 test_memory_12 s4 x2 (5 runs; ke1_m0 is a RAM-violation failure): the local task says SAME like the farm's.
  My vvp vs the generator: 0 differing lines on all 5 runs -- including the 23 RAMB18 SETUP lines' text, the BENCHMEM
  array dumps (x-poisoned in ke1_m0: data=xxxx0000,...) and BENCHMEMSTAT / BENCHSUMMARY / $finish lines, none of which
  the campaign compares. My vvp's benchres block and verdict = the farm reference's md5 on 5 / 5 (today's vvp reproduces
  the farm's), and my TBATCH below ship (40608) = gs_task.sh's. Results: results/e2e_v60/.
- c/17 branchloop s4 p8 (part c, rows-only reference; clone at gensuite_c's 116c4da501, gensuite_c.sh body with
  GS_LADDER=1, cleanup removed): the local task says SAME (level=verdicts+ship) like the farm's; the generator's
  benchres of all 8 runs is byte-equal to the farm generator's (results/e2e_c17/xcheck.txt). My vvp on the 8 runs'
  netlists vs the generator: 0 differing lines on 8 / 8 whole logs, and my vvp's verdicts equal the reference rows'
  (research/data/pred8v29/ours_local/branchloop_s4/rows.tsv) on 8 / 8. This closes the part-c per-call gap for this one
  route. Its FIRST_FAIL d3_m0 has batch 0 HANG with **fsm=000000X3** -- the same x-in-the-bench-FSM pattern as fold64
  s1's d6 batch 1 -- and vvp and the generator print it identically (results/e2e_c17/vvp_d3_m0_run.log): direct
  evidence against research's c/13 hypothesis (Q4).
- v/21 crc32buf s1 x2 (X run ke1_m0 with 9441 RAMB18 lines in the reference; local task SAME like the farm's): ship_m0
  whole log 51 / 51 lines equal (36 BENCHMEM lines), vvp = farm reference (benchres md5, verdict); vvp needed 2924 s
  CPU for this one run here. ke1_m0 (FAIL 0/12, MEMORY wrong in every batch): 11028 / 11028 lines equal, among them
  9441 RAMB18 violation lines whose text (instance, pin, time, margin) the campaign never compares, and 36 BENCHMEM
  dumps; ke_m0 (vvp's ValueError on an X output, with clean DONE / HANG strings): 708 / 708 lines equal (657 RAMB18).
  My vvp = the farm reference on all 3 (benchres md5, verdict); ~3000 s vvp CPU per run vs < 1 s for the generator.
  ship_m1/m2, ke_m1/m2 not re-run (CPU). results/e2e_v21/.
- So on 3 real routes (16 runs, ~12,000 log lines, ~10,100 RAMB18 lines, 138 BENCHMEM dumps, x-poisoned arrays, an
  x-in-FSM HANG, an X verdict) the generator reproduces vvp's WHOLE log; the gaps listed in Q1 are gaps in what the
  campaign checks, not differences I could find.

### Refresh (12:22): cluster re-fetched (origin/claude/cluster 555a233100, worktree /tmp/bot/t268/gen/cl2) -- Q4 prediction HELD on c/14; Q5 recount re-run
- gensuite_c/14 (digitdiv s1 x2) landed **DIFFERS** (result.txt: differ=1, run d6_m0; gen "FAIL 6/18 cycles 78952" vs
  reference "FAIL 4/18 cycles 52660"), as predicted at 10:12. Same arithmetic as c/13 (results/q4_c14/truncation.txt):
  bench_gate.sh's verdict code on the generator's d6_m0 run.log cut after k BENCHRES lines gives the reference's exact
  "FAIL 4/18 cycles 52660" at k = 12 and at no other k; the whole log gives the generator's 6/18. The reference source
  (research/data/tripfuse/local_comp4_t1) is the run research killed "after 39 min" (JOURNAL 12-14 line 18627: "I killed
  the two d6 vvp processes by PID (13:41-13:42; fold64 s1 after 1 h 50, digitdiv s1 after 39 min). Their rows read FAIL
  4 / 10 and 4 / 18 (cut-short runs)"). Both part-c DIFFERS so far are therefore reference artefacts; no part-c DIFFERS
  is a generator-vs-vvp difference. c/14 also refused d7_m0 (@ANE), where research's local vvp printed "an X in the
  output" (same JOURNAL paragraph), i.e. consistent with the refusal rule.
- Recount on 555a233100 (scripts/recount.py, results/recount_1225/): b 10 = 9 SAME 1 NO-CHECK; v 60 = 55 SAME 5
  NO-CHECK 0 DIFFERS (unchanged); c 33 / 38 = 26 SAME, 5 NO-CHECK (countloop s3: d7_m0, d8_m0 refused; collatz s1,
  iterative_division s3, sqrtsub s1, sqrtsub s4: one refusal each), 2 DIFFERS (c/13, c/14). My status = research's on
  103 / 103 landed tasks. Runs: 634 byte-SAME, 373 verdict-line-SAME, 2 verdict-line DIFF (both cut-short references),
  14 refused (MISSING-GEN), 32 never judged; ref md5 integrity, partial-run and fasm checks: no failures.
- Still running at 12:22: c/2 (countloop s2), c/5 (horner s2), c/6 (quadrec s1), c/7, c/8 (varshift s1 / s2). c/5 and
  c/6 carry the other two cut-short references (Q4); unless the generator refuses those runs, they will come out DIFFERS
  for the same reason. gensuite_a (89 routes) has NOT started: status.txt "waiting: the farm holds at most 300 cores ...
  since 2026-12-22T10:38:15Z".

### c/18 end-to-end (12:37): a landed refusal (@ANE) checked against my own vvp
- c/18 collatz s1 p8 (part c, rows-only; farm and local NO-CHECK: run d6_m0 refused "bs[1] is x: the DONE/HANG string
  merge is not covered"). Local run of the gensuite_c body in a clone at 116c4da501 (scripts/run_keep.sh, cleanup
  removed): rebuilt sdf a7e75fa9 / fasm 004a8165 (= the reference's ship fasm); the 10 checked runs' verdict.txt and
  benchres.txt are byte-equal to the farm task's (cluster 555a233100 gensuite_c/18/g), d6_m0 refused on both with the
  same gensim.err. Edge replay gen = ref (EDGE d4, first_fail d5). (The task's own ship trace says 0 of 24667 nets differ: research's comparator, reported, not my evidence.)
- My vvp on the very netlists (results/e2e_c18/vcmp_summary.tsv; vectors research/data/eventgraph/gate/col18.hex =
  gs_task.sh's $R/$V, TBATCH 41664 = gs_task.sh's): d5_m0 (the FIRST_FAIL) 20 / 20 lines equal to the generator's, and
  its verdict = the reference row "FAIL 16/17 cycles 1341 ... MISMATCH in batch(es) 2" exactly. d6_m0 (refused): the
  generator printed 1 line (the $readmemh WARNING, = vvp's line 1) and exited 4 before batch 0; vvp prints 17 BENCHRES
  lines, ALL ending in @ANE from batch 0 (fsm=00000XXx, completed=x), and its verdict = the reference row "ValueError:
  invalid literal for int() with base 16: 'X'" (results/e2e_c18/vvp_d6_m0_run.log). So on this route the refusal is
  where vvp merges DONE/HANG, and nothing before it differs -- but nothing of d6_m0 was compared either: the run is
  wholly unchecked, as Q1 says for every refusal. (A first try ran vvp with no vector file because my vcmp.sh found
  none in log.txt; it is kept out of the evidence, and vcmp.sh now takes VC_VEC.)

### Q3 addendum (12:40): state at the 12:22 re-fetch
- research HEAD moved 40cb99c87a -> bdd026d7a3: research/data/speed/gen/suite/ and gensuite_*.sh unchanged; no gendyn /
  dg_task request filed (requests/ lists gensuite_a/b/c/v only); cluster 555a233100 has no Dynamatic generator result.
  gensuite_a (89 routes, 27 predicted X refusals) still waiting for cores. So at 12:40 the Dynamatic side still has no
  farm check, and our side has 9 full-level SAME of 175 suite routes: the bar is met on neither side.
- New and held (not applied): research/data/speed/held/switch/ (gensim_switch.patch, "prepared, NOT applied"), which
  makes the generator the flow's simulator; its README names "gendyn_a / v (226 routes)" as the Dynamatic bar and says
  gs_task.sh will refuse GS_LADDER=1 after the switch ("its 'fresh vvp' ship judge would be the generator judging
  itself"). Since that fresh-vvp ship run is part c's only per-call-line check (Q1), part c's per-call gap cannot be
  closed after the switch by re-running part c as it is; it has to be closed (or re-run at level=full with file
  references) before vvp leaves the path.
- Q1 refusals at 12:40: 14 refused runs (the 11 above + c/3 countloop s3 d7_m0, d8_m0 and c/14 digitdiv s1 d7_m0);
  all 14 have reference verdict "ValueError ... 'X'" (results/recount_1225/runs.tsv, class MISSING-GEN). c/18 d6_m0 was
  checked with my own vvp (above): @ANE from batch 0. No refusal so far hides a vvp PASS or a vvp FAIL verdict; the
  hiding stays a construction (results/negctl), and the 14 runs' 11-17 calls each remain unchecked.
- c/18 local task result (results/e2e_c18/gs_result_local.txt) = the farm's result.txt token for token except the timing
  fields (results/e2e_c18/result_local_vs_farm.diff: empty after dropping *_s= / cpu_s / bins / reason); per run
  (results/e2e_c18/local_vs_farm_gen.tsv) verdict.txt and benchres.txt equal on all 11, gensim.err differs only in the
  generator's wall seconds (same event and time-step counts). Local task: 2847 s wall on 2 cores.
- 13:00: the other 9 judged runs of c/18 too (results/e2e_c18/all_runs.tsv): ship_m0, ke1_m0, ke_m0, d1-d4_m0, d4_m1,
  d4_m2 -- my vvp vs the generator 0 differing lines on each whole log (20 lines), and my vvp's verdict = the reference
  row on all 11 runs. With c/17 (8 / 8), two part-c routes now have every judged run's per-call lines checked by me,
  which part c's own comparison does not do. Totals of my own vvp vs the generator, 4 routes (v/60, v/21, c/17, c/18):
  27 runs, 26 whole logs equal line for line, 1 refused (c/18 d6_m0, where vvp prints @ANE from batch 0).

## Not checked / UNVERIFIED (13:00)
- Q4: d6 of fold64 s1 (c/13) and digitdiv s1 (c/14) not re-simulated by me (route + ladder rebuild and a > 2 h vvp run
  each); the cause rests on the exact truncation arithmetic plus research's own JOURNAL record of the kills.
- c/5 (horner s2) and c/6 (quadrec s1), the other two cut-short references, had not landed at the 12:22 fetch; the
  predicted DIFFERS (reference artefact) is untested. c/2, c/7, c/8 also pending. gensuite_a (89 routes) not started.
- Dynamatic side: no farm data; research's local dg_task claims (23 / 24 SAME) not re-run.
- Traces (cmp_trace.py) not re-audited (T267's scope); v/21 ship_m1/m2 and ke_m1/m2 not re-run by my vvp (~3000 s each).
- The held patches (gen_s6 @ANE model, port B, BCASC, switch) were read, not run: whether gen_s6 reproduces vvp's @ANE
  lines (e.g. results/e2e_c18/vvp_d6_m0_run.log, 17 @ANE lines) is open.
