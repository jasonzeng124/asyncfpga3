# Where the gap to Dynamatic's best clock comes from (weekly review 12-24 16:20 part 2) -- main, 2026-12-24 16:55Z

PREDICTION.txt was committed first (f2764de57ff). Inputs: research/data/dynbuf/table_all.tsv (md5 b564dbedb26f: pick round 2
on sta_so_crpr_u, held-out seeds 2-5) and research/data/v34/table_v341b/kernel_table.tsv (aa68703cfdd). gapbreak.py ->
gapbreak.tsv (per kernel: factor = pick / on-merges = cycles ratio x period ratio; ours / Dyn 4.2; ours / Dyn om in the
pick's form), summary.txt.

**Result.** Over the 36 kernels of the 4.2 geomean: ours / Dynamatic 4.2 = **1.868 = 0.952 (ours / Dynamatic on-merges)
x 1.882 (Dynamatic's cycles: on-merges / pick) x 1.043 (its period)**; log-shares: cycles 101 %, period 7 %, ours vs
unbuffered Dynamatic -8 %. The 37: 1.704 = 0.808 x 2.024 x 1.041; validation: 2.373 = 1.457 x 1.557 x 1.046. Over all 41
held-out picks: factor 0.505 = cycles 0.521 x period 0.968.

So **the gap is Dynamatic overlapping iterations** (fewer cycles at about the same period), not a faster clock: against
an unbuffered Dynamatic ours is already 0.95 (0.81 on the 37). The lever that takes the same is **open work 13** (several
iterations in flight / pipelining across iterations); 5 (select line) and 11 (synthesis) act on the ~4 % period part; 12
(frontend) can serve both. On validation ours also trails the unbuffered Dynamatic (1.457): kernel-specific, see the TSV.

Per-kernel notes: the 12 kernels with ours / Dyn 4.2 > 2.5 -- 8 are cycle cuts >= 2.5x (binary_search 0.35, edn_fir 0.30,
fir 0.29, gather 0.17, lfsrfind 0.22, memsum 0.21, share_test_1 0.17, sumi3_mem 0.18); crc32buf (cycles 0.50, period
0.71) both; test_memory_12 (0.86), test_memory_18 (0.45), xbingcd (0.90): mostly ours vs on-merges already. Period gains
< 0.9 on 15 kernels (if_convert 0.72, digitdiv / digitsum 0.75, single_loop 0.87 with cycles ~1.0; fir 0.65, sumi3_mem
0.69, crc32buf 0.71, edn_fir 0.80 with cycle cuts too); while_loop_3 trades cycles 1.67 for period 0.47.

**PREDICTION outcomes:** P1 (cycle ratio below the factor on >= 75 % of gaining kernels) MISSED: 16 of 35; P2 (period
gains on <= 8 kernels) MISSED: 15; P3 (the > 2.5 gaps are >= 2.5x cycle cuts) PARTLY: 8 of 12; P4 cycles 0.45-0.60 HELD
(0.521), period 1.00-1.20 MISSED (0.968); P5 (5-12 kernels with factor > 0.9) HELD (6).

**Not shown:** Dynamatic's cycles are the estimator's sums (checked against dyn_vsim on a one-route sample per wave, not
per pick: weekly review 1k); ours has no cycle count, so ours' own split (cycles vs our ring period) is not here; the
bench fall (1b) inflates ours by up to 15-17 % on short-call kernels (it sits in the baseline factor); hold (1c) is not
applied to Dynamatic's picks; the 8 WAITING kernels (rolled / moved picks) are not in it.
