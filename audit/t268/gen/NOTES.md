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
