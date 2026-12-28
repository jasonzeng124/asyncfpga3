# earlystop: stop a generator GLS run at its first failing batch / first wrong call (helper earlystop, 2026-12-22)

On top of the held chain (gensim_switch, repin, gen_vcd v2, gen_annot, gen_annot_repin, applied in that order with
`git apply --index` at eb80b68bc0): earlystop.patch (research/data/speed/held/earlystop/earlystop.patch). Nothing filed.
Toolchain: nextpnr npnr_a18 8eb763d9512916cd for every ours run (toolchain.sh OK); Dynamatic image 6e5d224472232d5d.
No new route: every route is a recorded one, rebuilt byte for byte where needed (digitsum s4: sdf = the spec's);
sections 3a, 3b name them.

Summary
- Who reads a failing run (section 1, code reading): no reader that DECIDES anything uses a failing run's per-batch /
  per-call lines; the edge searches (edge_task.sh, edge38.sh) read only the verdict word. Suite draws, the sizer, ab_judge
  and the suite tables DO read failing draws' k/n and latency: the stop is therefore opt-in on our side (GATE_STOP_FIRST=1,
  set only by edge_task.sh's judge()) and default-on in sweep38.sh on the Dynamatic side (dg_task.sh turns it off).
- The change (section 2): the bench itself (bench.c / bench_dyn.c) decides the stop after each batch / call from the run's
  own oracle file (+STOPEXP), so the lines up to the stop are the full run's bytes and the stop point is deterministic.
  The verdict code re-judges the stopped log and refuses a stop it does not confirm (GENSIM-FAILED, never a silent FAIL).
  A PASS run, and any run with the stop off, is byte-identical to today's.
- Evidence (section 3):
  ours (edge_task.sh's judge path, npnr_a18), 4 failing rungs of 3 routes: quadrec s4 x8 d7 / d8 (HANG), fold64 s1 x4 d5
  (FIRST_FAIL: a HANG first, wrong answers later), digitsum s4 x2 d3 (FIRST_FAIL: every failing batch a wrong answer).
  Same FAIL word; the stopped log a byte prefix of the full run's and the stop batch the full run's first failing batch
  (d8: against vvp's partial log only); today's tree == the full arm (fold64 d5, digitsum d3 / d2); PASS rungs quadrec
  d6, digitsum d2 byte-identical. Run CPU stop / full: d7 0.35 s / > 1794 s (killed in batch 6; vvp never finished it
  either), fold64 d5 0.58 / 36.6 s, digitsum d3 0.19 / 1.48 s.
  Dynamatic (edge38 searches, J = 4): crcu8 / xbingcd / lfsrfind EDGE, FIRST_FAIL, negctl, flip SAME, 0 / 5.3 / 12.6 % of
  the search's simulated time saved (a HANG already ends a run; PASS runs dominate); image_resize array path SAME.
  Negative controls (both sides): a defective stop table stops a PASS run -> GENSIM-FAILED (refused); with the guard
  removed the same log gives FAIL (so the control can fail); the real table -> byte-identical PASS.
- Comparers (section 4): gs_task.sh / dg_task.sh see no difference against today's references (full runs; dg_task runs
  edge38 with DYN38_STOP=0, gs_task never sets GATE_STOP_FIRST). References made after landing from edge tasks hold
  stopped FAIL runs = prefixes of full runs: compare them with the stop on, or as a prefix.

## 1. Who reads a FAILING run's output (the open question, decided by reading the switched tree's code)
Searched research/tools, cells, research/data/speed/gen and the live requests (gensuite_*, gendyn_*, val_*, *edge*) at the
held chain applied to eb80b68bc0. "Word" = the verdict's first word (PASS / FAIL / GENSIM-...).
Ours (bench_gate.sh's verdict line, run.log, benchres.txt):
- edge_task.sh: every decision reads a failing run's WORD only -- pass() (`grep -q '^PASS '`) in batch(), the rung loop,
  the META 1 / 2 loop, EDGE / FIRST_FAIL; refused() (`^GENSIM-`); SHIP-FAILED's status. cyc(), latsum, TBATCH and
  ship_repro read ship's and EDGE's runs, which must PASS. FIRST_FAIL ("the task's demonstrated failure") is a rung NAME;
  that rung still FAILs, and its stopped run.log still holds the failing batch. result.txt: unchanged in every field.
  Changes, FAIL rows only: rows.tsv column 3 (k/n, cycles, batch lists count the batches run; "| stopped at batch J ..."
  is past the 160-character cut on long lines), column 4 (latsum over the batches run), benchres.txt, log.txt's "run"
  line, SHIP-FAILED's quoted verdict text.
- margin_gate.sh: passes the environment, prints `tail -1` -- the verdict, or the stop guard's GENSIM-FAILED line. Its
  other callers (corner/measband.sh, single_loop / twophase / unroll_collatz / ouredge gls.sh, gs_task.sh's GS_LADDER ship,
  valslow2 usq_exp.sh, gen_x7 d5 / d6.sh) never set GATE_STOP_FIRST: unchanged.
- suite_one.sh draws, the sizer (auto/trim_shrink.sh prints a failing draw's "FAIL k/n"), ab_judge.py (test 2's geomean
  takes lat_call_sum_ns of FAIL arms), suite_table.py / draws_table.py / board_vs_gls_suite.py / fold_cmp.py (latency
  medians over failing draws' benchres, nvec, mism counts) and suite_one.sh's memo check (`' cycles [1-9]'`) DO read a
  failing draw's k/n / cycles / per-batch lines. That is why the stop is opt-in (GATE_STOP_FIRST=1, set only by
  edge_task.sh's judge()): none of them sees a stopped run.
- Collectors: collect38.sh, headline38/assemble_*.sh, table38.py, validation/assemble_val.sh read result.txt: unchanged.
  suite/mkref.py (gensuite references) takes each g/RUN's verdict / benchres md5: a reference made from a stopped task
  carries the stopped run's (section 4). gen/flow/scripts/cmp_edge.py (one-off) would show DIFF on failing rungs against a
  pre-landing reference.
- Trace tools: cmp_trace.py, gensim_dump.sh, fullstack_dump.sh, whole_dump.sh do their own runs, without an oracle, not
  through bench_gate.sh: unchanged. BENCHSUMMARY: no reader (cells/hw/test_bench_vec.sh strips it).
Dynamatic (sweep38.sh's row, p<ps>_m<seed>.log / .judge):
- edge38.sh: untested() reads columns 1-2, failed_any / edge_of / negctl / the GENSIM check column 3 (the word); the flip
  control re-judges EDGE's META-0 log, a PASS run. Unchanged: EDGE, FIRST_FAIL, nonmonotone passes, negctl, flipctl, runs,
  cycles. Changes: edge.txt field 16 sim_wall_s (sum of column 13), hence run38.sh's result.txt sim_wall_s and the
  diagnostic columns collect38.sh / assemble_val.sh's dyn tables copy (no headline number reads it).
- judge38.py's .judge of a FAIL run: lists the wrong calls among those run (with the stop: the first wrong call, nothing
  after it). The only reader of a failing run's call lines found is research/tools/unroll_collatz/dyn_collect.sh (the
  Dec-4 dynsil flow, not dyn38). DYNSUMMARY: read by judge38.py only.
- edge38_cache(_gensim).patch's resume conflict check (columns 3-12 of two rows of one (period, META)) could meet a
  pre-landing row and a stopped row of the same failing pair -- only across pins, which edge38_cache_gensim v2 refuses (no
  resume across pins), and the change moves the pin (research/tools/dyn38 tree id, the generator's blob ids).
- dg_task.sh (gendyn_a / v) compares columns 3-12 of every row with full-run references: it would say DIFFERS on every
  route with a failing row that has a DONE-but-wrong call (not on a route whose failures are all HANGs: the host already
  ended those at their first HANG; crcu8 s1 below). The patch sets DYN38_STOP=0 there.
DECISION: no reader that decides anything uses a failing run's per-call lines or counts; what moves is recorded text and
the sim_wall_s / latsum diagnostics. A failing run's shorter per-call lines are therefore acceptable for the edge searches
(edge_task.sh's judges, sweep38.sh), and only there; the suite draws / sizer / A-B judges keep full runs.

## 2. The change: earlystop.patch (git diff against the held chain applied in order at eb80b68bc0)
The stop is decided INSIDE the generator's bench, at the end of a batch / call, from the state the bench already holds and
the run's own oracle. It is exact and deterministic: the lines up to the stop are the full run's bytes (the check reads
state and schedules nothing), and a stopped run stops at the same place every time (edgesave's vvp-era poll stopped at a
batch that depended on a 10 s poll's phase). Then the verdict code re-judges the stopped log with its own rules and
REFUSES a stop it does not confirm, so a faulty stop rule can never turn a PASS into a FAIL silently.
Ours (opt-in: GATE_STOP_FIRST=1, set only by edge_task.sh's judge()):
- research/data/speed/gen/bench.c: +STOPEXP=EXPFILE [+STOPMEMEXP=GATE_MEMEXP]. After batch j's BENCHRES (and BENCHMEM
  dump) it checks bench_gate.sh's per-batch failure conditions for j < len(EXP): completed != n; odata != EXP line j
  (`void`: odata != 00000000 or no GATE_MEMEXP entry); mism_st bit 0 or 2 (not when mism_st has an x: the verdict cannot
  parse it); an x / z in sig; FILL FAILED; BENCHMEMCHK bad; a BENCHMEM line that differs from / is missing for a
  GATE_MEMEXP entry; and, for any batch, a "RAMB18 " line so far. On the first hit: "BENCHSTOP batch=J ...: WHY; batches
  J+1..N-1 not run", "BENCHSUMMARY batches=J+1 ... stopped=1", $finish. A HANG batch is stopped before the bench's reset
  sequence.
- research/data/speed/gen/rt.c, rt_ext.c: a counter of the "RAMB18 " lines printed (the 5 printf sites).
- research/tools/eventgraph/bench_gate.sh: under GATE_STOP_FIRST=1 the run gets +STOPEXP (+STOPMEMEXP); unset, the command
  line is the old one. The verdict code reads BENCHSTOP: the stop batch (or the run, for RAMB18) must fail by its own
  conditions, else "GENSIM-FAILED stop rule: ..." and exit 3 (edge_task.sh's refused() stops the task on it); a confirmed
  stop appends "| stopped at batch J, its first failing batch (GATE_STOP_FIRST): WHY" to the verdict line.
- research/tools/ouredge/edge_task.sh: judge() passes GATE_STOP_FIRST=1 to margin_gate.sh.
Dynamatic (default on in sweep38.sh; DYN38_STOP=0 = the old runs):
- research/data/speed/gen/bench_dyn.c: +STOPEXP=STOPTAB. After call j's DYNRES line (and dyn38_mem.dump(j)) it applies
  judge38.py's test of call j: HANG, echo, result (low word) != the C's, cycles != the estimator's, COLLISION (status bit 8
  or x, kernels with memories), an array the C leaves that differs from the RAM words dump(j) just wrote (16-bit slices,
  x / z never matches). A line judge38's regex would not read (X / z / Z in result or status, non-numeric cycles) or a
  call beyond the table switches the stop off for the rest of the run. On the first wrong call the host ends the run as
  it ends one at a HANG: "DYNSTOP call=J ...", "DYNSUMMARY ... aborted=1 ran=J+1 stopped=1". A HANG without +NOABORT is
  ended by the host as before (not counted as a stop).
- research/tools/dyn38/judge38.py: --stoptab OUT writes the table from its own parsed vec.exp / est.txt / memgeo; a
  stopped log is judged as an aborted run, its JUDGE line ends "| stopped at call J, its first wrong call (DYN38_STOP)";
  if call J is not wrong by this judge: "VERDICT GENSIM-FAILED stop rule ...", exit 2 (edge38.sh's sw() stops on it).
- research/tools/dyn38/sweep38.sh: DYN38_STOP (default 1) -> judge38.py --stoptab into OUTDIR/stop38.txt once per sweep38.sh call,
  +STOPEXP on every run. edge38.sh is NOT changed (edge38_cache_gensim.patch / edge38_scan.patch still apply to it and
  edge38_cache_gensim.sha256 still matches: checked).
- research/data/speed/gen/suite/dyn/dg_task.sh: its edge38 runs with DYN38_STOP=0 (its references are full runs).
What changes, FAILING runs only (a PASS run and every run with the stop off are byte-identical to today's):
- ours: run.log / benchres.txt lose the batches after the stop and end BENCHSTOP / BENCHSUMMARY (stopped=1) / $finish;
  the verdict line keeps its FAIL word, its k/n, cycles, MISMATCH / MEMORY / X / hold_fallback batch lists and RAMB18 count
  cover the batches run, and it ends with the stop text; rows.tsv columns 3-4; SHIP-FAILED's quoted text.
  One more: a full run whose verdict code CRASHES (mism_st=X in a batch: "ValueError: invalid literal for int() with base
  16: 'X'", e.g. farm ns_search s1 / s4 ke1, countloop s1 d4 -- a crash is "not PASS" to pass()) gives a FAIL line when the
  stop comes before that batch, and the same crash when the X batch is the stop batch or before it.
  GATE_RUNTS / GATE_RUNTS_CLASSES (never set by edge_task.sh): a stopped run's runt summary covers the batches run; under
  GATE_RUNTS=fail that can only lose a "RUNTS FAIL" on a run that is already FAIL.
- Dynamatic: the log loses the calls after the stop (DYNSTOP + "stopped=1"); .judge lists the wrong calls up to the stop
  and ends its JUDGE line with the stop text; sweep.tsv columns 5-12 (right .. ran) count the calls run, column 13 wall_s
  is shorter; edge.txt field 16 / result.txt sim_wall_s smaller. Verdict, calls, EDGE, FIRST_FAIL, negctl, flip unchanged.
- Cost: bench.c / bench_dyn.c / rt*.c are in gensim.sh's code key (one gcc per route structure after landing) and in
  suite_one.sh's draw memo key and pin38.sh's PIN38_GEN; sweep38 / judge38 move PIN38_DYN38; the patch re-pins research/tools/dyn38c/pin38.sh (PIN38_DYN38
  b2786ad715ffbebdc71920098851a8f302e3764d, PIN38_GEN ec32884a1133f3f5: computed from the files by scripts/pinvals_wt.py,
  which gives the held chain's own values 60592854c5... / 35dfb3e139c80512 on the held chain's files). Land it in the
  switch's quiet window (held_README_landing.md).

## 3. Evidence on real rungs under the generator (stop vs the unstopped run)
### 3a. Ours: rungs judged as edge_task.sh judges them (margin_gate.sh meas -> bench_gate.sh, META 0)
nextpnr npnr_a18 8eb763d9512916cd (toolchain.sh OK, results/toolchain_ours.out); routes as recorded (digitsum s4 rebuilt: sdf =
the spec's); exp.txt from the C (edge_task.sh step 2; scripts/mkexp.sh reproduces every exp.txt used). Arms: STOP = the patched tree with GATE_STOP_FIRST=1
(what edge_task.sh's judge() now sets); FULL = the patched tree without it; TODAY = the held chain only (git checkout-index
export), i.e. today's code. SAME (scripts/cmp_ours.py) = the same verdict word; a PASS: verdict, run.log, benchres
byte-identical and no BENCHSTOP; a FAIL: the stopped run.log less its last three lines (BENCHSTOP, BENCHSUMMARY, $finish) a
prefix of the full run.log, the stop batch's BENCHRES identical, the verdict ending in the stop text. "run" = bench_gate.sh's
own timing of the simulator phase (user CPU s); events / simulated ps = the generator's counters (deterministic).
| rung | role | STOP verdict | FULL verdict | events STOP / FULL | simulated ps STOP / FULL | run user s STOP / FULL | compare |
|---|---|---|---|---|---|---|---|
| quadrec s4 x8 d6 (local edge /tmp/bot/edge/quadrec_s4; vvp PASS) | PASS rung below FIRST_FAIL | PASS 10/10 cycles 512 | PASS 10/10 cycles 512 | 6 333 450 572 / same | 28 830 953 / same | 328.3 / 324.4 | SAME: run.log, benchres, verdict byte-identical; benchres == the vvp run's |
| quadrec s4 x8 d7 (same edge; vvp killed at the task's 24 h limit, 6 of 10 batches printed) | HANG rung (FIRST_FAIL side) | FAIL 1/10 cycles 3046, stopped at batch 1: completed=1 of n=2 | none: killed at 1794 s CPU, still in batch 6 | 6 636 498 / - | 41 286 953 / > 89 982 953 | 0.351 / > 1794 | prefix SAME (BENCHRES 0-1 = the full run's = vvp's) |
| quadrec s4 x8 d8 (same edge; vvp as d7) | HANG rung | FAIL 1/10 cycles 3062, stopped at batch 1: completed=0 of n=2 | not run (vvp: killed at 24 h, 6 batches) | 6 490 974 / - | 41 286 953 / - | 0.379 / - | BENCHRES 0-1 = vvp's |
| fold64 s1 x4 d5 (gen_x7's rung; gensuite reference FIRST_FAIL) | FIRST_FAIL with wrong answers (MISMATCH 5,7,8) after a HANG at batch 1 | FAIL 1/10 cycles 5246, stopped at batch 1: completed=1 of n=2 | FAIL 6/10 cycles 5986 \| MISMATCH in batch(es) 5,7,8 | 10 417 063 / 1 148 846 870 | 67 686 953 / 95 262 953 | 0.575 / 36.553 | SAME; TODAY == FULL (run.log, verdict, benchres) |
| digitsum s4 x2 d3 (rebuilt here: sdf edaef0c9 = spec; fasm 4a993df3 = the farm's; vvp reference FIRST_FAIL) | FIRST_FAIL, every failing batch a wrong answer (runs disagree) | FAIL 2/18 cycles 224 \| MISMATCH 2, stopped at batch 2: mism_st bit 0 (the batch's runs disagreed) | FAIL 6/18 cycles 2960 \| MISMATCH in batch(es) 2,3,7,...,17 (= vvp's) | 4 270 131 / 39 800 003 | 10 194 953 / 77 754 953 | 0.185 / 1.478 | SAME; TODAY == FULL; the stopped run again byte-identical |
| digitsum s4 x2 d2 (same route; fasm 21dbc671 = the farm's) | EDGE (PASS) | PASS 18/18 cycles 3064 | PASS 18/18 cycles 3064 | 41 039 534 / same | 79 074 953 / same | 1.418 / 1.412 | SAME: byte-identical; TODAY == FULL |
- The saving is everything after the first failing batch. It is large when a later batch is a slow HANG (quadrec d7:
  the full run printed batches 0-5 in ~4 min of generator CPU, then sat in batch 6 for > 25 min until killed; vvp ran
  this run ~12 h, from 22:47 to the task's 24 h limit, and printed the same 6 batches; the stopped run took 0.35 s) or carries x
  churn (fold64 d5: 110x fewer events, 64x less run CPU), and small in absolute terms on short x2 runs (digitsum). The
  rest of a judge (build_ps, gsplit, gen, gcc once per code key) is unchanged: wall per judge on fold64 d5 was 95 s
  (stop, gcc included) vs 98 s (full, gcc cached); on quadrec d7, 43 s vs > 50 min.
- An edge search runs every rung to its verdict, so a task saves the tail of each FAILING rung only: on quadrec s4 x8 the
  two HANG rungs d7 / d8 were what killed the task at its 24 h limit (local edge, qfinish); with the stop each takes < 1 s
  of simulation on the generator.
- PASS runs are byte-identical (quadrec d6, digitsum d2, both META 0; Dynamatic in 3b): the bench checks state after the
  batch's lines are printed and schedules nothing, so an unstopped run is the old run.
- Negative control (scripts/neg_ours.sh on quadrec d6 META 0, a PASS run; results/ours/quadrec_s4/neg_d6.out):
  N1: +STOPEXP = exp.txt with line 0 replaced by deadbeef -> the bench stops at batch 0 ("odata=dafaed60, the C deadbeef":
  the odata branch on a real run) -> bench_gate.sh's verdict code: "GENSIM-FAILED stop rule: the bench stopped the run at
  batch 0 (...), which this verdict does not fail", exit 3 (edge_task.sh's refused() ends the task on it).
  N1b: the same log with its BENCHSTOP line removed (the guard taken out) -> "FAIL 1/10 cycles 22": a PASS run turned FAIL
  silently -- the defect is visible, so the control can fail. N2: the real exp.txt -> run.log byte-identical to the PASS run.
- Not run: edge_task.sh end to end with the stop. Its try, branchloop s3 (farm tfedge_v28/7, a wrong odata at batch 2) through edge_task.sh end to end
  -- the local rebuild gave sdf 87b649de, not the spec's 1634c1fc (REBUILD-FAILED: the v28 route does not rebuild at this
  tree), so it was dropped for digitsum s4 x2 (rebuilt by gs_task.sh: sdf edaef0c9 = the spec's).

### 3b. Dynamatic: edge38.sh searches, stop (DYN38_STOP=1, the new default) vs full (DYN38_STOP=0)
Dynamatic image 6e5d224472232d5d (toolchain.sh OK, results/toolchain_dyn.out); routes as recorded (no rebuild); gls rebuilt by
the patched tree's gls38.sh (the generator); edge38.sh J=4 (the farm's), both arms on the same gls, taskset 2 cores.
SAME = edge.txt identical except field 16 (sim_wall_s); EDGE, FIRST_FAIL, negctl, flip, runs identical; every sweep row
present in both with the same verdict and calls; a PASS row's .log / .judge byte-identical; a stopped FAIL's DYNRES lines
the first ran of the full run's, its first wrong call identical (scripts/cmp_dyn.py; results/dyn/cmp_*.out).
| route | EDGE / FIRST_FAIL | rows | FAIL rows | stopped | simulated ps, stop / full | rows' wall_s | edge38 user CPU s | verdict |
|---|---|---|---|---|---|---|---|---|
| crcu8 s1 x2 | 7770 / 7745 | 36 | 5 (all HANG) | 0 | 3.342e8 / 3.342e8 (0 %) | 12 / 11 | 4.36 / 4.25 | SAME |
| xbingcd s1 x2 (wide host) | 8035 / 8010 | 29 | 6 (1 HANG) | 5 | 7.207e8 / 7.609e8 (5.3 %) | 104 / 120 | 56.6 / 59.6 | SAME |
| lfsrfind s3 x4 | 6205 / 6180 | 46 | 11 | 11 | 4.551e8 / 5.209e8 (12.6 %) | 25 / 34 | 12.3 / 13.3 | SAME |
| image_resize s2 x2 (port B, arrays; sweep38.sh at 6355 / 6330 / 6305, META 0) | - | 3 | 2 (wrong_array) | 2 | 3.753e7 / 5.560e7 (32.5 %) | 2.54 / 3.22 (sweep wall) | 2.82 / 4.11 (sweep) | SAME |
- The full arms' sweep rows equal the farm's recorded rows (columns 1-12) on all 36 / 29 / 46 rows (repin-era farm tasks).
- Where it saves: a run stops only at a DONE-but-wrong call (wrong result / cycles / array); a HANG already ended the run
  (the host's abort), so a route whose failures are all HANGs (crcu8) saves nothing. Per stopped run the saving is the
  calls after the first wrong one: xbingcd 7910 ran 1 call of 13 (3.16e6 vs 25.4e6 ps); lfsrfind 3960-6180 ran 1-4 of 10
  (2-10 calls); image_resize 1 of 2. The edge search's total is dominated by PASS runs (they must run to the end), hence
  0-13 % per search. Wall/CPU numbers are on a node at load ~60 on 16 CPUs: indicative only.
- Today's tree (held chain only, exported with git checkout-index; build path normalised) vs the patched tree, xbingcd at
  8035 m0 (PASS), 7910 m0, 7935 m0, 8010 m1 (FAIL): today == full arm byte for byte (log and .judge) on all four; today ==
  stop arm on the PASS (log, .judge, array dumps); stop-arm FAILs are DYNRES prefixes of today's
  (results/dyn/today_and_rerun_xbingcd.out). image_resize 6355 (PASS, arrays): stop == full (log, .judge, mem dumps).
- Reproducible: 3 stopped periods rerun with the final sweep38.sh (default on): log and .judge byte-identical.
- Negative control (scripts/neg_dyn.sh, xbingcd 8035 m0, a PASS run; results/dyn/neg_dyn_xbingcd_8035.out):
  N1 a defective stop table (call 0's expected result XOR 0x5a5a5a5a) -> the host stops after call 0 -> judge38 says
  "VERDICT GENSIM-FAILED stop rule: the host stopped the run after call 0, which this judge does not find wrong" (exit 2;
  edge38's sw() stops the task on it). N1b the same log judged with the guard removed -> "VERDICT FAIL" (a PASS turned
  FAIL silently: the defect is visible, so the control can fail). N2 the real table -> log byte-identical to the PASS log.

## 4. Comparers after landing (gs_task / dg_task, gensuite / gendyn references)
A reference made before landing is a FULL run; a stopped run is a PREFIX of it: the same bytes up to the end of the stop
batch / call, then BENCHSTOP / DYNSTOP and a summary line with stopped=1 instead of the rest.
- dg_task.sh (gendyn_a / v, references from 8acc13adfc-era and repin farm searches = full runs): it runs the tree's
  edge38.sh, whose sweeps would now stop, and compares sweep rows' columns 3-12 -> DIFFERS on every route with a FAILING
  row that has a DONE-but-wrong call (xbingcd s1: 5 rows, lfsrfind s3: 11 rows below), not on routes whose failures are all
  HANGs (crcu8 s1: 0). The patch sets DYN38_STOP=0 on dg_task's edge38 run, so it compares full runs with full references
  as today; its per-call step (fresh vvp vs the binary at EDGE / FIRST_FAIL, grun / vrun) passes no +STOPEXP: unchanged.
  After landing, references made by stopped searches (mkref_dyn.py from new farm tasks) must be compared with DYN38_STOP=1
  runs (a stopped run is reproducible byte for byte: the stop is in the host, deterministic), or row by row as a prefix:
  verdict, calls equal; right / ran <= the full row's; the first wrong call equal. dg_task cannot tell which kind a
  reference is today: mkref_dyn.py should record it (e.g. "stop 1" when any kept row has ran < calls with hang = 0, or the
  task's pin38_show commit is at / after the landing commit).
- gs_task.sh (gensuite_a / b / c / v): runs every rung itself with its own gargs (no +STOPEXP) and the ship of GS_LADDER
  through margin_gate.sh without GATE_STOP_FIRST, and cuts bench_gate.sh's verdict code (still found: the print line is
  unchanged; the BENCHSTOP branch is inert on a full log). So it sees NO difference against today's references (vvp-era
  full runs). A reference made after landing by suite/mkref.py from an edge_task.sh task holds STOPPED FAIL runs (their
  verdict md5 / benchres md5 are the prefix's): gs_task's full run of that rung would come out DIFFERS. It must, for a
  reference run whose verdict contains "| stopped at batch J, its first failing batch (GATE_STOP_FIRST)", either run that
  rung with "+STOPEXP=$EXP" (+ "+STOPMEMEXP=$ME") -- byte-identical by construction -- or compare the verdict word and
  check that the reference's BENCHRES lines are the first J+1 of the generator's. (gs_task.sh :287 already skips
  "STOPPED*" reference verdicts; a stopped verdict starts with FAIL, so it is not skipped.)
- gen/flow/scripts/cmp_edge.py, cmp_draw.sh, cmp_dyn.sh (one-off checks): two fresh arms differ only if one has the stop.
- gensuite / gendyn references themselves (suite/ref/*.ref, suite/dyn/ref/*.ref): unchanged by the landing; do not mix
  references made after it with these without the rule above.
- Checked, not only read: gs_task.sh run from the PATCHED tree on digitsum s4 x2 against its vvp reference
  (suite/ref/digitsum_s4_x2.ref, farm tfedge_comp4/8; the FIRST_FAIL d3 among the runs): status=SAME, runs 9/9 (verdict
  md5 and benchres md5), edge same (results/ours/digitsum_s4_x2/gs_task_patched/). Dynamatic: the full arms of the three
  edge38 searches equal the farm's rows (3b), which is what dg_task compares with DYN38_STOP=0.
- HEAD moved while this ran (91df5da8b9, 13 commits past eb80b68bc0: gs_task.sh v2 and dg_task.sh v2, 580cd40472). Read
  at 91df5da8b9: gs_task v2 judges every run, and its fresh-vvp runs, through margin_gate.sh without GATE_STOP_FIRST and
  still cuts the verdict code by the unchanged print line: unaffected. dg_task v2 still runs a COPY of the tree's
  edge38 / sweep38 / judge38 on the same edge38 line, so it still needs DYN38_STOP=0 there: earlystop_dg_task_v2.patch
  (that one line, cut against 91df5da8b9's dg_task.sh; checked to apply). Its grun / vrun build their own plusargs (no
  +STOPEXP) and judge38.py's output on an unstopped log is unchanged: unaffected. The nine other files of the patch, and
  every input of pin38's values, are unchanged between eb80b68bc0 and 91df5da8b9 (git diff empty).

## 5. What is NOT shown
- No farm run. Every number is from local runs on a node at load ~55-68 on 16 CPUs, my processes pinned to 3 CPUs: wall
  and CPU seconds are indicative; the simulated times (the generator's own counters) and the byte compares are not.
- edge_task.sh end to end with the stop (the branchloop s3 try could not rebuild its route here). Every ours run above is
  its judge() path (margin_gate.sh meas -> bench_gate.sh with the same plusargs); EDGE / FIRST_FAIL follow from the verdict
  words, which are the same, but no task was run through.
- Ours, branches of the stop hit on real runs: completed != n (quadrec d7 / d8, fold64 d5) and mism_st bit 0 (digitsum
  d3); odata != the C only in the negative control (a defective table). NOT hit: `void` / GATE_MEMEXP / BENCHMEM, FILL
  FAILED, BENCHMEMCHK, mism_st bit 2, x / z in sig, "RAMB18 " lines. Those are checked only by reading against
  bench_gate.sh's verdict code; what protects them is the verdict guard: a stop the verdict does not confirm is
  GENSIM-FAILED (loud), and a stop rule weaker than the verdict only stops later (or never), never earlier.
- Dynamatic: the COLLISION and echo branches of the stop were not hit by a real run (arrays: image_resize; result and
  cycles: xbingcd, lfsrfind; HANG: crcu8).
- The farm bodies at the new pin (pin38.sh's values are computed from the files and checked by recomputation only;
  pin38_show must name the landing commit) and the gendyn / gensuite comparers after landing (section 4 is code reading).
- Whether a stopped quadrec-like HANG rung saves as much on other kernels: the saving is the simulated time after the
  first failing batch, which is large only when a later batch is a slow HANG (x-state churn) or there are many batches.

## 6. Files (this directory; MANIFEST.txt gives each repo path)
- earlystop.patch: the change (git diff against the held chain applied in order at eb80b68bc0); earlystop_dg_task_v2.patch:
  its dg_task.sh line re-cut for HEAD 91df5da8b9's dg_task v2; held_README_landing.md: the entry for
  research/data/speed/held/README.md.
- results/ours/: quadrec_s4 (d6 stop / full + cmp_d6.out, d7 stop + d7_full_partial + cmp_d7.out, d8 stop, neg_d6),
  fold64_s1_x4 (d5 stop / full / today + cmp_d5.out), digitsum_s4_x2 (d3 / d2 stop / full / today, d3_stop2 = the
  stopped run again, cmp.out, gs_task_patched/). Each arm: verdict.txt, run.log, benchres.txt, sim.txt (the generator's line), time.txt, timing.tsv.
- results/toolchain_{ours,dyn}.out: toolchain.sh at the start. results/dyn/: cmp_{crcu8,xbingcd,lfsrfind}.out (scripts/cmp_dyn.py), the edge.txt / sweep_sorted / time of each arm,
  image_resize_s2.out, today_and_rerun_xbingcd.out, neg_dyn_xbingcd_8035.out, logs/.
- scripts/: ours_run.sh / ours_run2.sh (one edge_task-style judge, TREE= another tree), cmp_ours.py, neg_ours.sh,
  qr_matrix.sh / qr_rest.sh / d7_bare.sh (quadrec), fx_run.sh + mkexp.sh (fold64; exp.txt from the C), gs_ds2.sh +
  ds_run.sh (digitsum: gs_task_keep.sh rebuild, then the arms), dyn_edge.sh / dyn_two.sh / dyn_base.sh / dyn_ir.sh /
  cmp_dyn.py / neg_dyn.sh (Dynamatic), bl_edge.sh (the branchloop try that could not rebuild), pinvals_wt.py (pin38 values
  from files, no git object written). They name helper paths ($SHARED/helpers/earlystop, /tmp/bot/tmp/earlystop): records
  of what ran, not tools to call from the repo.
