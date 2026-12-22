# T268 gen NOTES (working log)
- 10:06 UTC start; load avg 45 on 16 cores; limit 5 cores.
- 10:08 read T267 gen/bar READMEs; gs_task.sh / edge_from.py / mkref.py read; generator + suite files identical (sha256)
  at request commits 17e4f2fe68 (b), 116c4da501 (c), 920108c0fd (v) and HEAD 40cb99c87a; gen sha256 = gen_sha256.txt pins.
- 10:12 c/13: reference d6_m0 = vvp killed by research 12-14 13:41; truncation arithmetic reproduced (q4_truncation.txt).
  gen_x7 helper (research) reports the same, plus quadrec s1 d5 / horner s2 d8 / digitdiv s1 d6 killed refs.
- 10:14 recount.py: b 9 SAME 1 NO-CHECK; v 55 SAME 5 NO-CHECK; c 27/38 landed: 22 SAME 1 DIFFERS 4 NO-CHECK. ref md5
  integrity OK on every file ref; 955/955 runs: gen rung fasm md5 = reference rows.tsv fasm.
- 10:16 sim sources (prims.v fid_core.vh gen.py tb_ps.v ps7_bench.v gsplit.py build_ps.sh bench_gate.sh margin_gate.sh)
  identical between every reference request commit and 17e4f2fe68.
- 10:20 negctl.sh: 19 controls; full level catches all single-line perturbations; rows-only and refusals do not.
- 10:22 refused runs: gen lines before refusal = vvp's prefix on 7/7 file refs; vvp's next line is @ANE.
- 10:21 refcheck.py: 197 refs consistent; part b traced to u8edge farm records; 4 killed part-c refs.
- 10:23 coverage.py; Q3 written.
- 10:25 edgeself.py 197/197; c fresh-vvp ship 27/27 byte-equal.
- 10:26 independent end-to-end on real routes: local clones (git clone of /tmp/bot/repo into scratch, so that
  board_rebuild.sh / lane2.sh worktree operations touch the clones' .git, not /tmp/bot/repo) at 920108c0fd, farm-like
  setup; run_v_keep.sh = gensuite_v.sh body with fin()'s cleanup removed (diff kept). v/60 test_memory_12 s4 (RAMB18
  timing events in ke1_m0) and v/21 crc32buf s1 (X-field runs) started 10:26 / 10:28. Then vcmp.sh: my own vvp on the
  same netlists, whole-log diff vs the generator.
- 10:40 v/60 local (clone at 920108c0fd, farm-like): status=SAME runs 5/5 edge yes traces 2/2 (= farm). vcmp.sh started.
  v/21 rebuilt (sdf f105b66c), rungs ship ke1 ke building.
- 10:40 reference RAMB18 counts (results/ref_ramb18_runs.txt): 118 reference runs in 77 a/v routes print RAMB18 lines
  (1 .. 24996 per run); only their count is compared.
- 10:52 v/60 vcmp: 5/5 runs 0 differing lines vvp vs gen (RAMB18 text 23 lines, BENCHMEM x data); my vvp = farm ref.
- 10:53 v/21 local = SAME (farm-like). vcmp sequential instance killed after I edited vcmp.sh under it (bash reads
  scripts incrementally); its ship vvp left running, post-compared by vcmp_post.sh; ke1_m0 / ke_m0 in parallel
  instances (VC_RUNS, VC_TB = gs_task's 1622016). ke_m1/m2 and ship_m1/m2 not re-run (CPU).
- 11:14 interim prefixes: ship 18 lines, ke1_m0 2541 lines (2256 RAMB18), ke_m0 133 lines: 0 differing.
- 10:52 c/17 branchloop s4 p8 local (clone3 at 116c4da501, gensuite_c.sh body, GS_LADDER=1) started; rebuilt sdf
  a7054015 at 11:05; rungs ship ke1 ke d1 d2 d3.
- 11:36 c/17 local SAME; my vvp vs gen 8/8 runs 0 differing lines; my vvp verdicts = reference rows 8/8; local gen
  benchres = farm gen benchres 8/8. d3_m0 batch 0 HANG fsm=000000X3 identical in both.
- 11:48 my wait loops using `pgrep -f "<pattern>"` matched their own command line and never ended (no harm; killed
  the waiters: TaskStop / kill of my own bash waiters only). v21 ship_m0: 51/51 equal, vvp 2924 s CPU.
- 11:55 v21 ke1_m0 11028/11028 lines equal (9441 RAMB18), ke_m0 708/708; = farm ref.
- 12:22 re-fetched origin; cluster 555a233100 at /tmp/bot/t268/gen/cl2; c/14 DIFFERS landed, truncation k=12 matches ref exactly; recount_1225 103/103 agree; gensuite_a waiting (300-core cap).
- 12:37 c18 e2e done: d5_m0 20/20 equal, verdict = ref row; d6_m0 refused, vvp @ANE from batch 0 (17/17), vvp verdict = ref ValueError X; local task = farm (timing aside). README Q1/Q3 rows updated.
- 12:38 started my vvp on c18's other 9 runs (4 instances: vcmp_rest1-4) to make c/18 a whole-route per-call check.
- 13:00 c18 all 11 runs: 10 whole logs equal, d6 refused (@ANE in vvp); all 11 vvp verdicts = ref rows. results/e2e_c18/all_runs.tsv
- 13:00 README final section (not checked / UNVERIFIED) written.
