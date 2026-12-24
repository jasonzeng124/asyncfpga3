# The v34.1b refresh table (complete on our side; Dynamatic at pick round 2) -- main, 2026-12-24 16:45Z

Built with research/tools/static/mk_kernel_table.sh in a worktree at f9a07d22d8f (the refresh's last filing commit, rule
9e84d69e6af3) with HEAD's mk_kernel_table.sh / kernel_table.py (d4a4c9407a3 + df022634787) and HEAD's
research/data/dynbuf/table_all.tsv (93f37c7c66b, pick round 2, md5 36da2763cd7d) copied over it; origin/claude/cluster as in
inputs.txt. Not audited (PROGRAM 5 item 3: audit before publishing).

Ours (flow v34.1b, 266 rows: CLEAN 239, NOT-CLEAN 27; 52 picks, crcu8 none): CLEAN 45 kernels, NOT-CLEAN 4 (iir, ns_search,
countnegative, crcu8), REFUSED 7, NO-REQUEST 1 (video_filter), WAITING 1 (prime: no a21 on-merges row).

**Headline (PROGRAM 4.2, Dynamatic's best clock, held-out): ours SLOW_MAX / Dynamatic 4.2 = 1.887 over 37 kernels** (the 37:
1.720 over 27; validation: 2.421 over 10). Left out (Dynamatic n < 4 held-out seeds): fill, horner, image_resize, ipow,
iterative_sqrt, mul_example, vector_rescale (picks moved to rolled C in round 2; dynbuf_pick2a / next wave route them), fold64
(n=1). The a21 on-merges menu (the old headline): 0.864 over 42 kernels. Dynamatic 4.2 / a21 menu: 0.513 over 37.

Superseded on our side by the v34.1c re-run (research/data/v34c) when it is collected; research/data/v34/table_draft is the
earlier draft (7 rows waiting then).
