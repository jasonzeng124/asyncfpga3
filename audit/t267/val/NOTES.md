# T267 validation audit -- working notes (helper)
Started 02:05 UTC 12-22. Inputs: research 29c8542ff9, cluster 71cd680747.

## findings, first pass (~02:12 UTC)
- List+PREDICTION commit cda31b6ec1 = 2026-12-21 05:51:04 UTC (journal "progress 05:51"). PREDICTION section byte-identical at HEAD
  29c8542ff9 (only a trailing blank line). README later edits: names in list rows 15/20/21 (xbingcd, ns_search, countnegative),
  plan change para (u8m) at ce258d4acf, added sections. 
- Q5 recompute (recompute_val.py, own code): matched 1.7418 / med 1.3590 / 1-12 / 5 above / w/o4 2.2411; faster 1.8179 / 1.4193 / 2.2712.
  Same as of 00:53:56Z and as of cluster 71cd680747 (prime s2/s3 Dyn NO-RESULT landed after; prime still no ratio).
  Row-by-row = research's ours_val.tsv / dyn_all.tsv (0 diffs).
- DISCREPANCY: README says "7 of 13 kernels fall in their predicted range"; its own per-kernel table marks 6 "in"
  (edn_fir, crcu8, crc32buf, usqrt, countnegative, bit_count); recomputed 6/13.
- DISCREPANCY: refusals.txt lacks modul64 (assemble_val.sh: `if k in oursk and k in dk: continue` -- modul64 is in tasks_dyn.txt
  so dk has it; the "ours only" branch is unreachable). README says modul64 is in refusals.txt.
- Ship rule recheck (check_ship.py): 60/60 agree with edge_tasks.txt.
- Restarted (preempted, 2 starts) OUR edge tasks: a1/2 prime s2, a1/5 edn_fir s1, a2/13 countnegative s3, b1/31 fibcall s2,
  b1/32 fibcall s3. Builds with 2 starts: val_build_s2 78 (crcu8 s2 u4), 79 (edn_fir s2 u4: lost the ship rule), 81 (matrix s2 u4).
  Dyn landed rows: all 1 start, resume=no. s1r replaced 7 BUILD-FAILED s1m tasks (vdyn.sh bug).
- Flow v30 declared ca6b90703a (12-16 07:12 UTC). Code diff v30 -> 00e44cfee0 (first build commit): only suite_x4.sh
  result.txt clearing (T266 fix; validation does not run suite_x4.sh), bdc test + testdata. No code diff between any two
  val_* request commits (00e44cfee0, 2282b7de91, d1aea369ca, f5c0160ffe, 8a8471f7ec, 3a525770d8, e4d77653bd, cc08fab6b0,
  4a58ac16d9, 8cbab2c41c, 6525615c84, 397709279b) outside research/data; Dyn tools from worktree 8acc13adfc (tree-id checked).

## more findings (~02:19 UTC)
- Push-time evidence for cda31b6ec1: parent chain 3918bf7756 was on origin at 05:40:24Z (dynedge38_u8bfm submitted on it);
  dynedge38_u8rr submitted 08:02:52Z on 4a24c5ec84 (descendant of cda31b6ec1) => list pushed by 08:02:52Z. First validation
  farm submission 08:26:06Z; first validation farm result 09:23:29Z (val_build_s2/25 expint). First local result in journal:
  07:34 (port RTL). Public kernel names: zero occurrences in any commit before cda31b6ec1 (git log -G over full history).
- Pool A mechanical check: fixtures with no lsq/no float, not suite/kernels: exactly the 7 (+ complexdiv/external_integration
  refused by frontend, status.tsv). Matches README.
- Pre-list prior data on listed kernels (not decisions): tree_cov 12-06 (flow v21) routed GLS lat_call_sum_ns tm10 978-996,
  tm12 558-576 (rolled), tm18 960-984; sc_v22s1 12-07 (tm10 PASS, tm12/18 REBUILD-FAILED); dynamatic_est.tsv 11-18 (Dyn cycle
  estimates for tm10/12/18, if_loop_3, matrix, matvec); RTL-only correctness (unrollmem rtl, loadoplink: matrix hang, if_loop_3
  refused; srclit matrix RTL cycles identical), emission identity censuses; xraycache tool-speed test on tm10 s1.
  Board item 68b ran tm10/12/18 on silicon 12-21 12:47 UTC (AFTER list).
- After list: fibcall/usqrt used as tool-speed/tool-correctness inputs (research/data/speed/*, dynedge38_u8v resume check).
- Withdrawn requests (val_build_a/s4, val_dyn_a/s1-4/s2m-4m) never produced a result (cluster: only status.txt ever).
  Bodies identical except header + #CLUSTER array (matrix removed). s1r reran exactly the 7 BUILD-FAILED s1m tasks.
- Matrix drop decided 08:30 UTC (351c0ec6c8), before any farm result (09:23); its PREDICTION (FAIL) held on 5 routes.
- PREDICTION restricted to the 13 kernels with a ratio: predicted geomean ~1.03 vs measured 1.742.
- Sensitivity (sensitivity.txt): strict pairing 1.742; per-seed geomean 1.744; less 36 ns/call 1.438; prime at 0.2..0.75 ->
  1.49..1.64; without if_loop_3 + 3 test_memory 1.218 (1 / 8).
- Code v30 -> first build: no flow code change except suite_x4.sh rm -f (unused by validation) and tests; cache_v11 gained
  only x8 rows (12-17/18). vbuild export line = u8_v30.sh's + memo cache_val.tsv (= cache_v11 prefix + 27 rows, all none).

## ~02:30 UTC: README.md written (verdicts Q1-Q5). Extra checks done: spec sdf = build sdf 60/60; rebuild OK all; lat_edge/lat_ship
= sum(latmin)*12 ns 118/118 (lat_check.txt); call counts = Dyn calls=; PREDICTION like-for-like on 13: 1.034 (pred_score.txt).
Forward flag: val_dyn_pr at 397709279b has no DYN38_RESUME block in vdyn.sh -> a resumed prime row would use 8acc13adfc's resume.
JOURNAL.md:20116 "misses are all on the slow side" is false (xbingcd below).

## 02:24 UTC: done; README.md final. Final reply sent to caller.
