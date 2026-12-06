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

## The ceiling and what it would take: measured at the composites (12-06), much lower
- **Measured** (`xr_instrument.diff` on rule6x, `run.sh`, `cmp.py`, `cmp_nest3.txt`): every composite computed in
  the base run and in each fork, with its normalized key, a hash of its result, its coarse read set against the
  delta pins (sources of the arcs that differ between the two rounds), and a hash of its per-pin walk reads. Rounds
  6 / 7 and 3 / 4 of nest3 at band 0.31; the instrumented rule's outputs are SAME as the sizer's.

  | composite | r6 -> r7 reusable (read-set test) | same result | r3 -> r4 reusable | same result |
  |---|---|---|---|---|
  | twalk (tighten's walks) | 32,399 / 32,769 | 32,411 | 31,797 / 33,031 | 32,110 |
  | latch_enables | 5,722 / 5,764 | 5,725 | 5,667 / 5,782 | 5,717 |
  | earliest_disturbance | 72,654 / 75,361 | **15,881** | 56,631 / 75,803 | **0** |

- **earliest_disturbance cannot be reused this way.** Its forked runs start from the base run's labels (the
  incremental update) and note none of the base run's reads. Its result, a label for every reachable stop, is global:
  one changed arc in its reach changes it. Same result: 21 % of them r6 -> r7, none r3 -> r4.
- **What could be reused:** the walks and latch enables reuse at 96-99 %, but they are cheap. In pf6x's profile
  tighten's own walk (shortest_to) is ~3 % of the rule.
  - The costly parts are global or per fork: skew.walk's levels 16.7 %, earliest_disturbance ~8 %, rule A's sites,
    and the memo's own overhead ~10 %.
  - Cross-round reuse at the composites would save ~5 % of the rule, not ~30 %.
- **Conclusion:** the outputs stay 85-98 % the same across rounds, but the work behind them does not. The lever on
  the walks is still 6d, the incremental walk, inside a round. Parked.
