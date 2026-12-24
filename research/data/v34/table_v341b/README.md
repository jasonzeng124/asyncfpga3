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

## Rebuilt 2026-12-24 16:53Z with the weekly review's fixes (1a, 1c-1j in part; this commit's tools)

table_all.tsv md5 b564dbedb26f (pick.py on sta_so_crpr_u: 1a), cols_p2 / cols_p2_pb for the hold count; kernel_table.py:
our verdict first (1d: video_filter NO-REQUEST -> NOT-CLEAN, x2 failed on 4 / 4 seeds; prime WAITING -> NOT-CLEAN), a
kernel whose Dynamatic 4.2 pick has no held-out seed yet reads WAITING (8: countloop, fill, horner, image_resize, ipow,
iterative_sqrt, mul_example, vector_rescale), ours_nextpnr / ours_flow_code filled (1g), labels follow --dyn-best (1h),
hold (1c), bench-fall (1b, not subtracted yet) and rolled-C (1e) lines.

**Headline: ours SLOW_MAX / Dynamatic 4.2 (on its sign-off column) = 1.868 over 36 kernels** (the 37: 1.704 over 26;
validation: 2.373 over 10). Hold: 69 of 136 held-out routes of those picks FAIL fast-corner hold (25 of 36 kernels).
a21 on-merges menu: 0.948 over 35 (the 8 WAITING kernels are out of it too). nextpnr: ours 71 routes on m11 / flow
f2f2d732fa0d, 77 on a21 / flow 4d7c9b50b038; Dynamatic on a21. The figures above this section are the earlier build.
Still open before it ships: 1b (subtract the bench fall), 1c (one hold rule), 1f (fibcall's menu: Dynamatic has only
u4), 1k; the 8 WAITING kernels' Dynamatic held-out seeds (dynbuf_pick2a + the next1 picks).
