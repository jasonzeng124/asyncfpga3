# NOTES (working log) T268/M3
Tue Dec 22 10:04:35 UTC 2026

## Working log (UTC)
- 10:04 start. Plan in README. Worktrees (detached, scratch): /tmp/bot/t268/m3/{r_base=fcb428e871^ (920108c0fd),
  r_fcb428e871, r_40cb99c87a, formal=200f9d9463}.
- 10:06 farm records results/mt_ab/1..10 read (cluster 3d1c97838c; origin/claude/cluster has since moved to 8b758e6176,
  results/mt_ab unchanged between the two). status.txt: request commit 17e4f2fe68, all 10 COMPLETED exit 0.
- 10:07 mt3.patch md5 3980253384... at 17e4f2fe68 == HEAD. 17e4f2fe68:bdc/emit.py == fcb428e871^:bdc/emit.py;
  + mt3.patch == fcb428e871:bdc/emit.py except comment lines 4718-4722. git ls-tree of bdc/ identical at 17e4f2fe68 and
  fcb428e871^ (b834a3b0...). tree_tl count 9 in the landed file = built_from.txt's "tree_tl-lines: 9".
- 10:08 recompute_ab.py -> ab_recompute.tsv (ratios match ab_result.txt to the printed digit). ctl 9/10 vs val_build_s1/13,
  s1/15: all files identical except log.txt / sizer_0.txt (timestamps, head hash, seconds).
- 10:09 v30 build commits 00e44cfee / 2282b7de9 vs 17e4f2fe68: only new, unused files under cells/hw/pulse_width,
  research/tools/{dyn38c,oestop,rulefast}.
- 10:10-10:15 emission scan, 668 handshake-dialect files x 3 checkouts, 5 parallel (em_one.sh). 5 changed (tm10/18 x2,
  memtree n16 nodeps control). M3 == HEAD everywhere.
- 10:20 memo-table coverage (classify.py). 21 stale md5 rows per memo (no committed file) noted.
- 10:22 A104 read (FOR-RESEARCH.md:395ff; MemOrderChain.lean 492 lines, no imports, no sorry/axiom/native_decide in
  the source by grep).
- 10:24 Lean standalone compile attempted: the toolchain lives on NFS (/home/afpga), node load ~50, `lean` stuck in
  D state loading Init (even a 1-line file timed out at 100 s). Copying the toolchain's Init oleans to local /tmp.
- 10:25 Dynamatic probes m3p1-5 (frontend.sh at HEAD, symlink dynamatic -> /home/afpga/dynamatic in MY worktree only):
  all LSQ + deps. 10:31 m3p6/8/9: same.
- 10:28 mc_order.py / mc_lineorder.py: operand order == IR order everywhere; M3 shape only on the 5 files.
- 10:33 research's judge run for comparison only: identical to the committed ab_result.txt and to my recompute.
- 10:34 own oracle for tm10/18 (oracle_tm.py) == the farm's memexp_r*.txt in all 10 tasks (the GLS reference is right).
- 10:36-10:38 own RTL matrix (rtl_own.sh, 4 parallel): first batch hit an xargs trailing-blank line-merge bug (jobs
  merged, "COMPILE FAILED" lines in rtl_results_raw.txt); fixed (trailing blanks stripped) and rerun; final lines in
  rtl_results.txt. All positive runs PASS by my oracle; tm5 n16 nodeps + slowed latch FAIL 0/4 (same word as research).
  Note: rtl_bench.sh needs build/frontend/K/comp/handshake_transformed.mlir in the checkout (gen_bench signature):
  copied into MY worktrees only.
- 10:39 Lean: Init .olean/.ir copied to /tmp/bot/t268/m3/leantc; MOC compiles in ~1 s; axioms as in README.
- 10:41 README verdict table written. Worktrees left in /tmp/bot/t268/m3 (scratch; they carry untracked build/,
  kernels/m3p*, dynamatic symlink -- nothing committed, nothing in /tmp/bot/w touched).
