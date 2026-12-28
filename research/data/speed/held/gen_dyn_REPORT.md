# gen_dyn helper REPORT (started 2026-12-22T06:50Z)
Task: (1) gen_s6 base, (2) WRAP38_PORTB host (image_resize x2) in the generator + vvp byte compares + negctl ->
gen_dyn_portb.patch, (3) dg_task.sh (Dynamatic campaign body) + routes list + local runs, (4) gendyn_a.sh request
(NOT filed), (5) blockers list. Stop by 12:30 UTC.

## STATE (09:00Z) -- ALL TASKS DONE; nothing running
- Worktree $WD/wt, local commits only (nothing pushed, nothing filed, the shared tree untouched):
  9d7d27561b gen_s6.patch applied | 28e87d405c gen_dyn_wide (gen_sim.py + bench_dyn.c) | 1d0aa8f063 dynwide/ evidence |
  862b7e1b40 gen_dyn_portb (dynportb/ + census.tsv) | a2c3aedeb3 .. 96a221bff5 gendyn campaign (suite/dyn,
  requests_NOT_FILED/gendyn_{a,v}.sh).
- keep/: gen_dyn_wide.patch (9d7d27561b..1d0aa8f063), gen_dyn_portb.patch (1d0aa8f063..862b7e1b40),
  gendyn_campaign.patch (862b7e1b40..96a221bff5), MANIFEST.txt (apply order; checked on 44484e2272 + gen_s6.patch:
  gen dir byte-identical to 96a221bff5), scripts/, evidence/ (34 files).
- Local dg_task runs (suite/dyn/README.md table): SAME on 23 routes covering every reference source, front and form;
  share_test_2 s1 NO-CHECK (predicted); collatz64 s2 p8 (longest, partial) rows 74/74 SAME, NO-CHECK under the
  delivered partial rule, 40 min; DG_NEG=1 +1 ps -> DIFFERS (trace only).
- Leftovers: $WD/wt2 (second worktree at 28e87d405c, wide_args.patch applied to its research/tools/dyn38: uncommitted,
  by design); $WD/dyn (2.2 GB rebuilt routes, hard links), $WD/cmp (0.4 GB) can be deleted. Remove worktrees with
  `rm -rf $WD/wt $WD/wt2; git -C /tmp/bot/repo worktree prune` once research has taken the patches.

## 08:42Z finding 2: partial replay (jref none) compared row-set-dependent edge columns (fixed in dg_task.sh)
- local/c64_s2_p8 (collatz64 s2 p8, a 1): 74/74 reference rows SAME; the generator's edge38 search ran 8 more rows
  (the reference was a resumed search); EDGE 24800 / FIRST_FAIL 24775 equal; but edge.txt column 12 (passes below
  FIRST_FAIL: ref 3 = 24725,24625,24500 at META 0 only; gen 2 = 24750,24725, after running META 1 at 24625 / 24500 = FAIL)
  differs -> the running (pre-fix) task will say DIFFERS(edge).
- Fix (dg_task.sh via mv 08:41Z): partial mode compares edge.txt columns 1-11, 13, 14, 17 (not 12, 15). Checked on
  c64's outputs: same. -> NO-CHECK reason=reference-search-not-replayable, as predicted. Request PREDICTION updated.

## Step 5: what still blocks "every suite kernel, both sides" (07:40Z, updated 09:00Z)
Dynamatic side:
1. **Nothing has run on the farm.** gendyn_a (151 tasks) and gendyn_v (75 tasks) are prepared and not filed. Locally,
   24 of the 226 routes ran (x2 / x4 / p8, every reference source and front). Filing them needs 226 task slots: gensuite
   a, b, c and v hold 197 now, and the account limit is 250.
2. **The code is not at HEAD.** gen_s6.patch (held), gen_dyn_wide.patch, gen_dyn_portb.patch and gendyn_campaign.patch
   must be applied before filing, because the farm checks out the head at submission. Without gen_dyn_wide, xbingcd x4
   is GENSIM-REFUSED; without gen_s6, image_resize x4 is refused.
3. **22 rows have no route, so there is nothing to compare:**
   - nested_loop s3 (v30 MISSING);
   - prime x4 (NO-RESULT);
   - expint x4 and test_memory_18 s2 (BUILD-FAILED);
   - modul64 x4 and matrix x2 / u4 x8 (NOT-FILED).

   These need Dynamatic routes before any simulator check. expint would also use the wide host, which is now accepted.
4. **9 references can only be checked in part:**
   - share_test_2 s1-s4 is a result line only (no rows kept);
   - collatz64 s1-s4 and iterative_division s1 (p8, local resumed runs) have rows that no J reproduces. Their rows are
     compared but the search path is not.

   Making these full checks needs a vvp reference rerun, or accepting row-only.
5. **Per-call lines are compared only at 2 periods per route (EDGE / FIRST_FAIL, META 0) plus one 3 us trace.** The farm
   kept no per-run logs for the other rows, so those rows are compared at verdict level (sweep_sorted columns 1-12).
   META > 2 is never run by edge38.
6. **The validation references (and dynedge38_b*/c) ran 8acc13adfc's or older tools.** A rebuild at HEAD matched on
   every one tried: fibcall, crcu8, xbingcd s1 / s4, test_memory_12 s2 / s3 (x2 and x4), bit_count s4 p8, digitsum s2,
   and the b1-b4 routes. Others may still come out REBUILD-DIFFERS, which is NO-CHECK, not a result.

Both sides:
7. **The switch has not landed.** flow/gensim_flow_dyn.patch and gensim_flow_ours.patch are not applied, so edge38 /
   sweep38 and bench_gate still run vvp. research/tools/eventgraph/fullstack_dump.sh also still runs vvp: it needs a
   dump.vcd of every net, which the generator's -trace could replace but does not yet.

Our side:
8. **The gensuite campaign is incomplete.**
   - gensuite_a (89 tasks) and gensuite_v (60) are waiting;
   - gensuite_b has 4 of 10 tasks done and gensuite_c 11 of 38, all SAME except 3 NO-CHECK in c: collatz s1, sqrtsub s1
     and s4. Those three hit the DONE/HANG x merge, which gen_s6 covers, so they need a rerun after gen_s6 lands.
   - These requests ran at heads without gen_s6, so the 36 part-R routes (port B and BCASC, census 139 -> 175) need a
     request after gen_s6.
9. **census.tsv covers flow v30 plus the unroll specs only.** The validation routes' DSP / port B configurations, on both
   sides, are checked only when their tasks run.

## 06:58Z progress
- image_resize s1/s2 rebuilt (WRAP38_PORTB=1, front_v22 manifest OK, nextpnr 6e5d224472232d5d): Fmax/LUTs/RAMB18 = farm's;
  bit md5 DIFFERS (f7d3ffa4 vs 54aaba44) because xc7frames2bit writes the frames path + date/time into the .bit header;
  edge38's sta.txt (dyn_sta.py on route SDF + xray.sdf, critical path listed) is byte-identical to the farm's on both.
- The generator (gen_s6 base, NO change) ACCEPTS both routes: dynsil_ps7.v sha256 = the pinned 7ff8d4dd (WRAP38_PORTB only
  changes host38.py's dynsil_ps7_rtl.v, the zero-delay RTL check's file); the census refusal was a prediction.
- Generator replay of every farm sweep row (dynedge38_v22pb tasks 1, 2): 26/26 and 26/26 rows SAME (cols 1-12).
- Fresh vvp vs generator, log + judge38 + dumps byte-identical: s1 6315 m0 PASS, 6290 m0 FAIL (HANG), 6315 m2 PASS;
  s2 6355 m0 PASS, 6330 m0 FAIL (wrong_array=2, dumps identical and different from the PASS dumps).
- Negctl pb_nowrite (rt_ext.c port B write dropped) on s1 6315 m0: log SAME (12 lines: results go to memory) but
  judge DIFF (wrong_array=2) and dumps DIFF -> caught by judge/dumps only, not the log.
- running: trace_dyn.sh whole-run traces s1 6290 m0 (0-11.07 us), s2 6330 m0 (0-18.53 us).
- 07:07Z: s3/s4 rebuilt: sta.txt + route.txt(no bit) = farm's; replay 22/22, 34/34 rows SAME. s2 trace IDENTICAL.
