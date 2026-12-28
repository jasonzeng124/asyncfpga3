# The v34c table (flow v34.1c, complete on our side: 266 / 266 rows + v34c3's crcu8 u4 seeds) -- main, 2026-12-25 16:38Z

Built by research/tools/static/mk_kernel_table.sh in a worktree at 522afa5ac30. That is v34c's last filing commit (v34c1_l_r3),
and its rule code is f21ecea3e632, v34c's. The table counts only rows judged under the checkout's rule code, so it cannot be
made at head (v34.1d, 349d36eebe26). Inputs: origin/claude/cluster 0533720c4d (inputs.txt). Log: mk_kernel_table.log.
Our routes: npnr m13 9bddef0ae9102339. Dynamatic: npnr_a21 e5015ac1c00ecc25. collect_v34.py: 274 rows (CLEAN 256,
NOT-CLEAN 18), 53 picks.

## Headline (kernel_table.md "Geomeans")
- **The 37 + the validation 21: ours SLOW_MAX / Dynamatic's 4.2 best clock = 1.702 over 46 kernels.** The 37 alone:
  1.549 over 35; validation alone: 2.299 over 11. Above 1 means ours is slower.
- With Dynamatic hold-repaired (one hold rule for both sides): 1.693 over 44 kernels.
- Against the a21 on-merges menu (the figure before 4.2's best clock was read): 0.867 over 43.
- Coverage: 82 rows; CLEAN 47, NOT-CLEAN 4, NO-ROUTE 24, REFUSED 7. Our reported routes signed off CLEAN under
  f21ecea3e632: 195 / 204.
- NOT-CLEAN kernels: iir, ns_search (G I-capture), prime (R!:6) and crcu8 (u4 s5 Ix:1). These are exactly cov34's classes
  B, A and C (research/data/signoff/cov34/README.md); its patch is not landed and waits on formal.

## v34c's prediction (research/data/v34c/PREDICTION.txt, 13:20:30Z 12-24), final (progress/eval_final_1637.txt)
eval_v34c.py on progress/cmp_final_1637.tsv. cmp_v34c_final.sh is cmp_v34c.sh plus the resume parts _r1 / _r2 / _r3.
- P1 W rows < 0: 0 in 1755 files. HOLDS.
- P2 m11-origin fasm equal: 86 / 86. HOLDS.
- P3 a21-origin fasm equal: 122 / 173 = 71 %. HOLDS.
- P4 test_memory_10 0.892, test_memory_18 0.839. HOLDS.
- P5 crcu8: u4 and x2 pass, pick u4, modul64 s2 CLEAN. HOLDS.
- P6 CLEAN 242 vs v34.1b's 232 on the same 259 lines; 0 CLEAN -> not. HOLDS.
- **P7 MISSED:** 2 of 47 kernels moved by more than 3 %. share_test_2 x2 1.067: two of its seeds were re-routed under
  m13's C++ round, and its four seeds span 7.9-11.4 ms. lfsrfind 0.930: its pick moved x2 -> u8. Median |change| 0.00 %.

## Not shown
- Silicon. Board item 80 ships these CLEAN routes and is waiting on its two ship requests.
- The FAST-corner kernel windows.
- Throughput with calls overlapped (open work 13).
- Energy.
- Any audit of this table. PROGRAM 3 asks for one before it is published.
