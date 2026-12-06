# Cross-round reuse of the rule (the in-place sizer's rounds 3+): measured ceiling

## How much of the rule is in raise-only rounds
v19's 80 farm sizer runs (suite13t_s5a_v19x, v19u_1..4; `sizer_*.txt` on claude/cluster):

| rounds | share of sizer time |
|---|---|
| round 1 | 24.3 % |
| round 2 | 17.0 % |
| rounds >= 3 (raise only; finals included) | **58.7 %** |
| (finals alone) | 18.3 % |

- Rounds >= 3, not final, raising at most 2 lines: 104 of 411 rounds (1.3 per run), 22.4 % of sizer time.
- Sizer rounds are ~79 % of v19's rule, and the rule ~42 % of a task's wall (npnr/data/v19rule/).

## How little a raise-only round changes
nest3 s1, local x34 baseline (npnr/data/race/nest3_s1.txt), arcs.tsv of consecutive rounds, 116.8 k arcs:
- r5 -> r6 (1 line +1): 1 arc changed value, 43 gone and 55 new (the grown line's renamed nets).
- r6 -> r7 (1 line +1): 2 changed, 23 gone, 25 new.
- r3 -> r4 (13 lines raised): 115 changed, 56 gone, 102 new.

## How much of the rule's output stays the same
Lines that differ between consecutive rounds' rule outputs (`ca/rule_<band>/`), nest3 s1 x34 baseline:

| rounds | band | verify.txt | report.txt | lines.tsv |
|---|---|---|---|---|
| r3 -> r4 | 0.20 | 578 / 4257 | 183 / 1714 | 15 |
| r3 -> r4 | 0.31 | 647 / 4263 | 187 / 1720 | 15 |
| r4 -> r5 | 0.31 | 144 / 4263 | 50 / 1716 | 3 |
| r5 -> r6 | 0.31 | 429 / 4265 | 112 / 1716 | 5 |
| r6 -> r7 | 0.31 | 101 / 4263 | 39 / 1716 | 1 |

85-98 % of the verify forks' lines, and 89-98 % of the report, are the same as the round before.

## The ceiling and what it would take
- Suppose a raise-only round's rule cost what its changed share costs, plus the walks (16.7 % of the rule,
  pf6x). Then it would run at ~0.25-0.35 of today's. That is ~35-45 % of the sizer, ~30 % of the rule, ~12 % of a
  task's wall.
- **Exact by construction, the way 6ab's forks are:**
  - A composite (tighten.main, skew.main's sites, rule A; 82 % of a fork's worker) is reused from the round before
    when every walk entry it read, pin by pin (_fine), is the same in this round's walk.
  - Persisting per fork, keyed weight-free (fork = line and scale, composite = site): the result, and its read set
    with the values read. Today's within-process memo keys hold the graph's fingerprint, which a round changes.
  - The walks themselves are recomputed (or incrementally, 6d).
- Not measured yet: the share of composites whose reads are unchanged (an output line can be unchanged while
  something it read moved).
