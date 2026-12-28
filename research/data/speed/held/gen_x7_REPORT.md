# gen_x7 helper -- REPORT (gensuite_c task 13, fold64 s1 x4 d6_m0: generator FAIL 8/10 vs reference FAIL 4/10)

## STATE (updated 13:42 UTC; work finished, one vvp left running on purpose)
- Verdict: the DIFFERS is a cut-short REFERENCE row (a vvp killed by hand on 12-14), not a generator difference.
  No generator change was made or needed. I AGREE with audit T268 row 4d (section below).
- Deliverables: keep/gen_x7.patch (md5 82850bf2; apply AFTER the held patches gen_s6, gen_dyn_wide, gen_dyn_portb,
  gendyn_campaign; does not apply on bare HEAD: its README hunk follows gen_s6's Stage 6 section), keep/MANIFEST.txt.
  The patch: suite/cut_short.tsv + mkref.py (cut-short runs -> STOPPED), the 4 regenerated refs, the README section
  "gensuite_c task 13 ... a cut-short reference row", evidence under research/data/speed/gen/suite/gen_x7/.
- Still running (both mine, both cheap; kill by PID if the core is wanted):
  - vvp d6 META 0, PID 2496063 (1 core; /tmp/bot/runs/gen_x7/vvp/d6_m0/meas/env/run.log, line-buffered). In batch 5's
    event storm; ETA ~19:30-20:00 UTC from the storm rate measured in trace window 2 (~7.5 min of vvp per us).
  - finish.sh, PID 2639177 (sleeps; when the vvp ends: copies it to keep/late/, byte-compares verdict, benchres and the
    whole run.log with the generator's, writes keep/late/fold64_s1_x4.ref.fixed, appends "Late result" below). No
    gs_task rerun. /tmp is wiped 05:31Z; nothing else depends on it.
- Cleanup AFTER the vvp ends (its judge still reads scripts from $WD/wt): rm -rf $WD/wt; git -C /tmp/bot/repo worktree
  prune (also drops /tmp/bot/runs/gen_x7/wth and the board_rebuild lane bq/wt/gx7, both on /tmp).
- Not shown: the FULL fresh vvp of d6 (above); the other cut-short runs under a fresh vvp; the 17 other part-c
  verdict-line-only x runs under vvp; ANNOTATE_DONE for these rungs.

## Audit T268 row 4d (coordinator 13:1x): I AGREE
- Same cause found independently (09:45): the d6_m0 row is a vvp killed by PID after 1 h 50 (JOURNAL 12-14 13:45,
  e208958155). bench_gate.sh's verdict code on the generator's log cut after 5 BENCHRES lines prints it byte for byte.
- c/14 digitdiv s1 d6 the same case; c/6 quadrec s1 u8 d5 and c/5 horner s2 u8 d8 cut-short too (c/5 and c/6 have
  since returned DIFFERS on exactly those rows).
- The fsm x is in batch 1, counted alike: the fresh vvp's batch 1 line (fsm=000000X3 HANG) = the generator's, on d6
  and d5. My scan gives the same 39 md5-compared fsm-x runs, all SAME (57 fsm-x runs in all, 18 verdict-line-only).
- FULL vvp of d6_m0: I do not have one and could not finish one within 1 h (see STATE). I started nothing after the
  message except finishing the two jobs already queued (trace window 2, gs_task on the patched ref, both < 40 min).

## What was measured (nextpnr 8eb763d9512916cd, npnr_a18, toolchain.sh OK; node load 45-60 on 16 CPUs)
- Route: board_rebuild.sh of fold64_s1.spec (as gs_task.sh step 1): sdf 5c7e9768 = spec, trimmed fasm 22c0d0ee
  (09:37-11:21, 104 min). Rungs by mkrung.sh from trims rebuilt out of local_comp2_t1/ladder.txt
  (scripts/rungs_from_ladder.py): all 9 fasm md5s = rows.tsv's (d6 1ad19ae1, d5 4e973b3a). exp.txt = the farm task's.
- Generator on d6 META 0 (TBATCH 62784 = edge_task.sh's): HEAD (gen_md5 184db0e5, same binary key as the farm) and
  HEAD + held (195dfdd5): FAIL 8/10 cycles 11171, benchres md5 9250dd8d, identical to each other and to the farm's.
- Cut-short proof: verdict code on that log minus batches 5-9 = "FAIL 4/10 cycles 5713 VERDICT: EQUIVALENT " (the row).
- Fresh vvp d6 (margin_gate.sh meas, as edge_task.sh judge(); stdout line-buffered by libstdbuf, bytes unchanged):
  batches 0-4 byte-identical to the generator's; batch 5 running (an event storm from ~81.58 us).
- Trace windows inside batch 5, fresh vvp (zz_dump2.v) vs generator (held), every scalar net: [81.54, 81.60] us
  71162 nets, 2756019 changes each, IDENTICAL; [83.00, 83.02] us 1332734 changes each, IDENTICAL.
- Fresh FULL vvp d5 (first failing rung, also fsm=000000X3 in batch 1): the ref row, and benchres md5 2ccde4e2 = the
  generator's (farm HEAD and local held): byte-identical.
- gs_task.sh, HEAD + held tree, this rebuild (GS_BQ), refs with the rungs' trims (no GS_LADDER):
  original ref -> DIFFERS only at d6_m0, 10/11 SAME, edge same, traces 2/2 IDENTICAL;
  patched ref (d6_m0 STOPPED) -> SAME, 10/10, edge same, traces 2/2 IDENTICAL;
  patched ref + GS_NEG=1 (+1 ps ICBUF on ship) -> DIFFERS by the ship trace (runs stay SAME).
- NC (x printing): bench.c printing a partial-x nibble as 'x' -> d5 verdict line unchanged, benchres DIFFERS
  (fsm=000000x3 vs vvp's 000000X3): a benchres compare catches it, a verdict-line compare cannot.
- Farm c/5, c/6 (e9b4f7f399): DIFFER on their cut-short rows; horner's run_replica.log 3 lines (x in fsm) = the farm
  generator's first 3. c/6's d5 trace "DIFFERENT" is cmp_trace.py OOM-killed in the 32G job (a tool failure:
  gs_task.sh should call an empty cmp NO-CHECK; not changed, it is the filed body).

## x in a BENCHRES field (farm results at e9b4f7f399; patch: suite/gen_x7/xruns.tsv, xlines.tsv)
66 runs / 50 tasks. 48 md5-compared with vvp (parts b, v), all SAME. 18 verdict-line-only (part c), at risk: c/1 d6,
c/4 d6, c/5 d8, c/6 d6, c/9 d2, c/10 d4, c/11 d2, c/12 d2, c/13 d5 + d6, c/15 d4, c/16 d4, c/17 d3, c/26 d3, c/31 d5,
c/32 d4 + d5, c/33 d7. Now byte-checked: c/13 d5 (full), c/13 d6 batches 0-4, c/5 d8 batches 0-2.

## What to correct
- Land gen_x7.patch after the held set: the 4 refs get STOPPED rows (fold64 s1 x4 d6, digitdiv s1 x2 d6 -> those tasks
  can be SAME; quadrec s1 u8 d5, horner s2 u8 d8 are FIRST_FAILs -> INCOMPLETE / NO-CHECK until a full vvp exists).
- quadrec s1 x8's headline edge rests on a d5 counted FAIL without a verdict (the generator says FAIL 8/10, MISMATCH 8).
- gs_task.sh: an empty cmp_trace output (OOM) should be NO-CHECK, not DIFFERENT; cmp_trace.py needs less memory for
  storm windows.
- When the vvp ends: if keep/late says IDENTICAL, put keep/late/vvp_d6_m0 in the repo and name it in cut_short.tsv's
  `fresh` column for local_comp2_t1 d6_m0 (mkref.py then writes its verdict + md5s instead of STOPPED).
