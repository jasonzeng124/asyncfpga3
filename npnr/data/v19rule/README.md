# The sizing rule on flow v19: where a round's time goes, and why v19x's farm wall hides the CPU cut (2026-12-05)

## Farm: v19x against v18, same kernel and seed, both 2-core tasks (phases.txt on claude/cluster)
| | v18 rule wall / CPU (cpu/wall) | v19x rule wall / CPU (cpu/wall) | CPU ratio | wall ratio |
|---|---|---|---|---|
| gcd s1 (v18_1a/5, v19x/2) | 4,241 / 10,087 s (2.38) | 3,431 / 4,686 s (1.37) | 0.46 | 0.81 |
| spmv s1 (v18_1b/20, v19x/4) | 2,356 / 5,370 s (2.28) | 1,578 / 1,890 s (1.20) | 0.35 | 0.67 |

- **The CPU cut is as research's 61-route checks measured** (0.39 of the old rule's wall there).
- **The wall cut is not, for two reasons:**
  - **Slower nodes:** phases whose work did not change were about 1.2x slower in v19x. nextpnr went 88 -> 107 s on gcd
    and 89 -> 114 s on spmv; bitstream 56 -> 68 and 24 -> 28 s.
  - **Fewer borrowed cores:** v18's rule ran at 2.3-2.4 CPU-seconds per wall-second on a 2-core request, so the farm
    does not cap a task at its request. v19x's got 1.2-1.4.
- **What follows:** farm walls compare across suites only on the same node load. Use the CPU column, or pair the tasks
  in one request.

## Desktop: one sizer round, step by step (size_step_t.sh = research/tools/inplace/size_step.sh + timestamps)
gcd s1, my local a18 route's rounds 2 and 4. Flow v19's tree (0b57fd3642), taskset 2 cores, CA_JOBS=2, v18's rule
knobs. Round 2's chains.tsv is byte-identical to the original round's.

| Step | r2 (short 29, 42 lines changed) | r4 (clean, final) |
|---|---|---|
| xray_delay | 29.8 s | 29.7 s |
| corner_audit, both bands in parallel | 475.9 s (94 %) | 439.7 s (93 %) |
| size_io, merge, race, chains | 0.6 s | 1.1 s |
| total | 506 s (user 797 s, sys 152 s) | 471 s (user 734 s, sys 152 s) |

- **Prediction** (PREDICT.txt): corner_audit >= 60 %, xray_delay 40-80 s. corner_audit was right; xray_delay came in
  under the range.
- **The round is the rule, almost all of it.** A late round that edits 0-5 lines costs about what an early one costs.
  In gcd s1 on v19x, rounds 2-4 (1,489 s) and the flow's rule() repeating the last round (about 420 s) are about
  55 % of the rule's 3,431 s, or about 35 % of the task. That is the part an exact cross-round reuse would take.
