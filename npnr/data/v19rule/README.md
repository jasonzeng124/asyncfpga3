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

## Across the suite: the rule is 42 % of a v19 task (`suite_split.py`, `suite_split.txt`)
40 finished v19x + v19u tasks (57 sizer runs, 285 rounds, 5.0 per run): the rule is 41.9 % of task wall (46.9 % of
CPU), gls-* 49.1 %. Of the task wall: sizer round 1 8.4 %, middle rounds 18.3 %, final clean rounds 6.4 %, the flow's
own rule() calls (the repeat of the last round, trims, search) about 8.9 %. The counted-loop kernels (v19u) carry the
most: 35-65 % of a task.

## Inside a late round: the per-line forks are 84 %, and each costs a fixed ~1.2 s (`forks/`)
- **py-spy** (`forks/prof.sh`: gcd s1 r4, band 0.31, CA_JOBS=1, 371 s, output = the round's own): per-line sensitivity
  forks 82.5-84 %, base run 11.3 %, verify 1.6 %.
  - Inside a fork: tighten.main 43 %, skew.main 34 %, rule_a_from_link 12 %, rule_a_joined 9 %.
  - The C walk (skew.py:430) is 20 % and walk_floor 4.5 %; everything else is 2 % or less each.
- **Per fork** (`forks/xr.sh`, CA_FORKLOG; `forks_r3r4.txt`): median 1.25 s, p10 1.13, p90 1.40 (r3 and r4 alike). The
  cost is the fork's fixed part, not its line's reach.
- **What a fork finds:** zeroing a line moves 0-5 of the 620 constraints for 244 of 259 lines.
- **Round to round:** r3 -> r4, 248 of 259 lines (95.8 %) give a byte-identical sensitivity dict; 565 of 620 base
  margins are unchanged.
- **Why no exact reuse falls out of this:** a fork re-runs tighten / skew / arb_fork's mains. The walks' read sets are
  per level (one level per storage crossing, each a whole-graph table: `_Walk.touch`), and the walk resumes from the
  first level holding a changed pin and redoes every later level. So a fork's read set is the whole graph. Reusing a
  fork across rounds, or zeroing several lines in one fork, both need per-pin dependency first.

## What a fork's walk redo changes, and how often the walk ties (`forks/wl.sh`, `forks/tc.sh`; gcd s1 r4, 0.31)
- **Redo** (CA_WALKLOG): 6,006 walk redos over 261 forks (median 21 per fork), 150 M pins recomputed. 3.2 % of the
  labels change (median fork 2.2 %, p90 8.1 %), and 0.05 % of the predecessors. The redo is 63 s of ~336 s fork CPU
  (19 %). Prediction: < 2 % of labels, 20-25 % of fork CPU. The labels came in a bit over, the time a bit under.
- **Ties** (CA_TIECENSUS, the base run's 378 skew walks): 370 of 6.36 M relaxed pins (0.006 %) have two or more
  expanded in-pins at their best arrival, in 190 of the 378 walks. Prediction: >= 1 %. Wrong, which is the helpful
  direction.
  - Why ties matter: the walk is a pass-based label-correcting relaxation. Its dict order is the BFS first-touch
    order, fixed by the graph, and its labels are the unique fixpoint. A predecessor depends on processing order
    only at a tie.
  - So a redo limited to the changed pins' fanout can be exact if it falls back to the full redo whenever a tie pin
    sits in that fanout.
- **Where the rest of a fork goes:** the walk redo is ~19 %. The memoized composites recomputed because their read
  sets hold whole walk levels (rule_a's `_per_site` rows, tighten's walk, earliest_disturbance) are ~25-30 %.
  skew.main's and tighten.main's un-memoized loops are ~50 %.
- **Ceiling:** an incremental fork touches ~3 % of labels and a few sites, so roughly 4-6x on forks. That would cut
  the rule to about 0.35-0.4 and task wall by about 25 %.

## Plan (rule6), each step exact and checked like rule3-5
- **6a:** walk read sets per (walk, level, pin), checked against the fork's own tables by value, so a site that read
  only unchanged labels stays valid.
- **6b:** per-site memos for skew.main's loops.
- **6c:** per-site memos for tighten.main's loops.
- **6d:** the fanout-only walk redo, falling back to the full redo when a tie pin is in the fanout.
