# T267 bar audit -- working notes (helper, route level)

Started 02:05 UTC 12-22. Inputs: research 29c8542ff9 (/tmp/bot/w/research), cluster 71cd680747.
Scratch /tmp/bot/t267/bar/. Deliverables here.

## 02:05-02:40 reading
- PROGRAM 21:20 / 22:37 bar: "same verdicts, per-call lines and edges as vvp on every suite kernel, both sides".
- gen README (stages 1-3), cvc README, vvp README, JOURNAL 23:44 -> 01:43 read.
- gen_suite farm body: NOT committed at 29c8542ff9. In progress at $SHARED/helpers/gen_suite/wt/research/data/speed/gen/suite/
  (gs_task.sh, mkref.py, edge_from.py, zz_dump2.v). Snapshot copied to /tmp/bot/t267/bar/snap_gen_suite/ at 02:2x UTC.
  It is OUR side only. No Dynamatic-side body, no CVC farm body found (research tree, cluster requests, $SHARED/helpers).
- CVC binary: $SHARED/research_tc/cvc_940440a4 (cvc_check.sh OK on this node).

## Reproduction route: Dynamatic fibcall s1 (x2), the farm's val_dyn_s1m/1 (EDGE 6880, FIRST_FAIL 6855)
- Tree: 8acc13adfc (vdyn.sh pins it: cells/gls 509229e0, tools/dyn38 931a6cd9) exported with git archive to
  /tmp/bot/t267/bar/t8; kernels/fibcall + validation fixtures copied from HEAD as vdyn.sh does. Manifest of
  $SHARED/dyn38/front_val/fibcall: OK. toolchain.sh: OK, nextpnr 6e5d224472232d5d (= the farm's).
- build38.sh: 29 s; Fmax 82.34 MHz, 1114 LUTs (= farm). bit md5 a32fc65b (farm 2e4c1701, gen stage 3 fdf58319): the .bit
  header holds the frames path and the build date/time, so bit md5 cannot match across builds; fasm 37d6c4af, sdf 5a54ae61.
- host/dynsil_ps7.v sha256 7ff8d4dd... = gen_sim.py's DYN_HOST_SHA pin.
- gls38.sh: 75 s. gen_sim.py code 0.36 s + gcc -O2 1.3 s (structure hash 8aec22a2971dbc40, 31401 delays).
- NB: my first harness used $RUNS for its output dir; the environment already sets RUNS=/tmp/bot/runs, so ~20 of the
  first outputs landed in /tmp/bot/runs/{vvp,gen,genF,cvc}. Moved back into /tmp/bot/t267/bar/dyn/runs/ at 02:22 UTC;
  /tmp/bot/runs is empty again (it was empty when I started). Variable renamed DR.

## 02:15-02:25 first results (fibcall s1, Dynamatic host)
- gen (merged, default) on all 66 (period, META) jobs: 15 s total CPU. Boundary at META 0: 6861 FAIL / 6862 PASS.
  6855 is a META-0-only failure: 6855 META 1 and META 2 PASS (gen; vvp agrees, below).
- vvp (8acc13adfc image): ~40 s user per run (not 47), 740 MB.
- CVC (cvc_940440a4, my own prep of the 8acc13adfc sources: DSP specify ifdef, sdf_annotate ifdef, static host tasks,
  NO generate-free LUT variants): compile 89 s user / 2.75 GB; run ~43-50 s user / 2.9 GB (no speed-up on this small
  route: the run is mostly start-up). **6880 META 0: FAIL (right=10, call 7 wrong result, call 11 HANG) where vvp and
  gen PASS.** 6855: FAIL right=7. 12145 and 13130: PASS. So CVC agrees far from the edge and differs AT the edge.
  To rule out my prep: rebuilding with research's own cvc_prep.py on HEAD's cells/gls (cvchead/) + a vvp image from
  the same HEAD sources (vvphead/).
- Net trace 6880 META 0 over [4.4, 5.1] us (my comparator tcmp.py; zz_tdump.v):
  - vvp vs gen -faithful: SAME (17175 nets, 207963 changes).
  - vvp vs gen default (merged wire+pin, the mode that makes verdicts): 3604 ICBUF-output nets (w*) absent from gen's
    trace and 278 present with other values -> DIFFERENT. research's cmp_trace.py says the same (3882 nets differ);
    with ONLY_N=1 it compares 3239 of 17175 nets and says IDENTICAL.
  - => gs_task.sh's trace step (default mode, no ONLY_N, no -faithful) cannot come out IDENTICAL on this route; fixing it
    with ONLY_N drops ~80 % of the nets (every routing wire); fixing it with -faithful traces a mode the judged runs do
    not use.
  - CVC with the dump module: segfault (signal 11), twice (windows [4.4,5.1] us and [0,0.1] us).

## 02:20-02:27 CVC moves the edge: a parameter bug, reproduced on the real CARRY4 model
- Research's own prep (cvc_prep.py at 29c8542ff9 on HEAD's cells/gls, generate-free LUT variants; cvcbuild_head.sh):
  compile 2.1 s, run ~1.0-1.2 s user (vs vvp ~40 s: ~35x). Verdicts IDENTICAL to my prep's: 6880 FAIL right=10,
  6855 FAIL right=7, 12145 PASS. All 66 jobs: CVC fails every META-0 run up to 7000 (7000 m0: right=12) and passes from
  7180 up. So CVC's edge on this route is above 7000 ps (vvp / gen: 6880).
- Net trace CVC (head prep + zz_tdump.v, no crash with this build) vs vvp, 6880 m0, [4.4, 5.1] us: first difference
  t=4629242 on n397 = CARRY4 c_000189 O1: S1 (w1091) rises at 4629129 in both; vvp O1 rises 205 ps later (the default
  TS1O1, c_000189 has no TS1O1 override), CVC 113 ps later (= TS1O1(113), which 48 OTHER CARRY4s of the netlist carry).
- Minimal reproduction (scripts/cvc_carry4_test.v: two CARRY4 of prims.v, GLS_FID, with fibcall's parameter lists of
  netlist lines 31187 and 31307): vvp a.O1 +113 / b.O1 +205; CVC a +113 / b +113. Instance order swapped: CVC a +205 /
  b +205. CVC +interp: same error. So CVC gives a CARRY4 instance another instance's TS1O1 (the first one elaborated):
  an elaboration bug in per-instance parameters. A 10-parameter toy module (cvc_param_test.v) does NOT show it.
- Our side has the same exposure: lfsrfind s1's netlist_split.v (gen_suite helper's run) has CARRY4s with 20 and with
  28 explicit parameters. Research's CVC check (quadrec s4 x8 ship) passing is no evidence against it.
- **The CVC helper already knows** (found 02:2x, $SHARED/helpers/cvc/keep/scripts/cvc_prep.py, NOT committed; snapshot in
  /tmp/bot/t267/bar/snap_cvc/): "CVC 7.00b bug (t3/lpg.v): once the design holds ANY module with a parameter-dependent
  generate, a localparam ... of an overridden parameter takes the FIRST instance's value in every instance -- SLICE_FFX's
  LQ ..., CARRY4's E_* likewise". (Explains why my 10-parameter toy has no generate and passes.) Their fix inlines every
  localparam. With THAT prep (engine cvcn): all 66 jobs equal vvp on verdict, judge line and every DYNRES / DYNSUMMARY
  line; edge replay EDGE 6880 / FIRST_FAIL 6855 / negctl FAIL; ~1.2 s user per run.
- So the committed CVC result (research/data/speed/cvc/README.md: quadrec ship "verdict line and all 11 BENCH lines
  identical") was made with a CVC that moves fibcall s1's Dynamatic edge by +170 ps (6880 -> 7050, ratio 0.786 -> 0.805)
  while agreeing at the ship-like periods (12145, 13130 PASS, per-call lines equal) and passing its negative control
  (4380 FAIL). The ship-only check could not see it.
- The CVC farm body ($SHARED/helpers/cvc/keep/scripts/cvc_route_task.sh, not committed) compares ONLY the ship judge, at
  META 0 and 1, on the 175 v30 routes: no edge-search run, no FIRST_FAIL, no META 2, no Dynamatic side.
  dyn_cmp.sh / threeway.txt cover fibcall s1 at 6830-8750 (META 0/1): those rows were made with the fixed prep.

## 02:28-02:34 edge replays (my re-implementation of edge38.sh's search, scripts/edge38_replay.py)
- vvp: EDGE 6880 / FIRST_FAIL 6855, converged it. 2, negctl 4380 FAIL, 39 runs. My 39 vvp rows = the farm's
  sweep_sorted.tsv rows, verdict and all 9 counts (scripts/farmrows.py): the rebuilt route is the farm's for this purpose.
- gen (merged) and gen -faithful: the same 39 runs, the same EDGE / FIRST_FAIL. All 66 jobs: verdict, judge line,
  per-call lines and the whole log byte-equal to vvp (after dropping gensim's one stderr statistics line).
- vvp from HEAD's cells/gls on the same netlist (vvph, 7 key runs): byte-equal to the 8acc13adfc vvp.
- cvch (committed prep): EDGE 7050 / FIRST_FAIL 7025, negctl FAIL (looks healthy). cvcn (helper's fixed prep): = vvp.

## Traces at FIRST_FAIL (6855, [6.86, 8.20] us, the failing call 11 and the META divergence)
- gen -faithful vs vvp: SAME at META 0 and META 1 (17175 nets). gen merged vs vvp on the 3239 n* (cell output) nets:
  SAME at META 0 and 1 (and at 6880 m0 [4.4, 5.1] us). gen's GENSIM_DIST: 50 $dist_normal draws in the 6855 m0 run
  (flip-flop aperture / runt), two at 7.257 us inside the window.
- comparator negative control: vvp META 0 vs vvp META 1: DIFFERENT, first at 7257210 (n3094, right after the draws).
- CVC 6855 m0 aborts before 6.86 us (its call 7 hangs), so no window.

## A META-0-only failure decides this edge
- 6855 FAILS only at META 0 (META 1 and 2 PASS, vvp and gen). edge38.sh runs 6855 only at META 0 (a failed step is
  not rerun at later seeds), so the edge here rests on one metastability draw sequence. Fine for the definition, but
  it means an engine whose $dist_normal sequence or draw ORDER differs (same verdicts elsewhere) moves this edge.

## 02:30-02:45 scatter draw of the same route (DYNSIL_SCATTER_SEED=3: within-die scatter 0.126, region 0.02, wire mode)
- gls38.sh with the scatter -> gls_sc3/netlist_baked.v; `gen_sim.py delays` on it: SAME structure hash 8aec22a2971dbc40,
  16637 of 31401 delay values changed -> the SAME gensim binary, new table (the "one compile per route" claim).
- The draw is non-monotone near its edge at META 0: 6850 FAIL, 6855-6870 PASS, 6875-6925 FAIL, 6930+ PASS; 6855 META 2
  FAILS. A hard case for an engine.
- 41 jobs (the search's 37 + 6850/6870/6875/6925 + 6855 m1/m2): vvp (its own iverilog image) vs gen (same binary,
  delays_sc3.bin): verdict, judge line, per-call lines and the whole log byte-equal 41 / 41. CVC fixed prep (recompiled,
  3.2 s): verdict / judge / calls 41 / 41. CVC committed prep: 27 / 41 verdicts.
- Edge replays: vvp / gen / CVC fixed EDGE 6930 / FIRST_FAIL 6905; CVC committed EDGE 7125 / FIRST_FAIL 7100 (+195 ps).
- Results copied to results/ (cmplogs_*.tsv, edge_replays.txt, farmrows_vvp.txt, repro_table.md).

## 02:35- our side: lfsrfind s1 (farm tfedge_cut1/47: EDGE d3, FIRST_FAIL d4 whose vvp verdict is the X ValueError)
- edge_task.sh (copy of 29c8542ff9 in /tmp/bot/t267/bar/H, TC npnr_a18 as the farm ran it; toolchain.sh OK 8eb763d9).
  Needed: a git repo for lane2.sh's worktree -> `git init` + one commit in MY scratch copy H (not the research repo), and
  build/frontend/lfsrfind from cloud/fixtures (as cvc_route_task.sh does).
- edge_task.sh's ship row (02:49): `ship 0 PASS 10/10 cycles 1034 ... 5604 077282d6` = the farm's row exactly.

## 02:46-02:50 whole-run net traces at META 2, [0, 8.3 us] (the whole run: call 11 and the end included)
- (tcmp.py fixed first: gensim's trace has no entry for the time-0 x that vvp / CVC dump; every net now starts as x.)
- 6855 m2 and 6880 m2, 17175 nets, ~2.5 M changes: vvp vs gen -faithful SAME; vvp vs CVC fixed prep SAME;
  vvp vs gen merged on the 3239 n* nets SAME (all nets: DIFFERENT, the w* nets are one-sided as before).
- vvp vs CVC committed prep at 6880 m2: 8659 nets differ, the first at t=662 ps (n1204 rises 18 ps late): the CARRY4
  delay bug acts from the first transition; nothing in the ship comparison showed it.
- comparator control: vvp 6855 m2 vs vvp 6880 m2: DIFFERENT from t=3428 (the clock edge moved).
- results/traces_full_m2.txt.

## 02:50-03:00 our side, gen against vvp on the judged netlists (lfsrfind s1)
- scripts/ours_judge.sh: margin_gate.sh at meas exactly as edge_task.sh's judge() calls it, but keeping env/ (judge()
  deletes netlist*.v and bench_gate.sh deletes run_baked.vvp). My ship judge: PASS 10/10 cycles 1034; its 10 BENCHRES
  lines = the farm's benchres.txt (tfedge_cut1/47/g/ship_m0) byte for byte (the farm's file has one more line,
  "RAMB18 lines: 0"). 208 s wall / 109 s user for the whole judge (xray SDF, fasm2net, iverilog, vvp).
- On our side "per-call lines" = the 10 BENCHRES lines (one per batch = call); no other per-call output in run.log.
- scripts/ours_gen.sh: gen_sim.py code on that env/netlist_split.v (hash 4f57e434463eb42f, 11369 sigs, 20236 delays;
  0.5 s) + gcc -O2 (80 s user: the cycle-level gsplit part is big). Ship m0: gen merged and gen -faithful run.log
  byte-equal to vvp's (GENSIM_BENCH_SRC / GENSIM_TB_SRC set to the paths vvp prints in its $finish line).
- CPU, run only (scripts/ours_vvp.sh, vvp image rebuilt with build_ps.sh's iverilog line + zz_tdump.v, 8 s compile):
  vvp 54.5 s user / 464 MB, gen 0.47 s / 6 MB (~115x). The rerun's run.log = the judge's.
- Whole-run trace, ship m0, [0, 36.1 us]: vvp dumps 19470 scalar nets of tb_ps.dut; 8103 of them are `reg`s of gsplit's
  cycle-level process (m_*, n_*, c4_ ...: the bench harness interior, one process per clock edge), which gen does not
  trace at all. On the other 11367 (every gate-level wire incl. ICBUF outputs) vvp = gen -faithful, 2.25 M changes.
  gen merged: 1972 n* nets SAME; w*: 4574 absent, 533 stale -> DIFFERENT (as on fibcall).
  => a trace check on our side sees none of the cycle-level part's internal state (only its effect on gate-level nets
  and BENCHRES lines).
- rung bits: d3 fasm caa9f1d3, d4 fasm 18c75da0 (= the farm's rows).

## 03:00-03:15 our side: EDGE d3 (META 0/1/2), FIRST_FAIL d4 (the X run), CVC on both
- My edge_task.sh run (29c8542ff9 copy, J=2): RESULT identical to the farm's (EDGE d3, FIRST_FAIL d4, ratio 0.8544,
  runs 9), rows.tsv = the farm's 9 rows byte for byte. 1620 s wall / 2071 s user here (farm 13.5 min).
- My kept judges: d4 m0 X ValueError, d3 m0/m1/m2 PASS 10/10 cycles 898; BENCHRES lines = the farm's benchres.txt for
  d4 m0 and d3 m0/1/2. d3's three META run.logs are identical (6 flip-flop draws in the run, none changes an output).
- gen (merged and -faithful) on d3 m0/m1/m2: run.log byte-equal to vvp's.
- **gen on d4 m0 (FIRST_FAIL, vvp: every BENCHRES field X) REFUSES**: rc 4 after 0.02 s, "bs[1] is x: the DONE/HANG
  string merge is not covered" (documented as not covered in the gen README). No BENCHRES line. So on our side the run
  that makes FIRST_FAIL in 147 of 1107 farm edge tasks (the X ValueError verdict) is one the generator may refuse --
  and gs_task.sh does not even try it (it skips non-PASS*/FAIL* reference verdicts). Whatever runs edges with gen must
  fall back to vvp on rc 4 (a refusal is not a FAIL, even though edge_task.sh's pass() would read it as one).
- Trace d4 m0 [0, 2.358 us] (up to the refusal point, the X onset ~199 ns, 5578 0/1->x transitions): vvp = gen -faithful
  on the 9534 gate-level nets gen emits (1833 more never leave x; the 8103 gsplit regs as before); gen merged: 1560 n* SAME.
- Trace d3 m1 [0, 19.6 us] (2 of the 6 draws inside): vvp = gen -faithful on all 11367 gate-level nets.
- **gen cost on our side: one compile per RUNG, not per route.** ship / d3 / d4 net_gen.c differ in 13 lines (LUT INIT
  constants of the trimmed chain bits + the hash) -> a fresh gcc -O2 of 80 s user per rung (net_gen.c 1.7 MB), against
  vvp's 38-55 s per run (+ 8 s iverilog). On this edge task (7 rungs, 9 runs): gen ~570 s CPU (7 x 81 s compile + 9 x 0.5 s) vs vvp ~510 s (7 x 8 s iverilog + 9 x 38-55 s); the xray SDF / fasm2net / gen.py steps (~50 s per rung) are common to both.
- CVC (cvc_gate.sh's compile line, 7-8 s; run 2.6-3.8 s user):
  - committed prep: ship, d3 m0/1/2 = vvp (verdict + BENCHRES). **d4 m0/m1/m2: PASS 10/10 cycles 854 where vvp is X**:
    the committed CVC is OPTIMISTIC on our side (it would put the edge at d4 or lower). d5/d6 being built to find how far.
  - fixed prep: ship, d3 = vvp. d4: the same X content but printed differently (mism_st=x vs vvp's X; the X-merged
    status string "LONG" vs vvp's "@ANE") -> bench_gate.sh's python dies with a different message (ValueError on 'x', a
    traceback as verdict line). Still not PASS, so edge-neutral, but not "the same verdict line".
- d5 / d6 (rungs the search never builds; mkrung.sh needs edge_task.sh's exports KE_D / KE_K / OE_TC, else it looks for
  collatz_bench_gen): vvp X on both; gen refuses both (rc 4); CVC committed prep PASS d5 (cycles 840, META 0/1/2), X on
  d6 -> committed CVC's edge on lfsrfind s1 = d5 / FIRST_FAIL d6, lat 4440, ratio 0.7923 (vvp 0.8544). CVC fixed: X both.
- ke, ke1, d1, d2 (META 0) judged again and run by gen / gen -faithful / both CVC preps: all = vvp. So every one of the
  farm's 9 runs of this edge task: gen byte-equal on the 8 PASS runs, refusal on the X run.
- results/ours_lfsrfind_s1.md (scripts/ours_table.py).

## 03:20-03:35 farm-wide X FIRST_FAIL runs; the in-flight bodies changed
- scripts/farm_xff.py over cluster results: 1118 our edge tasks, 1106 with a kept FIRST_FAIL META-0 row, 146 of those
  X verdicts; 49 with an x-merged status string (the bench.c refusal), 97 with clean DONE / HANG strings and X fields.
  results/farm_xff.txt.
- Re-read $SHARED/helpers at 03:3x UTC (re-snapshot /tmp/bot/t267/bar/snap2_*): gs_task.sh modified 02:58 UTC: X
  references now compared (verdict = last line of stdout+stderr), rc 4 -> verdict.refused.txt and edge_same=incomplete,
  trace step now default mode with ONLY_N=1 AND -faithful on every net (both must be IDENTICAL); refused FIRST_FAIL rung
  gets no trace. edge_from.py: edge_same=incomplete. cvc_route_task.sh: only a TMPDIR guard (still ship only).
  cvc_prep.py: DSP registered-variant fix (not relevant to fibcall / lfsrfind: no DSP).
- research cmp_trace.py reads only `wire` vars, so gsplit's regs are silently out of its comparison on our side.
- 03:29 UTC: second our-side route started, countloop s1 v28 (tfedge_v28/17): FIRST_FAIL d4 is an X run with CLEAN
  status strings (19 X characters in its BENCHRES lines), i.e. one gen must print rather than refuse.

## 03:45 a gen negative control at our EDGE rung (d3 m0), what each comparison level sees
- perturb.py on d3's table (structure hash kept, same binary): +300/+1000/+3000 ps on the 40 busiest ICBUF wires: no
  BENCHRES change at all (lengthening wires the bundled data does not race against). Setting one wire's delay to 1 ps,
  141 wires with D > 300 ps tried: 3 change BENCHRES --
  w3702 (463 -> 1 ps): verdict "PASS 10/10 cycles 896" (vvp 898), 1 BENCHRES line differs;
  w2 (377 -> 1) and w12 (433 -> 1): verdict line IDENTICAL ("PASS 10/10 cycles 898"), all 10 BENCHRES lines differ
  (only the t= stamps differ: every one 376 ps earlier for w2).
- => a verdict-line-only comparison (GS_LADDER=1 below ship) misses delay errors that the BENCHRES comparison catches;
  none of these single-wire errors moved the edge rung's verdict. Files: /tmp/bot/t267/bar/ours/judge/negctl/.
- countloop s1 v28 (tfedge_v28/17, farm run 12-13): REBUILD-FAILED here after 29 min -- "board_rebuild: sdf 356aad8f,
  not c0d25ae6: NOT the route judged". The 12-13 farm route cannot be rebuilt from 29c8542ff9 (edge_task.sh refuses it,
  correctly). Dropped.
- Of the 97 clean-status X FIRST_FAIL runs, 91 are memory (benchvec) kernels; only 6 are not (countloop x4, twoloops,
  usqrt), all from older requests. 618 of the 1118 our-side edge tasks are memory kernels.
- 03:59 UTC: third our-side route instead, gather s1 (tfedge_cut1/24, same request as lfsrfind, 26 min on the farm):
  FIRST_FAIL d3 is an X run with clean DONE strings (`sig=xxxxxxxx mism_st=X` in batch 0), a memory kernel,
  and d2's META 1 run differs from META 0/2 (cycles 952 vs 953). Scripts extended for memory kernels (GATE_MEMEXP /
  +MEMDUMP=1 when the edge task wrote memexp.txt).
- gather s1: rebuilt OK (trimmed fasm fb5aab5c = the farm's ship), my ship judge PASS 9/9 cycles 1030, BENCHRES = the
  farm's; 258 s user for the judge. **gen_sim.py refuses the route at generate time: "DSP48E1 c_000004: BCASC=1 is a
  configuration no checked route uses: refused"** (documented: the refused DSP configurations). So no gen run at all
  on gather s1 -- one of the suite kernels the bar's "every kernel" has to cover. Edge task stopped at 04:18.
- 04:19 UTC: memsum s2 (tfedge_cut1/55, 22 min on the farm; FIRST_FAIL d4 X with clean DONE strings, `sig=xxxxxxxx
  mism_st=X` in batch 0). It multiplies (a[i] * (i + 1)), so a DSP may again stop gen.
- memsum s2: rebuild needs BQ_FASM_REPORT=1 (as the request tfedge_cut1.sh exports; the spec pins FASM=00000000) and a
  `git worktree prune` in my scratch copy; then OK (sdf da4fd15a, fasm 9184f802 = the farm's). My ship judge PASS 5/5
  cycles 362 (136 s user). **gen_sim.py refuses it too: "DSP48E1 c_000004: BCASC=1 ...: refused".** Stopped at 04:40.
  gather s1 x2 and memsum s2 x2 are suite routes 104 and 113 of gs_task's routes.tsv: gs_task.sh can only say NO-CHECK
  on them. Both memory kernels I rebuilt were refused; I could not get a clean-status X run gen simulates.
- The gen_suite helper's own local runs ($SHARED/helpers/gen_suite/local/lfsr_s1{b,c,d}*): lfsrfind s1 runs=8/9,
  unchecked=1, edge_same=incomplete, status NO-CHECK (s1d) -- the same d4 refusal I found. Their traces in s1b/s1c were
  DIFFERENT (the collapsed-mode issue), s1d IDENTICAL on ship.
- gs_task.sh changed again 04:29 UTC (snapshot /tmp/bot/t267/bar/snap3_gen_suite): gen_mode read from rt.c ("faithful
  once gen_prim's fix_collapse_default_off is applied" -- i.e. research means to make -faithful the default), gcc -O1
  by default, optional research/tools/eventgraph/gensim.sh build path.

## 04:42 UTC: done. No background jobs left. Scratch git operations were only in MY copy /tmp/bot/t267/bar/H (git init +
one commit for lane2.sh's worktree, `git worktree prune` twice); nothing in /tmp/bot/w was changed. compile_slot.sh
creates /tmp/eventgraph_compile.lock (its flock file) on this node.
