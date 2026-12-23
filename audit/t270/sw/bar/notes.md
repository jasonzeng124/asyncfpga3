# Auditor's bar table (T270): generator vs vvp, farm snapshot claude/cluster b2f1031cd6 (2026-12-22 23:07 UTC)

All numbers below come from the farm files under /tmp/bot/t270/sw/tmp/cl/results and from code read at each part's
farm commit. Research's journal, READMEs and BAR.md were not used as evidence (BAR.md is only compared in section 7).

Files here:
- table.tsv: one row per (part, task). Columns: status (the farm's), cls (mine), key counts, holes, gen, gen_md5,
  ref, route (spec), short reason.
- summary.tsv: per-part class counts.
- routes.tsv: one row per suite route; every result it got; worst open class; final class (latest part).
- coverage.tsv: one row per (side, kernel, form).
- body/: the three bodies that ran (gs_task.sh v1 = b19e1a64, v2 = 164f6a44, dg_task.sh = ebcd422f).
- Scripts (re-run in this order; read-only on the repo; python3 -I):
  1. tally.py RESULTS BARDIR -> table.tsv, summary.tsv
  2. coverage.py BARDIR /tmp/bot/repo -> routes.tsv, coverage.tsv; fills MISSING tasks' routes into table.tsv
  3. refcheck.py BARDIR REPO (cut-short / empty runs inside file references)
  4. refmd5.py RESULTS BARDIR REPO (spec sdf = rebuilt sdf = reference sdf; every rung's fasm = reference's)
  5. refsrc.py BARDIR REPO /tmp/bot/t270/cluster (reference md5s recomputed from the edge task's own farm files)
  6. anecheck.py RESULTS BARDIR (what each v1 non-SAME run became in the x2 parts)
  7. prefixcheck.py RESULTS (gensuite_c's 4 DIFFERS against their cut-short stored rows)

## 1. Classes

Farm status is the task's own `status=`. My class = the same, except: NO-CHECK whose reason or notes name a
generator refusal ("generator refused", GENSIM-REFUSED, "not covered", DPORT=1, MREG=1) = REFUSED. A task dir with no
result.txt, or no dir, = MISSING (farm state from status.txt).

## 2. Per-part table (task lines)

| part | role | side | tasks | SAME | DIFFERS | NO-CHECK | REFUSED | FAILED | TOOL-FAILED | REF-CUT-SHORT | MISSING | gen_md5 |
|---|---|---|---|---|---|---|---|---|---|---|---|---|
| gensuite_b | context | ours | 10 | 9 | 0 | 0 | 1 | 0 | 0 | 0 | 0 | 184db0e5 |
| gensuite_v | context | ours | 60 | 55 | 0 | 0 | 5 | 0 | 0 | 0 | 0 | 184db0e5 |
| gensuite_a | bar | ours | 89 | 73 | 0 | 0 | 14 | 0 | 0 | 0 | 2 | 184db0e5 |
| gensuite_c | bar | ours | 38 | 28 (weak) | 4 | 1 | 5 | 0 | 0 | 0 | 0 | 184db0e5 |
| gensuite_x2a | bar | ours | 21 | 18 | 0 | 3 | 0 | 0 | 0 | 0 | 0 | 195dfdd5 |
| gensuite_x2c | bar | ours | 40 | 34 | 0 | 1 | 0 | 0 | 0 | 2 | 3 | 195dfdd5 |
| gensuite_x2r | bar | ours | 36 | 32 | 0 | 0 | 4 | 0 | 0 | 0 | 0 | 195dfdd5 |
| gendyn_a1 | bar | dyn | 75 | 68 | 0 | 7 | 0 | 0 | 0 | 0 | 0 | 48771fde |
| gendyn_a2 | bar | dyn | 76 | 31 | 0 | 2 | 0 | 0 | 0 | 0 | 43 | 48771fde |
| gendyn_v | bar | dyn | 75 | 65 | 0 | 0 | 8 | 0 | 0 | 0 | 2 | 48771fde |

MISSING: gensuite_a 8, 24 (FAILED, no result, both rerun SAME in x2a 1 and 5); gensuite_x2c 7 (FAILED after 58 min,
quadrec s1 split A), 8 (RUNNING 6 h 58, quadrec s1 d5_m0), 15 (RUNNING 6 h 58, fold64 s1 x4); gendyn_a2 109 (FAILED,
countloop s2 x4) and 110-151 (not started: 41 shown nowhere in status.txt, 151 PENDING); gendyn_v 5, 6 (RUNNING).
gensuite_c 6 has a result but status.txt says OUT_OF_MEMORY (its trace comparator was OOM-killed; see 4).

Final per route (latest part wins; routes.tsv):
- Ours, 235 routes: SAME 221 (137 of them only on the OLDER generator 184db0e5: gensuite_a 73, b 9, v 55),
  NO-CHECK 4, REFUSED 4, REF-CUT-SHORT 2, pending 2, never run (no reference exists) 2.
- Dynamatic, 226 routes: SAME 164, NO-CHECK 9, REFUSED 8, pending 45.

## 3. Status logic (did DIFFERS come first?)

- gs_task.sh v2 (x2a, x2c, x2r; body/gs_task_v2.sh lines 608-613): DIFFERS (any run differs, any trace DIFFERENT,
  edge_same=no) > FAILED > TOOL-FAILED > REF-CUT-SHORT > NO-CHECK > SAME. A run that was compared and differed makes
  the task DIFFERS even when other things were not checked. A refused run's lines before the refusal are compared
  (pfxcmp, lines 401-418); a difference there is DIFFERS. Rows-only references are refused without a fresh vvp (line 117).
  Cut-short references (empty verdict, `complete` not yes, 'STOPPED (cut-short', a fresh vvp without $finish or past
  the deadline, GS_NOREF) are REF-CUT-SHORT, never compared. Early `fin NO-CHECK` exits (REBUILD-FAILED, no reference,
  exp.txt differs ...) happen before any run: nothing compared there.
- gs_task.sh v1 (a, b, c, v; body/gs_task_v1.sh lines 372-374): DIFFERS > NO-CHECK > SAME, also DIFFERS first.
  Weaknesses of v1 (fixed in v2): a run-time refusal (rc 4) was NO-CHECK with its earlier lines not compared; runs
  whose stored verdict is empty / STOPPED / MKRUNG-FAILED were skipped and not counted; no completeness check of the
  reference; rows-only references (part c) compared the verdict line only (level=verdicts+ship).
- I checked the v1 SAME lines for those holes: no SAME line skipped an empty-verdict run; 28 notes on 20 gensuite_v
  SAME tasks are "STOPPED below X, which failed" runs (the vvp search never judged them; harmless). refcheck.py: no run
  in any file reference used by ours tasks has an empty verdict or fewer BENCHRES lines than calls.
- Every SAME line of v2: refused=failed=toolfail=refcut=skipped=rungs_nocheck=rungs_failed=0, edge_same=yes, traces 2/2
  (84 lines). Every SAME line of v1 a/b/v: unchecked=0, level=full, edge_same=yes (137 lines). gensuite_c's 28 SAME
  lines are level=verdicts+ship (verdict line only + fresh vvp on ship): weak; all 38 part-c routes were rerun in x2c.

## 4. Every NO-CHECK / REFUSED / REF-CUT-SHORT / DIFFERS row (ours)

In every one of them, every run that WAS compared agreed (rows.tsv status column: only SAME, NO-CHECK, REF-CUT-SHORT,
plus the one DIFFERS run in each gensuite_c DIFFERS task). No hidden DIFFERS inside a NO-CHECK task.

a) "@ANE" x-merged DONE/HANG run-time refusal (generator 184db0e5, v1): gensuite_a 13 20 21 31 33 38 43 47 72 80 82
   87 88 89; gensuite_c 3 18 29 31 34; gensuite_v 12 24 27 34 44; gensuite_b 5. Class REFUSED. Hide? No longer:
   anecheck.py: all 37 refused runs were rerun on 195dfdd5 / v2 (x2a 2-21, x2c 1 4 16 20 31 33 36) and every one is
   SAME there (the ValueError verdict line and benchres md5 equal). Their v1 edge_same=incomplete is resolved too.
b) Rung of a never-judged run (v2 artefact): x2a 18 prime s3 x2, 19 usqrt s3 u4, 20 usqrt s1 u4, x2c 1
   iterative_sqrt s2 u8. NO-CHECK only because v2 builds a rung for every `run` line of the reference, including a
   run the vvp search never judged ('STOPPED below X'); that rung has no trims. All judged runs SAME (10/10, 22/22,
   8/8, 4/4), edge_same=yes, traces 2/2 IDENTICAL. Hide: no. It is honest and conservative (SAME on everything vvp judged).
c) DSP48E1 DPORT=1 generate refusal: x2r 12 14 19 20 = share_test_2 s1-s4 x2 (ours). runs 0/5: nothing ran,
   nothing compared. Hide: no (nothing to hide), but a coverage hole: ours share_test_2 x2 has no check at all.
   census.tsv says these 4 routes are OK at with_gen_dyn: the census is wrong here (it does not look at DPORT).
d) REBUILD-FAILED: gensuite_c 2 countloop s2 u8 (nothing compared). Rerun x2c 3: SAME. Hide: no.
e) REF-CUT-SHORT (GS_NOREF, vvp never started): x2c 6 horner s2 u8 d8_m0, x2c 16 digitdiv s1 x2 d6_m0. All other
   runs SAME with whole run.log byte-identical to a fresh vvp (logmd5.tsv: 12/12 and 11/11). digitdiv s1: edge same
   on gen and fresh vvp (d4 / first fail d5); d6 is below the first fail. horner s2: d8 IS the first fail; the fresh-vvp
   edge replay is INCOMPLETE (needs d8_m0). Hide: these two runs' per-call lines are not compared with vvp. See f.
f) gensuite_c's 4 DIFFERS (v1, rows-only references from LOCAL edges):
   - horner s2 u8 d8_m0 (gen FAIL 8/11 cycles 12128, stored FAIL 1/11 cycles 7861)
   - quadrec s1 u8 d5_m0 (gen FAIL 8/10 cycles 3360 MISMATCH batch 8, stored FAIL 3/10 cycles 86)
   - fold64 s1 x4 d6_m0 (gen FAIL 8/10 cycles 11171, stored FAIL 4/10 cycles 5713)
   - digitdiv s1 x2 d6_m0 (gen FAIL 6/18 cycles 78952, stored FAIL 4/18 cycles 52660)
   All four stored rows are in suite/cut_short.tsv: vvp killed by hand before $finish. prefixcheck.py: each stored
   row equals what the generator's own first k BENCHRES lines give (k = 3, 3, 5, 12): consistent with vvp cut after
   batch k-1. For horner the 3 vvp lines kept (edge_local/horner_s2/run_replica.log) are byte-identical to the
   generator's first 3. So the DIFFERS are reference artefacts, not shown outcome differences, and the verdict word is
   FAIL on both sides. BUT:
   - horner s2, fold64 s1, digitdiv s1: vvp's printed prefix already contains a HANG batch, so vvp's FAIL is real.
   - quadrec s1 d5_m0: vvp printed 3 PASSING batches only; the generator's first failing batch is 3 (HANG), then a
     MISMATCH in batch 8. vvp never reached a failure. d5 is this route's FIRST FAIL, so the edge (d4) rests on it.
     If vvp passed d5, the verdict differs and the edge moves one rung. OPEN.
   - The gensuite_c 6 trace "DIFFERENT" was cmp_trace.py OOM-killed (empty comparator output; status.txt
     OUT_OF_MEMORY). Not a real trace difference, not a check either.
   Superseded? Not yet. x2c 6 and 16 are REF-CUT-SHORT for exactly the two DIFFERS runs (vvp never run); x2c 7 FAILED,
   x2c 8 (quadrec s1 d5_m0) and x2c 15 (fold64 s1) still RUNNING. Is any DIFFERS an outcome difference? None shown;
   quadrec s1 d5 is undecided.

## 5. Dynamatic rows (dg_task.sh, body/dg_task.sh; scratch checks in dyn_scratch/)

Status logic: early exits before any compare (L89-136 NO-CHECK; L176 REBUILD-DIFFERS; L188 generate refusal = any
gen_sim.py exit without a traceback, rc 3, NO-CHECK; L189-190 FAILED). After compare (L443-461): DIFFERS (rows, rowset,
edge, flip, vvp, trace) > FAILED > TOOL-FAILED > NO-CHECK > SAME. DIFFERS comes first. Edge = exact equality of EDGE
and FIRST_FAIL (stricter than 25 ps). Latent gaps that did not occur: edge=none never counts as a difference (L448);
a non-traceback generator crash would read as a "refusal" (L183).

SAME lines (164): no holes (refused=failed=toolfail=0, rowset=same, vvp=2/2, trace=identical, replay=full,
edge=same). 65 part-v lines have flip=- (no reference flip.judge). 14 have route=ok-names (sta.txt equal after masking
a build-path prefix in 2 hop names). Rows other than the 2 vvp periods compare judge columns 3-12 only.

Non-SAME, everything compared agreed:
- gendyn_a1 1 3 4 5 (collatz64 p8 s2 s3 s1 s4), 6 (iterative_division s1 p8): NO-CHECK, reference search resumed,
  not replayable (jref-none). All reference rows SAME (74, 44, 38, 50, 55), edge / flip same, vvp 2/2, trace IDENTICAL.
  The generator's search ran 178 rows (8+39+59+62+10) the reference never ran: UNCOMPARED. Hide? Nothing vvp judged
  differs; but those 178 generator verdicts have no vvp check. Low-to-moderate risk, honest label.
- gendyn_a1 64 70, gendyn_a2 77 105 (share_test_2 x2 s4 s2 s3 s1): NO-CHECK, reference = one TSV result line.
  EDGE, FIRST_FAIL, run count, negctl, flip, vvp 2/2, trace match; none of the 33-70 rows per route compared; the
  route check is 3 numbers. Honest label; rows unchecked.
- gendyn_v 1 2 3 8 9 10 11 17 (edn_fir s1-s4 x2 and x4): REFUSED at generate (DSP48E1 MREG=1). Route check passed,
  nothing simulated. Nothing hidden; a coverage hole (the whole kernel).
- gendyn_a2 109 (countloop s2 x4): died (FAILED, no exit code, empty dg.log). gendyn_v 5 6 (countnegative s1 s4 x2):
  RUNNING. gendyn_a2 110-151: not started.

## 6. Coverage (coverage.tsv, routes.tsv)

Ours: 65 (kernel, form) pairs; 63 have a SAME route. No SAME at all: share_test_2 x2 (4 routes, DPORT refused),
iterative_sqrt u8 (1 route, s2: NO-CHECK by the never-judged-rung rule; everything judged SAME). Routes not SAME:
horner s2 u8, digitdiv s1 x2 (REF-CUT-SHORT), quadrec s1 u8, fold64 s1 x4 (pending; gensuite_c DIFFERS), prime s3 x2,
usqrt s3 u4, usqrt s1 u4 (NO-CHECK, rung rule), quadrec s4 u8, digitsum s1 x2 (never run: no reference edge exists).
137 of the 221 SAME routes are SAME only on generator 184db0e5, not on 195dfdd5.

Dynamatic: 63 pairs; 50 have a SAME route. Only NO-CHECK: collatz64 p8 (4), share_test_2 x2 (4). Only REFUSED:
edn_fir x2 (4), edn_fir x4 (4). Not run yet: gather x2, if_loop_1 x2, if_loop_2 x2, lfsrfind x2, lfsrfind x4,
loop_path x2, memsum x2, nested_loop x2, while_loop_3 p8. 22 (kernel, seed, form) have no route at all (routes_dyn.tsv
'# no route': nested_loop s3; prime s1-s4 x2; modul64, expint, matrix x2 s1-s4; test_memory_18 s2; matrix u4 s1-s4).

census.tsv (350 headline routes): ours 175 all map to a suite route (164 SAME, 4 DIFFERS-open, 5 REFUSED/NO-CHECK,
2 never run). Dynamatic: 42 census routes have no suite route (routes_dyn part a = one "best" form per kernel/seed):
all 23 x8, 10 x4 (fold64 s1-s4, horner s2-s4, iterative_sqrt s3, varshift s2 s3), 8 p8, nested_loop s3 x2. The
census says OK for ours share_test_2 x2 at with_gen_dyn; the farm refused all 4 (DPORT=1): the census is not evidence.

## 7. References

Ours (refmd5.py, refsrc.py, all tasks): spec SDF = rebuilt sdf = reference sdf on 288 of 289 ours
tasks with a result (gensuite_c 2 failed to rebuild). Every rung built: fasm md5 = the reference's (1996 of 1996). File references
from the farm (a, v, x2a, x2r): every judged run's verdict_md5 and benchres_md5 recomputed from the edge task's own
farm files in /tmp/bot/t270/cluster/results: 1696 of 1705 equal; the 9 others are STOPPED runs (never judged, never
compared; only the empty benchres form differs). Rows-only references (b, c) come from local edges; x2c replaced
them by a fresh vvp of every run: on 34 SAME tasks every run.log is byte-identical to the fresh vvp's (logmd5.tsv),
and stored rows agree (stored=same:N/differs:0 on 36 lines).
Dynamatic (sub-check of 9 tasks: a1 2 12 33 64, a2 81 96, v 24 34 50): each reference equals its source; route.txt
(minus bit), sta.txt, gls provenance equal. The route check has no netlist or fasm hash (STA, Fmax, LUTs, provenance
only): weaker than ours. route=ok 167, ok-names 14. All references predate the generator (vvp outputs).

Generators the farm ran (recomputed from source at each farm commit): gensuite_a/b/c/v 184db0e5; x2a/x2c/x2r
195dfdd5 (gs_task formula: gen_sim.py, rt.c, *.c; it leaves out ext.py and netparse.py); gendyn_* 48771fde (dg formula,
adds ext.py, netparse.py). x2 and gendyn ran byte-identical generator sources (ext.py 7d28f2e860, gen_sim.py
84fbf72ef8). Research HEAD 4e068edbed = 195dfdd5 / 48771fde. The switch-chain tree /tmp/bot/t270/sw/wt = aadbb125 (gs
formula) / 81c0ba4c (dg formula): gen_sim.py, rt.c, rt_ext.c, bench.c, bench_dyn.c differ. No farm bar task ran the
chain's generator.

## 8. BAR.md (helper genbar, keep/BAR.md, counts at 22:30:58Z, cluster dcdbcad2d6) vs mine (23:07, b2f1031cd6)

Agree: part a 89 SAME (16 + 73 old-gen); b 9 SAME + 1 NO-CHECK; v 57 SAME + 3 NO-CHECK; 137 old-gen SAME; 2 REF-CUT-
SHORT (horner s2, digitdiv s1); the 4 rung-rule NO-CHECKs; 8 edn_fir MREG refusals; 7 gendyn_a1 NO-CHECKs; chain
generator aadbb125.
Disagreements:
1. BAR.md: "No DIFFERS on either side so far". The farm has 4 DIFFERS lines (gensuite_c 5 6 13 14). BAR.md never
   names them; it lists quadrec s1 u8 and fold64 s1 x4 only as "pending". They are explained (cut-short vvp rows),
   not superseded: 2 are REF-CUT-SHORT (vvp never run), 2 still running. quadrec s1 d5_m0 is a first-fail rung where
   vvp never printed a failing batch: open.
2. Ours c: BAR 33 SAME, 3 pending; mine 34 SAME, 2 pending (xorshift s3 u8, x2c 13, SAME after its snapshot).
3. Ours R: BAR 3 NO-CHECK + 1 pending (share_test_2 s1); mine 4 REFUSED (x2r 14 came in with the same DPORT refusal).
   BAR.md line 18 says x2r 6 tasks still running (video_filter s1-s4, share_test_2 s1 s2) and line 134 says 33 x2r
   lines: both contradict its own table (R: 32 SAME + 3 NO-CHECK + 1 pending) and line 72 (x2r 12 done).
4. Dynamatic a: BAR 67 SAME, 7 NO-CHECK, 77 pending; mine 99 SAME, 9 NO-CHECK, 43 pending (a2 has 31 SAME, 2
   NO-CHECK share_test_2 s3 s1, task 109 died, 110-151 not started). Dynamatic v: BAR 24 SAME, 8 NO-CHECK, 43 pending;
   mine 65 SAME, 8 REFUSED, 2 pending. Timing, not method.
5. BAR.md item 7 says the collatz64 / iterative_division NO-CHECKs hide nothing vvp judged; true, but it does not say
   the generator judged 178 rows that no vvp ever ran (UNCOMPARED in rows.tsv).
6. BAR.md says gendyn SAME compares "every reference sweep row (cols 1-12)"; dg_task compares columns 3-12.

## 9. Verdict on the question

The NO-CHECK and REFUSED classes are honest in the sense asked: in every one of them, everything that was compared
agreed, and both bodies decide DIFFERS before anything else. Every v1 "@ANE" refusal was rerun on 195dfdd5 and is
SAME. What they do NOT cover: (a) share_test_2 x2 ours (DPORT=1) and edn_fir Dynamatic (MREG=1): nothing simulated;
(b) 178 generator-only Dynamatic rows and the share_test_2 Dynamatic rows: never compared; (c) two GS_NOREF runs.
The 4 gensuite_c DIFFERS are cut-short-reference artefacts by arithmetic, but are not yet superseded; quadrec s1 u8
d5_m0 (first fail) is undecided until x2c 8 lands. The bar is not met yet (pending routes, refusals, old-generator
SAMEs, and the chain's generator aadbb125 was not the one tested).
